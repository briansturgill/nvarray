# nvarray full benchmark (aarch64, linux)

**2026-12-16 07:04 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.40× faster** · Average nvarray vs NumPy: **3.95× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tolist.rows **NumPy wins** | 3 × 3 float64 | 200.9 | 273.2 | 1.36× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 49.8 | 61.5 | 1.23× slower |
| Array method: transpose **NumPy wins** | 3 elements | 185.8 | 200.9 | 1.08× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 150.5 | 160.6 | 1.07× slower |
| Array protocol: reversed **NumPy wins** | 3 int64 elements | 240.5 | 256.1 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 60.8 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 58.3 | 60.3 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 58.8 | 60.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 60.3 | 1.03× slower |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,319.2 | 83,310.1 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 247.8 | 241.9 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,955.7 | 69,739.9 | 1.03× faster |
| Array method: tolist | 3 elements | 152.6 | 147.2 | 1.04× faster |
| Arguments: array copy | 8 × 3, float64 | 175.6 | 165.7 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 170.6 | 160.7 | 1.06× faster |
| Array method: tolist | 1,024 elements | 19,163.9 | 17,824.8 | 1.08× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,163.0 | 1,067.0 | 1.09× faster |
| Arguments: array copy | 512 × 3, float64 | 175.6 | 160.6 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,418.8 | 63,267.4 | 1.10× faster |
| Output reuse: sqrt | 512 × 3, float64 | 712.8 | 642.5 | 1.11× faster |
| Array protocol: len | 1,024 int64 elements | 56.0 | 50.2 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 873.0 | 775.0 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 127.6 | 112.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.5 | 140.6 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,170.6 | 1,009.7 | 1.16× faster |
| Array method: tobytes | 3 elements | 119.4 | 102.8 | 1.16× faster |
| Array method: reshape | 1,024 elements | 194.6 | 165.7 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,731.2 | 50,142.6 | 1.19× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 828.5 | 682.0 | 1.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,411.0 | 1,158.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,067.0 | 873.0 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,066.0 | 872.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,067.0 | 872.5 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,066.5 | 872.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.0 | 872.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,260.0 | 1,018.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 188.9 | 151.7 | 1.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,511.0 | 1,209.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,008.0 | 806.0 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 970.0 | 775.5 | 1.25× faster |
| Array method: ravel | 3 elements | 131.3 | 102.9 | 1.28× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,115.0 | 872.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 877.0 | 682.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 877.0 | 682.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 877.0 | 682.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 877.0 | 682.0 | 1.29× faster |
| in-place right shift | 3 elements | 903.0 | 702.0 | 1.29× faster |
| Arguments: empty like shape | 8 × 3, float64 | 311.0 | 240.9 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,503.0 | 1,164.0 | 1.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,108.0 | 856.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,067.0 | 824.0 | 1.29× faster |
| zeros | 1,024 elements | 205.0 | 158.2 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,260.0 | 970.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,267.0 | 975.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,260.0 | 969.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,267.0 | 974.0 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,261.0 | 969.0 | 1.30× faster |
| iterable | 1,024 elements | 96.9 | 74.3 | 1.30× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,656.0 | 1,267.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 134.0 | 102.4 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 185.7 | 140.6 | 1.32× faster |
| Output reuse: isinf | 512 × 3, float64 | 411.7 | 311.2 | 1.32× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,172.3 | 883.6 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,163.0 | 873.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,163.5 | 873.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,163.0 | 872.5 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,169.0 | 877.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,169.0 | 877.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,169.0 | 877.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,169.0 | 877.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,169.0 | 877.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,209.0 | 907.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,223.5 | 2,418.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,432.0 | 3,324.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,164.0 | 873.0 | 1.33× faster |
| in-place bitwise or | 1,024 elements | 1,204.0 | 903.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,169.0 | 876.5 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,163.0 | 872.0 | 1.33× faster |
| in-place power | 3 elements | 803.0 | 602.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,164.0 | 872.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,164.0 | 872.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,164.0 | 872.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,164.0 | 872.0 | 1.33× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,473.9 | 1,850.4 | 1.34× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,282.0 | 3,182.6 | 1.35× faster |
| Output reuse: multiply | 512 × 3, float64 | 582.3 | 431.7 | 1.35× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.0 | 824.0 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,046.0 | 1,510.5 | 1.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,757.0 | 5,721.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,454.0 | 1,067.0 | 1.36× faster |
| Array method: reshape | 3 elements | 195.9 | 143.4 | 1.37× faster |
| iterable | 3 elements | 101.0 | 73.8 | 1.37× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 7,854.0 | 5,721.0 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,066.0 | 776.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,066.0 | 776.0 | 1.37× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,066.0 | 776.0 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,108.0 | 806.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 806.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.0 | 776.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,067.0 | 776.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.0 | 776.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.0 | 775.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 877.0 | 633.5 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 877.0 | 633.5 | 1.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,217.5 | 877.0 | 1.39× faster |
| nvarray | 3 elements | 143.5 | 102.9 | 1.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,853.5 | 5,624.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,364.0 | 975.0 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,046.0 | 1,461.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,023.0 | 730.5 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,357.0 | 969.0 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,357.0 | 969.0 | 1.40× faster |
| Output reuse: degrees | 8 × 3, float64 | 296.2 | 210.9 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,047.5 | 5,720.0 | 1.41× faster |
| random.seed | seed value | 1,181.9 | 837.2 | 1.41× faster |
| Arguments: empty like shape | 512 × 3, float64 | 341.4 | 240.9 | 1.42× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 612.0 | 431.7 | 1.42× faster |
| Output reuse: add | 512 × 3, float64 | 627.6 | 441.7 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,364.2 | 5,180.5 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,007.0 | 705.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 974.5 | 682.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,007.5 | 705.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,007.5 | 705.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 975.0 | 682.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 975.0 | 682.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 975.0 | 682.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,008.0 | 705.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,260.0 | 873.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,260.0 | 873.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,261.0 | 873.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,261.0 | 873.0 | 1.44× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,261.0 | 872.0 | 1.45× faster |
| Output reuse: radians | 8 × 3, float64 | 291.2 | 200.8 | 1.45× faster |
| isnan | 1,024 elements | 316.4 | 218.0 | 1.45× faster |
| nvarray | 1,024 elements | 227.0 | 156.1 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,338.0 | 1,607.5 | 1.45× faster |
| Output reuse: isnan | 512 × 3, float64 | 481.9 | 331.3 | 1.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,902.0 | 5,430.0 | 1.46× faster |
| Arguments: bincount weights | 8 elements | 351.2 | 241.0 | 1.46× faster |
| sqrt | 1,024 elements | 631.7 | 433.3 | 1.46× faster |
| bincount | 3 elements | 208.9 | 142.6 | 1.46× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.0 | 727.0 | 1.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.0 | 727.0 | 1.47× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 356.2 | 241.0 | 1.48× faster |
| take | 1,024 elements | 1,255.2 | 848.3 | 1.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 873.0 | 585.0 | 1.49× faster |
| float64 | scalar 1,024 | 124.6 | 83.4 | 1.49× faster |
| var | 3 elements | 4,595.3 | 3,074.9 | 1.49× faster |
| fmax | 3 elements | 241.1 | 161.2 | 1.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 14,694.4 | 9,822.1 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,163.0 | 776.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,163.0 | 776.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,163.0 | 776.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,169.0 | 780.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,169.0 | 780.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,169.0 | 780.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,169.0 | 780.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 877.0 | 585.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 877.0 | 585.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 877.0 | 585.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 877.0 | 585.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 877.0 | 585.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 877.0 | 585.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 877.0 | 585.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,163.5 | 776.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,169.5 | 780.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,627.0 | 2,418.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,209.0 | 806.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,164.0 | 776.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,164.0 | 776.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,164.0 | 776.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,164.0 | 776.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 873.0 | 582.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,170.0 | 780.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,170.0 | 780.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,461.0 | 974.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,170.0 | 780.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,170.0 | 780.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,170.0 | 780.0 | 1.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,327.0 | 1,551.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,308.5 | 872.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,169.0 | 779.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,163.0 | 775.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,163.0 | 775.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,170.0 | 779.5 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,170.0 | 779.5 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,164.0 | 775.5 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,170.0 | 779.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,170.0 | 779.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,170.0 | 779.0 | 1.50× faster |
| var | 1,024 elements | 5,915.3 | 3,924.3 | 1.51× faster |
| add | 1,024 elements | 519.5 | 344.5 | 1.51× faster |
| zeros | 3 elements | 154.8 | 102.4 | 1.51× faster |
| empty | 3 elements | 148.2 | 97.9 | 1.51× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,113.2 | 4,698.6 | 1.51× faster |
| integer multiply | 1,024 elements, int64 | 550.2 | 363.4 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,735.0 | 3,123.0 | 1.52× faster |
| Output reuse: isfinite | 512 × 3, float64 | 411.6 | 271.1 | 1.52× faster |
| minimum | 1,024 elements | 456.0 | 298.0 | 1.53× faster |
| sqrt out | 512 elements | 416.9 | 271.5 | 1.54× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,019.2 | 9,734.8 | 1.54× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 612.1 | 396.6 | 1.54× faster |
| arcsinh | 3 elements | 226.5 | 146.7 | 1.54× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,656.0 | 1,072.0 | 1.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 14,873.7 | 9,618.5 | 1.55× faster |
| multiply | 1,024 elements | 522.0 | 336.8 | 1.55× faster |
| rad2deg | 3 elements | 215.2 | 138.5 | 1.55× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,357.0 | 873.0 | 1.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,357.0 | 873.0 | 1.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,357.0 | 872.5 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,364.0 | 877.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 281.1 | 180.7 | 1.56× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,357.0 | 872.0 | 1.56× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,357.0 | 872.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,411.0 | 906.0 | 1.56× faster |
| trunc | 3 elements | 238.6 | 153.2 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,218.0 | 780.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,218.0 | 780.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.0 | 776.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,218.0 | 779.5 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,218.5 | 779.5 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,734.0 | 3,022.0 | 1.57× faster |
| indices | 32 × 32 | 2,386.8 | 1,523.4 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 331.1 | 210.9 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,066.0 | 679.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,066.0 | 679.0 | 1.57× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,066.0 | 679.0 | 1.57× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,071.0 | 682.0 | 1.57× faster |
| in-place power | 1,024 elements | 1,104.0 | 703.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,109.0 | 706.0 | 1.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,071.5 | 682.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.0 | 679.1 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.0 | 679.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.0 | 679.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.0 | 679.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.0 | 679.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.0 | 679.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.0 | 679.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.0 | 679.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.0 | 679.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,072.0 | 682.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,072.0 | 682.0 | 1.57× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,072.0 | 682.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.5 | 705.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,022.0 | 1,914.0 | 1.58× faster |
| sin out | 8 elements | 290.9 | 184.2 | 1.58× faster |
| floor divide | 1,024 elements | 5,335.5 | 3,377.2 | 1.58× faster |
| frombuffer.writable | 3 elements | 158.7 | 100.0 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,641.0 | 9,211.0 | 1.59× faster |
| fmin | 1,024 elements | 463.1 | 291.3 | 1.59× faster |
| integer operator.equal | 1,024 elements, int64 | 398.6 | 250.2 | 1.59× faster |
| random.rand | 1,024 elements | 3,863.4 | 2,423.2 | 1.59× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,163.0 | 727.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,209.0 | 755.5 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,170.0 | 731.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,559.0 | 974.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,164.0 | 727.0 | 1.60× faster |
| Array method: all | 1,024 elements | 770.3 | 479.6 | 1.61× faster |
| fromiter | 3 elements | 401.0 | 249.3 | 1.61× faster |
| integer subtract | 1,024 elements, int64 | 454.1 | 282.2 | 1.61× faster |
| integer equal | 1,024 elements, int64 | 377.2 | 234.0 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,066.0 | 5,624.0 | 1.61× faster |
| Output reuse: trunc | 512 × 3, float64 | 502.0 | 311.2 | 1.61× faster |
| radians | 3 elements | 250.9 | 155.3 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 421.7 | 261.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,046.0 | 1,266.0 | 1.62× faster |
| arctan | 1,024 elements | 3,373.8 | 2,080.4 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,266.0 | 780.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,266.0 | 780.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,266.0 | 780.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,266.0 | 780.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,260.0 | 776.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,260.5 | 776.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,267.0 | 780.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,260.0 | 775.5 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,266.5 | 779.5 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,261.0 | 776.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,261.0 | 776.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,261.0 | 776.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,266.0 | 779.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,266.5 | 779.1 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,266.5 | 779.0 | 1.63× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,266.5 | 779.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,267.0 | 779.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,267.0 | 779.0 | 1.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,267.0 | 779.0 | 1.63× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 351.2 | 215.9 | 1.63× faster |
| integer less | 1,024 elements, int64 | 380.4 | 233.8 | 1.63× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 702.8 | 431.7 | 1.63× faster |
| fabs | 3 elements | 235.6 | 144.7 | 1.63× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 752.5 | 461.9 | 1.63× faster |
| isinf | 3 elements | 212.0 | 130.1 | 1.63× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 271.0 | 1.63× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 697.8 | 426.7 | 1.64× faster |
| integer greater | 1,024 elements, int64 | 382.1 | 233.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,923.0 | 6,045.0 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 383.2 | 233.4 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,158.5 | 705.5 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.0 | 679.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,115.0 | 679.0 | 1.64× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,120.5 | 682.0 | 1.64× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,732.8 | 3,488.9 | 1.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,230.0 | 1,357.0 | 1.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,230.0 | 1,357.0 | 1.64× faster |
| integer less equal | 1,024 elements, int64 | 381.2 | 231.9 | 1.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,472.5 | 1,503.0 | 1.65× faster |
| array | 3 elements | 257.3 | 156.4 | 1.65× faster |
| Output reuse: isnan | 8 × 3, float64 | 281.1 | 170.7 | 1.65× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,357.0 | 824.0 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,410.0 | 856.0 | 1.65× faster |
| Array method: copy | 3 elements | 199.0 | 120.5 | 1.65× faster |
| fmax | 1,024 elements | 435.5 | 263.7 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,094.5 | 1,267.0 | 1.65× faster |
| equal | 1,024 elements | 467.1 | 282.0 | 1.66× faster |
| isinf | 1,024 elements | 361.1 | 218.0 | 1.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 6,593.0 | 3,976.0 | 1.66× faster |
| degrees | 3 elements | 214.9 | 129.5 | 1.66× faster |
| arcsin | 1,024 elements | 4,131.7 | 2,480.7 | 1.67× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 501.7 | 301.2 | 1.67× faster |
| in-place floor divide | 3 elements | 1,003.0 | 602.0 | 1.67× faster |
| in-place mod | 3 elements | 1,003.0 | 602.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 1,003.0 | 602.0 | 1.67× faster |
| in-place left shift | 3 elements | 1,003.0 | 602.0 | 1.67× faster |
| greater | 1,024 elements | 472.7 | 283.7 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 974.0 | 584.5 | 1.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,525.5 | 2,115.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 1,003.5 | 602.0 | 1.67× faster |
| deg2rad | 3 elements | 252.4 | 151.4 | 1.67× faster |
| Array method: flatten | 1,024 elements | 385.0 | 230.1 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,963.1 | 4,156.5 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,599.0 | 5,721.0 | 1.68× faster |
| less | 1,024 elements | 475.5 | 283.3 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 421.7 | 251.0 | 1.68× faster |
| Array method: flatten | 3 elements | 203.8 | 121.3 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,118.5 | 1,851.0 | 1.68× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,552.0 | 921.0 | 1.69× faster |
| Output reuse: not equal | 512 × 3, float64 | 592.3 | 351.4 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 597.1 | 354.0 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,309.0 | 776.0 | 1.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,618.0 | 1,551.0 | 1.69× faster |
| Output reuse: log10 | 8 × 3, float64 | 381.5 | 225.9 | 1.69× faster |
| less equal | 1,024 elements | 478.2 | 282.8 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,066.0 | 630.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 441.8 | 261.1 | 1.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,217.0 | 1,310.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,143.5 | 1,266.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,217.0 | 1,309.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 396.8 | 233.5 | 1.70× faster |
| log | 3 elements | 216.0 | 127.1 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 341.4 | 200.8 | 1.70× faster |
| Output reuse: ceil | 512 × 3, float64 | 512.0 | 301.1 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 457.1 | 268.5 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,163.0 | 5,381.5 | 1.70× faster |
| Array method: copy | 1,024 elements | 381.6 | 224.1 | 1.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,230.0 | 1,309.0 | 1.70× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,078.6 | 632.5 | 1.71× faster |
| bitwise and | 1,024 elements | 549.8 | 321.8 | 1.71× faster |
| rint | 3 elements | 221.5 | 129.6 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,852.0 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 893.5 | 522.1 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 706.0 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,204.0 | 703.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,204.0 | 703.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,163.0 | 679.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,163.0 | 679.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,163.0 | 679.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,163.0 | 679.0 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,163.0 | 679.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,163.5 | 679.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,164.0 | 679.1 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,169.0 | 682.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,169.0 | 682.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,169.0 | 682.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,169.0 | 682.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,169.0 | 682.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,169.0 | 682.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,169.0 | 682.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,169.0 | 682.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,164.0 | 679.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,164.0 | 679.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,164.0 | 679.0 | 1.71× faster |
| operator.xor | 1,024 elements | 457.2 | 266.7 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,339.0 | 1,364.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,209.0 | 705.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,209.0 | 705.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,209.0 | 705.0 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 401.8 | 234.3 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,204.0 | 702.0 | 1.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,170.0 | 682.0 | 1.72× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,170.0 | 682.0 | 1.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,170.0 | 682.0 | 1.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,164.0 | 678.0 | 1.72× faster |
| fmin | 3 elements | 273.2 | 158.7 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 463.6 | 269.2 | 1.72× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,864.8 | 3,985.1 | 1.72× faster |
| ndim | 3 elements | 155.2 | 89.9 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,180.5 | 2,418.0 | 1.73× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,964.7 | 2,871.4 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,736.4 | 2,739.2 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,192.5 | 1,267.0 | 1.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 521.7 | 301.2 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,521.0 | 1,455.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 522.1 | 301.1 | 1.73× faster |
| square | 1,024 elements | 380.7 | 219.5 | 1.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,267.0 | 730.5 | 1.73× faster |
| signbit | 1,024 elements | 330.5 | 190.4 | 1.74× faster |
| Output reuse: logical not | 8 × 3, float64 | 331.3 | 190.8 | 1.74× faster |
| remainder | 3 elements | 299.5 | 172.4 | 1.74× faster |
| Output reuse: exp | 8 × 3, float64 | 331.4 | 190.7 | 1.74× faster |
| mod | 3 elements | 302.1 | 173.7 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,377.0 | 5,944.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,357.0 | 776.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,357.0 | 776.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,046.0 | 1,170.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,364.0 | 780.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,364.0 | 780.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,410.0 | 806.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,115.0 | 1,209.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.0 | 806.0 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 480.6 | 274.7 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,357.0 | 775.5 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,358.0 | 776.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,365.0 | 780.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,116.0 | 1,209.0 | 1.75× faster |
| Output reuse: negative | 8 × 3, float64 | 281.1 | 160.6 | 1.75× faster |
| sqrt out | 8 elements | 271.5 | 155.1 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,358.0 | 775.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,358.0 | 775.0 | 1.75× faster |
| float64 | scalar 3 | 125.1 | 71.3 | 1.75× faster |
| Output reuse: log2 | 8 × 3, float64 | 361.4 | 205.8 | 1.76× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,124.8 | 639.9 | 1.76× faster |
| maximum | 1,024 elements | 530.3 | 301.6 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,030.8 | 5,130.3 | 1.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,022.0 | 1,713.0 | 1.76× faster |
| sinh | 3 elements | 254.6 | 144.2 | 1.77× faster |
| Output reuse: invert | 512 × 3, int64 | 532.1 | 301.2 | 1.77× faster |
| subtract | 1,024 elements | 495.5 | 280.3 | 1.77× faster |
| isfinite | 3 elements | 226.5 | 128.1 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,241.0 | 1,267.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,241.0 | 1,267.0 | 1.77× faster |
| trunc | 1,024 elements | 396.3 | 224.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,242.0 | 1,267.0 | 1.77× faster |
| Arguments: transpose axes | 512 × 3, float64 | 426.4 | 240.9 | 1.77× faster |
| bitwise or | 1,024 elements | 567.7 | 320.4 | 1.77× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,538.5 | 6,497.0 | 1.78× faster |
| Arguments: bincount weights | 512 elements | 963.2 | 542.2 | 1.78× faster |
| integer not equal | 1,024 elements, int64 | 414.1 | 233.0 | 1.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,658.0 | 930.8 | 1.78× faster |
| Output reuse: square | 8 × 3, float64 | 286.1 | 160.6 | 1.78× faster |
| bitwise xor | 1,024 elements | 577.7 | 324.2 | 1.78× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.8 | 140.6 | 1.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,217.5 | 682.5 | 1.78× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.5 | 679.0 | 1.78× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,424.0 | 1,357.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,145.0 | 4,557.0 | 1.79× faster |
| greater equal | 1,024 elements | 484.7 | 271.0 | 1.79× faster |
| Output reuse: log | 8 × 3, float64 | 341.4 | 190.8 | 1.79× faster |
| Output reuse: arcsin | 8 × 3, float64 | 341.4 | 190.8 | 1.79× faster |
| operator.right shift | 3 elements | 250.6 | 139.7 | 1.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,618.0 | 1,455.0 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 542.1 | 301.2 | 1.80× faster |
| Output reuse: less | 512 × 3, float64 | 632.5 | 351.4 | 1.80× faster |
| Output reuse: less equal | 512 × 3, float64 | 632.5 | 351.4 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,720.0 | 1,511.0 | 1.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,720.5 | 1,511.0 | 1.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,618.0 | 1,454.0 | 1.80× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 642.2 | 356.4 | 1.80× faster |
| integer operator.greater | 1,024 elements, int64 | 419.8 | 232.6 | 1.80× faster |
| Output reuse: fabs | 8 × 3, float64 | 281.1 | 155.6 | 1.81× faster |
| Output reuse: signbit | 512 × 3, float64 | 436.7 | 241.0 | 1.81× faster |
| empty like | 3 elements | 180.3 | 99.5 | 1.81× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,305.1 | 3,478.7 | 1.81× faster |
| where(condition): 1d | 8 elements | 281.2 | 155.1 | 1.81× faster |
| 3D vector component-wise division | pre-existing rows | 222.0 | 122.4 | 1.81× faster |
| true divide | 3 elements | 277.7 | 153.0 | 1.82× faster |
| Output reuse: subtract | 512 × 3, float64 | 692.7 | 381.5 | 1.82× faster |
| divide | 3 elements | 279.3 | 153.7 | 1.82× faster |
| integer operator.less | 1,024 elements, int64 | 398.8 | 219.1 | 1.82× faster |
| integer add | 3 elements, int64 | 230.0 | 126.3 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,137.5 | 2,821.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 421.4 | 231.0 | 1.82× faster |
| Output reuse: sign | 512 × 3, float64 | 843.3 | 461.9 | 1.83× faster |
| expm1 | 3 elements | 247.1 | 135.1 | 1.83× faster |
| empty like | 1,024 elements | 190.4 | 104.0 | 1.83× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,941.3 | 4,337.2 | 1.83× faster |
| isfinite | 1,024 elements | 346.1 | 188.9 | 1.83× faster |
| in-place bitwise or | 3 elements | 1,103.0 | 602.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,072.0 | 585.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,072.0 | 585.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,072.0 | 585.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,072.0 | 585.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,072.0 | 585.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,072.0 | 585.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,216.0 | 1,209.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,216.0 | 1,209.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,216.0 | 1,209.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.0 | 582.0 | 1.83× faster |
| Output reuse: rint | 8 × 3, float64 | 276.1 | 150.6 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,072.0 | 584.0 | 1.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 213.2 | 116.1 | 1.84× faster |
| arcsinh | 1,024 elements | 6,424.6 | 3,492.3 | 1.84× faster |
| Output reuse: fmax | 512 × 3, float64 | 868.4 | 471.8 | 1.84× faster |
| integer operator.not equal | 1,024 elements, int64 | 428.6 | 232.6 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 351.4 | 190.7 | 1.84× faster |
| Output reuse: expm1 | 8 × 3, float64 | 351.4 | 190.7 | 1.84× faster |
| log10 | 3 elements | 250.1 | 135.6 | 1.84× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,169.0 | 633.5 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,327.0 | 1,261.0 | 1.85× faster |
| true divide | 1,024 elements | 553.2 | 299.6 | 1.85× faster |
| empty | 1,024 elements | 179.3 | 97.1 | 1.85× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,164.0 | 630.0 | 1.85× faster |
| Output reuse: clip | 512 × 3, float64 | 1,596.3 | 863.4 | 1.85× faster |
| integer multiply | 3 elements, int64 | 233.0 | 125.9 | 1.85× faster |
| operator.left shift | 3 elements | 254.6 | 137.5 | 1.85× faster |
| Output reuse: square | 512 × 3, float64 | 502.0 | 271.1 | 1.85× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 381.9 | 206.0 | 1.85× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,310.0 | 706.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,260.0 | 679.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,266.0 | 682.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,309.0 | 705.0 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,310.0 | 705.5 | 1.86× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,261.0 | 679.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,261.0 | 679.0 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,261.0 | 679.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,261.0 | 679.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,261.0 | 679.0 | 1.86× faster |
| ndim | 1,024 elements | 164.2 | 88.4 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,266.9 | 682.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,521.0 | 1,357.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,620.0 | 1,410.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,261.0 | 678.5 | 1.86× faster |
| fmin.different | 1,024 elements | 423.9 | 228.0 | 1.86× faster |
| isnan | 3 elements | 206.4 | 111.0 | 1.86× faster |
| concatenate | 1,024 elements | 632.4 | 340.0 | 1.86× faster |
| Array method: astype | 3 elements | 248.6 | 133.6 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 417.9 | 224.5 | 1.86× faster |
| integer add | 1,024 elements, int64 | 457.2 | 245.6 | 1.86× faster |
| divide | 1,024 elements | 552.8 | 296.8 | 1.86× faster |
| integer minimum | 1,024 elements, int64 | 418.0 | 224.4 | 1.86× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.9 | 150.6 | 1.87× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,728.0 | 1,462.0 | 1.87× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,715.0 | 1,455.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,820.0 | 1,511.0 | 1.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 281.1 | 150.6 | 1.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 281.1 | 150.6 | 1.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 281.1 | 150.6 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,357.0 | 727.0 | 1.87× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,357.0 | 727.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,820.5 | 1,511.0 | 1.87× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,715.0 | 1,454.0 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,358.0 | 727.0 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 882.9 | 471.8 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 883.5 | 471.9 | 1.87× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,441.0 | 6,108.0 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,454.0 | 776.0 | 1.87× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,511.0 | 806.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,022.0 | 1,612.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,923.0 | 1,559.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,923.0 | 1,559.0 | 1.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,909.0 | 1,551.0 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,328.4 | 707.8 | 1.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,246.0 | 3,324.5 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 642.5 | 341.4 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,224.0 | 1,713.0 | 1.88× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 17,744.0 | 9,405.0 | 1.89× faster |
| log2 | 3 elements | 245.6 | 130.1 | 1.89× faster |
| Arguments: transpose axes | 8 × 3, float64 | 436.4 | 231.0 | 1.89× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,394.0 | 1,794.0 | 1.89× faster |
| exp | 1,024 elements | 3,192.5 | 1,686.6 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,569.5 | 1,357.0 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 361.5 | 190.8 | 1.89× faster |
| Output reuse: equal | 512 × 3, float64 | 552.2 | 291.2 | 1.90× faster |
| exp | 3 elements | 241.1 | 127.1 | 1.90× faster |
| Output reuse: floor | 8 × 3, float64 | 286.2 | 150.6 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,914.0 | 1,007.0 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,914.5 | 1,007.0 | 1.90× faster |
| size | 1,024 elements | 176.8 | 92.9 | 1.90× faster |
| Output reuse: subtract | 8 × 3, float64 | 401.6 | 210.8 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 162.7 | 85.4 | 1.91× faster |
| Output reuse: vecdot | 8 × 3, float64 | 612.4 | 321.3 | 1.91× faster |
| Output reuse: tan | 8 × 3, float64 | 421.6 | 220.9 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,116.0 | 1,108.0 | 1.91× faster |
| Output reuse: exp | 512 × 3, float64 | 4,658.5 | 2,434.7 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,317.0 | 1,209.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,317.0 | 1,209.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,241.0 | 1,169.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,241.0 | 1,169.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,241.0 | 1,169.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,241.0 | 1,169.0 | 1.92× faster |
| atleast 1d | 3 elements | 177.3 | 92.4 | 1.92× faster |
| integer negative | 1,024 elements, int64 | 348.3 | 181.4 | 1.92× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,889.1 | 3,582.7 | 1.92× faster |
| Output reuse: floor | 512 × 3, float64 | 502.0 | 261.0 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,314.0 | 6,399.5 | 1.92× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,309.0 | 679.0 | 1.93× faster |
| operator.divmod | 3 elements | 669.9 | 347.3 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 832.8 | 431.7 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,618.0 | 1,357.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,618.0 | 1,357.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,618.0 | 1,357.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,715.0 | 1,405.5 | 1.93× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,054.0 | 5,721.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,812.0 | 1,455.0 | 1.93× faster |
| unique: return counts | 512 elements | 6,147.3 | 3,180.3 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 291.1 | 150.6 | 1.93× faster |
| Output reuse: minimum | 512 × 3, float64 | 873.5 | 451.8 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,029.0 | 7,757.0 | 1.94× faster |
| Output reuse: abs | 8 × 3, float64 | 311.3 | 160.6 | 1.94× faster |
| where(condition): 1d | 512 elements | 969.6 | 499.3 | 1.94× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,192.0 | 8,338.0 | 1.94× faster |
| Arguments: take clip | 512 × 3, float64 | 1,735.7 | 893.5 | 1.94× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 702.8 | 361.4 | 1.94× faster |
| Output reuse: sin | 8 × 3, float64 | 361.5 | 185.8 | 1.95× faster |
| arctan2 | 3 elements | 302.0 | 155.2 | 1.95× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,133.8 | 582.3 | 1.95× faster |
| random.uniform | 1,024 elements | 4,934.8 | 2,531.2 | 1.95× faster |
| Output reuse: divide | 8 × 3, float64 | 391.6 | 200.8 | 1.95× faster |
| floor divide | 3 elements | 296.5 | 151.9 | 1.95× faster |
| abs | 1,024 elements | 453.7 | 232.2 | 1.95× faster |
| absolute | 1,024 elements | 451.9 | 231.1 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,671.0 | 4,937.0 | 1.96× faster |
| logical xor | 3 elements | 284.6 | 145.2 | 1.96× faster |
| rint | 1,024 elements | 382.2 | 194.9 | 1.96× faster |
| logical or | 1,024 elements | 883.2 | 450.3 | 1.96× faster |
| integer subtract | 3 elements, int64 | 235.3 | 119.8 | 1.96× faster |
| logical and | 1,024 elements | 905.1 | 460.4 | 1.97× faster |
| integer operator.add | 1,024 elements, int64 | 467.2 | 237.4 | 1.97× faster |
| operator.left shift | 1,024 elements | 557.7 | 282.6 | 1.97× faster |
| integer divmod | 3 elements, int64 | 513.4 | 258.6 | 1.99× faster |
| divmod | 1,024 elements | 4,682.0 | 2,355.3 | 1.99× faster |
| Output reuse: tan | 512 × 3, float64 | 5,552.0 | 2,791.0 | 1.99× faster |
| expm1 | 1,024 elements | 3,681.7 | 1,844.9 | 2.00× faster |
| Arguments: astype dtype | 512 × 3, float64 | 521.7 | 261.1 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,169.0 | 585.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,169.0 | 585.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,169.0 | 585.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,169.0 | 585.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,357.0 | 679.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,357.0 | 679.0 | 2.00× faster |
| Arguments: fromiter count | 8 Python integers | 602.0 | 301.2 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,551.0 | 776.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,015.0 | 1,008.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,169.5 | 585.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,521.0 | 1,261.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,715.0 | 1,358.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,357.5 | 679.0 | 2.00× faster |
| Output reuse: log1p | 8 × 3, float64 | 421.7 | 210.9 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 481.9 | 241.0 | 2.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,619.5 | 1,310.0 | 2.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,453.0 | 8,727.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,865.5 | 4,433.0 | 2.00× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,029.9 | 2,515.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,015.0 | 1,007.5 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,914.0 | 957.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.0 | 705.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,358.0 | 679.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,358.0 | 679.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,358.0 | 679.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,358.0 | 679.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 426.6 | 213.3 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,746.0 | 873.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,358.0 | 679.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,364.0 | 682.0 | 2.00× faster |
| Output reuse: maximum | 8 × 3, float64 | 401.6 | 200.8 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,909.0 | 1,454.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,909.0 | 1,454.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,620.0 | 1,309.5 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,015.0 | 1,007.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,015.0 | 1,007.0 | 2.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,015.0 | 1,007.0 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,015.0 | 1,007.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,405.0 | 702.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,261.0 | 630.0 | 2.00× faster |
| right shift | 3 elements | 280.9 | 139.9 | 2.01× faster |
| logical or | 3 elements | 291.9 | 145.3 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,923.0 | 4,936.0 | 2.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,763.0 | 5,333.0 | 2.02× faster |
| 2D vector component-wise division | pre-existing rows | 241.4 | 119.3 | 2.02× faster |
| Output reuse: divide | 512 × 3, float64 | 753.0 | 371.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,274.5 | 1,612.0 | 2.03× faster |
| left shift | 3 elements | 279.5 | 137.5 | 2.03× faster |
| atleast 1d | 1,024 elements | 191.9 | 94.4 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,257.5 | 1,109.4 | 2.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,047.2 | 513.9 | 2.04× faster |
| log1p | 1,024 elements | 4,722.9 | 2,316.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,670.0 | 1,309.0 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 471.9 | 230.9 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,463.0 | 4,130.0 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,120.0 | 5,914.0 | 2.05× faster |
| subtract | 3 elements | 209.9 | 102.4 | 2.05× faster |
| Array method: min | 1,024 elements | 548.5 | 267.3 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,782.0 | 1,843.0 | 2.05× faster |
| integer operator.negative | 1,024 elements, int64 | 364.2 | 177.4 | 2.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,259.5 | 4,509.0 | 2.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,762.0 | 5,236.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,526.0 | 1,712.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,325.0 | 1,612.0 | 2.06× faster |
| integer divide | 1,024 elements, int64 | 1,167.5 | 566.0 | 2.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,308.0 | 4,509.0 | 2.06× faster |
| integer pow | 3 elements, int64 | 233.1 | 112.9 | 2.06× faster |
| copy | 3 elements | 283.3 | 137.1 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,006.0 | 1,454.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,123.0 | 1,511.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,123.0 | 1,511.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,123.0 | 1,511.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,765.0 | 4,231.0 | 2.07× faster |
| integer power | 3 elements, int64 | 235.0 | 113.4 | 2.07× faster |
| Output reuse: divmod | 8 × 3, float64 | 853.4 | 411.7 | 2.07× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,406.0 | 678.0 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 812.7 | 391.6 | 2.08× faster |
| Array method: max | 1,024 elements | 551.1 | 265.5 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,618.0 | 1,261.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,618.0 | 1,261.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,618.0 | 1,261.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,618.0 | 1,261.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,720.0 | 1,310.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,720.0 | 1,310.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,720.0 | 1,309.5 | 2.08× faster |
| Array protocol: unpickle | 3 int64 elements | 2,802.6 | 1,349.2 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,618.0 | 1,260.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,618.0 | 1,260.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,618.0 | 1,260.0 | 2.08× faster |
| floor | 1,024 elements | 443.2 | 213.3 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,720.0 | 1,309.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,521.0 | 1,211.5 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 14,738.0 | 7,078.0 | 2.08× faster |
| Array method: astype | 1,024 elements | 528.9 | 254.0 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,518.0 | 1,209.0 | 2.08× faster |
| bitwise xor | 3 elements | 281.8 | 135.3 | 2.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,519.0 | 1,209.0 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 242.4 | 116.3 | 2.08× faster |
| isscalar | 3 elements | 520.4 | 249.6 | 2.08× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,502.0 | 4,557.0 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,519.0 | 1,208.0 | 2.09× faster |
| diag | 3 elements | 733.8 | 351.6 | 2.09× faster |
| bitwise or | 3 elements | 280.5 | 134.4 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,369.0 | 4,483.0 | 2.09× faster |
| negative | 1,024 elements | 447.8 | 214.2 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,242.0 | 1,072.0 | 2.09× faster |
| bitwise and | 3 elements | 281.4 | 134.4 | 2.09× faster |
| hypot | 3 elements | 278.5 | 133.0 | 2.09× faster |
| sign | 1,024 elements | 805.2 | 384.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,231.0 | 2,015.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,231.0 | 2,015.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,115.0 | 1,007.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,046.0 | 974.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,231.0 | 2,014.0 | 2.10× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,116.0 | 1,007.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,116.0 | 1,007.0 | 2.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 622.5 | 296.2 | 2.10× faster |
| integer operator.add | 3 elements, int64 | 254.0 | 120.8 | 2.10× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,014.0 | 957.0 | 2.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,289.3 | 612.5 | 2.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,014.5 | 957.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,015.0 | 957.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,860.0 | 1,358.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,972.0 | 1,411.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,914.0 | 907.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,914.0 | 907.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,914.0 | 907.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,914.0 | 907.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,914.0 | 907.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,914.0 | 906.5 | 2.11× faster |
| ceil | 1,024 elements | 441.3 | 208.7 | 2.11× faster |
| isscalar | 1,024 elements | 499.3 | 236.1 | 2.11× faster |
| integer operator.multiply | 3 elements, int64 | 252.6 | 119.4 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,745.0 | 824.0 | 2.12× faster |
| arcsin | 3 elements | 243.6 | 115.0 | 2.12× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,295.5 | 5,332.0 | 2.12× faster |
| Output reuse: sign | 8 × 3, float64 | 341.4 | 160.7 | 2.12× faster |
| copysign | 1,024 elements | 705.7 | 332.0 | 2.13× faster |
| Output reuse: positive | 8 × 3, float64 | 331.3 | 155.6 | 2.13× faster |
| Output reuse: invert | 8 × 3, int64 | 321.3 | 150.6 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,224.0 | 1,511.0 | 2.13× faster |
| integer true divide | 1,024 elements, int64 | 1,246.4 | 584.0 | 2.13× faster |
| left shift | 1,024 elements | 596.8 | 279.6 | 2.13× faster |
| cos | 3 elements | 259.1 | 121.3 | 2.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 911.5 | 426.6 | 2.14× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,174.6 | 549.2 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,454.0 | 679.0 | 2.14× faster |
| arctan | 3 elements | 242.1 | 113.0 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,923.0 | 1,364.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,454.0 | 678.5 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,909.0 | 1,357.1 | 2.14× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,023.0 | 1,410.0 | 2.14× faster |
| log1p | 3 elements | 245.1 | 114.0 | 2.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,166.0 | 1,007.0 | 2.15× faster |
| maximum | 3 elements | 284.8 | 132.4 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,715.0 | 1,261.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,715.0 | 1,261.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,820.5 | 1,310.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,821.0 | 1,310.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,821.0 | 1,309.5 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,715.0 | 1,260.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,715.0 | 1,260.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,715.0 | 1,260.0 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,358.0 | 630.0 | 2.16× faster |
| Output reuse: log | 512 × 3, float64 | 4,548.1 | 2,108.3 | 2.16× faster |
| Output reuse: fmax | 8 × 3, float64 | 411.7 | 190.7 | 2.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,720.0 | 1,259.0 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,024.0 | 4,634.0 | 2.16× faster |
| integer maximum | 3 elements, int64 | 233.0 | 107.7 | 2.16× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,260.0 | 582.0 | 2.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,964.0 | 907.0 | 2.17× faster |
| integer minimum | 3 elements, int64 | 233.3 | 107.7 | 2.17× faster |
| tan | 3 elements | 260.6 | 120.3 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,619.0 | 1,209.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,261.0 | 582.0 | 2.17× faster |
| Output reuse: signbit | 8 × 3, float64 | 326.3 | 150.6 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,521.0 | 1,163.0 | 2.17× faster |
| size | 3 elements | 199.4 | 91.9 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,729.0 | 4,936.0 | 2.17× faster |
| integer operator.subtract | 3 elements, int64 | 256.0 | 117.7 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,628.0 | 4,886.0 | 2.18× faster |
| logical and | 3 elements | 294.9 | 135.2 | 2.18× faster |
| concatenate | 3 elements | 397.8 | 182.3 | 2.18× faster |
| sin | 3 elements | 261.4 | 119.6 | 2.19× faster |
| signbit | 3 elements | 239.6 | 109.5 | 2.19× faster |
| integer mod | 3 elements, int64 | 240.3 | 109.8 | 2.19× faster |
| copy | 1,024 elements | 482.7 | 220.5 | 2.19× faster |
| not equal | 1,024 elements | 509.1 | 231.5 | 2.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,325.0 | 1,511.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,541.0 | 2,518.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,216.0 | 1,007.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,217.0 | 1,007.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,217.0 | 1,007.0 | 2.20× faster |
| greater | 3 elements | 286.7 | 130.2 | 2.20× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,542.0 | 2,515.0 | 2.20× faster |
| integer equal | 3 elements, int64 | 232.7 | 105.6 | 2.20× faster |
| integer less | 3 elements, int64 | 232.5 | 105.5 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,670.0 | 1,209.0 | 2.21× faster |
| shape | 1,024 elements | 158.7 | 71.8 | 2.21× faster |
| logical not | 3 elements | 261.4 | 118.2 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,123.0 | 1,411.0 | 2.21× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 15,998.5 | 7,224.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,021.0 | 1,364.0 | 2.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,123.0 | 1,410.0 | 2.21× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 411.4 | 185.7 | 2.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,513.4 | 1,134.5 | 2.22× faster |
| integer negative | 3 elements, int64 | 208.1 | 93.9 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,014.0 | 907.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,621.5 | 4,332.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,014.5 | 907.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,014.5 | 907.0 | 2.22× faster |
| integer greater | 3 elements, int64 | 236.6 | 106.5 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,015.0 | 907.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,015.0 | 907.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,015.0 | 907.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,015.0 | 907.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,015.0 | 907.0 | 2.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 401.6 | 180.7 | 2.22× faster |
| square | 3 elements | 245.6 | 110.5 | 2.22× faster |
| shape | 3 elements | 157.7 | 70.8 | 2.23× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,718.8 | 2,118.4 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,387.5 | 1,071.5 | 2.23× faster |
| integer not equal | 3 elements, int64 | 233.2 | 104.6 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,811.0 | 1,260.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,139.0 | 5,440.0 | 2.23× faster |
| integer operator.power | 3 elements, int64 | 250.7 | 112.3 | 2.23× faster |
| fmin.different | 3 elements | 240.1 | 107.5 | 2.23× faster |
| integer positive | 3 elements, int64 | 210.4 | 94.2 | 2.23× faster |
| operator.right shift | 1,024 elements | 684.0 | 306.0 | 2.24× faster |
| bitwise not | 3 elements | 250.5 | 111.9 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 235.1 | 105.0 | 2.24× faster |
| abs | 3 elements | 234.5 | 104.7 | 2.24× faster |
| Arguments: tobytes order | 512 × 3, float64 | 832.8 | 371.4 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,621.0 | 4,281.0 | 2.25× faster |
| integer less equal | 3 elements, int64 | 235.6 | 104.8 | 2.25× faster |
| column stack | 1,024 elements | 1,675.1 | 744.9 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,813.0 | 806.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,720.0 | 1,209.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,720.0 | 1,209.0 | 2.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,720.0 | 1,209.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 451.8 | 200.8 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,630.5 | 1,169.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,491.0 | 1,551.0 | 2.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,267.0 | 1,007.0 | 2.25× faster |
| integer absolute | 3 elements, int64 | 203.3 | 90.3 | 2.25× faster |
| integer greater equal | 3 elements, int64 | 236.5 | 105.0 | 2.25× faster |
| Output reuse: power | 512 × 3, float64 | 9,427.4 | 4,176.5 | 2.26× faster |
| Output reuse: right shift | 512 × 3, int64 | 702.8 | 311.3 | 2.26× faster |
| greater equal | 3 elements | 295.8 | 130.9 | 2.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,521.0 | 1,115.0 | 2.26× faster |
| less equal | 3 elements | 292.6 | 129.2 | 2.26× faster |
| sign | 3 elements | 260.9 | 114.9 | 2.27× faster |
| invert | 3 elements | 253.9 | 111.8 | 2.27× faster |
| operator.floordiv | 3 elements | 245.8 | 108.2 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,424.0 | 1,066.9 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,436.0 | 1,072.0 | 2.27× faster |
| operator.xor | 3 elements | 250.3 | 110.1 | 2.27× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 926.0 | 407.3 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,424.0 | 1,066.0 | 2.27× faster |
| positive | 3 elements | 257.2 | 113.1 | 2.27× faster |
| Output reuse: cos | 512 × 3, float64 | 4,738.8 | 2,083.3 | 2.27× faster |
| integer operator.not equal | 3 elements, int64 | 238.2 | 104.7 | 2.28× faster |
| integer abs | 3 elements, int64 | 208.4 | 91.5 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,118.0 | 1,364.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,102.5 | 1,357.0 | 2.29× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 436.4 | 190.7 | 2.29× faster |
| bitwise invert | 3 elements | 254.5 | 111.2 | 2.29× faster |
| integer operator.less equal | 3 elements, int64 | 249.5 | 108.9 | 2.29× faster |
| arccos | 3 elements | 262.6 | 114.6 | 2.29× faster |
| reshape | 1,024 elements | 512.3 | 223.5 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 391.6 | 170.7 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,929.0 | 1,712.0 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,006.0 | 1,309.0 | 2.30× faster |
| equal | 3 elements | 298.0 | 129.7 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,880.0 | 4,735.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,880.5 | 4,734.5 | 2.30× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,317.0 | 1,007.0 | 2.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,317.0 | 1,007.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,317.0 | 1,007.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,317.0 | 1,007.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,317.0 | 1,007.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,317.0 | 1,007.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,317.0 | 1,007.0 | 2.30× faster |
| arccos | 1,024 elements | 4,910.8 | 2,131.7 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,679.0 | 4,634.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,022.0 | 1,310.0 | 2.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,022.0 | 1,309.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,924.0 | 1,266.5 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,454.5 | 630.0 | 2.31× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,439.8 | 622.5 | 2.31× faster |
| sqrt | 3 elements | 249.4 | 107.8 | 2.31× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,569.0 | 4,557.0 | 2.32× faster |
| integer operator.bitwise and | 3 elements, int64 | 255.9 | 110.3 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,627.0 | 1,561.0 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 417.6 | 179.7 | 2.32× faster |
| integer operator.bitwise or | 3 elements, int64 | 254.8 | 109.4 | 2.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,115.0 | 907.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,820.0 | 1,209.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,821.0 | 1,209.0 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,051.5 | 3,022.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,047.0 | 877.0 | 2.33× faster |
| integer absolute | 1,024 elements, int64 | 412.7 | 176.6 | 2.34× faster |
| integer operator.remainder | 3 elements, int64 | 250.4 | 107.0 | 2.34× faster |
| integer floor divide | 1,024 elements, int64 | 1,137.1 | 485.0 | 2.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 471.8 | 200.8 | 2.35× faster |
| vstack | 1,024 elements | 1,586.2 | 674.6 | 2.35× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,015.0 | 856.5 | 2.35× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,014.5 | 856.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,015.0 | 856.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,015.0 | 856.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,678.0 | 4,534.0 | 2.36× faster |
| interp.periodic | 1,024 elements | 23,533.5 | 9,992.2 | 2.36× faster |
| invert | 1,024 elements | 512.8 | 217.7 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,324.0 | 1,410.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,563.0 | 3,626.5 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,563.0 | 3,626.5 | 2.36× faster |
| minimum | 3 elements | 289.1 | 122.4 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,619.0 | 1,108.5 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,620.0 | 1,108.5 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,619.0 | 1,108.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,619.5 | 1,108.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,620.0 | 1,108.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,620.0 | 1,108.0 | 2.36× faster |
| result type | 3 elements | 194.0 | 82.0 | 2.37× faster |
| integer operator.less | 3 elements, int64 | 252.6 | 106.7 | 2.37× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,568.5 | 4,460.0 | 2.37× faster |
| integer operator.equal | 3 elements, int64 | 252.5 | 106.5 | 2.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 896.9 | 378.1 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,842.0 | 776.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,842.0 | 776.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,842.0 | 776.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,842.0 | 776.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,914.0 | 806.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,914.0 | 806.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,914.0 | 806.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,914.0 | 806.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,914.0 | 806.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,914.0 | 806.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| result type | 1,024 elements | 195.8 | 82.4 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,865.0 | 3,728.0 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 211.2 | 88.7 | 2.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,927.0 | 1,648.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,123.0 | 1,310.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,123.0 | 1,310.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,123.0 | 1,309.5 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,123.0 | 1,309.5 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,006.0 | 1,260.0 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,006.0 | 1,260.0 | 2.39× faster |
| less | 3 elements | 301.0 | 126.1 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,621.0 | 4,030.0 | 2.39× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 431.7 | 180.8 | 2.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,166.0 | 907.0 | 2.39× faster |
| integer operator.greater equal | 3 elements, int64 | 254.5 | 106.5 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,872.0 | 4,130.0 | 2.39× faster |
| negative | 3 elements | 256.3 | 107.2 | 2.39× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,007.1 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,909.0 | 1,212.0 | 2.40× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,417.0 | 1,007.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,418.0 | 1,007.0 | 2.40× faster |
| around.decimals | 3 elements | 1,547.0 | 642.9 | 2.41× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,669.5 | 1,108.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,670.0 | 1,108.0 | 2.41× faster |
| Output reuse: add | 8 × 3, float64 | 411.6 | 170.7 | 2.41× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,825.0 | 1,170.0 | 2.41× faster |
| integer operator.greater | 3 elements, int64 | 254.4 | 105.3 | 2.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,843.0 | 2,418.0 | 2.42× faster |
| integer operator.absolute | 1,024 elements, int64 | 426.4 | 176.4 | 2.42× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,317.0 | 957.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,317.0 | 957.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,317.0 | 957.0 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 923.7 | 381.5 | 2.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,173.0 | 1,310.0 | 2.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,484.5 | 4,735.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,485.0 | 4,735.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,563.0 | 3,526.0 | 2.43× faster |
| Array protocol: pickle | 3 int64 elements | 5,122.4 | 2,109.2 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,313.0 | 1,364.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,425.0 | 1,410.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,297.0 | 1,357.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,297.0 | 1,357.0 | 2.43× faster |
| 3D vector absolute value | pre-existing rows | 214.7 | 88.2 | 2.43× faster |
| nonzero | 3 elements | 414.9 | 170.3 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,891.0 | 776.0 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,929.0 | 1,612.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,964.5 | 806.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,964.5 | 806.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,964.5 | 806.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 432.7 | 177.4 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 15,610.5 | 6,400.0 | 2.44× faster |
| bitwise not | 1,024 elements | 515.4 | 211.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,216.0 | 907.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,216.5 | 907.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,217.0 | 907.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,216.0 | 906.0 | 2.45× faster |
| column stack | 3 elements | 1,143.2 | 467.1 | 2.45× faster |
| bitwise invert | 1,024 elements | 513.5 | 209.5 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,720.0 | 1,109.0 | 2.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,618.0 | 1,067.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,720.0 | 1,108.0 | 2.45× faster |
| power | 1,024 elements | 8,006.8 | 3,260.7 | 2.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,972.0 | 1,209.0 | 2.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,944.0 | 2,417.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,223.0 | 1,310.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,223.5 | 1,310.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,103.0 | 1,261.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,103.0 | 1,261.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,224.0 | 1,310.0 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,361.5 | 1,364.0 | 2.46× faster |
| pow | 1,024 elements | 8,003.9 | 3,246.7 | 2.47× faster |
| logical not | 1,024 elements | 794.1 | 322.1 | 2.47× faster |
| frombuffer | 3 elements | 190.9 | 77.3 | 2.47× faster |
| ceil | 3 elements | 254.0 | 102.8 | 2.47× faster |
| log2 | 1,024 elements | 3,621.9 | 1,464.6 | 2.47× faster |
| 3D vector unary plus | pre-existing rows | 222.6 | 90.0 | 2.47× faster |
| Output reuse: right shift | 8 × 3, int64 | 471.8 | 190.7 | 2.47× faster |
| add | 3 elements | 278.9 | 112.6 | 2.48× faster |
| arange | 3 elements | 312.4 | 126.1 | 2.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,246.0 | 2,519.0 | 2.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,246.0 | 2,519.0 | 2.48× faster |
| power | 3 elements | 305.9 | 123.3 | 2.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,498.0 | 2,619.0 | 2.48× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,264.5 | 1,315.5 | 2.48× faster |
| hypot | 1,024 elements | 4,752.1 | 1,911.6 | 2.49× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,483.0 | 1,802.5 | 2.49× faster |
| frombuffer | 1,024 elements | 222.5 | 89.4 | 2.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,454.0 | 582.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,014.0 | 806.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,014.0 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,014.0 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,014.0 | 806.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,274.0 | 1,310.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,939.5 | 776.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,939.5 | 776.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,014.5 | 806.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,014.5 | 806.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,014.5 | 806.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,267.0 | 907.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,267.0 | 907.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,067.0 | 3,627.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,066.5 | 3,626.5 | 2.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,548.5 | 2,619.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,518.0 | 1,007.0 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 224.8 | 89.9 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,939.5 | 775.5 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,519.0 | 1,007.0 | 2.50× faster |
| reshape | 3 elements | 507.8 | 202.9 | 2.50× faster |
| integer operator.positive | 3 elements, int64 | 230.8 | 92.2 | 2.50× faster |
| absolute | 3 elements | 263.7 | 105.1 | 2.51× faster |
| not equal | 3 elements | 270.9 | 107.8 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,369.0 | 3,728.0 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,369.0 | 3,728.0 | 2.51× faster |
| floor | 3 elements | 255.1 | 101.5 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,609.3 | 1,435.7 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,181.0 | 1,662.0 | 2.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,772.0 | 3,878.0 | 2.52× faster |
| pow | 3 elements | 249.8 | 99.1 | 2.52× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,252.4 | 893.5 | 2.52× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 481.6 | 190.7 | 2.53× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,394.6 | 552.2 | 2.53× faster |
| Array method: min | 3 elements | 425.2 | 168.0 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,261.0 | 2.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,973.0 | 3,929.0 | 2.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,649.0 | 2,619.0 | 2.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,649.0 | 2,619.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,325.0 | 1,309.5 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,260.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,324.5 | 1,309.0 | 2.54× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,579.0 | 1,802.5 | 2.54× faster |
| log | 1,024 elements | 3,498.3 | 1,374.7 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,820.5 | 1,108.0 | 2.55× faster |
| atleast 2d | 3 elements | 365.7 | 143.6 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,600.0 | 5,340.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,528.0 | 4,131.0 | 2.55× faster |
| operator.divmod | 1,024 elements | 2,320.8 | 909.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,396.2 | 4,066.1 | 2.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,699.0 | 2,620.0 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,317.0 | 906.0 | 2.56× faster |
| round.decimals | 3 elements | 1,545.5 | 604.2 | 2.56× faster |
| array equiv | 1,024 elements | 1,267.2 | 495.2 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,578.0 | 4,131.0 | 2.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,130.5 | 1,612.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,065.5 | 806.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,720.0 | 1,058.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,490.0 | 1,357.5 | 2.57× faster |
| Array method: sum | 1,024 elements | 517.0 | 201.0 | 2.57× faster |
| integer remainder | 3 elements, int64 | 296.1 | 115.1 | 2.57× faster |
| integer divmod | 1,024 elements, int64 | 1,802.9 | 700.7 | 2.57× faster |
| copysign | 3 elements | 258.7 | 100.5 | 2.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 672.2 | 261.0 | 2.58× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 950.2 | 368.5 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,498.0 | 2,518.0 | 2.58× faster |
| diag | 32 elements | 956.8 | 370.7 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,398.5 | 5,188.0 | 2.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,123.0 | 1,209.0 | 2.58× faster |
| bool | scalar 3 | 189.4 | 73.3 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,298.0 | 5,137.0 | 2.59× faster |
| unravel index | 1,024 elements | 1,815.7 | 700.7 | 2.59× faster |
| operator.floordiv | 1,024 elements | 1,136.4 | 438.2 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,619.0 | 1,008.0 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 227.5 | 87.5 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,521.0 | 969.5 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,620.0 | 1,007.0 | 2.60× faster |
| atleast 2d | 1,024 elements | 375.2 | 144.1 | 2.60× faster |
| Arguments: full like shape | 512 × 3, float64 | 994.0 | 381.5 | 2.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,044.0 | 2,317.0 | 2.61× faster |
| arctan2 | 1,024 elements | 9,197.6 | 3,525.6 | 2.61× faster |
| Output reuse: copysign | 8 × 3, float64 | 471.8 | 180.7 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,895.0 | 4,936.0 | 2.61× faster |
| multiply | 3 elements | 285.7 | 109.3 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,425.0 | 1,310.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,425.0 | 1,310.0 | 2.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,297.0 | 1,260.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,770.0 | 1,058.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,770.0 | 1,058.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,082.0 | 4,231.0 | 2.62× faster |
| Output reuse: equal | 8 × 3, float64 | 421.7 | 160.7 | 2.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,346.0 | 2,417.5 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,116.0 | 806.0 | 2.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,116.0 | 806.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,173.0 | 1,208.5 | 2.63× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,004.0 | 381.5 | 2.63× faster |
| trace | 32 × 32 | 695.1 | 263.7 | 2.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,921.5 | 1,108.0 | 2.64× faster |
| integer abs | 1,024 elements, int64 | 431.5 | 163.6 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,376.5 | 3,929.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,727.5 | 1,410.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,728.0 | 1,410.0 | 2.64× faster |
| diagonal | 32 × 32 | 510.3 | 192.9 | 2.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,397.0 | 2,417.5 | 2.65× faster |
| Output reuse: power | 8 × 3, float64 | 612.4 | 231.0 | 2.65× faster |
| intp | scalar 3 | 191.9 | 72.3 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,476.0 | 1,309.5 | 2.65× faster |
| Arguments: index range | 512 × 3, float64 | 16,706.3 | 6,289.9 | 2.66× faster |
| round.decimals | 1,024 elements | 2,132.7 | 802.1 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,147.0 | 4,936.0 | 2.66× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,041.1 | 766.0 | 2.66× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,103.0 | 1,164.0 | 2.67× faster |
| transpose | 1 × 3 | 311.9 | 117.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,418.0 | 907.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,030.0 | 1,511.0 | 2.67× faster |
| Output reuse: positive | 512 × 3, float64 | 722.8 | 271.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,118.0 | 1,169.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,418.0 | 906.5 | 2.67× faster |
| unravel index | 3 elements | 509.3 | 190.9 | 2.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,061.7 | 397.6 | 2.67× faster |
| array equal | 1,024 elements | 1,090.4 | 408.3 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,693.0 | 4,735.0 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,561.0 | 581.7 | 2.68× faster |
| Arguments: unique equal nan | 512 elements | 6,130.4 | 2,279.1 | 2.69× faster |
| 2D vector unary plus | pre-existing rows | 243.7 | 90.5 | 2.69× faster |
| eye | 2 × 2 | 684.6 | 254.2 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,526.0 | 1,309.0 | 2.69× faster |
| sin out | 512 elements | 1,881.0 | 698.2 | 2.69× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,083.6 | 401.6 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,720.0 | 1,008.0 | 2.70× faster |
| Output reuse: sin | 512 × 3, float64 | 5,040.0 | 1,867.4 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,440.0 | 2,015.0 | 2.70× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,832.6 | 678.7 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,630.0 | 974.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,628.5 | 3,929.0 | 2.71× faster |
| searchsorted | 1,024 elements | 8,791.8 | 3,249.2 | 2.71× faster |
| around.decimals | 1,024 elements | 2,053.8 | 758.9 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,842.0 | 679.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,828.0 | 1,411.0 | 2.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,742.0 | 2,116.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,297.0 | 1,212.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,363.2 | 3,072.2 | 2.72× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,408.0 | 883.5 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,924.0 | 1,072.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,023.0 | 1,108.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,923.0 | 1,071.0 | 2.73× faster |
| 2D vector negation | pre-existing rows | 232.2 | 85.0 | 2.73× faster |
| Output reuse: logical not | 512 × 3, float64 | 973.8 | 356.4 | 2.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,988.0 | 727.0 | 2.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,619.1 | 957.0 | 2.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,620.0 | 957.0 | 2.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,139.0 | 4,433.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,779.5 | 3,928.5 | 2.74× faster |
| cos | 1,024 elements | 5,190.6 | 1,889.0 | 2.75× faster |
| in-place floor divide | 1,024 elements | 2,207.0 | 803.0 | 2.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,733.5 | 1,358.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,216.0 | 806.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,216.0 | 806.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,216.0 | 806.0 | 2.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,216.5 | 806.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,215.0 | 1,169.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,217.0 | 806.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,217.0 | 806.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,217.0 | 806.0 | 2.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,842.3 | 669.0 | 2.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,290.0 | 5,915.0 | 2.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,575.6 | 572.1 | 2.75× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,725.9 | 625.4 | 2.76× faster |
| Output reuse: minimum | 8 × 3, float64 | 471.8 | 170.7 | 2.76× faster |
| eye | 32 × 32 | 954.3 | 345.1 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,627.0 | 1,310.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,627.0 | 1,310.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,627.0 | 1,310.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,627.0 | 1,309.0 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,957.5 | 1,066.5 | 2.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,073.0 | 1,108.0 | 2.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,073.0 | 1,108.0 | 2.77× faster |
| fliplr | 3 elements | 252.6 | 90.9 | 2.78× faster |
| full | 1,024 elements | 673.0 | 242.1 | 2.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,782.0 | 1,358.0 | 2.78× faster |
| Array method: prod | 3 elements | 462.1 | 165.8 | 2.79× faster |
| integer operator.invert | 1,024 elements, int64 | 460.4 | 165.0 | 2.79× faster |
| count nonzero | 3 elements | 224.5 | 80.4 | 2.79× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,720.8 | 973.9 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,820.0 | 1,008.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,821.0 | 1,008.0 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,728.0 | 974.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,728.5 | 974.0 | 2.80× faster |
| flip | 1,024 elements | 349.1 | 124.6 | 2.80× faster |
| integer pow | 1,024 elements, int64 | 1,272.8 | 454.2 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,729.5 | 3,828.0 | 2.80× faster |
| sin | 1,024 elements | 4,850.1 | 1,729.3 | 2.80× faster |
| array equiv | 3 elements | 1,046.2 | 372.7 | 2.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,934.4 | 688.4 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,944.0 | 2,115.0 | 2.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,266.5 | 806.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,123.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,123.0 | 1,109.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,780.0 | 3,828.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,123.0 | 1,108.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,123.0 | 1,108.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,123.0 | 1,108.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,123.0 | 1,108.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,123.0 | 1,108.0 | 2.82× faster |
| trace | 1 × 3 | 719.8 | 255.2 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,650.5 | 4,835.5 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,836.0 | 1,713.0 | 2.82× faster |
| vstack | 3 elements | 1,198.4 | 424.4 | 2.82× faster |
| ones | 1,024 elements | 883.3 | 312.0 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,425.0 | 1,209.0 | 2.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,426.0 | 1,209.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,313.0 | 1,169.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,313.0 | 1,169.0 | 2.83× faster |
| integer power | 1,024 elements, int64 | 1,283.5 | 452.0 | 2.84× faster |
| frombuffer.offset | 3 elements | 389.8 | 137.1 | 2.84× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,605.0 | 1,267.0 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,588.0 | 1,261.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,728.0 | 1,309.0 | 2.85× faster |
| 3D vector negation | pre-existing rows | 243.3 | 85.4 | 2.85× faster |
| integer operator.invert | 3 elements, int64 | 224.5 | 78.8 | 2.85× faster |
| sinh | 1,024 elements | 6,210.6 | 2,176.8 | 2.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.5 | 2,418.0 | 2.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,014.5 | 705.0 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,030.0 | 1,410.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,015.0 | 705.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,015.0 | 705.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,015.0 | 705.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,015.0 | 705.0 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,190.0 | 1,462.0 | 2.87× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,525.1 | 532.1 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,332.0 | 1,511.0 | 2.87× faster |
| sort | 3 elements, non-monotonic | 570.6 | 198.9 | 2.87× faster |
| full like | 1,024 elements | 769.5 | 267.7 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,317.0 | 806.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,317.0 | 806.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,317.0 | 806.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,317.0 | 806.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,317.0 | 806.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,317.0 | 806.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,317.0 | 806.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,317.0 | 806.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 722.4 | 251.0 | 2.88× faster |
| integer operator.power | 1,024 elements, int64 | 1,287.1 | 446.9 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,936.0 | 1,713.0 | 2.88× faster |
| normalize | 1,024 elements | 2,072.0 | 717.8 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,521.0 | 873.0 | 2.89× faster |
| 3D vector addition | pre-existing rows | 255.0 | 88.3 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 812.7 | 281.1 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,843.0 | 2,015.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,826.0 | 974.0 | 2.90× faster |
| squeeze | 1 × 3 | 232.1 | 79.9 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,223.0 | 1,108.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,223.0 | 1,108.0 | 2.91× faster |
| 3D vector subtraction | pre-existing rows | 242.7 | 83.4 | 2.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,183.0 | 3,828.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,684.0 | 1,261.0 | 2.92× faster |
| 2D vector subtraction | pre-existing rows | 242.0 | 82.8 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,829.0 | 1,310.0 | 2.92× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,684.0 | 1,260.0 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,685.0 | 1,260.0 | 2.92× faster |
| where | 3 elements | 457.1 | 156.1 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,432.5 | 1,512.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,433.0 | 1,511.5 | 2.93× faster |
| Output reuse: left shift | 8 × 3, int64 | 471.8 | 160.7 | 2.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 471.9 | 160.7 | 2.94× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,367.5 | 806.0 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 471.9 | 160.6 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,641.0 | 1,914.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,944.0 | 2,015.0 | 2.95× faster |
| Arguments: searchsorted right | 8 elements | 652.2 | 220.9 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,274.0 | 1,108.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,576.0 | 1,209.0 | 2.96× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,878.5 | 1,310.0 | 2.96× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 343.4 | 115.6 | 2.97× faster |
| 2D vector addition | pre-existing rows | 260.7 | 87.5 | 2.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,505.0 | 2,518.5 | 2.98× faster |
| int64 | scalar 1,024 | 216.0 | 72.3 | 2.99× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,022.0 | 1,008.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,036.0 | 679.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,327.0 | 776.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,327.0 | 776.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 806.0 | 3.00× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 283.4 | 94.5 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,417.5 | 806.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,417.5 | 806.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,418.0 | 806.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,418.0 | 806.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,418.0 | 806.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,418.0 | 806.0 | 3.00× faster |
| Output reuse: less | 8 × 3, float64 | 481.9 | 160.6 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,325.0 | 1,108.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,022.0 | 1,007.0 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 482.0 | 160.6 | 3.00× faster |
| divmod | 3 elements | 638.0 | 212.1 | 3.01× faster |
| Array method: any | 3 elements | 707.7 | 235.1 | 3.01× faster |
| diagonal | 1 × 3 | 516.8 | 171.3 | 3.02× faster |
| Array method: max | 3 elements | 424.2 | 140.4 | 3.02× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,154.6 | 381.5 | 3.03× faster |
| Output reuse: not equal | 8 × 3, float64 | 486.9 | 160.7 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,449.0 | 4,433.0 | 3.03× faster |
| Output reuse: left shift | 512 × 3, int64 | 823.3 | 271.1 | 3.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,929.5 | 635.1 | 3.04× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,590.3 | 522.1 | 3.05× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,375.0 | 1,108.0 | 3.05× faster |
| random.randint | 1,024 elements | 8,563.5 | 2,809.6 | 3.05× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,837.3 | 602.3 | 3.05× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,146.0 | 375.3 | 3.05× faster |
| bool | scalar 1,024 | 190.4 | 62.3 | 3.06× faster |
| Output reuse: stack | 8 × 3, float64 | 1,475.9 | 482.0 | 3.06× faster |
| Arguments: interp period | 512 elements | 9,642.1 | 3,147.4 | 3.06× faster |
| fliplr | 1,024 elements | 280.3 | 91.4 | 3.07× faster |
| arange | 1,024 elements | 696.4 | 226.9 | 3.07× faster |
| transpose | 16 × 64 | 310.4 | 101.0 | 3.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,551.4 | 504.2 | 3.08× faster |
| logical xor | 1,024 elements | 1,037.5 | 336.7 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,197.0 | 4,282.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,727.0 | 1,209.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,850.0 | 2,217.0 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,425.0 | 1,108.0 | 3.09× faster |
| flip | 3 elements | 348.1 | 112.5 | 3.09× faster |
| random.rand | 3 elements | 423.1 | 136.7 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,006.0 | 970.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,944.0 | 1,914.0 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,728.0 | 877.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,728.0 | 877.0 | 3.11× faster |
| 3D vector component-wise multiplication | pre-existing rows | 257.9 | 82.9 | 3.11× faster |
| array equal | 3 elements | 856.4 | 274.7 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,929.0 | 1,259.0 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,929.0 | 1,259.0 | 3.12× faster |
| Output reuse: std | 512 × 3, float64 | 14,592.8 | 4,673.5 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,518.0 | 806.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,518.0 | 806.0 | 3.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,518.0 | 806.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,519.0 | 806.0 | 3.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,519.0 | 806.0 | 3.13× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,519.0 | 806.0 | 3.13× faster |
| integer mod | 1,024 elements, int64 | 1,570.7 | 502.2 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,627.0 | 1,159.0 | 3.13× faster |
| 2D vector component-wise multiplication | pre-existing rows | 254.0 | 81.1 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,951.0 | 2,216.5 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,475.5 | 1,108.0 | 3.14× faster |
| broadcast arrays | 3 elements | 906.6 | 288.8 | 3.14× faster |
| in-place mod | 1,024 elements | 2,207.0 | 703.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,217.0 | 705.5 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,216.0 | 705.0 | 3.14× faster |
| stack | 1,024 elements | 1,719.3 | 546.2 | 3.15× faster |
| right shift | 1,024 elements | 657.9 | 208.9 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,347.0 | 2,015.0 | 3.15× faster |
| matmul | 3 elements | 514.4 | 163.1 | 3.15× faster |
| count nonzero | 1,024 elements | 479.7 | 151.7 | 3.16× faster |
| frombuffer.offset | 1,024 elements | 395.8 | 125.1 | 3.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,785.0 | 1,512.0 | 3.16× faster |
| isneginf | 1,024 elements | 1,050.8 | 332.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,828.0 | 1,209.0 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,828.5 | 1,209.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,397.0 | 2,015.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,526.0 | 1,108.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,526.0 | 1,108.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,526.0 | 1,108.0 | 3.18× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,969.0 | 1,559.0 | 3.19× faster |
| Output reuse: round | 512 × 3, float64 | 993.9 | 311.3 | 3.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,118.0 | 975.0 | 3.20× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,085.9 | 339.4 | 3.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,448.0 | 2,015.0 | 3.20× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,255.0 | 391.6 | 3.20× faster |
| Arguments: full like shape | 8 × 3, float64 | 772.6 | 240.9 | 3.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,543.3 | 4,533.0 | 3.21× faster |
| nanmin | 1,024 elements, finite/NaN | 1,693.7 | 527.4 | 3.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,363.0 | 1,358.0 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,363.0 | 1,358.0 | 3.21× faster |
| outer | 1,024 elements | 6,421.6 | 1,998.5 | 3.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,812.0 | 873.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,922.0 | 907.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,922.0 | 907.0 | 3.22× faster |
| Output reuse: sum | 512 × 3, float64 | 4,789.0 | 1,485.9 | 3.22× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,475.9 | 456.8 | 3.23× faster |
| all | 1,024 elements | 1,559.0 | 481.9 | 3.24× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,031.0 | 1,244.9 | 3.24× faster |
| positive | 1,024 elements | 685.7 | 211.6 | 3.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,521.0 | 776.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,929.0 | 1,209.0 | 3.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,814.2 | 4,538.0 | 3.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,626.0 | 1,108.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,626.5 | 1,108.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,627.0 | 1,108.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,627.0 | 1,108.0 | 3.27× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,946.4 | 592.3 | 3.29× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,255.0 | 381.5 | 3.29× faster |
| Array method: any | 1,024 elements | 854.4 | 259.7 | 3.29× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,456.5 | 1,656.0 | 3.29× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,456.5 | 1,656.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,325.0 | 1,007.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,332.0 | 1,310.0 | 3.31× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,600.0 | 2,294.1 | 3.31× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 532.1 | 160.6 | 3.31× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,929.5 | 581.8 | 3.32× faster |
| Arguments: take clip | 8 × 3, float64 | 832.7 | 251.0 | 3.32× faster |
| Arguments: index range | 8 × 3, float64 | 1,299.3 | 391.5 | 3.32× faster |
| diff | 1,024 elements | 1,595.7 | 479.7 | 3.33× faster |
| linspace: dtype=float64 | 512 samples | 2,840.9 | 853.2 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,022.0 | 907.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,878.5 | 1,164.0 | 3.33× faster |
| Array protocol: repr | 1,024 int64 elements | 20,262.2 | 6,074.0 | 3.34× faster |
| integer remainder | 1,024 elements, int64 | 1,510.1 | 452.6 | 3.34× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.2 | 523.6 | 3.34× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 637.5 | 190.7 | 3.34× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 537.1 | 160.6 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,750.0 | 2,015.0 | 3.35× faster |
| intp | scalar 1,024 | 216.0 | 64.3 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,727.0 | 1,108.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,727.0 | 1,108.0 | 3.36× faster |
| diff | 3 elements | 1,345.1 | 399.8 | 3.36× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 542.1 | 160.6 | 3.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 813.2 | 240.9 | 3.38× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,901.5 | 4,702.5 | 3.38× faster |
| Output reuse: clip | 8 × 3, float64 | 1,465.8 | 431.7 | 3.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,425.0 | 1,007.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,425.5 | 1,007.1 | 3.40× faster |
| broadcast shapes | 3 elements | 802.6 | 235.6 | 3.41× faster |
| take | 3 elements | 649.9 | 190.4 | 3.41× faster |
| nanmax | 1,024 elements, finite/NaN | 1,797.6 | 526.4 | 3.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,131.0 | 1,209.0 | 3.42× faster |
| Array method: prod | 1,024 elements | 1,428.0 | 416.9 | 3.43× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 722.4 | 210.8 | 3.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,626.0 | 1,058.0 | 3.43× faster |
| Arguments: std correction | 512 × 3, float64 | 14,612.9 | 4,261.9 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,677.0 | 1,364.0 | 3.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,033.5 | 301.2 | 3.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,532.0 | 446.0 | 3.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,837.4 | 533.3 | 3.45× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 762.5 | 220.9 | 3.45× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,684.0 | 1,066.0 | 3.46× faster |
| log10 | 1,024 elements | 5,185.0 | 1,500.3 | 3.46× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,541.7 | 446.0 | 3.46× faster |
| Arguments: index tuple | 8 × 3, float64 | 938.1 | 271.1 | 3.46× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,606.2 | 1,907.6 | 3.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,703.0 | 1,357.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,649.0 | 1,914.0 | 3.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,325.0 | 957.0 | 3.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,413.5 | 4,432.0 | 3.48× faster |
| moveaxis | 1 × 3 | 1,972.9 | 566.6 | 3.48× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,554.0 | 444.7 | 3.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,526.0 | 1,008.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,376.0 | 679.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,231.0 | 1,209.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,231.5 | 1,209.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,231.5 | 1,209.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,699.0 | 1,914.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,774.0 | 1,364.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,526.0 | 1,007.0 | 3.50× faster |
| Arguments: index tuple | 512 × 3, float64 | 953.8 | 271.1 | 3.52× faster |
| moveaxis | 16 × 64 | 1,932.2 | 549.0 | 3.52× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,740.5 | 494.5 | 3.52× faster |
| 2D vector addition | indexed row, tuple as right operand | 483.9 | 136.9 | 3.53× faster |
| int64 | scalar 3 | 218.5 | 61.8 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,951.0 | 1,964.0 | 3.54× faster |
| Arguments: fromiter count | 512 Python integers | 7,018.3 | 1,982.8 | 3.54× faster |
| squared distance | 1,024 elements | 1,437.0 | 404.5 | 3.55× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,892.5 | 532.1 | 3.56× faster |
| mod | 1,024 elements | 5,457.9 | 1,533.0 | 3.56× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,147.1 | 602.4 | 3.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,131.0 | 1,159.0 | 3.56× faster |
| ones like | 1,024 elements | 885.0 | 248.1 | 3.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,979.5 | 1,108.0 | 3.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,464.1 | 407.3 | 3.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,627.0 | 1,007.0 | 3.60× faster |
| remainder | 1,024 elements | 5,418.1 | 1,500.5 | 3.61× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 481.9 | 133.4 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,735.0 | 1,310.0 | 3.61× faster |
| stack | 3 elements | 1,263.9 | 349.2 | 3.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,921.5 | 806.0 | 3.62× faster |
| Array protocol: iter | 3 int64 elements | 420.5 | 115.9 | 3.63× faster |
| vecdot | 3 elements | 352.6 | 96.9 | 3.64× faster |
| identity | 2 × 2 | 1,081.9 | 297.3 | 3.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,232.0 | 1,159.0 | 3.65× faster |
| meshgrid | two 32-element vectors | 8,317.1 | 2,275.3 | 3.66× faster |
| rollaxis | 1 × 3 | 496.2 | 135.6 | 3.66× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 495.3 | 134.8 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,080.0 | 1,108.0 | 3.68× faster |
| ix  | 1,024 elements | 1,991.8 | 540.7 | 3.68× faster |
| linalg.norm | 1,024 elements | 1,320.1 | 358.0 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 499.8 | 135.3 | 3.69× faster |
| 2D vector addition | indexed row, tuple as left operand | 499.7 | 135.2 | 3.70× faster |
| matmul | 1,024 elements | 976.2 | 264.1 | 3.70× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,727.0 | 1,008.0 | 3.70× faster |
| ravel multi index | 3 elements | 577.6 | 156.2 | 3.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,587.0 | 970.0 | 3.70× faster |
| identity | 32 × 32 | 1,338.1 | 361.6 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 488.9 | 132.1 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 499.4 | 134.9 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 505.1 | 136.3 | 3.71× faster |
| broadcast shapes | 1,024 elements | 874.5 | 235.6 | 3.71× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,455.8 | 391.6 | 3.72× faster |
| Array method: sum | 3 elements | 423.4 | 113.8 | 3.72× faster |
| cumprod | 1,024 elements | 4,126.6 | 1,108.8 | 3.72× faster |
| 3D vector addition | indexed row, tuple as left operand | 508.1 | 136.5 | 3.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,975.0 | 1,066.5 | 3.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,130.5 | 1,108.0 | 3.73× faster |
| integer operator.matmul | 3 elements, int64 | 437.1 | 116.9 | 3.74× faster |
| Output reuse: radians | 512 × 3, float64 | 1,465.8 | 391.6 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 506.1 | 135.2 | 3.74× faster |
| fromiter | 1,024 elements | 13,607.8 | 3,632.7 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 505.5 | 134.9 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,909.0 | 776.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,777.5 | 1,007.0 | 3.75× faster |
| broadcast arrays | 1,024 elements | 935.2 | 248.6 | 3.76× faster |
| 3D vector addition | indexed row, tuple as right operand | 516.9 | 137.4 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,447.5 | 1,713.0 | 3.76× faster |
| linspace: retstep=True | 512 samples | 2,598.6 | 688.4 | 3.77× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,778.9 | 1,265.0 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,297.0 | 872.5 | 3.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 514.3 | 135.9 | 3.78× faster |
| Array protocol: iter | 1,024 int64 elements | 19,699.0 | 5,200.3 | 3.79× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 505.2 | 133.1 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,828.5 | 1,007.0 | 3.80× faster |
| Arguments: searchsorted right | 512 elements | 802.7 | 210.8 | 3.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,030.0 | 1,058.0 | 3.81× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,294.5 | 339.3 | 3.82× faster |
| ix  | 3 elements | 1,979.8 | 516.5 | 3.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,822.9 | 475.1 | 3.84× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,926.0 | 3,103.0 | 3.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 523.1 | 136.0 | 3.85× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 395.6 | 102.8 | 3.85× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,084.0 | 2,618.0 | 3.85× faster |
| radians | 1,024 elements | 1,297.3 | 335.9 | 3.86× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,073.5 | 1,827.2 | 3.87× faster |
| flatnonzero | 3 elements | 805.1 | 207.9 | 3.87× faster |
| where | 1,024 elements | 1,305.6 | 337.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,526.0 | 907.0 | 3.89× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,551.7 | 913.6 | 3.89× faster |
| Arguments: ones like shape | 8 × 3, float64 | 903.0 | 230.9 | 3.91× faster |
| around | 1,024 elements | 842.3 | 215.0 | 3.92× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,023.4 | 261.0 | 3.92× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,696.0 | 2,472.5 | 3.92× faster |
| integer divide | 3 elements, int64 | 497.8 | 126.8 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 404.9 | 103.0 | 3.93× faster |
| expand dims | 3 elements | 1,159.3 | 294.8 | 3.93× faster |
| 2D vector addition | existing row, tuple as left operand | 409.1 | 103.6 | 3.95× faster |
| expand dims | 1,024 elements | 1,166.8 | 294.8 | 3.96× faster |
| argmax | 3 elements | 775.5 | 195.9 | 3.96× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,599.0 | 2,424.0 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,375.0 | 2,618.0 | 3.96× faster |
| 2D vector addition | existing row, tuple as right operand | 411.5 | 103.7 | 3.97× faster |
| rad2deg | 1,024 elements | 1,290.9 | 324.9 | 3.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 408.5 | 102.7 | 3.98× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,097.0 | 1,280.0 | 3.98× faster |
| 2D vector subtraction | existing row, tuple as left operand | 408.5 | 102.4 | 3.99× faster |
| zeros like: dtype=bool | 8 elements | 698.1 | 174.6 | 4.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,512.6 | 378.2 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,835.5 | 1,208.5 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,520.0 | 2,618.0 | 4.02× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 415.1 | 103.1 | 4.03× faster |
| Output reuse: mean | 512 × 3, float64 | 6,003.8 | 1,485.9 | 4.04× faster |
| deg2rad | 1,024 elements | 1,171.1 | 289.7 | 4.04× faster |
| where(condition): 2d | 512 × 2 | 5,371.6 | 1,328.4 | 4.04× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,749.1 | 1,420.7 | 4.05× faster |
| 3D vector addition | existing row, tuple as right operand | 426.5 | 105.3 | 4.05× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 405.8 | 100.1 | 4.05× faster |
| Arguments: var correction | 512 × 3, float64 | 14,055.8 | 3,458.7 | 4.06× faster |
| meshgrid | two 3-element vectors | 6,895.7 | 1,694.2 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,165.0 | 1,267.0 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,937.0 | 1,209.0 | 4.08× faster |
| 3D vector addition | existing row, tuple as left operand | 425.8 | 104.2 | 4.09× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,093.3 | 512.1 | 4.09× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 424.6 | 103.7 | 4.09× faster |
| 2D vector cross product | pre-existing rows | 290.9 | 70.9 | 4.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,929.0 | 957.0 | 4.11× faster |
| integer operator.true divide | 3 elements, int64 | 520.2 | 126.7 | 4.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 426.2 | 103.8 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,727.0 | 907.0 | 4.11× faster |
| zeros like: dtype=float | 8 elements | 678.7 | 164.8 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as left operand | 429.1 | 104.0 | 4.13× faster |
| 2D vector subtraction | existing row, tuple as right operand | 423.1 | 102.4 | 4.13× faster |
| repeat | 3 elements | 585.6 | 141.6 | 4.14× faster |
| hstack | 1,024 elements | 1,661.9 | 401.6 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,921.0 | 705.5 | 4.14× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,292.4 | 3,448.7 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,922.0 | 705.0 | 4.14× faster |
| Output reuse: argmin | 8 × 3, float64 | 833.3 | 200.8 | 4.15× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,449.6 | 349.1 | 4.15× faster |
| unique: return index | 512 elements | 7,092.7 | 1,706.5 | 4.16× faster |
| 3D vector subtraction | existing row, tuple as right operand | 429.8 | 103.4 | 4.16× faster |
| inner | 1,024 elements | 771.0 | 185.3 | 4.16× faster |
| zeros like: dtype=bool | 512 elements | 727.3 | 174.6 | 4.17× faster |
| degrees | 1,024 elements | 1,303.2 | 312.5 | 4.17× faster |
| zeros like: dtype=int | 8 elements | 688.4 | 164.9 | 4.17× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,424.7 | 1,059.2 | 4.18× faster |
| array split | 1,024 elements | 4,235.2 | 1,013.6 | 4.18× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,122.0 | 3,378.4 | 4.18× faster |
| isposinf | 1,024 elements | 1,364.2 | 324.5 | 4.20× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,646.5 | 391.6 | 4.20× faster |
| full like | 3 elements | 532.4 | 126.6 | 4.21× faster |
| rollaxis | 16 × 64 | 504.3 | 119.5 | 4.22× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,488.7 | 1,997.9 | 4.25× faster |
| Output reuse: var | 512 × 3, float64 | 13,980.5 | 3,283.0 | 4.26× faster |
| bincount | 1,024 elements | 1,070.3 | 250.6 | 4.27× faster |
| integer true divide | 3 elements, int64 | 549.2 | 128.3 | 4.28× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 431.9 | 100.8 | 4.28× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,708.7 | 1,094.3 | 4.30× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,424.0 | 562.4 | 4.31× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,687.3 | 853.4 | 4.32× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,345.4 | 311.2 | 4.32× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 593.7 | 136.5 | 4.35× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,872.5 | 2,267.0 | 4.35× faster |
| cumsum | 1,024 elements | 3,800.2 | 871.9 | 4.36× faster |
| interp.unordered | 3 elements | 471.6 | 107.5 | 4.39× faster |
| full | 3 elements | 429.9 | 97.9 | 4.39× faster |
| operator.matmul | 3 elements | 375.7 | 85.4 | 4.40× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,459.3 | 6,239.5 | 4.40× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,772.0 | 2,216.0 | 4.41× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,284.2 | 291.1 | 4.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,145.0 | 1,842.0 | 4.42× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,803.5 | 407.3 | 4.43× faster |
| broadcast to | 3 elements | 1,607.3 | 362.6 | 4.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,878.0 | 873.0 | 4.44× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,308.0 | 2,085.0 | 4.46× faster |
| repeat | 1,024 elements | 1,754.9 | 392.3 | 4.47× faster |
| split | 1,024 elements | 4,688.7 | 1,046.2 | 4.48× faster |
| Output reuse: stack | 512 × 3, float64 | 4,819.1 | 1,074.2 | 4.49× faster |
| distance | 1,024 elements | 1,959.9 | 436.8 | 4.49× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,658.1 | 368.5 | 4.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,048.5 | 898.5 | 4.51× faster |
| linspace: endpoint=False | 512 samples | 2,458.0 | 543.0 | 4.53× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 901.7 | 198.8 | 4.54× faster |
| interp | 1,024 elements | 3,198.0 | 704.2 | 4.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,276.3 | 5,783.7 | 4.54× faster |
| zeros like: dtype=int | 512 elements | 838.7 | 184.2 | 4.55× faster |
| ptp | 1,024 elements | 1,502.3 | 329.5 | 4.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,259.2 | 494.5 | 4.57× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,882.4 | 411.7 | 4.57× faster |
| zeros like: dtype=float | 512 elements | 843.6 | 184.2 | 4.58× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,600.3 | 1,004.0 | 4.58× faster |
| 3D vector dot product | pre-existing rows | 331.7 | 72.3 | 4.59× faster |
| Output reuse: take | 512 × 3, float64 | 2,073.2 | 451.8 | 4.59× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,091.9 | 1,109.4 | 4.59× faster |
| Output reuse: prod | 512 × 3, float64 | 4,357.3 | 948.7 | 4.59× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,435.7 | 311.3 | 4.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,635.0 | 2,521.0 | 4.62× faster |
| vecdot | 1,024 elements | 726.3 | 157.2 | 4.62× faster |
| 2D vector dot product | pre-existing rows | 334.1 | 72.1 | 4.63× faster |
| Array method: mean | 1,024 elements | 1,510.3 | 324.5 | 4.65× faster |
| round | 1,024 elements | 1,024.0 | 219.8 | 4.66× faster |
| Output reuse: amax | 512 × 3, float64 | 8,097.1 | 1,736.9 | 4.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,231.0 | 907.0 | 4.66× faster |
| array split | 3 elements | 3,706.8 | 789.6 | 4.69× faster |
| clip | 1,024 elements | 1,970.9 | 417.7 | 4.72× faster |
| broadcast to | 1,024 elements | 1,572.1 | 332.0 | 4.74× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,430.7 | 301.2 | 4.75× faster |
| dot | 1,024 elements | 881.3 | 185.3 | 4.76× faster |
| dot | 3 elements | 414.4 | 86.9 | 4.77× faster |
| operator.matmul | 1,024 elements | 747.4 | 156.2 | 4.78× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,250.0 | 261.1 | 4.79× faster |
| mean method: out | 8 × 4 × 3, float64 | 1,997.4 | 416.9 | 4.79× faster |
| argwhere | 1,024 elements | 3,889.0 | 809.8 | 4.80× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,120.0 | 2,521.0 | 4.81× faster |
| linspace: dtype=int64 | 512 samples | 4,212.9 | 872.7 | 4.83× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 27,939.2 | 5,783.8 | 4.83× faster |
| Array protocol: reversed | 1,024 int64 elements | 24,953.9 | 5,151.9 | 4.84× faster |
| split | 3 elements | 4,192.5 | 863.9 | 4.85× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,948.9 | 397.6 | 4.90× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,045.9 | 417.0 | 4.91× faster |
| Array method: mean | 3 elements | 1,426.5 | 289.8 | 4.92× faster |
| array | 1,024 elements | 21,724.9 | 4,406.8 | 4.93× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,495.0 | 301.2 | 4.96× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,578.2 | 5,148.6 | 4.97× faster |
| linspace: dtype=bool | 512 samples | 4,048.0 | 814.5 | 4.97× faster |
| Array method: all | 3 elements | 727.8 | 145.9 | 4.99× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,565.2 | 311.2 | 5.03× faster |
| hstack | 3 elements | 884.2 | 175.5 | 5.04× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,288.3 | 450.9 | 5.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,633.5 | 907.0 | 5.11× faster |
| nonzero | 1,024 elements | 2,091.5 | 409.4 | 5.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,054.2 | 205.8 | 5.12× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,133.7 | 220.9 | 5.13× faster |
| prod | 1,024 elements | 1,962.4 | 382.2 | 5.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,254.0 | 1,410.0 | 5.14× faster |
| Output reuse: round | 8 × 3, float64 | 778.1 | 150.6 | 5.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,245.5 | 1,208.5 | 5.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,538.0 | 2,230.0 | 5.17× faster |
| Arguments: unique options | 512 elements | 14,137.0 | 2,730.8 | 5.18× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,565.2 | 301.2 | 5.20× faster |
| interp | 3 elements | 550.5 | 105.5 | 5.22× faster |
| Output reuse: sum | 8 × 3, float64 | 1,365.4 | 261.1 | 5.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,347.0 | 1,209.0 | 5.25× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,758.5 | 523.6 | 5.27× faster |
| vector norm: ord=1, axis=0 | 8 elements | 921.1 | 174.6 | 5.28× faster |
| argmax | 1,024 elements | 1,518.9 | 287.3 | 5.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,893.0 | 1,108.0 | 5.32× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,729.0 | 2,015.0 | 5.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,944.0 | 1,108.0 | 5.36× faster |
| linalg.det | 32 × 32 | 7,090.2 | 1,321.2 | 5.37× faster |
| Output reuse: take | 8 × 3, float64 | 973.9 | 180.7 | 5.39× faster |
| flatnonzero | 1,024 elements | 2,461.6 | 453.1 | 5.43× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,344.0 | 2,084.5 | 5.44× faster |
| Output reuse: logical and | 8 × 3, float64 | 983.9 | 180.7 | 5.44× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,717.3 | 682.7 | 5.44× faster |
| around | 3 elements | 693.1 | 127.1 | 5.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,044.0 | 1,108.0 | 5.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,044.5 | 1,108.0 | 5.46× faster |
| std | 1,024 elements | 5,654.6 | 1,035.2 | 5.46× faster |
| squared length | 3 elements | 366.9 | 66.8 | 5.49× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,237.4 | 406.6 | 5.50× faster |
| 3D vector squared length | pre-existing rows | 369.7 | 67.1 | 5.51× faster |
| determinant | 32 × 32 | 5,636.8 | 1,020.4 | 5.52× faster |
| amin | 1,024 elements | 1,227.1 | 221.2 | 5.55× faster |
| argmin | 1,024 elements | 1,053.8 | 189.9 | 5.55× faster |
| amax | 1,024 elements | 1,230.9 | 221.5 | 5.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,196.0 | 1,108.0 | 5.59× faster |
| Array protocol: contains | 1,024 int64 elements | 1,086.0 | 193.8 | 5.60× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,095.7 | 193.9 | 5.65× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,024.1 | 180.7 | 5.67× faster |
| squared length | 1,024 elements | 809.9 | 142.7 | 5.68× faster |
| diagflat | 32 elements | 2,466.2 | 434.0 | 5.68× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,738.8 | 823.3 | 5.76× faster |
| inner | 3 elements | 458.1 | 79.4 | 5.77× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,725.7 | 813.2 | 5.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,448.0 | 1,108.0 | 5.82× faster |
| 2D vector squared length | pre-existing rows | 367.8 | 63.2 | 5.82× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,699.4 | 1,490.9 | 5.83× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,926.0 | 2,036.0 | 5.86× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,119.4 | 190.8 | 5.87× faster |
| Arguments: index memoryview | 8 × 3, float64 | 943.1 | 160.7 | 5.87× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,954.8 | 502.0 | 5.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,548.0 | 1,108.5 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,757.0 | 1,310.0 | 5.92× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,495.0 | 251.0 | 5.96× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,254.3 | 378.2 | 5.96× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.8 | 397.6 | 5.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,951.0 | 1,159.0 | 6.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 903.6 | 150.6 | 6.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,648.5 | 1,108.0 | 6.00× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,635.0 | 1,939.0 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,038.4 | 1,159.6 | 6.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,749.5 | 1,108.0 | 6.09× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,322.2 | 378.2 | 6.14× faster |
| outer | 3 elements | 1,073.9 | 174.3 | 6.16× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,752.6 | 2,375.6 | 6.21× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,692.0 | 907.0 | 6.28× faster |
| Output reuse: amax | 8 × 3, float64 | 1,455.8 | 230.9 | 6.30× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,967.6 | 1,104.4 | 6.31× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,105.3 | 174.6 | 6.33× faster |
| Output reuse: amin | 512 × 3, float64 | 7,831.0 | 1,234.9 | 6.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,354.0 | 1,158.5 | 6.35× faster |
| ones | 3 elements | 641.9 | 100.9 | 6.36× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,856.1 | 291.1 | 6.38× faster |
| ravel multi index | 1,024 elements | 3,685.2 | 575.6 | 6.40× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,099.4 | 170.7 | 6.44× faster |
| Output reuse: amin | 8 × 3, float64 | 1,445.7 | 220.8 | 6.55× faster |
| Output reuse: prod | 8 × 3, float64 | 1,315.2 | 200.8 | 6.55× faster |
| sum | 1,024 elements | 1,089.3 | 166.3 | 6.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,599.0 | 1,007.0 | 6.55× faster |
| isneginf | 3 elements | 830.3 | 126.6 | 6.56× faster |
| unique: return index | 8 elements | 2,361.0 | 358.8 | 6.58× faster |
| isclose | 1,024 elements | 10,035.9 | 1,523.9 | 6.59× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,678.0 | 1,611.9 | 6.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,354.5 | 1,108.5 | 6.63× faster |
| zeros like | 1,024 elements | 1,031.6 | 155.3 | 6.64× faster |
| zeros like | 3 elements | 698.0 | 105.0 | 6.65× faster |
| Arguments: interp period | 8 elements | 5,016.7 | 752.9 | 6.66× faster |
| ones like | 3 elements | 682.6 | 102.0 | 6.69× faster |
| diagflat | 3 elements | 2,229.1 | 332.0 | 6.71× faster |
| searchsorted | 3 elements | 595.2 | 87.9 | 6.77× faster |
| linspace: dtype=float64 | 8 samples | 2,433.7 | 358.8 | 6.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,850.0 | 1,007.0 | 6.80× faster |
| argmin | 3 elements | 733.8 | 107.0 | 6.86× faster |
| linspace: dtype=int64 | 8 samples | 2,797.3 | 407.2 | 6.87× faster |
| cumsum | 3 elements | 979.9 | 142.6 | 6.87× faster |
| Output reuse: all | 8 × 3, float64 | 1,385.5 | 200.8 | 6.90× faster |
| Output reuse: any | 8 × 3, float64 | 1,385.5 | 200.8 | 6.90× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,836.1 | 407.2 | 6.96× faster |
| linspace | 1,024 elements | 3,606.2 | 515.9 | 6.99× faster |
| linspace: retstep=True | 8 samples | 2,264.1 | 320.0 | 7.08× faster |
| round | 3 elements | 794.0 | 112.2 | 7.08× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,197.3 | 732.9 | 7.09× faster |
| linspace: endpoint=False | 8 samples | 2,065.3 | 290.9 | 7.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,548.0 | 907.0 | 7.22× faster |
| tile | 1,024 elements | 2,166.8 | 298.9 | 7.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,893.0 | 806.0 | 7.31× faster |
| random.uniform | 3 elements | 1,170.4 | 157.3 | 7.44× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,240.4 | 2,038.1 | 7.48× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,559.0 | 1,410.7 | 7.48× faster |
| isposinf | 3 elements | 973.9 | 130.1 | 7.49× faster |
| any | 3 elements | 1,162.8 | 154.7 | 7.52× faster |
| ptp | 3 elements | 1,321.5 | 175.8 | 7.52× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,585.3 | 210.8 | 7.52× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,554.2 | 1,396.2 | 7.56× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,095.0 | 806.0 | 7.56× faster |
| nansum | 1,024 elements, finite/NaN | 4,178.9 | 547.0 | 7.64× faster |
| prod | 3 elements | 971.9 | 127.1 | 7.65× faster |
| allclose | 1,024 elements | 11,130.4 | 1,451.6 | 7.67× faster |
| 3D vector squared distance | pre-existing rows | 583.9 | 73.9 | 7.90× faster |
| 2D vector squared distance | pre-existing rows | 584.0 | 73.4 | 7.96× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,837.2 | 230.9 | 7.96× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,404.6 | 175.7 | 7.99× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,415.7 | 174.5 | 8.11× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,989.4 | 2,831.2 | 8.12× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,887.5 | 230.9 | 8.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,455.0 | 907.0 | 8.22× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,141.5 | 378.2 | 8.31× faster |
| argsort | 3 elements, non-monotonic | 1,003.0 | 120.0 | 8.36× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,847.3 | 220.9 | 8.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 806.0 | 8.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,105.5 | 1,444.7 | 8.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 1,958.6 | 232.8 | 8.41× faster |
| squared distance | 3 elements | 727.8 | 86.4 | 8.42× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,963.4 | 232.7 | 8.44× faster |
| interp.periodic | 3 elements | 5,254.8 | 621.3 | 8.46× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,655.5 | 311.2 | 8.53× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,972.8 | 230.9 | 8.54× faster |
| amax | 3 elements | 1,078.1 | 125.5 | 8.59× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,859.4 | 3,005.8 | 8.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,773.4 | 2,860.3 | 8.66× faster |
| sum | 3 elements | 921.8 | 106.1 | 8.69× faster |
| interp.unordered | 1,024 elements | 40,811.2 | 4,694.8 | 8.69× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,103.1 | 2,870.1 | 8.75× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,093.4 | 2,860.3 | 8.77× faster |
| amin | 3 elements | 1,087.9 | 124.0 | 8.77× faster |
| cumprod | 3 elements | 1,126.8 | 128.3 | 8.78× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,240.0 | 1,956.4 | 8.81× faster |
| any | 1,024 elements | 1,319.5 | 147.2 | 8.96× faster |
| roll | 1,024 elements | 4,253.8 | 473.6 | 8.98× faster |
| 2D vector length (norm) | pre-existing rows | 710.4 | 78.9 | 9.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,101.8 | 2,889.5 | 9.03× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,304.0 | 806.0 | 9.06× faster |
| 3D vector length (norm) | pre-existing rows | 715.8 | 78.8 | 9.08× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,271.5 | 2,879.7 | 9.12× faster |
| fabs | 1,024 elements | 1,859.9 | 202.4 | 9.19× faster |
| clip | 3 elements | 1,558.9 | 169.4 | 9.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,940.5 | 2,908.9 | 9.26× faster |
| Output reuse: all | 512 × 3, float64 | 4,693.7 | 502.0 | 9.35× faster |
| linalg.norm | 3 elements | 888.0 | 93.3 | 9.52× faster |
| mean | 1,024 elements | 1,820.7 | 190.9 | 9.54× faster |
| 3D vector distance | pre-existing rows | 974.9 | 101.9 | 9.57× faster |
| cross | 1,024 × 3 | 19,344.7 | 1,997.7 | 9.68× faster |
| 2D vector distance | pre-existing rows | 971.6 | 100.0 | 9.72× faster |
| linspace: dtype=bool | 8 samples | 3,597.3 | 368.4 | 9.76× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,716.2 | 174.5 | 9.83× faster |
| indices | 2 × 2 | 1,824.3 | 185.3 | 9.85× faster |
| distance | 3 elements | 1,228.6 | 124.6 | 9.86× faster |
| all | 3 elements | 1,330.3 | 131.2 | 10.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,188.8 | 1,483.4 | 10.24× faster |
| Output reuse: mean | 8 × 3, float64 | 2,374.4 | 230.9 | 10.28× faster |
| tan | 1,024 elements | 5,246.8 | 510.1 | 10.29× faster |
| nansum | 3 elements, finite/NaN | 2,267.3 | 219.0 | 10.35× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,961.8 | 1,636.9 | 10.36× faster |
| mean | 3 elements | 1,641.4 | 156.7 | 10.47× faster |
| Output reuse: any | 512 × 3, float64 | 4,909.5 | 461.8 | 10.63× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,816.2 | 251.0 | 11.22× faster |
| random.randint | 3 elements | 2,521.6 | 223.1 | 11.30× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,770.8 | 406.6 | 11.73× faster |
| determinant | 3 × 3 | 1,375.6 | 109.6 | 12.55× faster |
| 2D vector normalization | pre-existing rows | 1,120.3 | 88.8 | 12.62× faster |
| 3D vector normalization | pre-existing rows | 1,125.1 | 89.1 | 12.63× faster |
| linalg.det | 3 × 3 | 1,729.4 | 136.6 | 12.66× faster |
| normalize | 3 elements | 1,377.3 | 108.7 | 12.67× faster |
| unique: return counts | 8 elements | 4,222.6 | 329.6 | 12.81× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,372.0 | 2,094.3 | 13.07× faster |
| linspace | 3 elements | 2,863.7 | 219.1 | 13.07× faster |
| Arguments: unique equal nan | 8 elements | 4,565.2 | 341.3 | 13.38× faster |
| linspace: array endpoints, axis=1 | 512 samples | 14,122.4 | 1,047.2 | 13.49× faster |
| roll | 3 elements | 3,967.5 | 293.3 | 13.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,094.9 | 669.0 | 13.59× faster |
| Output reuse: var | 8 × 3, float64 | 5,311.0 | 386.6 | 13.74× faster |
| Output reuse: std | 8 × 3, float64 | 5,622.3 | 401.6 | 14.00× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,821.0 | 341.4 | 14.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,466.4 | 2,075.0 | 14.20× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 25,893.4 | 1,764.6 | 14.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,218.2 | 1,774.3 | 14.78× faster |
| argwhere | 3 elements | 1,801.7 | 120.9 | 14.90× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,281.2 | 1,755.0 | 14.98× faster |
| nanmin | 3 elements, finite/NaN | 1,625.4 | 108.5 | 14.98× faster |
| Arguments: var correction | 8 × 3, float64 | 4,821.0 | 321.3 | 15.00× faster |
| Arguments: unique options | 8 elements | 8,101.9 | 537.1 | 15.08× faster |
| tile | 3 elements | 1,918.7 | 126.1 | 15.22× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,450.9 | 1,735.6 | 15.24× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,412.6 | 484.8 | 15.29× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,426.6 | 1,725.9 | 15.31× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 28,976.6 | 1,871.4 | 15.48× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,412.9 | 341.4 | 15.86× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,600.2 | 471.9 | 16.11× faster |
| nanmax | 3 elements, finite/NaN | 1,650.0 | 99.4 | 16.60× faster |
| Arguments: std correction | 8 × 3, float64 | 5,357.8 | 321.3 | 16.68× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,553.5 | 311.3 | 17.84× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,610.1 | 475.1 | 18.12× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,046.2 | 1,304.1 | 18.44× faster |
| unique | 1,024 elements | 7,700.6 | 413.9 | 18.60× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,571.7 | 833.3 | 18.69× faster |
| Array protocol: contains | 3 int64 elements | 1,147.0 | 60.2 | 19.05× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,568.5 | 1,328.4 | 19.25× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,854.5 | 1,328.4 | 19.46× faster |
| std | 3 elements | 5,312.0 | 271.7 | 19.55× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,835.2 | 1,308.9 | 19.74× faster |
| unique | 3 elements | 4,433.5 | 192.6 | 23.02× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,794.1 | 652.6 | 27.27× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 162,292.7 | 5,735.2 | 28.30× faster |
| unique: axis=0, return index | 8 × 2 | 13,661.7 | 412.1 | 33.15× faster |
| isclose | 3 elements | 8,075.1 | 235.6 | 34.27× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,246.7 | 543.0 | 35.45× faster |
| unique: axis=0, return counts | 512 × 2 | 125,854.9 | 3,539.1 | 35.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 184,789.1 | 5,040.0 | 36.66× faster |
| unique: axis=0, return counts | 8 × 2 | 16,270.1 | 426.7 | 38.13× faster |
| unique: axis=0, return index | 512 × 2 | 131,759.9 | 3,219.1 | 40.93× faster |
| allclose | 3 elements | 9,148.4 | 151.7 | 60.31× faster |
| 3D vector cross product | pre-existing rows | 10,105.4 | 89.6 | 112.78× faster |
| cross | 3 elements | 13,198.6 | 110.3 | 119.66× faster |
| Array protocol: repr | 3 int64 elements | 14,677.4 | 119.2 | 123.13× faster |
| coplanar | 4 points | 12,657.0 | 53.8 | 235.26× faster |
| coplanar | 1,024 points | 667,443.1 | 956.7 | 697.65× faster |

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

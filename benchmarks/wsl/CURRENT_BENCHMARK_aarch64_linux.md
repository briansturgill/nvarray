# nvarray full benchmark (aarch64, linux)

**2026-12-16 09:14 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1983/1997**
Median nvarray vs NumPy: **2.40× faster** · Average nvarray vs NumPy: **3.98× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D where with reversed rows **NumPy wins** | 8 × 12 source, bool, contiguous | 1,178.0 | 4,465.5 | 3.79× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,936.0 | 9,004.0 | 3.07× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 862.8 | 2,544.4 | 2.95× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,151.5 | 26,131.0 | 2.86× slower |
| Output reuse: hypot **NumPy wins** | 512 × 3, float64 | 5,002.4 | 6,835.0 | 1.37× slower |
| greater equal **NumPy wins** | 1,024 elements | 391.6 | 503.5 | 1.29× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.4 | 63.4 | 1.10× slower |
| asarray **NumPy wins** | 1,024 elements | 56.9 | 61.4 | 1.08× slower |
| Array method: tolist.rows **NumPy wins** | 3 × 3 float64 | 190.1 | 205.1 | 1.08× slower |
| Array method: tolist **NumPy wins** | 1,024 elements | 13,819.7 | 14,651.7 | 1.06× slower |
| bitwise not **NumPy wins** | 1,024 elements | 411.1 | 434.7 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.4 | 60.4 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 56.9 | 59.4 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.5 | 50.7 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 50.8 | 50.5 | 1.01× faster |
| Array method: tolist | 3 elements | 124.8 | 122.4 | 1.02× faster |
| Arguments: array copy | 8 × 3, float64 | 144.7 | 139.7 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 70,893.7 | 68,070.6 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 204.3 | 195.4 | 1.05× faster |
| Array method: tobytes | 3 elements | 91.2 | 85.4 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 149.6 | 139.7 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 149.6 | 139.6 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 149.7 | 139.6 | 1.07× faster |
| integer greater | 1,024 elements, int64 | 342.8 | 317.3 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,837.6 | 79,892.0 | 1.09× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 979.0 | 880.5 | 1.11× faster |
| Array method: reshape | 1,024 elements | 159.5 | 142.7 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,019.9 | 910.5 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 257.8 | 229.8 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,617.2 | 63,705.5 | 1.12× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 883.0 | 785.0 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 881.0 | 783.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,632.9 | 50,899.0 | 1.13× faster |
| Array method: transpose | 1,024 elements | 183.1 | 161.2 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,170.3 | 1,025.3 | 1.14× faster |
| Array method: transpose | 3 elements | 199.6 | 169.7 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 189.5 | 159.6 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 124.8 | 104.8 | 1.19× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,178.0 | 982.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,178.0 | 982.0 | 1.20× faster |
| Array method: ravel | 1,024 elements | 109.0 | 89.8 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 169.6 | 139.7 | 1.21× faster |
| zeros | 1,024 elements | 186.9 | 153.6 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,076.0 | 881.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,076.0 | 881.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,079.1 | 883.5 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,077.0 | 881.0 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,077.0 | 880.5 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.0 | 880.5 | 1.22× faster |
| Array method: ravel | 3 elements | 109.3 | 88.7 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 736.0 | 589.0 | 1.25× faster |
| sqrt | 1,024 elements | 494.0 | 394.9 | 1.25× faster |
| Array method: reshape | 3 elements | 153.6 | 122.7 | 1.25× faster |
| float64 | scalar 3 | 107.8 | 84.8 | 1.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 883.0 | 687.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 883.0 | 687.0 | 1.29× faster |
| in-place power | 3 elements | 897.5 | 698.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.0 | 831.5 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,272.0 | 979.0 | 1.30× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,272.5 | 979.0 | 1.30× faster |
| Output reuse: isinf | 512 × 3, float64 | 409.0 | 309.4 | 1.32× faster |
| empty | 1,024 elements | 139.2 | 105.0 | 1.33× faster |
| integer abs | 1,024 elements, int64 | 420.1 | 316.5 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,174.0 | 881.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 785.0 | 589.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 785.0 | 589.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 785.0 | 589.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 979.0 | 734.5 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 999.0 | 749.5 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,174.5 | 881.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,374.0 | 1,030.5 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,175.0 | 881.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,178.0 | 883.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 979.0 | 733.5 | 1.33× faster |
| nvarray | 3 elements | 124.0 | 92.0 | 1.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,472.0 | 1,080.0 | 1.36× faster |
| Output reuse: multiply | 512 × 3, float64 | 598.5 | 439.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,472.0 | 1,079.0 | 1.36× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,079.0 | 785.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,076.5 | 783.0 | 1.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,159.0 | 1,570.0 | 1.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,077.0 | 783.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.0 | 783.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.0 | 783.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,080.0 | 785.0 | 1.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 799.0 | 1.38× faster |
| Arguments: empty like shape | 512 × 3, float64 | 339.2 | 244.3 | 1.39× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 528.6 | 379.0 | 1.39× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,374.0 | 982.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,374.0 | 982.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,374.0 | 982.0 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,370.0 | 979.0 | 1.40× faster |
| where(condition): 1d | 8 elements | 274.8 | 196.3 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,374.0 | 981.5 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,374.0 | 981.0 | 1.40× faster |
| Arguments: fromiter count | 8 Python integers | 518.7 | 369.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 6,624.0 | 4,710.0 | 1.41× faster |
| zeros | 3 elements | 123.3 | 87.6 | 1.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,034.0 | 2,153.0 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,011.1 | 7,811.8 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,199.0 | 849.5 | 1.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,178.0 | 834.0 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,069.9 | 7,826.5 | 1.41× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,611.4 | 1,845.9 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,699.0 | 1,200.0 | 1.42× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 834.0 | 589.0 | 1.42× faster |
| Output reuse: arctan | 8 × 3, float64 | 339.1 | 239.4 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,699.0 | 1,199.0 | 1.42× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 978.0 | 685.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 979.0 | 685.5 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 978.5 | 685.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 981.5 | 687.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 979.0 | 685.0 | 1.43× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 979.0 | 685.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 979.0 | 685.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 979.0 | 685.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 979.0 | 685.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 979.0 | 685.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 982.0 | 687.0 | 1.43× faster |
| empty | 3 elements | 121.1 | 84.6 | 1.43× faster |
| Output reuse: trunc | 512 × 3, float64 | 428.9 | 299.3 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,278.0 | 9,264.2 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,125.5 | 783.0 | 1.44× faster |
| Output reuse: log1p | 8 × 3, float64 | 359.1 | 249.4 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,272.0 | 881.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,272.0 | 881.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,275.0 | 883.0 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,272.0 | 880.5 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,273.0 | 881.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,273.0 | 880.5 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,273.0 | 880.5 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,273.0 | 880.0 | 1.45× faster |
| random.seed | seed value | 1,195.1 | 820.2 | 1.46× faster |
| multiply | 1,024 elements | 422.6 | 288.8 | 1.46× faster |
| nvarray | 1,024 elements | 189.0 | 128.9 | 1.47× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.0 | 734.5 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,374.0 | 932.5 | 1.47× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,370.0 | 929.5 | 1.47× faster |
| Arguments: bincount weights | 8 elements | 369.1 | 249.4 | 1.48× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 369.1 | 249.4 | 1.48× faster |
| Output reuse: sqrt | 512 × 3, float64 | 812.9 | 548.8 | 1.48× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 428.9 | 289.4 | 1.48× faster |
| mod | 3 elements | 242.6 | 162.2 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 883.0 | 589.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 883.0 | 589.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 883.0 | 589.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 883.0 | 589.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 883.0 | 589.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 883.0 | 589.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 883.0 | 589.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 883.0 | 589.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 883.0 | 589.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,174.0 | 783.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,174.0 | 783.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,174.0 | 783.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,174.0 | 783.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,174.0 | 783.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,174.0 | 783.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,174.0 | 783.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,174.0 | 783.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,177.0 | 785.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,177.0 | 785.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,523.0 | 2,349.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,027.5 | 685.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,174.5 | 783.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,174.5 | 783.0 | 1.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,349.0 | 1,566.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,174.5 | 783.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,208.0 | 1,472.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 883.5 | 589.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,524.0 | 2,349.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,468.0 | 978.5 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,472.0 | 981.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,178.0 | 785.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,178.0 | 785.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,178.0 | 785.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,178.0 | 785.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,178.0 | 785.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,178.0 | 785.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,178.0 | 785.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,178.0 | 785.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,178.0 | 785.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,178.0 | 785.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,178.0 | 785.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,178.0 | 785.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,178.0 | 785.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,178.0 | 785.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,178.0 | 785.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,178.0 | 785.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,175.0 | 783.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,175.0 | 783.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,175.0 | 783.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,175.0 | 783.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,175.0 | 783.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,175.0 | 783.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,175.0 | 783.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,175.0 | 783.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,175.0 | 783.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,175.0 | 783.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 884.0 | 589.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 883.0 | 588.0 | 1.50× faster |
| float64 | scalar 1,024 | 125.8 | 83.3 | 1.51× faster |
| Output reuse: subtract | 512 × 3, float64 | 663.3 | 439.0 | 1.51× faster |
| iterable | 1,024 elements | 113.3 | 74.9 | 1.51× faster |
| array | 3 elements | 211.7 | 139.7 | 1.52× faster |
| Output reuse: abs | 512 × 3, float64 | 453.9 | 299.4 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,572.5 | 2,349.0 | 1.52× faster |
| isnan | 1,024 elements | 313.3 | 205.5 | 1.52× faster |
| iterable | 3 elements | 112.8 | 73.9 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 362.2 | 236.8 | 1.53× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,272.0 | 831.5 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 7,047.0 | 4,600.0 | 1.53× faster |
| Array method: all | 1,024 elements | 755.0 | 492.7 | 1.53× faster |
| floor divide | 1,024 elements | 4,312.0 | 2,811.1 | 1.53× faster |
| sqrt out | 512 elements | 422.0 | 274.8 | 1.54× faster |
| integer subtract | 1,024 elements, int64 | 439.5 | 285.9 | 1.54× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 981.0 | 637.5 | 1.54× faster |
| deg2rad | 3 elements | 210.4 | 136.5 | 1.54× faster |
| random.rand | 1,024 elements | 3,763.7 | 2,440.2 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,992.0 | 3,230.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,374.0 | 884.0 | 1.55× faster |
| in-place bitwise and | 1,024 elements | 1,396.0 | 898.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,370.0 | 881.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,370.0 | 881.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,370.0 | 881.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,370.0 | 881.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,370.0 | 881.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,370.0 | 881.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,370.0 | 881.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,370.0 | 881.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,370.0 | 881.0 | 1.56× faster |
| Output reuse: floor | 8 × 3, float64 | 279.3 | 179.6 | 1.56× faster |
| Output reuse: signbit | 8 × 3, float64 | 279.3 | 179.6 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,374.0 | 883.5 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,370.0 | 880.5 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,370.0 | 880.5 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,374.0 | 883.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,374.1 | 883.0 | 1.56× faster |
| greater | 1,024 elements | 372.3 | 239.2 | 1.56× faster |
| expm1 | 3 elements | 207.6 | 133.2 | 1.56× faster |
| radians | 3 elements | 208.1 | 133.5 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,226.5 | 785.0 | 1.56× faster |
| remainder | 3 elements | 242.1 | 154.8 | 1.56× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 608.5 | 389.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.0 | 685.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.0 | 685.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.0 | 685.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.0 | 685.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.0 | 685.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.0 | 685.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.0 | 685.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.0 | 685.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,306.0 | 2,741.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,077.0 | 685.5 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,077.0 | 685.5 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.5 | 685.0 | 1.57× faster |
| in-place floor divide | 3 elements | 1,097.0 | 698.0 | 1.57× faster |
| in-place bitwise xor | 3 elements | 1,097.0 | 698.0 | 1.57× faster |
| in-place left shift | 3 elements | 1,097.0 | 698.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,080.0 | 687.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,080.0 | 687.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.0 | 685.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.0 | 685.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.0 | 685.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.0 | 685.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.0 | 685.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.0 | 685.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.0 | 685.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,077.0 | 685.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.0 | 685.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.0 | 685.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.0 | 685.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,077.0 | 685.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.0 | 685.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,077.0 | 685.0 | 1.57× faster |
| in-place mod | 3 elements | 1,098.0 | 698.0 | 1.57× faster |
| in-place bitwise and | 3 elements | 1,098.0 | 698.0 | 1.57× faster |
| in-place bitwise or | 3 elements | 1,098.0 | 698.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,080.0 | 686.5 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,012.0 | 1,276.0 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 384.7 | 243.9 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,936.0 | 1,860.0 | 1.58× faster |
| sin out | 8 elements | 294.4 | 186.4 | 1.58× faster |
| integer less | 1,024 elements, int64 | 386.1 | 244.4 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,528.0 | 7,928.0 | 1.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 488.8 | 309.3 | 1.58× faster |
| less equal | 1,024 elements | 383.4 | 242.4 | 1.58× faster |
| Output reuse: negative | 8 × 3, float64 | 284.3 | 179.6 | 1.58× faster |
| arctan | 3 elements | 207.1 | 130.7 | 1.58× faster |
| Output reuse: cos | 8 × 3, float64 | 349.1 | 219.5 | 1.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 6,869.5 | 4,318.0 | 1.59× faster |
| frombuffer.writable | 1,024 elements | 157.7 | 98.8 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,174.0 | 734.5 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,570.0 | 982.0 | 1.60× faster |
| Output reuse: clip | 512 × 3, float64 | 1,611.4 | 1,007.8 | 1.60× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,174.0 | 734.0 | 1.60× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,177.5 | 736.0 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 2,369.3 | 1,480.5 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,570.0 | 981.0 | 1.60× faster |
| Output reuse: isfinite | 8 × 3, float64 | 289.3 | 179.6 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,061.0 | 1,276.0 | 1.62× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 419.0 | 259.3 | 1.62× faster |
| less | 1,024 elements | 391.5 | 242.2 | 1.62× faster |
| trunc | 3 elements | 244.5 | 151.2 | 1.62× faster |
| bitwise or | 1,024 elements | 468.9 | 289.8 | 1.62× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,741.0 | 3,547.7 | 1.62× faster |
| integer multiply | 1,024 elements, int64 | 592.2 | 365.7 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 381.4 | 235.4 | 1.62× faster |
| rint | 1,024 elements | 365.3 | 225.1 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,025.0 | 4,942.5 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,275.0 | 785.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,275.0 | 785.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,275.0 | 785.0 | 1.62× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,276.0 | 785.5 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,272.0 | 783.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,272.0 | 783.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,272.0 | 783.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,275.5 | 785.0 | 1.62× faster |
| in-place power | 1,024 elements | 1,297.0 | 798.0 | 1.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,276.0 | 785.0 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,276.0 | 785.0 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,276.0 | 785.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,276.0 | 785.0 | 1.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,276.0 | 785.0 | 1.63× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,273.0 | 783.0 | 1.63× faster |
| Array method: copy | 3 elements | 165.6 | 101.8 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 349.1 | 214.6 | 1.63× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 799.0 | 1.63× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 799.0 | 1.63× faster |
| integer operator.multiply | 1,024 elements, int64 | 604.8 | 371.7 | 1.63× faster |
| integer operator.less | 1,024 elements, int64 | 409.7 | 251.3 | 1.63× faster |
| arctan | 1,024 elements | 3,335.6 | 2,045.6 | 1.63× faster |
| Output reuse: divmod | 8 × 3, float64 | 718.2 | 439.0 | 1.64× faster |
| Output reuse: degrees | 8 × 3, float64 | 294.3 | 179.6 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,025.0 | 4,894.0 | 1.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,251.0 | 1,370.0 | 1.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,125.5 | 685.0 | 1.64× faster |
| log2 | 3 elements | 214.0 | 130.2 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 401.2 | 243.8 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,740.0 | 1,664.0 | 1.65× faster |
| in-place bitwise or | 1,024 elements | 1,396.0 | 847.5 | 1.65× faster |
| in-place bitwise xor | 1,024 elements | 1,396.0 | 847.5 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,370.0 | 831.5 | 1.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,371.0 | 832.0 | 1.65× faster |
| Output reuse: concatenate | 8 × 3, float64 | 608.5 | 369.2 | 1.65× faster |
| fromiter | 3 elements | 416.9 | 252.7 | 1.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,668.0 | 6,459.5 | 1.65× faster |
| integer operator.subtract | 1,024 elements, int64 | 470.1 | 284.3 | 1.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,349.0 | 1,419.0 | 1.66× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 413.9 | 249.4 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,123.0 | 4,894.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,124.0 | 4,894.0 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 408.3 | 245.6 | 1.66× faster |
| Arguments: bincount weights | 512 elements | 962.6 | 578.6 | 1.66× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 981.0 | 589.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 981.0 | 589.0 | 1.67× faster |
| Output reuse: floor | 512 × 3, float64 | 498.8 | 299.4 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,468.0 | 881.0 | 1.67× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 798.0 | 478.8 | 1.67× faster |
| bitwise and | 1,024 elements | 477.2 | 286.3 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,472.0 | 883.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,472.0 | 883.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,472.0 | 883.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,472.0 | 883.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 982.0 | 589.0 | 1.67× faster |
| fabs | 3 elements | 239.0 | 143.2 | 1.67× faster |
| Array method: flatten | 3 elements | 169.4 | 101.3 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 359.1 | 214.4 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,797.0 | 1,668.0 | 1.68× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,987.4 | 2,968.5 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,061.0 | 1,226.5 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 738.1 | 439.0 | 1.68× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 369.1 | 219.5 | 1.68× faster |
| Array method: flatten | 1,024 elements | 319.1 | 189.1 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,650.0 | 1,570.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,650.0 | 1,570.0 | 1.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,643.0 | 1,565.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.0 | 636.5 | 1.69× faster |
| Output reuse: radians | 8 × 3, float64 | 329.2 | 194.5 | 1.69× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,648.8 | 971.5 | 1.70× faster |
| Output reuse: ceil | 512 × 3, float64 | 508.7 | 299.3 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,669.0 | 981.0 | 1.70× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 184.1 | 108.2 | 1.70× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,845.7 | 2,259.3 | 1.70× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,519.0 | 10,276.5 | 1.70× faster |
| Output reuse: isfinite | 512 × 3, float64 | 468.8 | 274.4 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,174.0 | 686.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,174.0 | 685.5 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,174.0 | 685.5 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,174.0 | 685.5 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,174.0 | 685.5 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,175.0 | 686.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,174.5 | 685.5 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,174.0 | 685.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,174.0 | 685.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,174.0 | 685.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,175.0 | 685.5 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,174.5 | 685.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,349.0 | 1,370.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,174.5 | 685.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,178.0 | 687.0 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,178.0 | 687.0 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,178.0 | 687.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,178.0 | 687.0 | 1.71× faster |
| divide | 3 elements | 230.8 | 134.6 | 1.71× faster |
| in-place right shift | 3 elements | 1,197.0 | 698.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,175.0 | 685.0 | 1.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,175.0 | 685.0 | 1.72× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,175.0 | 685.0 | 1.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,175.0 | 685.0 | 1.72× faster |
| floor divide | 3 elements | 240.4 | 139.8 | 1.72× faster |
| Output reuse: signbit | 512 × 3, float64 | 369.1 | 214.5 | 1.72× faster |
| integer not equal | 1,024 elements, int64 | 415.3 | 241.1 | 1.72× faster |
| arcsinh | 3 elements | 253.5 | 146.7 | 1.73× faster |
| integer add | 3 elements, int64 | 234.6 | 135.7 | 1.73× faster |
| bitwise xor | 1,024 elements | 474.1 | 273.8 | 1.73× faster |
| not equal | 1,024 elements | 423.1 | 244.3 | 1.73× faster |
| true divide | 3 elements | 231.6 | 133.7 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,545.0 | 1,468.0 | 1.73× faster |
| Output reuse: add | 512 × 3, float64 | 658.4 | 379.2 | 1.74× faster |
| Output reuse: expm1 | 8 × 3, float64 | 364.1 | 209.5 | 1.74× faster |
| sinh | 3 elements | 250.0 | 143.7 | 1.74× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 538.7 | 309.3 | 1.74× faster |
| integer operator.equal | 1,024 elements, int64 | 401.6 | 230.5 | 1.74× faster |
| concatenate | 1,024 elements | 663.5 | 380.2 | 1.75× faster |
| Output reuse: square | 8 × 3, float64 | 279.3 | 159.7 | 1.75× faster |
| Output reuse: logical not | 8 × 3, float64 | 279.3 | 159.7 | 1.75× faster |
| sqrt out | 8 elements | 274.8 | 157.1 | 1.75× faster |
| in-place right shift | 1,024 elements | 1,396.0 | 798.0 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 523.6 | 299.3 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,061.0 | 1,178.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,055.0 | 1,174.5 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,370.0 | 783.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,370.0 | 783.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,370.0 | 783.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 1,396.5 | 798.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 279.3 | 159.6 | 1.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 279.3 | 159.6 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 485.3 | 277.3 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,374.0 | 785.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,374.0 | 785.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,374.1 | 785.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,371.0 | 783.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 799.5 | 1.75× faster |
| integer operator.greater | 1,024 elements, int64 | 405.7 | 230.7 | 1.76× faster |
| degrees | 3 elements | 208.3 | 118.4 | 1.76× faster |
| subtract | 1,024 elements | 410.6 | 232.9 | 1.76× faster |
| Arguments: astype dtype | 512 × 3, float64 | 518.7 | 294.2 | 1.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,936.5 | 1,664.0 | 1.76× faster |
| rad2deg | 3 elements | 210.0 | 118.9 | 1.77× faster |
| logical xor | 3 elements | 225.0 | 127.3 | 1.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,251.0 | 1,273.0 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,251.5 | 1,273.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,251.0 | 1,272.5 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,258.0 | 1,276.0 | 1.77× faster |
| log10 | 3 elements | 243.0 | 136.7 | 1.78× faster |
| trunc | 1,024 elements | 402.2 | 226.1 | 1.78× faster |
| integer subtract | 3 elements, int64 | 216.0 | 121.4 | 1.78× faster |
| ndim | 1,024 elements | 161.7 | 90.8 | 1.78× faster |
| equal | 1,024 elements | 389.6 | 218.7 | 1.78× faster |
| integer minimum | 1,024 elements, int64 | 417.5 | 233.9 | 1.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,223.5 | 685.0 | 1.79× faster |
| true divide | 1,024 elements | 442.7 | 247.5 | 1.79× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,327.0 | 1,859.0 | 1.79× faster |
| integer maximum | 1,024 elements, int64 | 417.9 | 233.2 | 1.79× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 498.7 | 278.0 | 1.79× faster |
| integer multiply | 3 elements, int64 | 232.9 | 129.5 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,650.0 | 1,472.0 | 1.80× faster |
| Array method: copy | 1,024 elements | 323.6 | 179.5 | 1.80× faster |
| arcsin | 3 elements | 243.5 | 134.7 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,319.0 | 4,600.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,319.0 | 4,600.0 | 1.81× faster |
| ndim | 3 elements | 162.7 | 89.8 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,846.0 | 1,570.0 | 1.81× faster |
| divide | 1,024 elements | 455.5 | 250.9 | 1.82× faster |
| log1p | 3 elements | 245.5 | 135.2 | 1.82× faster |
| signbit | 3 elements | 211.0 | 116.2 | 1.82× faster |
| Output reuse: fmax | 8 × 3, float64 | 399.0 | 219.5 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 399.0 | 219.4 | 1.82× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 399.0 | 219.4 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,368.5 | 4,600.0 | 1.82× faster |
| arctan2 | 3 elements | 245.7 | 134.9 | 1.82× faster |
| integer greater equal | 3 elements, int64 | 212.6 | 116.7 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,034.0 | 1,663.0 | 1.82× faster |
| isfinite | 3 elements | 215.0 | 117.7 | 1.83× faster |
| Output reuse: fmin | 512 × 3, float64 | 748.1 | 409.1 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,417.0 | 4,600.0 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 538.7 | 294.4 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.0 | 588.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.0 | 588.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 434.0 | 237.0 | 1.83× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 318.3 | 173.8 | 1.83× faster |
| Output reuse: invert | 8 × 3, int64 | 329.2 | 179.6 | 1.83× faster |
| where(condition): 2d | 8 × 2 | 431.8 | 235.5 | 1.83× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,080.0 | 589.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,080.0 | 589.0 | 1.83× faster |
| unique: return counts | 512 elements | 6,011.0 | 3,268.0 | 1.84× faster |
| Output reuse: fmax | 512 × 3, float64 | 753.1 | 409.1 | 1.84× faster |
| exp | 3 elements | 238.0 | 129.2 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,435.0 | 1,864.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 2,495.5 | 1.84× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,741.0 | 3,111.0 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,355.0 | 1,276.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,175.0 | 636.5 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 922.6 | 498.7 | 1.85× faster |
| operator.divmod | 3 elements | 554.2 | 299.4 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 867.8 | 468.8 | 1.85× faster |
| Output reuse: square | 512 × 3, float64 | 498.7 | 269.4 | 1.85× faster |
| add | 1,024 elements | 402.4 | 217.3 | 1.85× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 498.7 | 269.3 | 1.85× faster |
| Array protocol: pickle | 3 int64 elements | 3,660.2 | 1,975.2 | 1.85× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,272.0 | 686.0 | 1.85× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,272.0 | 685.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,544.0 | 1,370.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,272.0 | 685.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,272.0 | 685.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,272.0 | 685.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,272.0 | 685.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,272.0 | 685.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,272.0 | 685.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,544.5 | 1,370.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,276.0 | 687.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,276.0 | 687.0 | 1.86× faster |
| empty like | 3 elements | 182.6 | 98.3 | 1.86× faster |
| log | 3 elements | 240.0 | 129.2 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,545.0 | 1,370.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,642.5 | 1,419.5 | 1.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,059.9 | 569.2 | 1.86× faster |
| Array method: min | 1,024 elements | 435.6 | 233.7 | 1.86× faster |
| Arguments: take clip | 512 × 3, float64 | 1,915.2 | 1,027.4 | 1.86× faster |
| fmin | 1,024 elements | 454.1 | 243.5 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,746.5 | 2,545.0 | 1.87× faster |
| operator.xor | 1,024 elements | 486.5 | 260.8 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 279.3 | 149.7 | 1.87× faster |
| logical and | 3 elements | 219.9 | 117.7 | 1.87× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 708.2 | 379.0 | 1.87× faster |
| arcsinh | 1,024 elements | 6,502.0 | 3,473.3 | 1.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,508.5 | 3,474.5 | 1.87× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,017.0 | 6,949.0 | 1.87× faster |
| integer negative | 1,024 elements, int64 | 349.8 | 186.6 | 1.87× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,472.0 | 785.0 | 1.88× faster |
| Arguments: transpose axes | 512 × 3, float64 | 458.9 | 244.3 | 1.88× faster |
| Array method: max | 1,024 elements | 433.1 | 230.5 | 1.88× faster |
| Array method: astype | 3 elements | 212.6 | 113.0 | 1.88× faster |
| square | 1,024 elements | 385.7 | 205.0 | 1.88× faster |
| Output reuse: exp | 512 × 3, float64 | 4,638.3 | 2,464.6 | 1.88× faster |
| right shift | 3 elements | 229.1 | 121.4 | 1.89× faster |
| random.uniform | 1,024 elements | 4,721.8 | 2,501.4 | 1.89× faster |
| Output reuse: isinf | 8 × 3, float64 | 339.2 | 179.6 | 1.89× faster |
| logical or | 3 elements | 238.6 | 126.2 | 1.89× faster |
| integer remainder | 3 elements, int64 | 208.4 | 110.2 | 1.89× faster |
| isinf | 1,024 elements | 369.2 | 195.1 | 1.89× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,593.5 | 1,370.5 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 887.8 | 468.8 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 359.1 | 189.6 | 1.89× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,860.0 | 978.0 | 1.90× faster |
| Output reuse: subtract | 8 × 3, float64 | 389.0 | 204.5 | 1.90× faster |
| Output reuse: rint | 512 × 3, float64 | 503.7 | 264.4 | 1.91× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 818.2 | 429.0 | 1.91× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 818.2 | 429.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,061.0 | 1,080.0 | 1.91× faster |
| hypot | 3 elements | 231.3 | 121.1 | 1.91× faster |
| Output reuse: maximum | 512 × 3, float64 | 857.8 | 449.1 | 1.91× faster |
| logical and | 1,024 elements | 733.9 | 384.0 | 1.91× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 438.9 | 229.5 | 1.91× faster |
| Output reuse: vecdot | 8 × 3, float64 | 553.6 | 289.4 | 1.91× faster |
| fmin.different | 1,024 elements | 424.2 | 221.6 | 1.91× faster |
| copy | 1,024 elements | 462.6 | 241.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,251.0 | 1,175.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,128.5 | 589.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,257.0 | 1,178.0 | 1.92× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,128.5 | 589.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,251.0 | 1,174.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,257.0 | 1,177.0 | 1.92× faster |
| maximum | 1,024 elements | 420.1 | 219.0 | 1.92× faster |
| exp | 1,024 elements | 3,132.0 | 1,632.4 | 1.92× faster |
| minimum | 1,024 elements | 421.0 | 219.0 | 1.92× faster |
| where(condition): 1d | 512 elements | 981.4 | 510.3 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,447.0 | 1,272.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,447.0 | 1,272.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,447.0 | 1,272.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,544.0 | 1,321.5 | 1.93× faster |
| integer power | 3 elements, int64 | 234.6 | 121.7 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,642.0 | 1,370.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,643.0 | 1,370.5 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,643.0 | 1,370.5 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,650.0 | 1,374.0 | 1.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,642.5 | 1,370.0 | 1.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,643.0 | 1,370.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,643.0 | 1,370.0 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 289.2 | 149.7 | 1.93× faster |
| Arguments: tobytes order | 512 × 3, float64 | 713.2 | 369.1 | 1.93× faster |
| Output reuse: fabs | 8 × 3, float64 | 289.3 | 149.7 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,034.0 | 1,565.5 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,517.5 | 783.0 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 339.1 | 174.7 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,230.0 | 1,664.0 | 1.94× faster |
| integer pow | 3 elements, int64 | 236.8 | 121.8 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 239.0 | 122.8 | 1.95× faster |
| Array method: astype | 1,024 elements | 412.1 | 211.5 | 1.95× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,913.5 | 981.0 | 1.95× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,246.3 | 637.9 | 1.95× faster |
| cos | 3 elements | 198.4 | 101.5 | 1.95× faster |
| Output reuse: sinh | 8 × 3, float64 | 468.8 | 239.4 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,591.0 | 4,893.0 | 1.96× faster |
| 2D vector component-wise division | pre-existing rows | 250.9 | 127.8 | 1.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,059.9 | 539.8 | 1.96× faster |
| bitwise xor | 3 elements | 226.8 | 115.5 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,691.5 | 1,370.0 | 1.96× faster |
| Output reuse: not equal | 512 × 3, float64 | 588.5 | 299.3 | 1.97× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,256.8 | 638.4 | 1.97× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,521.1 | 2,803.8 | 1.97× faster |
| integer operator.subtract | 3 elements, int64 | 230.0 | 116.7 | 1.97× faster |
| indices | 32 × 32 | 2,286.1 | 1,157.3 | 1.98× faster |
| signbit | 1,024 elements | 324.3 | 164.1 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,136.9 | 3,607.0 | 1.98× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,089.6 | 5,088.8 | 1.98× faster |
| integer equal | 3 elements, int64 | 232.5 | 117.2 | 1.98× faster |
| 3D vector component-wise division | pre-existing rows | 252.5 | 127.2 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,368.0 | 4,209.0 | 1.99× faster |
| isscalar | 3 elements | 503.0 | 253.0 | 1.99× faster |
| column stack | 1,024 elements | 1,674.3 | 841.1 | 1.99× faster |
| isfinite | 1,024 elements | 349.7 | 175.6 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 231.8 | 116.1 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,957.0 | 979.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,957.0 | 979.0 | 2.00× faster |
| tan | 3 elements | 207.3 | 103.7 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,355.0 | 1,178.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,355.0 | 1,178.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,373.5 | 687.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,080.5 | 5,040.5 | 2.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,958.0 | 979.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,958.0 | 979.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,055.0 | 1,027.5 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,957.0 | 978.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,370.0 | 685.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,643.0 | 1,321.5 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,132.0 | 1,566.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,936.0 | 1,468.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,396.0 | 4,698.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,544.0 | 1,272.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,643.0 | 1,321.5 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,643.0 | 1,321.5 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,374.0 | 687.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,374.0 | 687.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,570.0 | 785.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,374.0 | 687.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,374.0 | 687.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,374.0 | 687.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,178.0 | 589.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,178.0 | 589.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,613.0 | 4,306.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,222.0 | 4,110.5 | 2.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,544.5 | 1,272.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,957.5 | 978.5 | 2.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,957.0 | 978.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,957.0 | 978.0 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,957.0 | 978.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,153.5 | 1,076.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,958.0 | 978.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,958.0 | 978.0 | 2.00× faster |
| copy | 3 elements | 299.9 | 149.7 | 2.00× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,503.7 | 1,246.9 | 2.01× faster |
| expm1 | 1,024 elements | 3,640.0 | 1,808.0 | 2.01× faster |
| integer operator.multiply | 3 elements, int64 | 255.0 | 126.4 | 2.02× faster |
| integer operator.add | 3 elements, int64 | 260.4 | 129.0 | 2.02× faster |
| integer minimum | 3 elements, int64 | 234.9 | 116.1 | 2.02× faster |
| integer divmod | 3 elements, int64 | 556.1 | 274.3 | 2.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 608.5 | 299.3 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,593.5 | 1,272.0 | 2.04× faster |
| sin | 3 elements | 215.2 | 105.5 | 2.04× faster |
| bitwise and | 3 elements | 235.6 | 115.4 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 4,502.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 4,502.0 | 2.04× faster |
| Output reuse: log10 | 8 × 3, float64 | 448.9 | 219.5 | 2.05× faster |
| concatenate | 3 elements | 378.7 | 185.1 | 2.05× faster |
| square | 3 elements | 239.0 | 116.7 | 2.05× faster |
| Output reuse: minimum | 8 × 3, float64 | 409.0 | 199.6 | 2.05× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,006.5 | 979.0 | 2.05× faster |
| isscalar | 1,024 elements | 533.0 | 260.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,915.0 | 1,908.5 | 2.05× faster |
| rint | 3 elements | 235.5 | 114.8 | 2.05× faster |
| log1p | 1,024 elements | 4,731.9 | 2,306.6 | 2.05× faster |
| Output reuse: exp | 8 × 3, float64 | 389.0 | 189.5 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,702.0 | 6,655.0 | 2.06× faster |
| less | 3 elements | 234.4 | 113.7 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,229.0 | 1,566.0 | 2.06× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,246.0 | 7,878.5 | 2.06× faster |
| Output reuse: equal | 512 × 3, float64 | 618.5 | 299.4 | 2.07× faster |
| Output reuse: greater | 512 × 3, float64 | 618.4 | 299.3 | 2.07× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,595.8 | 1,256.2 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,034.0 | 1,468.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,034.0 | 1,468.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,034.0 | 1,468.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,034.0 | 1,468.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,034.0 | 1,468.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,034.0 | 1,468.0 | 2.07× faster |
| Arguments: astype dtype | 8 × 3, float64 | 289.2 | 139.7 | 2.07× faster |
| sign | 1,024 elements | 679.0 | 327.2 | 2.08× faster |
| minimum | 3 elements | 238.2 | 114.7 | 2.08× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,642.0 | 1,272.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,642.5 | 1,272.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,642.5 | 1,272.0 | 2.08× faster |
| empty like | 1,024 elements | 211.5 | 101.8 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,643.0 | 1,272.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,643.0 | 1,272.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,643.0 | 1,272.0 | 2.08× faster |
| Output reuse: invert | 512 × 3, int64 | 518.8 | 249.5 | 2.08× faster |
| greater | 3 elements | 241.0 | 115.8 | 2.08× faster |
| negative | 1,024 elements | 365.2 | 175.4 | 2.08× faster |
| abs | 1,024 elements | 359.5 | 172.6 | 2.08× faster |
| isnan | 3 elements | 208.0 | 99.8 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,447.0 | 1,174.0 | 2.08× faster |
| maximum | 3 elements | 237.6 | 113.9 | 2.09× faster |
| fmax | 1,024 elements | 438.7 | 210.1 | 2.09× faster |
| integer absolute | 3 elements, int64 | 198.0 | 94.7 | 2.09× faster |
| logical or | 1,024 elements | 745.6 | 356.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,251.0 | 1,076.0 | 2.09× faster |
| Output reuse: sign | 8 × 3, float64 | 334.1 | 159.6 | 2.09× faster |
| floor | 1,024 elements | 367.0 | 175.1 | 2.10× faster |
| equal | 3 elements | 237.5 | 113.3 | 2.10× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.3 | 2,773.9 | 2.10× faster |
| integer mod | 3 elements, int64 | 237.2 | 113.0 | 2.10× faster |
| integer add | 1,024 elements, int64 | 460.5 | 219.3 | 2.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 399.0 | 189.6 | 2.10× faster |
| Output reuse: greater equal | 8 × 3, float64 | 399.0 | 189.6 | 2.10× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,957.0 | 929.5 | 2.11× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 399.0 | 189.5 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 254.8 | 121.0 | 2.11× faster |
| fmax | 3 elements | 241.0 | 114.3 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,860.0 | 881.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,860.0 | 881.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,859.0 | 880.5 | 2.11× faster |
| frombuffer | 3 elements | 188.6 | 89.3 | 2.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,860.0 | 880.5 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,102.0 | 4,306.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,523.0 | 1,663.0 | 2.12× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,219.4 | 1,047.4 | 2.12× faster |
| integer maximum | 3 elements, int64 | 241.0 | 113.6 | 2.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,327.5 | 1,566.0 | 2.12× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,346.0 | 4,398.0 | 2.13× faster |
| right shift | 1,024 elements | 534.7 | 251.1 | 2.13× faster |
| bitwise or | 3 elements | 242.2 | 113.7 | 2.13× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 977.5 | 458.8 | 2.13× faster |
| integer greater | 3 elements, int64 | 239.7 | 112.5 | 2.13× faster |
| bitwise invert | 3 elements | 193.5 | 90.8 | 2.13× faster |
| Output reuse: log | 8 × 3, float64 | 404.0 | 189.5 | 2.13× faster |
| size | 3 elements | 200.1 | 93.8 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,132.0 | 1,468.0 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,132.0 | 1,468.0 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,132.0 | 1,468.0 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,132.0 | 1,468.0 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,132.0 | 1,468.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,132.0 | 1,468.0 | 2.13× faster |
| greater equal | 3 elements | 240.5 | 112.7 | 2.13× faster |
| integer less | 3 elements, int64 | 238.2 | 111.6 | 2.13× faster |
| Output reuse: less | 512 × 3, float64 | 628.4 | 294.4 | 2.13× faster |
| operator.floordiv | 3 elements | 249.1 | 116.7 | 2.13× faster |
| arccos | 3 elements | 213.3 | 99.9 | 2.14× faster |
| Output reuse: fmin | 8 × 3, float64 | 468.8 | 219.5 | 2.14× faster |
| absolute | 1,024 elements | 368.2 | 172.0 | 2.14× faster |
| Output reuse: copysign | 8 × 3, float64 | 448.9 | 209.6 | 2.14× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,416.5 | 2,061.0 | 2.14× faster |
| integer not equal | 3 elements, int64 | 235.2 | 109.6 | 2.15× faster |
| integer less equal | 3 elements, int64 | 239.3 | 111.3 | 2.15× faster |
| integer operator.negative | 1,024 elements, int64 | 395.3 | 183.8 | 2.15× faster |
| Output reuse: sign | 512 × 3, float64 | 987.5 | 458.9 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,741.0 | 1,273.0 | 2.15× faster |
| operator.right shift | 3 elements | 256.7 | 119.2 | 2.15× faster |
| Output reuse: arcsin | 8 × 3, float64 | 418.9 | 194.5 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,740.0 | 1,272.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,740.5 | 1,272.0 | 2.15× faster |
| sign | 3 elements | 213.3 | 99.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,741.0 | 1,272.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,741.0 | 1,272.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,741.0 | 1,272.0 | 2.15× faster |
| integer negative | 3 elements, int64 | 211.2 | 98.0 | 2.16× faster |
| positive | 3 elements | 201.4 | 93.4 | 2.16× faster |
| logical not | 1,024 elements | 655.9 | 304.0 | 2.16× faster |
| isinf | 3 elements | 212.5 | 98.3 | 2.16× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,272.0 | 588.0 | 2.16× faster |
| not equal | 3 elements | 244.5 | 113.0 | 2.16× faster |
| invert | 3 elements | 207.9 | 96.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 389.0 | 179.6 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,276.0 | 589.0 | 2.17× faster |
| integer positive | 3 elements, int64 | 209.5 | 96.7 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,181.0 | 1,468.0 | 2.17× faster |
| bool | scalar 1,024 | 166.7 | 76.9 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,545.0 | 1,174.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,552.0 | 1,177.0 | 2.17× faster |
| atleast 1d | 1,024 elements | 204.6 | 94.3 | 2.17× faster |
| operator.left shift | 3 elements | 253.5 | 116.6 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 17,911.0 | 8,221.5 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,355.0 | 1,080.0 | 2.18× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,501.2 | 688.3 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,396.0 | 4,306.5 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,355.0 | 1,079.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,425.5 | 1,566.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,435.0 | 1,570.0 | 2.19× faster |
| Output reuse: cos | 512 × 3, float64 | 5,526.1 | 2,524.4 | 2.19× faster |
| interp.periodic | 1,024 elements | 22,044.0 | 10,065.6 | 2.19× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,789.5 | 1,273.0 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 458.9 | 209.4 | 2.19× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.6 | 706.6 | 2.19× faster |
| sum method: out | 8 × 4 × 3, float64 | 883.3 | 402.3 | 2.20× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,402.5 | 5,187.0 | 2.20× faster |
| Output reuse: abs | 8 × 3, float64 | 329.2 | 149.7 | 2.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,153.0 | 979.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,153.0 | 979.0 | 2.20× faster |
| Output reuse: floor divide | 8 × 3, float64 | 548.6 | 249.4 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,153.5 | 979.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,230.0 | 1,468.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,230.0 | 1,468.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,230.0 | 1,468.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,153.5 | 978.5 | 2.20× faster |
| operator.xor | 3 elements | 253.9 | 115.3 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,570.0 | 4,795.5 | 2.20× faster |
| integer abs | 3 elements, int64 | 211.1 | 95.7 | 2.21× faster |
| bincount | 3 elements | 240.0 | 108.8 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,132.0 | 1,419.0 | 2.21× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.5 | 1,178.0 | 2.21× faster |
| Output reuse: tan | 8 × 3, float64 | 418.9 | 189.6 | 2.21× faster |
| Output reuse: sin | 8 × 3, float64 | 418.9 | 189.5 | 2.21× faster |
| frombuffer.writable | 3 elements | 187.6 | 84.8 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 258.9 | 117.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,034.0 | 1,370.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,034.0 | 1,370.0 | 2.21× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,957.0 | 881.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,957.0 | 881.0 | 2.22× faster |
| 2D vector absolute value | pre-existing rows | 208.7 | 93.9 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,957.5 | 880.5 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,958.0 | 880.5 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,957.0 | 880.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,957.5 | 880.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,958.0 | 880.0 | 2.23× faster |
| operator.right shift | 1,024 elements | 557.7 | 250.2 | 2.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,472.0 | 4,697.0 | 2.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,677.0 | 2,545.0 | 2.23× faster |
| left shift | 1,024 elements | 457.0 | 204.6 | 2.23× faster |
| Output reuse: add | 8 × 3, float64 | 468.8 | 209.6 | 2.24× faster |
| Output reuse: hypot | 8 × 3, float64 | 468.8 | 209.5 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,748.0 | 1,226.5 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,102.0 | 4,062.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,563.5 | 3,817.0 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 262.0 | 116.7 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,083.0 | 1,371.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,643.0 | 1,175.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,650.0 | 1,177.9 | 2.25× faster |
| Output reuse: remainder | 8 × 3, float64 | 538.6 | 239.4 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,523.5 | 1,566.0 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,091.5 | 1,374.0 | 2.25× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 808.2 | 359.2 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,010.5 | 4,893.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,643.0 | 1,174.5 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,762.0 | 783.0 | 2.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,642.5 | 1,174.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,767.0 | 785.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,767.0 | 785.0 | 2.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,643.0 | 1,174.0 | 2.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,202.5 | 978.0 | 2.25× faster |
| size | 1,024 elements | 200.1 | 88.8 | 2.25× faster |
| logical not | 3 elements | 212.5 | 94.3 | 2.25× faster |
| bitwise not | 3 elements | 212.7 | 94.3 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,934.0 | 4,404.0 | 2.26× faster |
| shape | 3 elements | 166.7 | 73.9 | 2.26× faster |
| atleast 2d | 1,024 elements | 377.2 | 167.1 | 2.26× faster |
| copysign | 1,024 elements | 692.2 | 306.4 | 2.26× faster |
| integer operator.less | 3 elements, int64 | 258.5 | 114.4 | 2.26× faster |
| sqrt | 3 elements | 207.7 | 91.9 | 2.26× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,544.5 | 1,125.5 | 2.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,545.0 | 1,125.5 | 2.26× faster |
| integer absolute | 1,024 elements, int64 | 423.0 | 186.9 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 254.7 | 112.5 | 2.26× faster |
| Arguments: reshape copy | 8 × 3, float64 | 768.1 | 339.2 | 2.26× faster |
| Output reuse: ceil | 8 × 3, float64 | 339.1 | 149.7 | 2.27× faster |
| Output reuse: isnan | 8 × 3, float64 | 339.1 | 149.7 | 2.27× faster |
| integer operator.equal | 3 elements, int64 | 255.0 | 112.5 | 2.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,328.0 | 1,468.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,328.0 | 1,468.0 | 2.27× faster |
| copysign | 3 elements | 261.5 | 115.3 | 2.27× faster |
| Output reuse: maximum | 8 × 3, float64 | 463.9 | 204.5 | 2.27× faster |
| integer operator.not equal | 3 elements, int64 | 253.1 | 111.5 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 255.3 | 112.4 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,447.0 | 1,077.0 | 2.27× faster |
| operator.left shift | 1,024 elements | 526.6 | 231.7 | 2.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,447.0 | 1,076.0 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 255.6 | 112.3 | 2.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,279.2 | 997.5 | 2.28× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,570.0 | 687.0 | 2.29× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,436.4 | 628.4 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,132.0 | 1,370.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,383.0 | 2,349.0 | 2.29× faster |
| count nonzero | 3 elements | 190.1 | 82.8 | 2.30× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,386.5 | 603.5 | 2.30× faster |
| arange | 3 elements | 257.7 | 112.1 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,251.0 | 979.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,251.0 | 979.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,251.0 | 979.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,251.0 | 978.5 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,251.0 | 978.5 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,251.5 | 978.5 | 2.30× faster |
| result type | 1,024 elements | 159.5 | 69.3 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,251.0 | 978.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,251.0 | 978.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,944.0 | 1,276.0 | 2.31× faster |
| integer operator.less equal | 3 elements, int64 | 262.1 | 113.5 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,494.0 | 4,111.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,631.0 | 1,571.0 | 2.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,621.0 | 1,566.0 | 2.31× faster |
| left shift | 3 elements | 243.1 | 105.1 | 2.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,540.0 | 7,145.0 | 2.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,153.0 | 929.5 | 2.32× faster |
| 3D vector absolute value | pre-existing rows | 213.1 | 92.0 | 2.32× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,531.1 | 658.4 | 2.33× faster |
| atleast 1d | 3 elements | 205.5 | 88.3 | 2.33× faster |
| nonzero | 3 elements | 411.7 | 176.7 | 2.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,055.0 | 881.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,055.0 | 881.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,374.0 | 589.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,374.0 | 589.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,740.0 | 1,174.5 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,055.5 | 881.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,060.5 | 883.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,056.0 | 881.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,056.0 | 881.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,056.0 | 881.0 | 2.33× faster |
| Array method: min | 3 elements | 347.8 | 149.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,741.0 | 1,174.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,741.0 | 1,174.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,206.5 | 4,796.0 | 2.34× faster |
| negative | 3 elements | 213.0 | 91.1 | 2.34× faster |
| operator.divmod | 1,024 elements | 1,856.6 | 793.9 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,081.0 | 4,306.0 | 2.34× faster |
| unravel index | 3 elements | 509.5 | 217.6 | 2.34× faster |
| integer operator.positive | 3 elements, int64 | 221.1 | 94.3 | 2.34× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,399.0 | 1,022.4 | 2.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,985.0 | 1,272.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,985.0 | 1,272.0 | 2.35× faster |
| arcsin | 1,024 elements | 4,016.8 | 1,710.7 | 2.35× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,224.3 | 2,649.1 | 2.35× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.5 | 979.0 | 2.35× faster |
| result type | 3 elements | 160.6 | 68.3 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 978.0 | 2.35× faster |
| integer operator.invert | 3 elements, int64 | 228.9 | 97.3 | 2.35× faster |
| divmod | 1,024 elements | 4,872.0 | 2,070.8 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 11,777.0 | 5,005.0 | 2.35× faster |
| pow | 1,024 elements | 6,633.4 | 2,815.9 | 2.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,152.1 | 488.8 | 2.36× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,239.0 | 1,374.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,230.0 | 1,370.0 | 2.36× faster |
| abs | 3 elements | 212.6 | 90.1 | 2.36× faster |
| integer divmod | 1,024 elements, int64 | 1,827.9 | 774.4 | 2.36× faster |
| fmin | 3 elements | 270.0 | 114.3 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,545.0 | 1,076.0 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,443.8 | 2,719.0 | 2.37× faster |
| Output reuse: power | 512 × 3, float64 | 9,875.2 | 4,160.9 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,859.0 | 783.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,859.0 | 783.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,864.0 | 785.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,864.0 | 785.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,859.5 | 783.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,719.0 | 1,566.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,719.0 | 1,566.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,864.5 | 785.0 | 2.38× faster |
| Array method: max | 3 elements | 344.2 | 144.9 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,860.0 | 783.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,860.0 | 783.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,860.0 | 783.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,860.0 | 783.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,860.0 | 783.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,860.0 | 783.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,860.0 | 783.0 | 2.38× faster |
| integer operator.negative | 3 elements, int64 | 228.8 | 96.3 | 2.38× faster |
| absolute | 3 elements | 214.8 | 90.4 | 2.38× faster |
| 2D vector unary plus | pre-existing rows | 232.1 | 97.6 | 2.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,823.5 | 2,447.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,454.0 | 1,030.5 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 10,962.0 | 4,600.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,034.0 | 1,273.0 | 2.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,481.0 | 2,299.5 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,034.0 | 1,272.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,034.0 | 1,272.0 | 2.39× faster |
| floor | 3 elements | 211.3 | 88.5 | 2.39× faster |
| in-place floor divide | 1,024 elements | 2,144.5 | 898.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,417.0 | 3,524.0 | 2.39× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,104.5 | 881.0 | 2.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,104.5 | 881.0 | 2.39× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,004.0 | 3,768.5 | 2.39× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,104.5 | 880.5 | 2.39× faster |
| integer operator.add | 1,024 elements, int64 | 479.6 | 200.5 | 2.39× faster |
| diag | 32 elements | 912.7 | 381.3 | 2.39× faster |
| Output reuse: power | 8 × 3, float64 | 573.5 | 239.5 | 2.39× faster |
| integer operator.absolute | 3 elements, int64 | 225.9 | 94.3 | 2.40× faster |
| add | 3 elements | 234.4 | 97.8 | 2.40× faster |
| integer positive | 1,024 elements, int64 | 419.9 | 175.0 | 2.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,872.0 | 2,447.0 | 2.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,872.0 | 2,447.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,523.0 | 1,468.0 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,355.0 | 981.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,349.0 | 978.0 | 2.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,593.5 | 1,076.5 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,200.0 | 3,817.0 | 2.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,619.5 | 4,404.0 | 2.41× faster |
| pow | 3 elements | 254.5 | 105.5 | 2.41× faster |
| power | 1,024 elements | 6,645.8 | 2,748.1 | 2.42× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,004.0 | 3,719.5 | 2.42× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,251.0 | 929.5 | 2.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,083.0 | 1,272.5 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,082.5 | 1,272.0 | 2.42× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 264.7 | 109.1 | 2.43× faster |
| Output reuse: clip | 8 × 3, float64 | 1,271.8 | 523.8 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,319.0 | 3,426.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,328.0 | 1,370.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,669.0 | 687.0 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,572.5 | 1,468.0 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 444.1 | 182.3 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,908.5 | 783.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,908.5 | 783.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,908.5 | 783.0 | 2.44× faster |
| intp | scalar 1,024 | 182.6 | 74.9 | 2.44× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,047.3 | 428.9 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,153.0 | 881.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,153.0 | 881.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,153.0 | 881.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,153.0 | 881.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,154.0 | 881.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,154.0 | 881.0 | 2.44× faster |
| operator.floordiv | 1,024 elements | 1,139.4 | 464.7 | 2.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,642.0 | 1,077.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,642.0 | 1,077.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,642.5 | 1,077.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,642.5 | 1,077.0 | 2.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,642.5 | 1,077.0 | 2.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,494.0 | 3,866.0 | 2.46× faster |
| invert | 1,024 elements | 426.6 | 173.7 | 2.46× faster |
| bitwise invert | 1,024 elements | 390.5 | 158.9 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,132.0 | 1,273.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,131.5 | 1,272.5 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,132.0 | 1,272.5 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 18,842.0 | 7,655.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,131.0 | 1,272.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,132.0 | 1,272.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,132.0 | 1,272.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,132.0 | 1,272.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,376.5 | 1,370.0 | 2.46× faster |
| bool | scalar 3 | 187.1 | 75.9 | 2.47× faster |
| array equiv | 1,024 elements | 1,234.8 | 500.4 | 2.47× faster |
| integer operator.positive | 1,024 elements, int64 | 437.3 | 177.0 | 2.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,136.2 | 459.8 | 2.47× faster |
| Output reuse: not equal | 8 × 3, float64 | 468.8 | 189.6 | 2.47× faster |
| Output reuse: greater | 8 × 3, float64 | 468.8 | 189.6 | 2.47× faster |
| power | 3 elements | 259.7 | 105.0 | 2.47× faster |
| array equal | 1,024 elements | 1,039.7 | 420.1 | 2.47× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,236.8 | 498.9 | 2.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,068.5 | 2,447.0 | 2.48× faster |
| less equal | 3 elements | 262.6 | 105.7 | 2.48× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,515.0 | 1,815.5 | 2.49× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,074.6 | 431.8 | 2.49× faster |
| 3D vector unary plus | pre-existing rows | 241.3 | 96.9 | 2.49× faster |
| Array method: prod | 3 elements | 445.1 | 178.7 | 2.49× faster |
| round.decimals | 3 elements | 1,490.1 | 597.8 | 2.49× faster |
| atleast 2d | 3 elements | 363.7 | 145.7 | 2.50× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,296.6 | 2,120.4 | 2.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,180.5 | 1,273.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,446.0 | 979.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,936.0 | 1,175.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,936.5 | 1,175.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,944.0 | 1,178.0 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,944.0 | 1,178.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,957.0 | 783.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,957.0 | 783.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,957.0 | 783.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,957.0 | 783.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,957.0 | 783.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,996.1 | 3,598.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,670.5 | 1,468.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,453.0 | 981.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,963.0 | 785.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,963.0 | 785.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,958.0 | 783.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,958.0 | 783.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,958.0 | 783.0 | 2.50× faster |
| log2 | 1,024 elements | 3,525.7 | 1,409.9 | 2.50× faster |
| around.decimals | 3 elements | 1,544.5 | 616.3 | 2.51× faster |
| Output reuse: log | 512 × 3, float64 | 5,306.6 | 2,115.3 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,570.0 | 4,208.0 | 2.51× faster |
| Output reuse: less | 8 × 3, float64 | 463.9 | 184.5 | 2.51× faster |
| 2D vector negation | pre-existing rows | 236.5 | 94.0 | 2.52× faster |
| integer operator.invert | 1,024 elements, int64 | 444.6 | 176.6 | 2.52× faster |
| shape | 1,024 elements | 186.1 | 73.9 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 13,066.0 | 5,187.5 | 2.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,328.0 | 1,321.0 | 2.52× faster |
| Output reuse: less equal | 8 × 3, float64 | 478.8 | 189.6 | 2.53× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,349.0 | 929.5 | 2.53× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,096.0 | 3,598.0 | 2.53× faster |
| reshape | 3 elements | 513.5 | 203.1 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,208.0 | 1,664.0 | 2.53× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,860.0 | 734.5 | 2.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,729.0 | 1,472.0 | 2.53× faster |
| Arguments: full like shape | 512 × 3, float64 | 987.5 | 389.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,230.0 | 1,272.0 | 2.54× faster |
| unravel index | 1,024 elements | 1,781.6 | 701.6 | 2.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,985.0 | 1,175.0 | 2.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,845.0 | 726.2 | 2.54× faster |
| vstack | 1,024 elements | 1,625.4 | 639.6 | 2.54× faster |
| vstack | 3 elements | 1,242.3 | 488.4 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,740.0 | 1,077.0 | 2.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,738.5 | 3,817.0 | 2.55× faster |
| log | 1,024 elements | 3,607.5 | 1,412.4 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,251.0 | 881.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,251.0 | 881.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,251.0 | 881.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,251.0 | 881.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,251.0 | 881.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,251.0 | 881.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,251.0 | 881.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,251.0 | 881.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,251.0 | 881.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,251.0 | 881.0 | 2.56× faster |
| Arguments: index tuple | 512 × 3, float64 | 917.7 | 359.1 | 2.56× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 688.3 | 269.3 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,251.0 | 880.5 | 2.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,263.0 | 2,447.0 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,144.0 | 2,789.5 | 2.56× faster |
| Output reuse: equal | 8 × 3, float64 | 408.9 | 159.6 | 2.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,023.0 | 1,570.0 | 2.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,787.0 | 3,817.0 | 2.56× faster |
| subtract | 3 elements | 235.4 | 91.8 | 2.56× faster |
| Output reuse: sin | 512 × 3, float64 | 5,865.3 | 2,284.9 | 2.57× faster |
| multiply | 3 elements | 233.9 | 91.1 | 2.57× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,045.8 | 10,132.7 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,762.0 | 685.0 | 2.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,597.5 | 4,502.0 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,115.0 | 5,089.0 | 2.58× faster |
| diagonal | 1 × 3 | 489.1 | 189.6 | 2.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,570.2 | 608.5 | 2.58× faster |
| Arguments: unique equal nan | 512 elements | 5,999.9 | 2,324.2 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,034.0 | 1,175.0 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,034.0 | 1,175.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,034.0 | 1,175.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,034.0 | 1,174.5 | 2.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,068.5 | 2,349.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,034.0 | 1,174.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,034.0 | 1,174.0 | 2.58× faster |
| 3D vector negation | pre-existing rows | 237.2 | 91.7 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,885.0 | 3,817.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,429.5 | 4,796.0 | 2.59× faster |
| Output reuse: logical not | 512 × 3, float64 | 907.7 | 349.3 | 2.60× faster |
| reshape | 1,024 elements | 500.5 | 192.6 | 2.60× faster |
| ceil | 3 elements | 218.3 | 84.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,545.0 | 979.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,545.0 | 979.0 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,451.0 | 4,404.5 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,989.5 | 4,600.0 | 2.61× faster |
| around.decimals | 1,024 elements | 2,042.1 | 782.0 | 2.61× faster |
| Arguments: index range | 512 × 3, float64 | 16,842.6 | 6,448.7 | 2.61× faster |
| Output reuse: right shift | 512 × 3, int64 | 808.2 | 309.4 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,227.5 | 3,915.0 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,327.0 | 1,273.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,327.0 | 1,272.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,328.0 | 1,272.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,374.0 | 3,963.5 | 2.62× faster |
| diag | 3 elements | 735.1 | 280.5 | 2.62× faster |
| sin out | 512 elements | 1,903.9 | 726.2 | 2.62× faster |
| transpose | 1 × 3 | 308.9 | 117.8 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,055.0 | 783.0 | 2.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,164.0 | 824.4 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,166.0 | 2,349.0 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,055.5 | 783.0 | 2.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,061.0 | 785.0 | 2.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,061.0 | 785.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,056.0 | 783.0 | 2.63× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,056.0 | 783.0 | 2.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,933.3 | 736.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,111.0 | 1,565.0 | 2.63× faster |
| round.decimals | 1,024 elements | 2,028.1 | 769.0 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,838.0 | 1,076.0 | 2.64× faster |
| Output reuse: positive | 512 × 3, float64 | 842.8 | 319.3 | 2.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,460.0 | 2,446.5 | 2.64× faster |
| Output reuse: left shift | 512 × 3, int64 | 818.2 | 309.3 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,983.0 | 3,768.5 | 2.65× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,708.1 | 4,041.1 | 2.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,579.0 | 2,104.5 | 2.65× faster |
| arctan2 | 1,024 elements | 7,785.4 | 2,935.2 | 2.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,376.5 | 1,272.5 | 2.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,753.0 | 2,545.0 | 2.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 14,622.5 | 5,496.0 | 2.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,131.5 | 1,175.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,132.0 | 1,175.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,915.0 | 1,468.5 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,349.0 | 881.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,349.0 | 881.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,349.0 | 881.0 | 2.67× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,533.0 | 1,325.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,740.0 | 1,027.5 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,571.0 | 589.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,349.0 | 880.5 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,132.0 | 1,174.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,132.0 | 1,174.0 | 2.67× faster |
| random.rand | 3 elements | 375.0 | 140.5 | 2.67× faster |
| column stack | 3 elements | 1,157.5 | 433.5 | 2.67× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,128.6 | 422.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,374.5 | 3,866.0 | 2.68× faster |
| sort | 3 elements, non-monotonic | 534.5 | 199.1 | 2.68× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,056.0 | 765.5 | 2.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,704.5 | 2,495.5 | 2.69× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 857.9 | 319.2 | 2.69× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,104.5 | 783.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,425.0 | 1,273.0 | 2.69× faster |
| 2D vector addition | pre-existing rows | 255.7 | 94.8 | 2.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,971.2 | 1,471.8 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,642.0 | 979.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,643.0 | 979.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,429.5 | 4,600.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,145.0 | 2,643.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,144.0 | 2,642.5 | 2.70× faster |
| transpose | 16 × 64 | 319.9 | 118.3 | 2.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,362.0 | 2,349.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,180.5 | 1,174.0 | 2.71× faster |
| Output reuse: right shift | 8 × 3, int64 | 513.7 | 189.6 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,081.0 | 3,719.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,864.0 | 687.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,719.0 | 1,370.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,859.5 | 685.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,719.0 | 1,370.0 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,730.0 | 1,374.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,860.0 | 685.0 | 2.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,860.0 | 685.0 | 2.72× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,397.5 | 881.0 | 2.72× faster |
| squeeze | 1 × 3 | 218.6 | 80.3 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,737.0 | 637.9 | 2.72× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,936.0 | 1,077.0 | 2.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,936.0 | 1,077.0 | 2.73× faster |
| 3D vector component-wise multiplication | pre-existing rows | 257.9 | 94.6 | 2.73× faster |
| flip | 1,024 elements | 345.8 | 126.8 | 2.73× faster |
| eye | 2 × 2 | 690.0 | 252.4 | 2.73× faster |
| flip | 3 elements | 349.8 | 127.8 | 2.74× faster |
| divmod | 3 elements | 524.5 | 191.6 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,631.0 | 1,325.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,472.0 | 3,817.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,230.0 | 1,175.0 | 2.75× faster |
| Array method: any | 3 elements | 716.1 | 260.5 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,691.5 | 979.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,239.0 | 1,178.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,153.0 | 783.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,153.0 | 783.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,153.0 | 783.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,153.0 | 783.0 | 2.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,153.0 | 783.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,153.0 | 783.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,153.0 | 783.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,239.0 | 1,177.9 | 2.75× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,689.1 | 977.8 | 2.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,996.0 | 5,089.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,536.0 | 2,740.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,154.0 | 783.0 | 2.75× faster |
| trace | 32 × 32 | 733.1 | 266.0 | 2.76× faster |
| fmin.different | 3 elements | 239.5 | 86.8 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,677.0 | 2,055.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,061.5 | 1,468.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,523.5 | 1,273.0 | 2.77× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,577.1 | 1,292.2 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,524.0 | 1,273.0 | 2.77× faster |
| searchsorted | 1,024 elements | 8,799.5 | 3,178.4 | 2.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,523.0 | 1,272.0 | 2.77× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,523.0 | 1,272.0 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,447.0 | 881.0 | 2.78× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,447.0 | 881.0 | 2.78× faster |
| in-place mod | 1,024 elements | 2,494.0 | 897.5 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,802.0 | 2,447.0 | 2.78× faster |
| 3D vector addition | pre-existing rows | 258.8 | 93.1 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,827.0 | 1,374.0 | 2.79× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,909.0 | 685.0 | 2.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 528.7 | 189.6 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,023.5 | 5,382.5 | 2.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,557.0 | 2,348.5 | 2.79× faster |
| array equiv | 3 elements | 1,021.2 | 365.7 | 2.79× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,055.0 | 734.5 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,480.0 | 1,957.0 | 2.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,202.5 | 783.0 | 2.81× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,202.5 | 783.0 | 2.81× faster |
| sinh | 1,024 elements | 6,180.6 | 2,195.8 | 2.81× faster |
| 2D vector component-wise multiplication | pre-existing rows | 256.5 | 91.1 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,472.0 | 3,719.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,034.0 | 1,077.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,034.0 | 1,076.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,034.0 | 1,076.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,189.5 | 1,128.5 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,677.0 | 2,006.5 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,328.0 | 1,175.0 | 2.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,337.0 | 1,178.0 | 2.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,328.0 | 1,174.0 | 2.83× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,175.0 | 414.1 | 2.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 623.5 | 219.5 | 2.84× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,077.3 | 379.2 | 2.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,650.0 | 932.0 | 2.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,621.0 | 1,272.0 | 2.85× faster |
| arange | 1,024 elements | 557.7 | 195.9 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,536.0 | 2,643.0 | 2.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,267.0 | 794.9 | 2.85× faster |
| Arguments: interp period | 512 elements | 9,231.7 | 3,231.8 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,957.0 | 685.0 | 2.86× faster |
| integer power | 1,024 elements, int64 | 1,304.0 | 456.4 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,914.5 | 1,370.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,958.0 | 685.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,958.0 | 685.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,958.0 | 685.0 | 2.86× faster |
| integer pow | 1,024 elements, int64 | 1,311.0 | 458.2 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,083.5 | 1,077.0 | 2.86× faster |
| int64 | scalar 1,024 | 211.6 | 73.9 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,220.0 | 1,472.0 | 2.87× faster |
| Output reuse: argmin | 8 × 3, float64 | 688.3 | 239.5 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,251.0 | 783.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,251.0 | 783.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,251.0 | 783.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,251.0 | 783.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,251.0 | 783.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,251.0 | 783.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,251.0 | 783.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,251.0 | 783.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,251.0 | 783.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,251.0 | 783.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,251.0 | 783.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,251.0 | 783.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,251.0 | 783.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,251.0 | 783.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,251.0 | 783.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,251.5 | 783.0 | 2.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,376.5 | 1,174.0 | 2.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,774.5 | 2,006.5 | 2.88× faster |
| intp | scalar 3 | 215.6 | 74.9 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,524.0 | 1,223.5 | 2.88× faster |
| Output reuse: stack | 8 × 3, float64 | 1,695.7 | 588.7 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,796.0 | 1,664.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,670.5 | 1,272.5 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,545.0 | 881.0 | 2.89× faster |
| 3D vector subtraction | pre-existing rows | 253.4 | 87.7 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,963.5 | 1,370.0 | 2.89× faster |
| take | 1,024 elements | 1,315.5 | 454.1 | 2.90× faster |
| normalize | 1,024 elements | 1,572.6 | 542.4 | 2.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,551.0 | 1,566.0 | 2.91× faster |
| frombuffer | 1,024 elements | 222.1 | 76.4 | 2.91× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,398.7 | 2,544.4 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,140.5 | 1,080.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,132.0 | 1,077.0 | 2.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,140.0 | 1,079.0 | 2.91× faster |
| eye | 32 × 32 | 940.9 | 323.3 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,132.0 | 1,076.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,425.0 | 1,175.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,121.0 | 5,187.0 | 2.92× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,425.0 | 1,174.0 | 2.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,425.5 | 1,174.0 | 2.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,426.0 | 1,174.0 | 2.92× faster |
| full like | 1,024 elements | 775.8 | 265.4 | 2.92× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,550.6 | 529.9 | 2.93× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,153.0 | 734.0 | 2.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,318.0 | 1,472.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,212.5 | 4,502.0 | 2.93× faster |
| 2D vector subtraction | pre-existing rows | 249.5 | 84.9 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,895.0 | 3,699.0 | 2.95× faster |
| integer operator.power | 1,024 elements, int64 | 1,341.5 | 455.4 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,748.0 | 932.5 | 2.95× faster |
| logical xor | 1,024 elements | 848.8 | 287.9 | 2.95× faster |
| Array method: sum | 1,024 elements | 455.4 | 154.3 | 2.95× faster |
| where(condition): 2d | 512 × 2 | 4,043.2 | 1,369.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,017.0 | 4,404.0 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,017.0 | 4,404.0 | 2.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,327.0 | 1,125.5 | 2.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,243.0 | 2,447.0 | 2.96× faster |
| full | 1,024 elements | 719.9 | 242.5 | 2.97× faster |
| trace | 1 × 3 | 756.5 | 254.5 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,876.0 | 4,991.0 | 2.98× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,229.0 | 1,077.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,229.0 | 1,077.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,523.0 | 1,175.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,523.0 | 1,175.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,936.0 | 979.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,230.0 | 1,077.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,460.0 | 2,154.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,348.5 | 783.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,349.0 | 783.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,349.0 | 783.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,055.0 | 685.0 | 3.00× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,167.1 | 389.0 | 3.00× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,826.0 | 608.6 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,230.0 | 1,076.5 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,460.0 | 2,153.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,711.0 | 1,570.0 | 3.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,817.0 | 1,272.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,817.0 | 1,272.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,238.0 | 1,079.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,230.0 | 1,076.0 | 3.00× faster |
| stack | 1,024 elements | 1,741.9 | 580.1 | 3.00× faster |
| Array protocol: iter | 3 int64 elements | 417.8 | 139.1 | 3.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,800.8 | 598.6 | 3.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,196.8 | 3,053.3 | 3.01× faster |
| int64 | scalar 3 | 215.1 | 71.4 | 3.01× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,663.4 | 549.6 | 3.03× faster |
| ones | 1,024 elements | 731.7 | 240.9 | 3.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,598.0 | 3,817.0 | 3.04× faster |
| flatnonzero | 3 elements | 717.6 | 236.0 | 3.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,572.5 | 1,174.5 | 3.04× faster |
| fliplr | 1,024 elements | 279.0 | 91.3 | 3.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,808.5 | 1,571.0 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,397.5 | 783.0 | 3.06× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,404.5 | 785.0 | 3.06× faster |
| array equal | 3 elements | 833.2 | 271.9 | 3.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,127.0 | 2,324.9 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,251.0 | 734.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,251.0 | 734.0 | 3.07× faster |
| outer | 1,024 elements | 6,328.6 | 2,063.5 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 14,747.5 | 4,789.4 | 3.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,631.0 | 1,178.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,621.0 | 1,174.5 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,621.0 | 1,174.0 | 3.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,756.7 | 569.2 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,328.0 | 1,077.0 | 3.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,328.0 | 1,077.0 | 3.09× faster |
| fliplr | 3 elements | 284.0 | 91.8 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,723.0 | 4,111.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,034.0 | 979.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,034.0 | 979.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,034.0 | 979.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,257.5 | 1,371.0 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,740.5 | 881.0 | 3.11× faster |
| Array method: any | 1,024 elements | 827.9 | 266.0 | 3.11× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,211.9 | 389.1 | 3.11× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,012.4 | 324.2 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,447.0 | 783.0 | 3.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,447.0 | 783.0 | 3.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,447.0 | 783.0 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,940.5 | 3,817.0 | 3.13× faster |
| diagonal | 32 × 32 | 514.0 | 164.2 | 3.13× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,655.9 | 528.6 | 3.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,845.0 | 588.8 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,376.5 | 1,076.0 | 3.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,153.0 | 686.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,306.0 | 1,370.0 | 3.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,153.0 | 685.0 | 3.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,153.0 | 685.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,153.5 | 685.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 412.7 | 131.2 | 3.15× faster |
| all | 1,024 elements | 1,212.8 | 385.2 | 3.15× faster |
| matmul | 3 elements | 433.7 | 137.7 | 3.15× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,673.3 | 530.0 | 3.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,809.0 | 1,521.5 | 3.16× faster |
| Output reuse: round | 512 × 3, float64 | 977.8 | 309.3 | 3.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,719.0 | 1,175.0 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,719.0 | 1,175.0 | 3.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,789.5 | 881.0 | 3.17× faster |
| positive | 1,024 elements | 569.0 | 179.7 | 3.17× faster |
| 3D vector addition | indexed row, tuple as right operand | 468.5 | 147.8 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,261.0 | 397.4 | 3.17× faster |
| Arguments: std dtype | 512 × 3, float64 | 12,822.7 | 4,039.8 | 3.17× faster |
| broadcast arrays | 3 elements | 907.2 | 285.5 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,425.0 | 1,077.0 | 3.18× faster |
| random.randint | 1,024 elements | 8,699.3 | 2,735.4 | 3.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 477.2 | 150.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,426.0 | 1,076.0 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,141.0 | 982.0 | 3.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,263.0 | 1,957.5 | 3.20× faster |
| Output reuse: sum | 512 × 3, float64 | 4,738.1 | 1,476.8 | 3.21× faster |
| Arguments: index range | 8 × 3, float64 | 1,346.6 | 419.0 | 3.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,621.0 | 1,125.5 | 3.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.8 | 559.4 | 3.22× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 481.1 | 149.4 | 3.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,846.0 | 883.0 | 3.22× faster |
| ix  | 1,024 elements | 1,569.3 | 485.2 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 807.9 | 249.3 | 3.24× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,067.3 | 329.2 | 3.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,817.0 | 1,175.0 | 3.25× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,892.6 | 7,649.8 | 3.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,306.0 | 1,321.5 | 3.26× faster |
| Array method: prod | 1,024 elements | 1,413.3 | 433.2 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 16,442.0 | 5,038.0 | 3.26× faster |
| nanmin | 1,024 elements, finite/NaN | 1,718.2 | 525.5 | 3.27× faster |
| isneginf | 1,024 elements | 991.8 | 303.3 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,159.5 | 1,272.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,523.0 | 1,077.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,523.0 | 1,077.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,523.5 | 1,077.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,523.0 | 1,076.0 | 3.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,887.5 | 881.0 | 3.28× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,174.5 | 663.3 | 3.28× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 523.6 | 159.6 | 3.28× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,251.0 | 685.0 | 3.29× faster |
| moveaxis | 1 × 3 | 1,984.2 | 603.8 | 3.29× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.5 | 633.0 | 3.29× faster |
| nanmax | 1,024 elements, finite/NaN | 1,739.6 | 528.5 | 3.29× faster |
| ix  | 3 elements | 1,616.6 | 490.2 | 3.30× faster |
| stack | 3 elements | 1,281.3 | 388.0 | 3.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,545.0 | 3.31× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 528.7 | 159.7 | 3.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 528.6 | 159.6 | 3.31× faster |
| broadcast arrays | 1,024 elements | 896.8 | 270.5 | 3.32× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 377.0 | 113.6 | 3.32× faster |
| Arguments: take clip | 8 × 3, float64 | 827.9 | 249.4 | 3.32× faster |
| 2D vector addition | indexed row, tuple as left operand | 491.1 | 147.7 | 3.32× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 475.2 | 142.9 | 3.33× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 361.4 | 108.5 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 698.2 | 209.6 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,915.0 | 1,175.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,915.0 | 1,175.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,963.0 | 589.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,937.0 | 881.0 | 3.33× faster |
| cumprod | 1,024 elements | 3,721.7 | 1,110.6 | 3.35× faster |
| 2D vector addition | indexed row, tuple as right operand | 493.0 | 147.0 | 3.35× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 496.2 | 147.9 | 3.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,299.5 | 685.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,621.0 | 1,077.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,621.0 | 1,077.0 | 3.36× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 496.2 | 147.5 | 3.36× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,590.8 | 2,255.0 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 499.9 | 148.2 | 3.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,306.5 | 1,272.0 | 3.39× faster |
| integer remainder | 1,024 elements, int64 | 1,541.6 | 454.3 | 3.39× faster |
| squared distance | 1,024 elements | 1,063.0 | 312.4 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,340.0 | 2,153.0 | 3.41× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 509.4 | 149.1 | 3.42× faster |
| Arguments: take wrap | 8 × 3, float64 | 852.8 | 249.4 | 3.42× faster |
| Arguments: searchsorted right | 8 elements | 648.4 | 189.6 | 3.42× faster |
| argmax | 1,024 elements | 1,031.0 | 301.4 | 3.42× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 494.1 | 144.4 | 3.42× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 512.6 | 149.7 | 3.42× faster |
| 3D vector addition | indexed row, tuple as left operand | 511.6 | 149.4 | 3.42× faster |
| ravel multi index | 3 elements | 591.4 | 172.7 | 3.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,750.5 | 4,013.0 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,355.0 | 687.0 | 3.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,349.0 | 685.0 | 3.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,947.3 | 4,339.1 | 3.44× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,890.2 | 548.6 | 3.45× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,134.6 | 618.4 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,145.0 | 2,055.0 | 3.48× faster |
| Arguments: std correction | 512 × 3, float64 | 14,603.3 | 4,199.4 | 3.48× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,085.4 | 598.7 | 3.48× faster |
| moveaxis | 16 × 64 | 1,985.2 | 569.9 | 3.48× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,077.3 | 309.2 | 3.48× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 496.1 | 142.2 | 3.49× faster |
| frombuffer.offset | 3 elements | 407.7 | 116.8 | 3.49× faster |
| Arguments: fromiter count | 512 Python integers | 6,977.4 | 1,995.0 | 3.50× faster |
| take | 3 elements | 649.2 | 185.6 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,425.0 | 979.0 | 3.50× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 803.0 | 229.5 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,796.0 | 1,370.5 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,495.0 | 1,570.0 | 3.50× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 522.2 | 149.1 | 3.50× faster |
| integer operator.matmul | 3 elements, int64 | 431.8 | 122.9 | 3.51× faster |
| meshgrid | two 32-element vectors | 7,534.0 | 2,143.9 | 3.51× faster |
| linspace: dtype=float64 | 512 samples | 3,071.7 | 873.4 | 3.52× faster |
| remainder | 1,024 elements | 4,885.0 | 1,386.7 | 3.52× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 517.6 | 146.8 | 3.53× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,129.6 | 603.5 | 3.53× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 389.4 | 110.3 | 3.53× faster |
| where | 3 elements | 458.8 | 129.4 | 3.55× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,625.8 | 1,586.0 | 3.55× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,621.2 | 455.9 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 887.7 | 249.4 | 3.56× faster |
| diff | 3 elements | 1,354.4 | 379.8 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,208.0 | 1,175.0 | 3.58× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 718.2 | 199.5 | 3.60× faster |
| matmul | 1,024 elements | 779.8 | 216.4 | 3.60× faster |
| linalg.norm | 1,024 elements | 1,077.4 | 298.9 | 3.60× faster |
| rollaxis | 16 × 64 | 486.6 | 134.7 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 1,273.0 | 3.61× faster |
| log10 | 1,024 elements | 5,313.3 | 1,470.3 | 3.61× faster |
| deg2rad | 1,024 elements | 1,009.3 | 278.6 | 3.62× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,416.4 | 942.6 | 3.62× faster |
| mod | 1,024 elements | 4,285.9 | 1,179.6 | 3.63× faster |
| Arguments: ones like shape | 8 × 3, float64 | 907.7 | 249.4 | 3.64× faster |
| integer divide | 3 elements, int64 | 505.7 | 138.8 | 3.64× faster |
| operator.matmul | 3 elements | 372.8 | 102.3 | 3.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,846.0 | 2,699.0 | 3.65× faster |
| count nonzero | 1,024 elements | 508.0 | 139.2 | 3.65× faster |
| linspace: retstep=True | 512 samples | 2,620.3 | 716.4 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,306.5 | 1,175.0 | 3.67× faster |
| 2D vector subtraction | existing row, tuple as right operand | 412.3 | 112.4 | 3.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,466.3 | 399.1 | 3.67× faster |
| linspace: dtype=bool | 512 samples | 3,032.5 | 824.4 | 3.68× faster |
| radians | 1,024 elements | 1,061.6 | 288.4 | 3.68× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,481.9 | 402.4 | 3.68× faster |
| 2D vector subtraction | existing row, tuple as left operand | 403.9 | 109.6 | 3.69× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,416.4 | 384.2 | 3.69× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 399.5 | 108.2 | 3.69× faster |
| broadcast shapes | 1,024 elements | 871.3 | 235.5 | 3.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,544.0 | 685.0 | 3.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,545.0 | 685.0 | 3.72× faster |
| expand dims | 1,024 elements | 1,127.8 | 302.9 | 3.72× faster |
| integer true divide | 3 elements, int64 | 517.4 | 138.9 | 3.72× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,720.7 | 997.5 | 3.73× faster |
| where | 1,024 elements | 1,028.9 | 275.2 | 3.74× faster |
| vecdot | 3 elements | 365.8 | 97.8 | 3.74× faster |
| fromiter | 1,024 elements | 13,452.9 | 3,596.4 | 3.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 409.3 | 109.2 | 3.75× faster |
| zeros like: dtype=bool | 8 elements | 809.7 | 215.9 | 3.75× faster |
| rollaxis | 1 × 3 | 506.5 | 134.7 | 3.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,544.5 | 1,472.0 | 3.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,328.0 | 881.0 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,337.0 | 883.0 | 3.78× faster |
| 3D vector addition | existing row, tuple as left operand | 421.2 | 111.3 | 3.78× faster |
| degrees | 1,024 elements | 1,046.5 | 275.9 | 3.79× faster |
| Array method: sum | 3 elements | 343.5 | 90.5 | 3.80× faster |
| 2D vector addition | existing row, tuple as right operand | 415.0 | 109.3 | 3.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,932.5 | 1,825.4 | 3.80× faster |
| 3D vector subtraction | existing row, tuple as left operand | 422.4 | 111.2 | 3.80× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 416.9 | 109.7 | 3.80× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 397.2 | 104.5 | 3.80× faster |
| broadcast shapes | 3 elements | 894.3 | 234.5 | 3.81× faster |
| hstack | 1,024 elements | 1,317.8 | 345.5 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,080.5 | 2,642.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,081.0 | 2,642.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,111.0 | 1,077.0 | 3.82× faster |
| rad2deg | 1,024 elements | 1,058.0 | 276.9 | 3.82× faster |
| diff | 1,024 elements | 1,670.3 | 436.2 | 3.83× faster |
| ones like | 1,024 elements | 943.9 | 246.5 | 3.83× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,805.7 | 471.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,285.5 | 1,370.5 | 3.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,643.0 | 685.0 | 3.86× faster |
| vecdot | 1,024 elements | 716.6 | 185.6 | 3.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,159.5 | 1,077.0 | 3.86× faster |
| identity | 32 × 32 | 1,347.0 | 348.7 | 3.86× faster |
| identity | 2 × 2 | 1,075.6 | 278.4 | 3.86× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,466.3 | 379.2 | 3.87× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,442.7 | 372.9 | 3.87× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,057.2 | 1,821.0 | 3.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 428.7 | 110.6 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,276.0 | 2,643.0 | 3.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,425.5 | 881.0 | 3.89× faster |
| 3D vector addition | existing row, tuple as right operand | 430.1 | 110.6 | 3.89× faster |
| integer mod | 1,024 elements, int64 | 1,562.3 | 399.8 | 3.91× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,067.3 | 1,296.7 | 3.91× faster |
| zeros like: dtype=bool | 512 elements | 844.0 | 215.9 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,375.0 | 2,642.5 | 3.93× faster |
| linspace: dtype=int64 | 512 samples | 3,547.6 | 902.9 | 3.93× faster |
| Array method: all | 3 elements | 591.4 | 149.9 | 3.95× faster |
| broadcast to | 1,024 elements | 1,579.0 | 399.7 | 3.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 893.0 | 225.7 | 3.96× faster |
| 2D vector addition | existing row, tuple as left operand | 432.4 | 109.1 | 3.96× faster |
| 3D vector subtraction | existing row, tuple as right operand | 435.1 | 109.7 | 3.97× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 421.3 | 106.0 | 3.97× faster |
| Output reuse: mean | 512 × 3, float64 | 5,925.0 | 1,486.7 | 3.99× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,722.3 | 431.8 | 3.99× faster |
| integer divide | 1,024 elements, int64 | 1,180.1 | 295.6 | 3.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,915.0 | 979.0 | 4.00× faster |
| zeros like: dtype=int | 8 elements | 706.6 | 176.6 | 4.00× faster |
| ceil | 1,024 elements | 708.0 | 176.4 | 4.01× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,170.4 | 290.1 | 4.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,319.0 | 2,056.0 | 4.05× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,496.2 | 369.1 | 4.05× faster |
| arccos | 1,024 elements | 6,537.5 | 1,611.9 | 4.06× faster |
| around | 1,024 elements | 875.3 | 215.1 | 4.07× faster |
| expand dims | 3 elements | 1,199.2 | 294.4 | 4.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,458.4 | 598.6 | 4.11× faster |
| Output reuse: var | 512 × 3, float64 | 13,954.3 | 3,397.5 | 4.11× faster |
| broadcast to | 3 elements | 1,580.5 | 384.8 | 4.11× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,520.1 | 1,097.5 | 4.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,426.0 | 831.5 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,230.0 | 783.0 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,425.6 | 6,889.2 | 4.13× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,952.9 | 471.1 | 4.15× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,184.3 | 3,421.4 | 4.15× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,565.8 | 4,960.6 | 4.15× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,645.8 | 877.8 | 4.15× faster |
| array split | 1,024 elements | 4,217.4 | 1,012.5 | 4.17× faster |
| Output reuse: logical and | 8 × 3, float64 | 877.8 | 209.5 | 4.19× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 24,534.5 | 5,849.0 | 4.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,166.0 | 1,468.0 | 4.20× faster |
| round | 1,024 elements | 759.5 | 180.8 | 4.20× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,614.8 | 1,097.6 | 4.20× faster |
| full like | 3 elements | 541.8 | 128.7 | 4.21× faster |
| unique: return index | 512 elements | 7,115.0 | 1,687.9 | 4.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,493.0 | 2,251.0 | 4.22× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,691.2 | 399.1 | 4.24× faster |
| isposinf | 1,024 elements | 1,273.2 | 299.8 | 4.25× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,839.0 | 1,374.0 | 4.25× faster |
| Array protocol: iter | 1,024 int64 elements | 20,799.5 | 4,889.0 | 4.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,147.1 | 269.4 | 4.26× faster |
| linspace: endpoint=False | 512 samples | 2,428.9 | 569.2 | 4.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,936.0 | 685.0 | 4.29× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,895.0 | 2,299.0 | 4.30× faster |
| array split | 3 elements | 3,729.3 | 866.3 | 4.30× faster |
| clip | 1,024 elements | 1,541.6 | 357.7 | 4.31× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,609.5 | 373.0 | 4.32× faster |
| Output reuse: take | 8 × 3, float64 | 947.6 | 219.5 | 4.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,648.5 | 1,076.0 | 4.32× faster |
| cumsum | 1,024 elements | 3,762.2 | 868.6 | 4.33× faster |
| full | 3 elements | 430.1 | 98.8 | 4.35× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,347.1 | 309.3 | 4.36× faster |
| integer operator.true divide | 3 elements, int64 | 549.4 | 126.0 | 4.36× faster |
| repeat | 3 elements | 635.3 | 145.2 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,426.0 | 783.0 | 4.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,426.0 | 783.0 | 4.38× faster |
| ptp | 1,024 elements | 1,450.3 | 331.3 | 4.38× faster |
| Arguments: index memoryview | 8 × 3, float64 | 917.7 | 209.4 | 4.38× faster |
| interp.unordered | 3 elements | 469.1 | 106.8 | 4.39× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,467.1 | 333.7 | 4.40× faster |
| split | 1,024 elements | 4,792.3 | 1,087.9 | 4.41× faster |
| Arguments: var correction | 512 × 3, float64 | 14,149.3 | 3,206.9 | 4.41× faster |
| Output reuse: stack | 512 × 3, float64 | 4,779.4 | 1,077.6 | 4.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,474.5 | 783.0 | 4.44× faster |
| dot | 1,024 elements | 681.4 | 153.5 | 4.44× faster |
| interp | 1,024 elements | 3,107.0 | 698.2 | 4.45× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,980.5 | 1,118.8 | 4.45× faster |
| inner | 1,024 elements | 808.4 | 181.2 | 4.46× faster |
| 2D vector cross product | pre-existing rows | 326.8 | 72.9 | 4.48× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,523.5 | 783.0 | 4.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,166.0 | 1,370.0 | 4.50× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.1 | 1,995.6 | 4.50× faster |
| distance | 1,024 elements | 1,611.5 | 356.4 | 4.52× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,983.0 | 2,202.5 | 4.53× faster |
| zeros like: dtype=float | 512 elements | 981.4 | 215.9 | 4.55× faster |
| meshgrid | two 3-element vectors | 6,936.1 | 1,525.1 | 4.55× faster |
| repeat | 1,024 elements | 1,791.5 | 393.7 | 4.55× faster |
| Output reuse: take | 512 × 3, float64 | 2,045.5 | 449.1 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,013.0 | 881.0 | 4.56× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,026.0 | 1,762.0 | 4.56× faster |
| inner | 3 elements | 439.2 | 96.3 | 4.56× faster |
| zeros like: dtype=int | 512 elements | 853.8 | 186.5 | 4.58× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,097.2 | 1,107.2 | 4.60× faster |
| 2D vector dot product | pre-existing rows | 340.3 | 73.9 | 4.60× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,306.2 | 500.5 | 4.61× faster |
| split | 3 elements | 4,287.7 | 929.7 | 4.61× faster |
| zeros like: dtype=float | 8 elements | 794.9 | 171.8 | 4.63× faster |
| mean method: out | 8 × 4 × 3, float64 | 1,987.3 | 426.9 | 4.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,111.0 | 881.0 | 4.67× faster |
| Array method: mean | 1,024 elements | 1,522.6 | 325.4 | 4.68× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,104.6 | 5,554.6 | 4.70× faster |
| squared length | 1,024 elements | 704.5 | 149.8 | 4.70× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,159.5 | 881.0 | 4.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,159.5 | 881.0 | 4.72× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,719.0 | 783.0 | 4.75× faster |
| array | 1,024 elements | 17,800.9 | 3,738.2 | 4.76× faster |
| integer true divide | 1,024 elements, int64 | 1,304.8 | 273.7 | 4.77× faster |
| dot | 3 elements | 334.8 | 70.2 | 4.77× faster |
| prod | 1,024 elements | 1,855.4 | 388.1 | 4.78× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,267.2 | 264.4 | 4.79× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,623.7 | 5,323.9 | 4.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,606.0 | 1,370.0 | 4.82× faster |
| Output reuse: amax | 512 × 3, float64 | 8,346.6 | 1,726.2 | 4.84× faster |
| operator.matmul | 1,024 elements | 742.1 | 153.2 | 4.84× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,698.1 | 967.5 | 4.86× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,472.5 | 2,153.5 | 4.86× faster |
| flatnonzero | 1,024 elements | 2,506.7 | 512.0 | 4.90× faster |
| 3D vector dot product | pre-existing rows | 334.6 | 68.3 | 4.90× faster |
| Output reuse: prod | 8 × 3, float64 | 1,271.7 | 259.4 | 4.90× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,321.7 | 269.3 | 4.91× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,277.8 | 667.3 | 4.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 46,880.5 | 9,396.0 | 4.99× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,593.5 | 518.7 | 5.00× faster |
| argwhere | 1,024 elements | 3,247.5 | 648.4 | 5.01× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,650.9 | 329.2 | 5.01× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,755.5 | 349.2 | 5.03× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,389.0 | 867.8 | 5.06× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.5 | 848.1 | 5.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,493.5 | 1,859.5 | 5.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,013.0 | 783.0 | 5.13× faster |
| Output reuse: isneginf | 8 × 3, float64 | 768.1 | 149.7 | 5.13× faster |
| interp | 3 elements | 545.0 | 105.8 | 5.15× faster |
| nonzero | 1,024 elements | 2,085.0 | 404.7 | 5.15× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,276.8 | 441.6 | 5.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,068.0 | 1,174.0 | 5.17× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,112.2 | 214.4 | 5.19× faster |
| Output reuse: round | 8 × 3, float64 | 778.0 | 149.7 | 5.20× faster |
| amin | 1,024 elements | 995.1 | 191.0 | 5.21× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,182.5 | 225.7 | 5.24× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,700.7 | 703.3 | 5.26× faster |
| diagflat | 32 elements | 2,419.8 | 459.1 | 5.27× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,548.5 | 862.8 | 5.27× faster |
| Output reuse: logical xor | 8 × 3, float64 | 947.6 | 179.6 | 5.28× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,798.0 | 528.7 | 5.29× faster |
| argmin | 1,024 elements | 1,025.0 | 193.1 | 5.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,885.0 | 1,859.5 | 5.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,019.5 | 1,125.5 | 5.35× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,899.8 | 1,287.1 | 5.36× faster |
| hypot | 1,024 elements | 4,208.0 | 784.2 | 5.37× faster |
| squared length | 3 elements | 359.2 | 66.5 | 5.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,823.5 | 1,077.0 | 5.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,361.5 | 1,174.5 | 5.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,362.0 | 1,174.0 | 5.42× faster |
| bincount | 1,024 elements | 1,168.7 | 215.6 | 5.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,872.0 | 1,077.0 | 5.45× faster |
| 3D vector squared length | pre-existing rows | 370.5 | 67.9 | 5.46× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,419.1 | 441.6 | 5.48× faster |
| hstack | 3 elements | 873.2 | 159.3 | 5.48× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,703.2 | 857.9 | 5.48× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,730.7 | 314.3 | 5.51× faster |
| Array method: mean | 3 elements | 1,404.8 | 255.0 | 5.51× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,570.5 | 1,908.5 | 5.54× faster |
| 2D vector squared length | pre-existing rows | 372.8 | 67.2 | 5.55× faster |
| amax | 1,024 elements | 1,025.0 | 182.7 | 5.61× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,316.0 | 412.1 | 5.62× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,267.0 | 402.3 | 5.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,529.5 | 978.0 | 5.65× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,983.0 | 1,762.0 | 5.67× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,463.3 | 431.8 | 5.70× faster |
| determinant | 32 × 32 | 5,809.2 | 1,018.3 | 5.70× faster |
| linalg.det | 32 × 32 | 5,813.7 | 1,016.8 | 5.72× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,945.6 | 339.3 | 5.73× faster |
| around | 3 elements | 715.6 | 124.3 | 5.76× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,566.1 | 1,486.7 | 5.76× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.6 | 176.7 | 5.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,195.6 | 2,453.5 | 5.79× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,940.5 | 2,055.0 | 5.81× faster |
| unique: return index | 8 elements | 2,350.4 | 402.3 | 5.84× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,839.4 | 828.2 | 5.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,508.5 | 1,452.5 | 5.86× faster |
| Arguments: unique options | 512 elements | 17,216.7 | 2,922.7 | 5.89× faster |
| ones | 3 elements | 527.6 | 89.4 | 5.90× faster |
| Output reuse: amin | 512 × 3, float64 | 8,501.3 | 1,436.8 | 5.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,949.0 | 1,174.0 | 5.92× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,078.7 | 1,697.8 | 5.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,823.5 | 978.0 | 5.95× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,012.5 | 169.7 | 5.97× faster |
| diagflat | 3 elements | 2,140.4 | 357.8 | 5.98× faster |
| argmax | 3 elements | 778.0 | 128.3 | 6.06× faster |
| argmin | 3 elements | 770.5 | 126.8 | 6.08× faster |
| Arguments: sort descending | 512 × 3, float64 | 5,950.0 | 977.5 | 6.09× faster |
| random.uniform | 3 elements | 1,055.6 | 173.3 | 6.09× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,353.0 | 1,859.0 | 6.11× faster |
| Output reuse: amax | 8 × 3, float64 | 1,406.5 | 229.5 | 6.13× faster |
| linspace: dtype=float64 | 8 samples | 2,433.8 | 392.5 | 6.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,068.0 | 978.5 | 6.20× faster |
| Output reuse: all | 8 × 3, float64 | 1,306.7 | 209.5 | 6.24× faster |
| ravel multi index | 1,024 elements | 3,631.5 | 580.9 | 6.25× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,121.9 | 2,413.9 | 6.26× faster |
| sum | 1,024 elements | 1,060.4 | 168.7 | 6.29× faster |
| argsort | 3 elements, non-monotonic | 853.9 | 135.7 | 6.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,553.8 | 1,511.3 | 6.32× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,157.0 | 1,762.0 | 6.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,697.5 | 899.5 | 6.33× faster |
| Output reuse: isposinf | 8 × 3, float64 | 947.6 | 149.6 | 6.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,391.5 | 219.5 | 6.34× faster |
| zeros like | 1,024 elements | 852.8 | 133.8 | 6.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,487.0 | 1,174.0 | 6.38× faster |
| Output reuse: any | 8 × 3, float64 | 1,336.6 | 209.5 | 6.38× faster |
| outer | 3 elements | 1,126.0 | 175.6 | 6.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,536.5 | 1,174.5 | 6.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,677.0 | 880.0 | 6.45× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,995.0 | 1,700.0 | 6.47× faster |
| isclose | 1,024 elements | 9,796.1 | 1,511.6 | 6.48× faster |
| ones like | 3 elements | 669.5 | 103.3 | 6.48× faster |
| round | 3 elements | 566.2 | 86.9 | 6.52× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,136.0 | 1,860.0 | 6.52× faster |
| linspace: endpoint=False | 8 samples | 2,051.1 | 314.0 | 6.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,683.0 | 1,174.0 | 6.54× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.7 | 259.4 | 6.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,460.0 | 979.0 | 6.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,144.0 | 1,077.0 | 6.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,145.0 | 1,077.0 | 6.63× faster |
| linspace: retstep=True | 8 samples | 2,281.7 | 343.5 | 6.64× faster |
| linspace: dtype=bool | 8 samples | 2,693.9 | 402.3 | 6.70× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,395.5 | 1,699.0 | 6.71× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,285.6 | 191.4 | 6.72× faster |
| Array protocol: contains | 1,024 int64 elements | 1,157.1 | 171.8 | 6.74× faster |
| linspace: dtype=int64 | 8 samples | 2,978.5 | 441.7 | 6.74× faster |
| ptp | 3 elements | 1,308.6 | 191.1 | 6.85× faster |
| Arguments: interp period | 8 elements | 4,932.5 | 718.2 | 6.87× faster |
| tile | 1,024 elements | 2,110.9 | 306.4 | 6.89× faster |
| linspace | 1,024 elements | 2,948.3 | 424.5 | 6.95× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,797.0 | 402.4 | 6.95× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,251.8 | 179.6 | 6.97× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,598.0 | 800.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,481.0 | 783.0 | 7.00× faster |
| any | 3 elements | 1,161.9 | 165.6 | 7.02× faster |
| zeros like | 3 elements | 645.3 | 91.7 | 7.04× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 6,771.5 | 932.5 | 7.26× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,112.1 | 977.6 | 7.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,216.5 | 3,444.6 | 7.32× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,011.9 | 274.8 | 7.32× faster |
| searchsorted | 3 elements | 628.8 | 85.3 | 7.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,775.0 | 783.0 | 7.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,775.5 | 239.4 | 7.42× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,591.1 | 214.4 | 7.42× faster |
| isneginf | 3 elements | 793.7 | 106.8 | 7.43× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,421.3 | 992.5 | 7.48× faster |
| any | 1,024 elements | 1,297.1 | 172.1 | 7.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,645.3 | 2,944.2 | 7.69× faster |
| indices | 2 × 2 | 1,651.3 | 214.6 | 7.69× faster |
| cumsum | 3 elements | 993.8 | 128.7 | 7.72× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.5 | 229.5 | 7.76× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,247.5 | 800.0 | 7.81× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,406.5 | 179.6 | 7.83× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,297.0 | 800.0 | 7.87× faster |
| allclose | 1,024 elements | 11,025.3 | 1,400.3 | 7.87× faster |
| nansum | 1,024 elements, finite/NaN | 4,087.0 | 515.9 | 7.92× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,271.9 | 284.6 | 7.98× faster |
| prod | 3 elements | 943.4 | 117.7 | 8.02× faster |
| interp.unordered | 1,024 elements | 36,096.9 | 4,500.8 | 8.02× faster |
| cumprod | 3 elements | 923.8 | 115.1 | 8.03× faster |
| fabs | 1,024 elements | 1,839.4 | 226.0 | 8.14× faster |
| amin | 3 elements | 863.4 | 105.6 | 8.18× faster |
| amax | 3 elements | 872.8 | 106.6 | 8.19× faster |
| 2D vector squared distance | pre-existing rows | 589.1 | 71.8 | 8.20× faster |
| 3D vector squared distance | pre-existing rows | 592.8 | 71.3 | 8.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,029.1 | 2,885.3 | 8.33× faster |
| squared distance | 3 elements | 596.2 | 71.4 | 8.35× faster |
| mean | 1,024 elements | 1,815.5 | 214.5 | 8.46× faster |
| std | 1,024 elements | 5,582.2 | 654.7 | 8.53× faster |
| sum | 3 elements | 911.9 | 106.5 | 8.56× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,516.1 | 176.7 | 8.58× faster |
| interp.periodic | 3 elements | 5,217.4 | 606.8 | 8.60× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,830.3 | 209.5 | 8.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,422.6 | 2,904.9 | 8.75× faster |
| isposinf | 3 elements | 1,010.3 | 115.2 | 8.77× faster |
| Output reuse: any | 512 × 3, float64 | 4,849.4 | 548.8 | 8.84× faster |
| clip | 3 elements | 1,252.9 | 141.1 | 8.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,576.2 | 844.0 | 8.98× faster |
| roll | 1,024 elements | 4,249.1 | 471.0 | 9.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,404.0 | 2,924.5 | 9.03× faster |
| var | 1,024 elements | 5,272.8 | 579.9 | 9.09× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,733.4 | 1,398.5 | 9.11× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,565.9 | 2,914.6 | 9.11× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.2 | 209.5 | 9.12× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,667.4 | 1,811.0 | 9.20× faster |
| linalg.norm | 3 elements | 720.1 | 76.2 | 9.45× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,648.4 | 279.4 | 9.48× faster |
| 3D vector distance | pre-existing rows | 991.2 | 103.7 | 9.56× faster |
| 3D vector length (norm) | pre-existing rows | 734.8 | 76.5 | 9.61× faster |
| 2D vector length (norm) | pre-existing rows | 735.0 | 76.1 | 9.66× faster |
| all | 3 elements | 1,085.7 | 112.4 | 9.66× faster |
| distance | 3 elements | 970.8 | 100.3 | 9.68× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,855.3 | 189.6 | 9.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 3,132.1 | 319.2 | 9.81× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,737.1 | 176.6 | 9.84× faster |
| nansum | 3 elements, finite/NaN | 2,245.6 | 228.0 | 9.85× faster |
| 2D vector distance | pre-existing rows | 997.5 | 101.2 | 9.86× faster |
| sin | 1,024 elements | 3,868.7 | 391.6 | 9.88× faster |
| cross | 1,024 × 3 | 15,794.6 | 1,580.6 | 9.99× faster |
| mean | 3 elements | 1,618.9 | 160.6 | 10.08× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,470.8 | 2,887.7 | 10.21× faster |
| Output reuse: mean | 8 × 3, float64 | 2,344.1 | 229.5 | 10.21× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,927.8 | 1,558.5 | 10.22× faster |
| tan | 1,024 elements | 4,300.5 | 415.6 | 10.35× faster |
| cos | 1,024 elements | 4,098.6 | 393.4 | 10.42× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,743.1 | 259.4 | 10.57× faster |
| random.randint | 3 elements | 2,553.9 | 230.4 | 11.08× faster |
| Arguments: unique equal nan | 8 elements | 4,543.5 | 409.0 | 11.11× faster |
| Output reuse: all | 512 × 3, float64 | 5,637.6 | 503.8 | 11.19× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 45,398.5 | 4,013.9 | 11.31× faster |
| linalg.det | 3 × 3 | 1,430.1 | 123.5 | 11.58× faster |
| unique: return counts | 8 elements | 4,264.1 | 368.1 | 11.58× faster |
| determinant | 3 × 3 | 1,397.8 | 120.2 | 11.63× faster |
| Output reuse: std | 8 × 3, float64 | 5,122.1 | 429.1 | 11.94× faster |
| linspace | 3 elements | 2,293.6 | 191.8 | 11.96× faster |
| Output reuse: var | 8 × 3, float64 | 4,912.6 | 409.1 | 12.01× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,852.8 | 404.0 | 12.01× faster |
| 2D vector normalization | pre-existing rows | 1,133.1 | 93.0 | 12.18× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,433.1 | 932.3 | 12.26× faster |
| tile | 3 elements | 1,879.9 | 149.7 | 12.56× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,301.9 | 2,168.8 | 12.59× faster |
| 3D vector normalization | pre-existing rows | 1,144.7 | 90.9 | 12.59× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,184.2 | 2,105.1 | 12.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,733.8 | 2,119.8 | 13.08× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,350.5 | 549.6 | 13.37× faster |
| argwhere | 3 elements | 1,520.2 | 112.6 | 13.50× faster |
| Arguments: var correction | 8 × 3, float64 | 5,206.8 | 384.1 | 13.56× faster |
| roll | 3 elements | 4,056.1 | 297.8 | 13.62× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,051.2 | 510.3 | 13.82× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,794.6 | 2,119.8 | 14.06× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 26,065.4 | 1,849.9 | 14.09× faster |
| nanmax | 3 elements, finite/NaN | 1,594.4 | 112.3 | 14.20× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,492.2 | 1,864.7 | 14.21× faster |
| normalize | 3 elements | 1,101.2 | 77.5 | 14.21× faster |
| Arguments: unique options | 8 elements | 7,715.6 | 533.6 | 14.46× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,461.3 | 513.7 | 14.52× faster |
| Array protocol: contains | 3 int64 elements | 943.0 | 63.9 | 14.76× faster |
| nanmin | 3 elements, finite/NaN | 1,615.4 | 108.8 | 14.85× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,134.0 | 1,756.7 | 14.88× faster |
| unique | 1,024 elements | 6,922.5 | 463.1 | 14.95× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,501.1 | 359.1 | 15.32× faster |
| Arguments: std correction | 8 × 3, float64 | 5,256.8 | 339.1 | 15.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,878.0 | 1,584.9 | 15.70× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,002.3 | 299.3 | 16.71× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,356.5 | 319.2 | 16.78× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 54,721.7 | 2,934.3 | 18.65× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,745.3 | 838.1 | 18.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,259.0 | 1,077.0 | 18.81× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,466.7 | 1,334.7 | 19.08× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,613.9 | 1,329.7 | 19.26× faster |
| unique | 3 elements | 4,272.5 | 213.6 | 20.00× faster |
| unique: axis=0, return index | 8 × 2 | 13,278.0 | 490.7 | 27.06× faster |
| isclose | 3 elements | 7,964.6 | 273.5 | 29.12× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,939.8 | 598.5 | 29.97× faster |
| std | 3 elements | 4,874.1 | 162.2 | 30.05× faster |
| unique: axis=0, return counts | 512 × 2 | 140,121.1 | 4,239.5 | 33.05× faster |
| unique: axis=0, return counts | 8 × 2 | 16,074.9 | 471.1 | 34.12× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,717.9 | 623.2 | 34.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 137,324.1 | 3,871.5 | 35.47× faster |
| var | 3 elements | 4,499.3 | 117.3 | 38.36× faster |
| unique: axis=0, return index | 512 × 2 | 132,230.8 | 3,287.6 | 40.22× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 182,640.0 | 4,319.1 | 42.29× faster |
| allclose | 3 elements | 9,256.2 | 152.2 | 60.82× faster |
| cross | 3 elements | 10,590.0 | 91.8 | 115.36× faster |
| 3D vector cross product | pre-existing rows | 10,490.9 | 89.3 | 117.48× faster |
| Array protocol: repr | 3 int64 elements | 12,062.1 | 100.4 | 120.14× faster |
| coplanar | 4 points | 12,992.6 | 46.5 | 279.41× faster |
| coplanar | 1,024 points | 663,013.3 | 907.1 | 730.92× faster |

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

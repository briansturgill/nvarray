# nvarray full benchmark (aarch64, linux)

**2026-12-16 05:54 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.38× faster** · Average nvarray vs NumPy: **3.88× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 81,125.4 | 85,651.7 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 59.5 | 62.1 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 59.5 | 61.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 60.1 | 62.1 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 60.1 | 62.1 | 1.03× slower |
| Array method: reshape **NumPy wins** | 1,024 elements | 148.6 | 150.6 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 48.8 | 49.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 49.6 | 49.8 | 1.00× slower |
| Array method: tobytes | 1,024 elements | 187.5 | 187.3 | 1.00× faster |
| Array method: tolist | 3 elements | 115.3 | 112.7 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 67,138.3 | 63,334.8 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 149.1 | 139.2 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 149.1 | 139.2 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 149.1 | 139.2 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 149.1 | 139.2 | 1.07× faster |
| Array method: tobytes | 3 elements | 85.1 | 79.3 | 1.07× faster |
| Array method: tolist | 1,024 elements | 14,754.3 | 13,738.0 | 1.07× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,909.3 | 60,064.4 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 245.1 | 220.2 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,056.1 | 945.9 | 1.12× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 923.0 | 820.0 | 1.13× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 923.0 | 820.0 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 923.0 | 820.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,324.1 | 48,856.5 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,205.5 | 1,064.4 | 1.13× faster |
| Array method: transpose | 3 elements | 181.9 | 159.6 | 1.14× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,076.0 | 922.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 718.0 | 615.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 718.0 | 615.0 | 1.17× faster |
| Arguments: astype copy | 512 × 3, float64 | 164.0 | 139.1 | 1.18× faster |
| Array method: transpose | 1,024 elements | 169.9 | 142.5 | 1.19× faster |
| zeros | 1,024 elements | 170.7 | 142.8 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,230.0 | 1,025.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 157.0 | 129.5 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 169.0 | 139.2 | 1.21× faster |
| Array method: ravel | 1,024 elements | 101.7 | 82.4 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 208.8 | 168.9 | 1.24× faster |
| Array method: ravel | 3 elements | 102.6 | 82.4 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,025.0 | 820.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,025.0 | 820.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,006.5 | 805.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,007.0 | 805.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 695.9 | 546.8 | 1.27× faster |
| Array method: reshape | 3 elements | 148.3 | 116.5 | 1.27× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,436.0 | 1,127.0 | 1.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,123.5 | 879.8 | 1.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 906.0 | 705.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 923.0 | 718.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 923.0 | 717.5 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 922.5 | 717.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 923.0 | 717.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 923.0 | 717.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 923.0 | 717.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,332.0 | 1,025.0 | 1.30× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 871.5 | 666.0 | 1.31× faster |
| nvarray | 3 elements | 112.1 | 85.6 | 1.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,006.5 | 755.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.0 | 922.5 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 820.0 | 615.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 820.0 | 615.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 820.0 | 615.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 820.0 | 615.0 | 1.33× faster |
| in-place power | 3 elements | 795.0 | 596.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,230.0 | 922.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,230.0 | 922.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 820.5 | 615.0 | 1.33× faster |
| integer less | 1,024 elements, int64 | 350.6 | 261.1 | 1.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 956.0 | 705.0 | 1.36× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 974.0 | 717.5 | 1.36× faster |
| iterable | 3 elements | 99.9 | 73.5 | 1.36× faster |
| nvarray | 1,024 elements | 171.8 | 125.4 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,633.9 | 8,472.4 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,127.5 | 820.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,127.5 | 820.0 | 1.38× faster |
| maximum | 1,024 elements | 389.7 | 283.4 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,128.0 | 820.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,128.0 | 820.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,128.0 | 820.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,128.0 | 820.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,128.0 | 820.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,128.0 | 820.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,128.0 | 820.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,128.0 | 820.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,128.0 | 820.0 | 1.38× faster |
| random.seed | seed value | 1,380.3 | 1,003.1 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 616.4 | 447.4 | 1.38× faster |
| count nonzero | 1,024 elements | 446.3 | 323.1 | 1.38× faster |
| minimum | 1,024 elements | 428.6 | 309.1 | 1.39× faster |
| empty | 3 elements | 109.1 | 78.5 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,547.7 | 8,303.3 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,399.0 | 8,195.7 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,153.0 | 1,538.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,153.0 | 1,538.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,435.0 | 1,025.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,435.0 | 1,025.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,410.0 | 1,007.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,507.0 | 6,047.0 | 1.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,230.0 | 871.5 | 1.41× faster |
| Output reuse: divmod | 8 × 3, float64 | 715.8 | 507.0 | 1.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,230.0 | 871.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,610.0 | 6,048.0 | 1.42× faster |
| zeros | 3 elements | 112.1 | 78.6 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,006.0 | 705.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,006.0 | 705.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,006.0 | 705.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,025.0 | 718.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,025.0 | 718.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,025.0 | 718.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,006.0 | 704.5 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,051.0 | 1,436.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,007.0 | 705.0 | 1.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,051.0 | 1,435.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,007.0 | 704.5 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,025.5 | 717.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,007.0 | 704.0 | 1.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,328.0 | 3,019.0 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 785.4 | 546.8 | 1.44× faster |
| Array protocol: unpickle | 3 int64 elements | 2,227.7 | 1,550.6 | 1.44× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,179.0 | 820.0 | 1.44× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,179.0 | 820.0 | 1.44× faster |
| Arguments: bincount weights | 8 elements | 357.9 | 248.6 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,332.0 | 923.0 | 1.44× faster |
| Arguments: transpose axes | 8 × 3, float64 | 387.7 | 268.5 | 1.44× faster |
| Arguments: transpose axes | 512 × 3, float64 | 387.7 | 268.4 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,332.0 | 922.0 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,333.0 | 922.5 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.5 | 922.0 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,333.0 | 922.0 | 1.45× faster |
| add | 1,024 elements | 393.3 | 271.5 | 1.45× faster |
| where(condition): 1d | 8 elements | 297.2 | 205.0 | 1.45× faster |
| sqrt | 1,024 elements | 477.0 | 328.8 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,640.0 | 1,128.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,428.0 | 3,019.5 | 1.47× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,128.0 | 769.0 | 1.47× faster |
| empty | 1,024 elements | 145.7 | 99.2 | 1.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,082.0 | 2,097.8 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,281.0 | 871.0 | 1.47× faster |
| fabs | 3 elements | 208.2 | 141.4 | 1.47× faster |
| Arguments: empty like shape | 8 × 3, float64 | 308.2 | 208.8 | 1.48× faster |
| multiply | 1,024 elements | 391.7 | 265.1 | 1.48× faster |
| isinf | 1,024 elements | 321.6 | 217.0 | 1.48× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,918.8 | 1,292.5 | 1.48× faster |
| operator.xor | 1,024 elements | 439.2 | 295.0 | 1.49× faster |
| isnan | 1,024 elements | 328.8 | 220.1 | 1.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,230.0 | 821.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 922.0 | 615.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 922.0 | 615.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 922.0 | 615.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 922.0 | 615.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 922.0 | 615.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 922.0 | 615.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,509.0 | 1,006.5 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 923.0 | 615.5 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 923.0 | 615.5 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.0 | 820.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.0 | 820.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.0 | 820.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 820.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 820.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,230.0 | 820.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,230.0 | 820.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,230.0 | 820.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,230.0 | 820.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,230.0 | 820.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,230.0 | 820.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,460.0 | 1,640.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,230.0 | 820.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,230.0 | 820.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,230.0 | 820.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,230.0 | 820.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,230.0 | 820.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,230.0 | 820.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,230.0 | 820.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,230.0 | 820.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,230.0 | 820.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,230.0 | 820.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,230.0 | 820.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,230.0 | 820.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,230.0 | 820.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,230.0 | 820.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,230.0 | 820.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,265.1 | 2,843.4 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 328.1 | 218.7 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,020.0 | 2,013.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,230.5 | 820.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,230.5 | 820.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,230.5 | 820.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,230.5 | 820.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,208.0 | 805.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,193.0 | 795.0 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 1,193.0 | 795.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.0 | 717.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 923.0 | 615.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 923.0 | 615.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 923.0 | 615.0 | 1.50× faster |
| array | 3 elements | 191.2 | 127.3 | 1.50× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,243.6 | 4,145.8 | 1.51× faster |
| Output reuse: isfinite | 512 × 3, float64 | 407.7 | 268.5 | 1.52× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 348.0 | 228.6 | 1.52× faster |
| float64 | scalar 3 | 110.4 | 72.5 | 1.52× faster |
| Arguments: sort descending | 512 × 3, float64 | 5,915.5 | 3,882.4 | 1.52× faster |
| float64 | scalar 1,024 | 109.8 | 72.0 | 1.52× faster |
| Output reuse: degrees | 8 × 3, float64 | 288.3 | 188.9 | 1.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,332.5 | 871.5 | 1.53× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,333.0 | 871.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,079.6 | 3,966.9 | 1.53× faster |
| mod | 3 elements | 210.5 | 137.3 | 1.53× faster |
| trunc | 3 elements | 215.4 | 140.3 | 1.54× faster |
| sqrt out | 512 elements | 440.7 | 287.0 | 1.54× faster |
| where(condition): 2d | 8 × 2 | 440.8 | 287.0 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 349.7 | 227.3 | 1.54× faster |
| Output reuse: radians | 8 × 3, float64 | 298.2 | 193.8 | 1.54× faster |
| integer multiply | 1,024 elements, int64 | 522.4 | 338.3 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,711.5 | 1,107.0 | 1.55× faster |
| Output reuse: subtract | 512 × 3, float64 | 576.6 | 372.9 | 1.55× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,279.2 | 3,410.2 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,114.8 | 3,300.5 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,120.0 | 2,013.0 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 586.6 | 377.8 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,435.0 | 923.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,435.0 | 923.0 | 1.55× faster |
| Array method: copy | 3 elements | 147.0 | 94.5 | 1.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,435.0 | 922.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,435.0 | 922.0 | 1.56× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,865.0 | 6,970.0 | 1.56× faster |
| greater equal | 1,024 elements | 345.3 | 221.3 | 1.56× faster |
| iterable | 1,024 elements | 99.4 | 63.7 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,281.0 | 820.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,281.0 | 820.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,281.0 | 820.0 | 1.56× faster |
| greater | 1,024 elements | 337.6 | 216.1 | 1.56× faster |
| deg2rad | 3 elements | 200.0 | 127.8 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 576.7 | 367.9 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.0 | 718.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.0 | 718.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.0 | 718.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.0 | 718.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.0 | 718.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.0 | 718.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.0 | 718.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.0 | 718.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.0 | 717.5 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.0 | 717.5 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.0 | 718.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,128.0 | 718.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,128.0 | 718.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,128.0 | 718.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.0 | 718.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,128.0 | 718.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,128.0 | 718.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,128.0 | 718.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,128.0 | 718.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,383.0 | 2,153.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.5 | 717.5 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.0 | 717.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.0 | 717.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.0 | 717.0 | 1.57× faster |
| in-place power | 1,024 elements | 1,094.0 | 696.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,235.3 | 2,694.3 | 1.57× faster |
| radians | 3 elements | 195.8 | 124.5 | 1.57× faster |
| take | 1,024 elements | 1,328.5 | 844.5 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.0 | 717.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,128.0 | 717.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.0 | 717.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,128.0 | 717.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,128.0 | 717.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.0 | 717.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.0 | 717.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,128.0 | 717.0 | 1.57× faster |
| Output reuse: isinf | 512 × 3, float64 | 407.6 | 258.5 | 1.58× faster |
| arcsinh | 3 elements | 227.3 | 143.9 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,120.0 | 8,303.0 | 1.58× faster |
| integer subtract | 1,024 elements, int64 | 422.9 | 267.3 | 1.58× faster |
| floor divide | 1,024 elements | 3,995.3 | 2,524.3 | 1.58× faster |
| Output reuse: signbit | 512 × 3, float64 | 377.8 | 238.6 | 1.58× faster |
| in-place mod | 3 elements | 944.5 | 596.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,610.0 | 5,433.0 | 1.58× faster |
| bincount | 3 elements | 223.3 | 140.9 | 1.58× faster |
| Arguments: bincount weights | 512 elements | 835.1 | 526.9 | 1.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 417.5 | 263.4 | 1.59× faster |
| remainder | 3 elements | 222.5 | 140.3 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,063.6 | 3,187.8 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 347.9 | 218.8 | 1.59× faster |
| fmin | 3 elements | 243.0 | 152.8 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 352.9 | 221.8 | 1.59× faster |
| less equal | 1,024 elements | 357.7 | 224.7 | 1.59× faster |
| Output reuse: square | 512 × 3, float64 | 427.6 | 268.5 | 1.59× faster |
| random.rand | 1,024 elements | 3,465.7 | 2,175.6 | 1.59× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 507.1 | 318.2 | 1.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,230.0 | 769.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,230.0 | 769.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,640.0 | 1,025.0 | 1.60× faster |
| in-place bitwise xor | 1,024 elements | 1,193.0 | 745.5 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,231.0 | 769.0 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 354.6 | 221.4 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 360.3 | 223.9 | 1.61× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,558.0 | 6,560.0 | 1.61× faster |
| var | 3 elements | 4,351.2 | 2,703.5 | 1.61× faster |
| fmax | 3 elements | 240.4 | 149.2 | 1.61× faster |
| Array method: flatten | 3 elements | 157.9 | 97.9 | 1.61× faster |
| less | 1,024 elements | 357.5 | 221.5 | 1.61× faster |
| equal | 1,024 elements | 350.9 | 217.3 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,153.0 | 1,333.0 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 417.6 | 258.5 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,485.0 | 2,153.0 | 1.62× faster |
| Arguments: empty like shape | 512 × 3, float64 | 338.0 | 208.8 | 1.62× faster |
| Array method: flatten | 1,024 elements | 294.0 | 181.3 | 1.62× faster |
| integer operator.multiply | 1,024 elements, int64 | 556.7 | 343.1 | 1.62× faster |
| Output reuse: abs | 512 × 3, float64 | 427.5 | 263.4 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,405.0 | 5,176.5 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.0 | 820.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.0 | 820.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,332.0 | 820.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,332.0 | 820.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,332.0 | 820.0 | 1.62× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,308.0 | 805.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,332.5 | 820.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,332.5 | 820.0 | 1.62× faster |
| var | 1,024 elements | 5,074.5 | 3,122.2 | 1.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,333.0 | 820.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,333.0 | 820.0 | 1.63× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,309.0 | 805.0 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,354.0 | 5,125.0 | 1.63× faster |
| sinh | 3 elements | 232.5 | 142.4 | 1.63× faster |
| Array method: copy | 1,024 elements | 286.6 | 175.4 | 1.63× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 357.9 | 218.7 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,812.0 | 1,107.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,405.0 | 5,125.0 | 1.64× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,043.9 | 636.3 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,179.0 | 718.0 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,179.0 | 718.0 | 1.64× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,179.0 | 718.0 | 1.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,179.0 | 718.0 | 1.64× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,179.0 | 718.0 | 1.64× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,179.0 | 718.0 | 1.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,358.0 | 1,435.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,358.0 | 1,435.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,358.0 | 1,435.0 | 1.64× faster |
| integer operator.less equal | 1,024 elements, int64 | 371.4 | 225.9 | 1.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 735.7 | 447.4 | 1.64× faster |
| arcsin | 1,024 elements | 3,900.6 | 2,371.5 | 1.64× faster |
| integer operator.less | 1,024 elements, int64 | 367.9 | 223.4 | 1.65× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,435.0 | 871.0 | 1.65× faster |
| Output reuse: exp | 8 × 3, float64 | 328.1 | 198.8 | 1.65× faster |
| arctan | 1,024 elements | 3,146.2 | 1,904.0 | 1.65× faster |
| Output reuse: floor | 512 × 3, float64 | 427.5 | 258.5 | 1.65× faster |
| Output reuse: ceil | 512 × 3, float64 | 427.5 | 258.5 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,204.0 | 1,332.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,204.0 | 1,332.0 | 1.65× faster |
| integer operator.subtract | 1,024 elements, int64 | 431.9 | 261.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,507.0 | 5,125.0 | 1.66× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,722.2 | 1,035.4 | 1.66× faster |
| Array method: all | 1,024 elements | 681.2 | 409.5 | 1.66× faster |
| in-place left shift | 3 elements | 994.0 | 597.0 | 1.66× faster |
| sin out | 8 elements | 307.5 | 184.5 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,025.0 | 615.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,025.0 | 615.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,025.0 | 615.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,025.0 | 615.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,025.0 | 615.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,025.0 | 615.0 | 1.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.5 | 149.1 | 1.67× faster |
| in-place floor divide | 3 elements | 994.0 | 596.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 994.0 | 596.0 | 1.67× faster |
| in-place bitwise or | 3 elements | 994.0 | 596.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 994.0 | 596.0 | 1.67× faster |
| in-place right shift | 3 elements | 994.0 | 596.0 | 1.67× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,456.5 | 4,467.2 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 368.1 | 220.1 | 1.67× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,405.0 | 5,023.0 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 372.3 | 222.3 | 1.67× faster |
| indices | 32 × 32 | 2,178.2 | 1,299.4 | 1.68× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,665.0 | 1,589.0 | 1.68× faster |
| Arguments: fromiter count | 8 Python integers | 517.0 | 308.2 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 517.0 | 308.2 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 750.7 | 447.4 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,153.0 | 1,281.5 | 1.68× faster |
| isfinite | 1,024 elements | 311.7 | 185.4 | 1.68× faster |
| log1p | 3 elements | 215.9 | 128.4 | 1.68× faster |
| integer add | 3 elements, int64 | 211.6 | 125.7 | 1.68× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 429.5 | 255.1 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,280.0 | 1,948.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,280.0 | 1,947.0 | 1.68× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,768.0 | 1,640.0 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 268.5 | 159.0 | 1.69× faster |
| Output reuse: sqrt | 8 × 3, float64 | 268.5 | 159.0 | 1.69× faster |
| fmax | 1,024 elements | 408.8 | 242.0 | 1.69× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.4 | 258.5 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.0 | 666.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,128.0 | 666.5 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 372.8 | 220.1 | 1.69× faster |
| Array method: astype | 3 elements | 196.5 | 116.0 | 1.69× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,811.2 | 1,659.3 | 1.69× faster |
| bitwise and | 1,024 elements | 425.4 | 250.9 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 338.0 | 198.9 | 1.70× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,455.0 | 6,150.0 | 1.70× faster |
| degrees | 3 elements | 196.3 | 115.4 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 4,818.0 | 1.70× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 432.5 | 254.1 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 626.3 | 367.9 | 1.70× faster |
| bitwise xor | 1,024 elements | 430.7 | 252.4 | 1.71× faster |
| bitwise or | 1,024 elements | 429.2 | 251.3 | 1.71× faster |
| divide | 3 elements | 207.8 | 121.6 | 1.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 527.0 | 308.2 | 1.71× faster |
| signbit | 1,024 elements | 294.1 | 171.9 | 1.71× faster |
| true divide | 3 elements | 209.5 | 122.4 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 718.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 718.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 718.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 718.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 718.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,230.0 | 718.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,230.0 | 718.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 718.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,230.0 | 718.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 718.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 718.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 718.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 718.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 718.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.0 | 718.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 718.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,230.0 | 718.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,230.0 | 718.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,230.0 | 718.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,230.0 | 718.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 357.9 | 208.8 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,193.0 | 696.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,193.0 | 696.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 717.5 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 717.5 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 717.5 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.0 | 717.5 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.0 | 717.5 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,230.0 | 717.5 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,460.0 | 1,435.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,460.0 | 1,435.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,460.0 | 1,435.0 | 1.71× faster |
| integer floor divide | 3 elements, int64 | 207.1 | 120.8 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 717.0 | 1.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,230.0 | 717.0 | 1.72× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.0 | 717.0 | 1.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 717.0 | 1.72× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.0 | 717.0 | 1.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 717.0 | 1.72× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.0 | 717.0 | 1.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,230.0 | 717.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,230.0 | 717.0 | 1.72× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,230.0 | 717.0 | 1.72× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,230.0 | 717.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,230.5 | 717.0 | 1.72× faster |
| not equal | 1,024 elements | 382.8 | 223.0 | 1.72× faster |
| log2 | 3 elements | 214.4 | 124.8 | 1.72× faster |
| arcsinh | 1,024 elements | 6,052.1 | 3,522.6 | 1.72× faster |
| Output reuse: square | 8 × 3, float64 | 273.4 | 159.1 | 1.72× faster |
| power | 1,024 elements | 6,058.8 | 3,523.7 | 1.72× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 427.5 | 248.6 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,302.0 | 4,818.0 | 1.72× faster |
| around.decimals | 1,024 elements | 1,948.1 | 1,130.5 | 1.72× faster |
| pow | 1,024 elements | 6,062.5 | 3,518.1 | 1.72× faster |
| rad2deg | 3 elements | 195.6 | 113.4 | 1.72× faster |
| exp | 3 elements | 212.3 | 122.7 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 447.4 | 258.5 | 1.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,768.0 | 1,589.0 | 1.74× faster |
| integer operator.add | 3 elements, int64 | 233.2 | 133.7 | 1.74× faster |
| floor divide | 3 elements | 219.6 | 125.9 | 1.74× faster |
| round.decimals | 1,024 elements | 1,938.8 | 1,110.8 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,435.0 | 820.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,435.0 | 820.0 | 1.75× faster |
| sqrt out | 8 elements | 287.0 | 164.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,435.0 | 820.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,435.0 | 820.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,435.0 | 820.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,435.0 | 820.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,409.0 | 805.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,409.0 | 805.0 | 1.75× faster |
| Output reuse: log | 8 × 3, float64 | 348.0 | 198.8 | 1.75× faster |
| fmin | 1,024 elements | 420.7 | 239.9 | 1.75× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,947.8 | 5,080.4 | 1.76× faster |
| expm1 | 3 elements | 223.7 | 126.9 | 1.76× faster |
| integer minimum | 1,024 elements, int64 | 377.5 | 213.9 | 1.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,020.0 | 1,711.0 | 1.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,020.0 | 1,711.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,357.0 | 1,332.5 | 1.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,358.0 | 1,333.0 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,358.0 | 1,333.0 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,178.8 | 666.3 | 1.77× faster |
| integer subtract | 3 elements, int64 | 215.8 | 121.9 | 1.77× faster |
| divide | 1,024 elements | 408.1 | 230.0 | 1.77× faster |
| integer multiply | 3 elements, int64 | 216.5 | 122.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,573.0 | 2,013.0 | 1.77× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 201.4 | 113.4 | 1.78× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 556.8 | 313.2 | 1.78× faster |
| true divide | 1,024 elements | 411.4 | 230.8 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,281.0 | 718.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,563.0 | 1,435.0 | 1.79× faster |
| fmin.different | 3 elements | 218.6 | 122.3 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,610.0 | 4,817.0 | 1.79× faster |
| Output reuse: log2 | 8 × 3, float64 | 338.0 | 188.9 | 1.79× faster |
| integer add | 1,024 elements, int64 | 411.0 | 229.2 | 1.79× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 606.5 | 338.0 | 1.79× faster |
| subtract | 1,024 elements | 398.2 | 221.3 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,623.0 | 2,013.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,718.0 | 1,510.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,718.0 | 1,509.5 | 1.80× faster |
| concatenate | 1,024 elements | 612.6 | 340.2 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,718.0 | 1,509.0 | 1.80× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,353.0 | 5,740.0 | 1.80× faster |
| integer maximum | 1,024 elements, int64 | 389.0 | 215.6 | 1.80× faster |
| integer operator.not equal | 1,024 elements, int64 | 398.0 | 220.3 | 1.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,409.0 | 1,333.0 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,713.0 | 4,817.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,713.0 | 4,817.0 | 1.81× faster |
| Arguments: take clip | 512 × 3, float64 | 1,620.6 | 894.8 | 1.81× faster |
| Output reuse: sign | 8 × 3, float64 | 288.3 | 159.1 | 1.81× faster |
| Output reuse: logical not | 8 × 3, float64 | 288.3 | 159.1 | 1.81× faster |
| logical xor | 3 elements | 205.9 | 113.6 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,973.0 | 1,640.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,610.0 | 4,715.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,764.0 | 5,335.0 | 1.83× faster |
| Output reuse: rint | 8 × 3, float64 | 273.4 | 149.2 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.0 | 615.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.0 | 615.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,127.0 | 615.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,128.0 | 615.5 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,128.0 | 615.5 | 1.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,128.0 | 615.5 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.5 | 615.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,255.0 | 1,230.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,128.0 | 615.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,128.0 | 615.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,128.0 | 615.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,128.0 | 615.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,128.0 | 615.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,128.0 | 615.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,630.0 | 2,517.0 | 1.84× faster |
| fmin.different | 1,024 elements | 389.1 | 211.4 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 348.0 | 188.9 | 1.84× faster |
| Output reuse: expm1 | 8 × 3, float64 | 348.0 | 188.9 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 348.0 | 188.9 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,024.0 | 1,640.0 | 1.84× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,460.0 | 1,333.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,460.0 | 1,333.0 | 1.85× faster |
| arcsin | 3 elements | 236.1 | 127.9 | 1.85× faster |
| Output reuse: tan | 8 × 3, float64 | 357.9 | 193.8 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,460.0 | 1,332.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,460.0 | 1,332.0 | 1.85× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.0 | 666.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.0 | 666.0 | 1.85× faster |
| arctan2 | 3 elements | 225.8 | 122.2 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 735.8 | 397.9 | 1.85× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,383.8 | 748.2 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 735.7 | 397.7 | 1.85× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 367.8 | 198.8 | 1.85× faster |
| Output reuse: vecdot | 8 × 3, float64 | 497.1 | 268.5 | 1.85× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 507.0 | 273.4 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 4,941.2 | 2,664.5 | 1.85× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,332.0 | 718.0 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,309.0 | 705.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,665.0 | 1,435.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.0 | 717.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,332.0 | 717.0 | 1.86× faster |
| logical or | 3 elements | 214.7 | 115.5 | 1.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,086.5 | 584.3 | 1.86× faster |
| 2D vector component-wise division | pre-existing rows | 230.5 | 123.6 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,764.0 | 5,235.0 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,943.0 | 5,330.0 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 278.4 | 149.2 | 1.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 278.4 | 149.2 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 278.4 | 149.2 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,818.0 | 1,510.0 | 1.87× faster |
| integer negative | 1,024 elements, int64 | 331.3 | 177.5 | 1.87× faster |
| Output reuse: abs | 8 × 3, float64 | 278.4 | 149.1 | 1.87× faster |
| Output reuse: negative | 8 × 3, float64 | 278.4 | 149.1 | 1.87× faster |
| Output reuse: positive | 8 × 3, float64 | 278.4 | 149.1 | 1.87× faster |
| Output reuse: floor | 8 × 3, float64 | 278.4 | 149.1 | 1.87× faster |
| Output reuse: ceil | 8 × 3, float64 | 278.4 | 149.1 | 1.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 278.4 | 149.1 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 278.4 | 149.1 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,965.0 | 5,335.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,148.0 | 5,432.0 | 1.87× faster |
| logical or | 1,024 elements | 659.2 | 352.1 | 1.87× faster |
| empty like | 3 elements | 184.3 | 98.4 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,019.5 | 1,611.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,020.0 | 1,611.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 745.6 | 397.7 | 1.87× faster |
| unique: return counts | 512 elements | 6,303.9 | 3,362.1 | 1.87× faster |
| integer pow | 3 elements, int64 | 215.4 | 114.8 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,731.0 | 2,517.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 467.3 | 248.5 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 785.4 | 417.6 | 1.88× faster |
| Array method: min | 1,024 elements | 406.3 | 215.8 | 1.88× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,984.1 | 2,110.1 | 1.89× faster |
| Output reuse: sign | 512 × 3, float64 | 845.0 | 447.4 | 1.89× faster |
| logical and | 1,024 elements | 671.6 | 354.7 | 1.89× faster |
| integer operator.add | 1,024 elements, int64 | 412.2 | 217.7 | 1.89× faster |
| integer power | 3 elements, int64 | 216.3 | 114.2 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 11,070.0 | 5,843.0 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 357.9 | 188.9 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 745.6 | 393.0 | 1.90× faster |
| Output reuse: log10 | 8 × 3, float64 | 377.8 | 198.8 | 1.90× faster |
| trunc | 1,024 elements | 369.2 | 194.2 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,764.5 | 5,134.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,763.0 | 5,133.0 | 1.90× faster |
| Output reuse: sinh | 8 × 3, float64 | 397.7 | 208.8 | 1.90× faster |
| rint | 1,024 elements | 352.3 | 184.4 | 1.91× faster |
| integer divmod | 3 elements, int64 | 492.0 | 256.9 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 457.3 | 238.6 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,179.0 | 615.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,358.0 | 1,230.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,358.0 | 1,230.0 | 1.92× faster |
| Output reuse: exp | 512 × 3, float64 | 3,927.1 | 2,048.1 | 1.92× faster |
| Array method: max | 1,024 elements | 412.1 | 214.9 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,460.0 | 1,281.5 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.0 | 1,333.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,563.0 | 1,333.0 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,025.0 | 533.0 | 1.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,563.0 | 1,332.0 | 1.92× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,281.5 | 666.0 | 1.92× faster |
| abs | 1,024 elements | 348.0 | 180.4 | 1.93× faster |
| right shift | 3 elements | 209.3 | 108.4 | 1.93× faster |
| hypot | 3 elements | 214.0 | 110.7 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 288.4 | 149.1 | 1.93× faster |
| negative | 1,024 elements | 340.1 | 175.7 | 1.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,178.0 | 1,640.0 | 1.94× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,312.4 | 676.0 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,632.0 | 7,021.5 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,383.0 | 1,742.0 | 1.94× faster |
| fromiter | 3 elements | 389.1 | 200.0 | 1.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 367.8 | 188.9 | 1.95× faster |
| integer true divide | 1,024 elements, int64 | 1,082.1 | 554.5 | 1.95× faster |
| signbit | 3 elements | 206.1 | 105.6 | 1.95× faster |
| integer divide | 1,024 elements, int64 | 1,082.4 | 554.0 | 1.95× faster |
| left shift | 3 elements | 213.0 | 108.9 | 1.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 943.0 | 481.7 | 1.96× faster |
| random.uniform | 1,024 elements | 5,075.0 | 2,592.1 | 1.96× faster |
| Arguments: astype dtype | 512 × 3, float64 | 507.0 | 258.5 | 1.96× faster |
| absolute | 1,024 elements | 352.8 | 179.8 | 1.96× faster |
| log10 | 3 elements | 223.2 | 113.4 | 1.97× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,686.5 | 4,920.0 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,958.6 | 994.2 | 1.97× faster |
| bitwise xor | 3 elements | 210.9 | 106.9 | 1.97× faster |
| integer not equal | 1,024 elements, int64 | 440.2 | 222.7 | 1.98× faster |
| integer operator.multiply | 3 elements, int64 | 233.4 | 117.9 | 1.98× faster |
| square | 3 elements | 213.3 | 107.7 | 1.98× faster |
| exp | 1,024 elements | 3,109.4 | 1,570.0 | 1.98× faster |
| copysign | 1,024 elements | 642.5 | 324.3 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,243.6 | 3,141.7 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,348.0 | 9,225.0 | 1.99× faster |
| square | 1,024 elements | 365.6 | 183.8 | 1.99× faster |
| arctan | 3 elements | 213.3 | 107.2 | 1.99× faster |
| bitwise or | 3 elements | 210.3 | 105.5 | 1.99× faster |
| bitwise and | 3 elements | 213.3 | 106.9 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,435.0 | 718.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,435.0 | 718.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,845.0 | 923.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,845.0 | 923.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,665.0 | 1,333.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 298.3 | 149.2 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 357.9 | 179.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,767.5 | 1,384.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,767.9 | 1,384.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,114.0 | 1,057.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,214.0 | 1,107.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 615.0 | 2.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,635.0 | 4,817.5 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,230.0 | 615.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,358.0 | 1,179.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,485.0 | 1,742.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,665.0 | 1,332.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,665.0 | 1,332.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,665.0 | 1,332.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,665.0 | 1,332.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,665.0 | 1,332.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,665.0 | 1,332.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,665.0 | 1,332.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,665.0 | 1,332.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,665.0 | 1,332.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.5 | 615.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,215.0 | 1,107.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,845.0 | 922.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,435.0 | 717.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,435.0 | 717.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,435.0 | 717.0 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,512.4 | 1,752.7 | 2.00× faster |
| isfinite | 3 elements | 216.4 | 107.7 | 2.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,916.5 | 5,432.0 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 323.8 | 161.1 | 2.01× faster |
| integer operator.subtract | 3 elements, int64 | 232.2 | 115.4 | 2.01× faster |
| integer operator.negative | 1,024 elements, int64 | 341.9 | 169.9 | 2.01× faster |
| logical not | 1,024 elements | 617.2 | 306.0 | 2.02× faster |
| 3D vector component-wise division | pre-existing rows | 231.4 | 114.7 | 2.02× faster |
| integer less | 3 elements, int64 | 207.0 | 102.5 | 2.02× faster |
| cos | 3 elements | 201.0 | 99.5 | 2.02× faster |
| tan | 3 elements | 193.4 | 95.7 | 2.02× faster |
| log | 3 elements | 214.9 | 106.2 | 2.02× faster |
| sin | 3 elements | 197.7 | 97.7 | 2.02× faster |
| empty like | 1,024 elements | 197.3 | 97.3 | 2.03× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,101.6 | 543.1 | 2.03× faster |
| isscalar | 3 elements | 469.4 | 231.1 | 2.03× faster |
| arccos | 3 elements | 205.6 | 101.2 | 2.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,096.0 | 5,945.5 | 2.03× faster |
| isnan | 3 elements | 217.5 | 106.7 | 2.04× faster |
| isinf | 3 elements | 218.0 | 106.7 | 2.04× faster |
| integer remainder | 3 elements, int64 | 214.8 | 105.1 | 2.04× faster |
| log1p | 1,024 elements | 4,500.7 | 2,199.1 | 2.05× faster |
| expm1 | 1,024 elements | 3,504.0 | 1,709.8 | 2.05× faster |
| concatenate | 3 elements | 349.5 | 170.4 | 2.05× faster |
| Output reuse: power | 512 × 3, float64 | 8,629.7 | 4,195.6 | 2.06× faster |
| floor | 1,024 elements | 354.4 | 172.2 | 2.06× faster |
| Array method: astype | 1,024 elements | 447.5 | 217.2 | 2.06× faster |
| ceil | 1,024 elements | 323.6 | 157.0 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,383.0 | 1,640.0 | 2.06× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,272.6 | 616.4 | 2.06× faster |
| Output reuse: greater equal | 512 × 3, float64 | 616.4 | 298.4 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,177.5 | 1,538.0 | 2.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,240.0 | 3,020.0 | 2.07× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 953.3 | 461.2 | 2.07× faster |
| right shift | 1,024 elements | 485.7 | 234.2 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,767.5 | 1,333.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,768.0 | 1,333.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,767.0 | 1,332.5 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,767.0 | 1,332.5 | 2.08× faster |
| integer equal | 3 elements, int64 | 216.4 | 104.2 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,767.5 | 1,332.5 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,768.0 | 1,332.5 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,768.0 | 1,332.5 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,767.0 | 1,332.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,767.0 | 1,332.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,767.5 | 1,332.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,718.0 | 1,308.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,768.0 | 1,332.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,768.0 | 1,332.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,865.0 | 5,228.0 | 2.08× faster |
| integer operator.power | 3 elements, int64 | 229.8 | 110.5 | 2.08× faster |
| left shift | 1,024 elements | 453.5 | 217.6 | 2.08× faster |
| integer not equal | 3 elements, int64 | 218.4 | 104.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,314.5 | 1,107.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,315.0 | 1,107.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,315.0 | 1,107.0 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,214.0 | 1,057.0 | 2.09× faster |
| operator.floordiv | 3 elements | 225.6 | 107.6 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,114.0 | 1,007.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,114.0 | 1,007.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,114.0 | 1,007.0 | 2.10× faster |
| positive | 3 elements | 196.3 | 93.5 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,229.0 | 1,538.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,114.0 | 1,006.5 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,113.5 | 1,006.0 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,368.0 | 4,932.0 | 2.10× faster |
| integer greater | 3 elements, int64 | 218.0 | 103.7 | 2.10× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 397.7 | 188.9 | 2.11× faster |
| Output reuse: fmax | 8 × 3, float64 | 397.7 | 188.9 | 2.11× faster |
| integer greater equal | 3 elements, int64 | 220.1 | 104.5 | 2.11× faster |
| integer positive | 3 elements, int64 | 195.5 | 92.6 | 2.11× faster |
| frombuffer.writable | 1,024 elements | 163.2 | 77.2 | 2.11× faster |
| equal | 3 elements | 214.4 | 101.4 | 2.11× faster |
| logical not | 3 elements | 205.4 | 97.1 | 2.12× faster |
| squeeze | 1 × 16 × 64 | 207.1 | 97.9 | 2.12× faster |
| not equal | 3 elements | 218.2 | 103.1 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,624.0 | 1,711.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,624.0 | 1,711.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,959.0 | 4,227.0 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,865.0 | 5,125.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,567.0 | 1,208.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,485.0 | 1,640.0 | 2.12× faster |
| integer maximum | 3 elements, int64 | 215.4 | 101.1 | 2.13× faster |
| integer less equal | 3 elements, int64 | 210.5 | 98.8 | 2.13× faster |
| sign | 3 elements | 199.0 | 93.4 | 2.13× faster |
| Output reuse: greater | 512 × 3, float64 | 636.3 | 298.5 | 2.13× faster |
| Output reuse: less | 512 × 3, float64 | 636.3 | 298.4 | 2.13× faster |
| Output reuse: less equal | 512 × 3, float64 | 636.3 | 298.4 | 2.13× faster |
| frombuffer.writable | 3 elements | 163.7 | 76.7 | 2.13× faster |
| copy | 1,024 elements | 439.1 | 205.6 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,971.0 | 2,326.4 | 2.14× faster |
| bitwise not | 3 elements | 200.5 | 93.8 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,532.0 | 4,459.0 | 2.14× faster |
| ndim | 1,024 elements | 166.2 | 77.7 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,430.0 | 4,407.0 | 2.14× faster |
| integer minimum | 3 elements, int64 | 205.1 | 95.8 | 2.14× faster |
| isscalar | 1,024 elements | 471.5 | 220.2 | 2.14× faster |
| greater | 3 elements | 216.3 | 101.0 | 2.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 447.4 | 208.8 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,569.5 | 4,932.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,076.0 | 1,435.0 | 2.14× faster |
| less equal | 3 elements | 218.5 | 101.9 | 2.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,557.0 | 4,920.0 | 2.15× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,890.5 | 5,535.0 | 2.15× faster |
| invert | 3 elements | 202.4 | 94.2 | 2.15× faster |
| less | 3 elements | 220.9 | 102.8 | 2.15× faster |
| bitwise invert | 3 elements | 202.9 | 94.3 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,870.0 | 1,332.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,818.0 | 1,308.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,818.0 | 1,308.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,870.0 | 1,332.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,870.0 | 1,332.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,870.0 | 1,332.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,870.0 | 1,332.0 | 2.15× faster |
| integer positive | 1,024 elements, int64 | 381.9 | 177.2 | 2.16× faster |
| integer negative | 3 elements, int64 | 195.5 | 90.7 | 2.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 407.6 | 188.9 | 2.16× faster |
| operator.right shift | 3 elements | 236.6 | 109.6 | 2.16× faster |
| integer operator.absolute | 1,024 elements, int64 | 401.8 | 186.1 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,767.5 | 1,281.0 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,768.0 | 1,281.0 | 2.16× faster |
| minimum | 3 elements | 218.8 | 101.2 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,866.0 | 5,023.0 | 2.16× faster |
| operator.right shift | 1,024 elements | 509.8 | 235.4 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,617.0 | 1,208.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,617.0 | 1,208.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,617.0 | 1,208.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,617.0 | 1,208.0 | 2.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 387.8 | 179.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 387.8 | 179.0 | 2.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,963.0 | 906.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,666.0 | 1,230.0 | 2.17× faster |
| integer absolute | 1,024 elements, int64 | 370.6 | 170.8 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,267.0 | 4,731.0 | 2.17× faster |
| sum method: out | 8 × 4 × 3, float64 | 912.3 | 420.3 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,959.0 | 4,127.0 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,341.0 | 2,919.0 | 2.17× faster |
| maximum | 3 elements | 217.9 | 100.3 | 2.17× faster |
| ndim | 3 elements | 167.8 | 77.2 | 2.17× faster |
| bool | scalar 1,024 | 163.7 | 75.1 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,460.0 | 1,128.0 | 2.18× faster |
| operator.xor | 3 elements | 235.3 | 107.8 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,569.0 | 4,832.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,315.0 | 1,057.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,368.0 | 4,731.0 | 2.19× faster |
| operator.left shift | 1,024 elements | 475.0 | 216.5 | 2.19× faster |
| integer operator.bitwise and | 3 elements, int64 | 235.9 | 107.5 | 2.19× faster |
| Output reuse: clip | 512 × 3, float64 | 1,859.2 | 845.7 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,214.0 | 1,007.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,214.0 | 1,006.5 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,214.0 | 1,006.5 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,214.0 | 1,006.5 | 2.20× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,383.0 | 1,537.5 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,758.0 | 8,507.0 | 2.21× faster |
| Output reuse: equal | 512 × 3, float64 | 636.3 | 288.5 | 2.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,500.4 | 1,133.4 | 2.21× faster |
| Output reuse: power | 8 × 3, float64 | 526.9 | 238.6 | 2.21× faster |
| integer absolute | 3 elements, int64 | 182.1 | 82.4 | 2.21× faster |
| column stack | 1,024 elements | 1,578.8 | 714.0 | 2.21× faster |
| operator.left shift | 3 elements | 228.2 | 103.1 | 2.21× faster |
| copy | 3 elements | 290.0 | 131.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,120.0 | 1,409.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,120.0 | 1,409.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,178.0 | 1,435.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,178.0 | 1,435.0 | 2.21× faster |
| sqrt | 3 elements | 187.3 | 84.5 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 397.6 | 179.0 | 2.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 397.7 | 179.0 | 2.22× faster |
| tan | 1,024 elements | 3,952.6 | 1,777.8 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,013.0 | 905.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,013.0 | 905.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,013.0 | 905.0 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 237.6 | 106.8 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,972.0 | 1,333.0 | 2.23× faster |
| integer operator.remainder | 3 elements, int64 | 231.5 | 103.5 | 2.24× faster |
| interp.periodic | 1,024 elements | 21,865.6 | 9,740.6 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,717.0 | 1,208.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,717.0 | 1,208.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,717.0 | 1,208.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,170.0 | 1,409.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,718.0 | 1,208.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,768.0 | 1,230.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,812.0 | 805.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,812.0 | 805.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,812.0 | 805.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,812.0 | 805.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,812.0 | 805.0 | 2.25× faster |
| integer abs | 1,024 elements, int64 | 368.8 | 163.8 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,790.0 | 795.0 | 2.25× faster |
| atleast 1d | 3 elements | 181.2 | 80.3 | 2.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,118.0 | 7,585.0 | 2.26× faster |
| size | 3 elements | 184.3 | 81.3 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 924.6 | 407.6 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.0 | 1,128.0 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,562.5 | 1,127.9 | 2.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,516.0 | 1,107.0 | 2.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,562.0 | 1,127.0 | 2.27× faster |
| operator.divmod | 3 elements | 583.8 | 256.8 | 2.27× faster |
| rint | 3 elements | 245.1 | 107.8 | 2.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,517.0 | 1,107.0 | 2.27× faster |
| integer operator.less | 3 elements, int64 | 233.6 | 102.7 | 2.27× faster |
| Output reuse: multiply | 8 × 3, float64 | 407.6 | 179.0 | 2.28× faster |
| power | 3 elements | 227.5 | 99.9 | 2.28× faster |
| 2D vector absolute value | pre-existing rows | 197.2 | 86.4 | 2.28× faster |
| integer operator.equal | 3 elements, int64 | 234.7 | 102.8 | 2.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,221.0 | 1,409.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,918.0 | 3,895.0 | 2.29× faster |
| 2D vector unary plus | pre-existing rows | 211.0 | 92.1 | 2.29× faster |
| integer mod | 3 elements, int64 | 231.4 | 101.0 | 2.29× faster |
| absolute | 3 elements | 204.6 | 89.3 | 2.29× faster |
| abs | 3 elements | 202.8 | 88.4 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 387.8 | 169.0 | 2.29× faster |
| Output reuse: maximum | 8 × 3, float64 | 387.8 | 169.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,120.0 | 1,359.0 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 4,702.6 | 2,048.1 | 2.30× faster |
| integer operator.greater | 3 elements, int64 | 235.9 | 102.7 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,315.0 | 1,007.0 | 2.30× faster |
| 3D vector absolute value | pre-existing rows | 200.1 | 87.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,315.0 | 1,006.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,315.0 | 1,006.0 | 2.30× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 825.2 | 358.2 | 2.30× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 825.2 | 358.2 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,075.0 | 1,333.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,075.0 | 1,333.0 | 2.31× faster |
| arange | 3 elements | 235.8 | 102.2 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,075.0 | 1,332.5 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,075.1 | 1,332.5 | 2.31× faster |
| atleast 1d | 1,024 elements | 182.8 | 79.2 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,075.0 | 1,332.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,020.0 | 1,308.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,020.0 | 1,308.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,075.5 | 1,332.0 | 2.31× faster |
| bitwise invert | 1,024 elements | 392.3 | 169.8 | 2.31× faster |
| logical and | 3 elements | 243.1 | 105.2 | 2.31× faster |
| pow | 3 elements | 230.0 | 99.5 | 2.31× faster |
| integer operator.not equal | 3 elements, int64 | 235.6 | 101.9 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,862.0 | 805.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,862.0 | 805.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,020.0 | 3,895.0 | 2.32× faster |
| integer operator.greater equal | 3 elements, int64 | 236.6 | 102.0 | 2.32× faster |
| 3D vector unary plus | pre-existing rows | 213.9 | 92.2 | 2.32× faster |
| integer operator.less equal | 3 elements, int64 | 236.5 | 101.9 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 715.8 | 308.2 | 2.32× faster |
| Output reuse: positive | 512 × 3, float64 | 715.8 | 308.2 | 2.32× faster |
| arccos | 1,024 elements | 3,952.7 | 1,699.7 | 2.33× faster |
| integer operator.positive | 3 elements, int64 | 211.6 | 90.9 | 2.33× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 835.1 | 358.2 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,153.0 | 923.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,456.0 | 3,624.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,870.0 | 1,230.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,435.0 | 615.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,385.3 | 4,019.5 | 2.33× faster |
| log | 1,024 elements | 3,240.9 | 1,386.7 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,866.5 | 3,793.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,707.0 | 3,724.0 | 2.34× faster |
| integer operator.negative | 3 elements, int64 | 210.2 | 89.7 | 2.34× faster |
| Output reuse: invert | 512 × 3, int64 | 606.5 | 258.7 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,126.0 | 1,332.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,365.0 | 1,007.1 | 2.35× faster |
| result type | 1,024 elements | 148.9 | 63.4 | 2.35× faster |
| floor | 3 elements | 202.0 | 86.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,013.0 | 856.0 | 2.35× faster |
| result type | 3 elements | 148.7 | 63.2 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,013.0 | 855.5 | 2.35× faster |
| count nonzero | 3 elements | 195.2 | 82.9 | 2.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,913.0 | 7,175.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,383.0 | 1,435.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,322.0 | 1,409.0 | 2.36× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,430.0 | 3,998.0 | 2.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,430.5 | 3,998.0 | 2.36× faster |
| divmod | 1,024 elements | 4,365.2 | 1,850.3 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,665.0 | 1,128.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,617.0 | 1,107.5 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,617.0 | 1,107.5 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,617.0 | 1,107.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,617.0 | 1,107.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,617.0 | 1,107.0 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,478.1 | 2,316.5 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,943.0 | 4,203.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,764.0 | 4,127.0 | 2.37× faster |
| integer abs | 3 elements, int64 | 193.3 | 81.6 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,912.0 | 806.0 | 2.37× faster |
| integer operator.positive | 1,024 elements, int64 | 401.7 | 169.3 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,912.5 | 806.0 | 2.37× faster |
| Arguments: reshape copy | 8 × 3, float64 | 696.0 | 293.3 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,913.0 | 806.0 | 2.37× faster |
| bitwise not | 1,024 elements | 408.0 | 171.9 | 2.37× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,322.3 | 556.8 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,607.0 | 3,624.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,911.9 | 805.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,912.5 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,912.5 | 805.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,912.5 | 805.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,912.5 | 805.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,912.5 | 805.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,913.0 | 805.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,913.0 | 805.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,913.0 | 805.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,913.0 | 805.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,913.0 | 805.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,913.0 | 805.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,913.0 | 805.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,913.0 | 805.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,913.0 | 805.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,913.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,913.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,913.0 | 805.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,913.0 | 805.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,913.0 | 805.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,913.0 | 805.0 | 2.38× faster |
| Output reuse: not equal | 512 × 3, float64 | 686.0 | 288.6 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,178.0 | 1,333.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,178.0 | 1,333.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,362.0 | 3,926.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,178.0 | 1,332.5 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,120.0 | 1,308.0 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,178.0 | 1,332.0 | 2.39× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,004.5 | 420.3 | 2.39× faster |
| atleast 2d | 1,024 elements | 330.9 | 138.3 | 2.39× faster |
| sign | 1,024 elements | 698.5 | 291.8 | 2.39× faster |
| add | 3 elements | 212.2 | 88.6 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,415.0 | 1,007.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,415.5 | 1,007.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,455.0 | 3,523.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,460.0 | 1,025.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,416.0 | 1,006.5 | 2.40× faster |
| Array method: max | 3 elements | 319.2 | 132.9 | 2.40× faster |
| Array method: min | 3 elements | 321.6 | 133.5 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,461.0 | 3,925.0 | 2.41× faster |
| Output reuse: minimum | 8 × 3, float64 | 407.6 | 169.0 | 2.41× faster |
| hypot | 1,024 elements | 3,573.9 | 1,481.5 | 2.41× faster |
| integer operator.invert | 3 elements, int64 | 236.2 | 97.9 | 2.41× faster |
| invert | 1,024 elements | 403.3 | 167.1 | 2.41× faster |
| atleast 2d | 3 elements | 334.0 | 138.3 | 2.42× faster |
| integer floor divide | 1,024 elements, int64 | 1,010.5 | 418.0 | 2.42× faster |
| reshape | 1,024 elements | 472.2 | 195.2 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 914.7 | 378.1 | 2.42× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,715.5 | 1,948.0 | 2.42× faster |
| operator.divmod | 1,024 elements | 1,670.0 | 688.6 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,485.0 | 1,435.0 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,485.0 | 1,435.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,485.0 | 1,435.0 | 2.43× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,485.0 | 1,435.0 | 2.43× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 676.0 | 278.3 | 2.43× faster |
| integer operator.absolute | 3 elements, int64 | 213.1 | 87.6 | 2.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,963.0 | 805.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,963.0 | 805.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,963.0 | 805.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,963.0 | 805.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,963.0 | 805.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,963.0 | 805.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,963.0 | 805.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,963.0 | 805.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,963.0 | 805.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,963.0 | 805.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,255.0 | 923.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,255.5 | 922.5 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,256.0 | 922.0 | 2.45× faster |
| normalize | 1,024 elements | 1,571.9 | 641.1 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,717.0 | 1,107.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,717.5 | 1,107.0 | 2.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,768.0 | 1,127.0 | 2.46× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,391.9 | 566.7 | 2.46× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,032.4 | 1,233.7 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,280.0 | 1,333.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,280.0 | 1,333.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,221.0 | 1,309.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,221.0 | 1,309.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,280.0 | 1,332.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,280.0 | 1,332.0 | 2.46× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,862.0 | 755.0 | 2.47× faster |
| diag | 32 elements | 916.0 | 371.3 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,455.0 | 3,423.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,227.0 | 1,711.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,227.0 | 1,711.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,228.0 | 1,711.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,228.0 | 1,711.0 | 2.47× faster |
| multiply | 3 elements | 210.3 | 85.0 | 2.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,617.0 | 1,057.0 | 2.48× faster |
| operator.floordiv | 1,024 elements | 1,061.0 | 427.0 | 2.48× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,008.0 | 3,623.0 | 2.49× faster |
| Arguments: std correction | 512 × 3, float64 | 12,894.9 | 5,179.7 | 2.49× faster |
| integer operator.invert | 1,024 elements, int64 | 393.6 | 158.1 | 2.49× faster |
| vstack | 1,024 elements | 1,458.1 | 585.6 | 2.49× faster |
| repeat | 1,024 elements | 1,643.5 | 659.2 | 2.49× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,013.0 | 806.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,013.0 | 806.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,013.0 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,013.0 | 806.0 | 2.50× faster |
| size | 1,024 elements | 205.6 | 82.3 | 2.50× faster |
| Output reuse: equal | 8 × 3, float64 | 397.6 | 159.1 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,013.0 | 805.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,013.0 | 805.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,013.0 | 805.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,013.0 | 805.5 | 2.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 397.7 | 159.1 | 2.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 397.7 | 159.1 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,075.0 | 1,230.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,058.0 | 3,623.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,013.0 | 805.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,013.5 | 805.0 | 2.50× faster |
| log2 | 1,024 elements | 3,383.8 | 1,352.0 | 2.50× faster |
| Arguments: std dtype | 512 × 3, float64 | 12,815.3 | 5,120.1 | 2.50× faster |
| 3D vector negation | pre-existing rows | 215.1 | 85.7 | 2.51× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,107.0 | 440.8 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,360.0 | 3,724.0 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,361.0 | 3,724.0 | 2.51× faster |
| 2D vector negation | pre-existing rows | 216.0 | 85.7 | 2.52× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,053.8 | 417.6 | 2.52× faster |
| Arguments: full like shape | 512 × 3, float64 | 979.3 | 387.8 | 2.53× faster |
| subtract | 3 elements | 216.2 | 85.4 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,322.0 | 1,309.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,322.0 | 1,309.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,322.0 | 1,308.0 | 2.54× faster |
| greater equal | 3 elements | 247.7 | 97.4 | 2.54× faster |
| where(condition): 2d | 512 × 2 | 3,633.7 | 1,424.8 | 2.55× faster |
| transpose | 1 × 3 | 288.4 | 112.9 | 2.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,358.0 | 923.0 | 2.55× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,716.0 | 1,846.0 | 2.55× faster |
| Arguments: unique equal nan | 512 elements | 5,915.5 | 2,311.5 | 2.56× faster |
| ceil | 3 elements | 205.1 | 80.1 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 407.6 | 159.1 | 2.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 407.6 | 159.1 | 2.56× faster |
| Output reuse: greater | 8 × 3, float64 | 407.6 | 159.1 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,063.0 | 805.0 | 2.56× faster |
| integer divmod | 1,024 elements, int64 | 1,713.3 | 666.6 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,623.0 | 1,409.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,435.5 | 2,113.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,812.0 | 704.0 | 2.57× faster |
| copysign | 3 elements | 254.9 | 99.0 | 2.57× faster |
| searchsorted | 1,024 elements | 8,529.3 | 3,310.3 | 2.58× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,503.8 | 1,744.9 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,120.0 | 1,208.0 | 2.58× faster |
| unravel index | 3 elements | 463.2 | 179.3 | 2.58× faster |
| negative | 3 elements | 217.1 | 84.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,120.5 | 1,207.0 | 2.59× faster |
| 3D vector subtraction | pre-existing rows | 236.1 | 91.2 | 2.59× faster |
| Output reuse: log | 512 × 3, float64 | 4,508.7 | 1,739.9 | 2.59× faster |
| around.decimals | 3 elements | 1,439.3 | 555.4 | 2.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,921.0 | 1,127.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,172.5 | 4,305.0 | 2.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,916.9 | 738.1 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,665.0 | 1,025.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,617.0 | 1,006.5 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,617.0 | 1,006.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,617.0 | 1,006.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,617.0 | 1,006.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,617.0 | 1,006.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,617.0 | 1,006.0 | 2.60× faster |
| arctan2 | 1,024 elements | 6,947.0 | 2,667.0 | 2.60× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 984.3 | 377.8 | 2.61× faster |
| shape | 3 elements | 162.1 | 62.1 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,422.0 | 1,309.0 | 2.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,485.0 | 1,333.0 | 2.61× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,091.0 | 799.5 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,422.0 | 1,308.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,422.0 | 1,308.0 | 2.62× faster |
| shape | 1,024 elements | 162.6 | 62.1 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,536.0 | 2,114.0 | 2.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,640.0 | 625.3 | 2.62× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,640.0 | 625.3 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,113.0 | 805.5 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,229.0 | 1,230.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,113.5 | 805.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,114.0 | 805.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,114.0 | 805.0 | 2.63× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,019.1 | 387.7 | 2.63× faster |
| Arguments: take clip | 8 × 3, float64 | 705.9 | 268.4 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,250.0 | 3,895.5 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,250.0 | 3,895.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,070.0 | 4,203.0 | 2.63× faster |
| round.decimals | 3 elements | 1,421.2 | 539.4 | 2.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,999.0 | 758.6 | 2.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,945.0 | 2,255.0 | 2.64× faster |
| array equal | 1,024 elements | 961.0 | 364.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,620.0 | 4,026.0 | 2.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,896.0 | 718.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,377.0 | 4,305.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,724.0 | 1,409.0 | 2.64× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,793.0 | 1,435.0 | 2.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,667.0 | 1,006.0 | 2.65× faster |
| flip | 1,024 elements | 314.8 | 118.6 | 2.65× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,906.7 | 717.6 | 2.66× faster |
| full | 1,024 elements | 636.9 | 239.7 | 2.66× faster |
| sin out | 512 elements | 1,988.5 | 748.3 | 2.66× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,460.0 | 923.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,623.0 | 1,359.0 | 2.67× faster |
| cos | 1,024 elements | 4,042.4 | 1,516.2 | 2.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,460.0 | 922.5 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,280.0 | 1,230.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,770.5 | 4,027.0 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 14,515.4 | 5,423.4 | 2.68× faster |
| array equiv | 1,024 elements | 1,158.8 | 432.4 | 2.68× faster |
| Array method: prod | 3 elements | 416.6 | 155.4 | 2.68× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 251.8 | 93.8 | 2.68× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,381.1 | 884.8 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,570.0 | 3,926.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,568.5 | 3,925.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,355.5 | 2,358.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,355.0 | 2,357.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,717.0 | 1,007.0 | 2.70× faster |
| nonzero | 3 elements | 375.9 | 139.3 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,718.0 | 1,007.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,718.0 | 1,007.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,871.0 | 4,027.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,717.5 | 1,006.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,718.0 | 1,006.5 | 2.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,768.0 | 1,025.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,717.0 | 1,006.0 | 2.70× faster |
| ones | 1,024 elements | 660.2 | 244.3 | 2.70× faster |
| column stack | 3 elements | 1,041.8 | 385.2 | 2.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,542.0 | 2,416.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,140.0 | 2,265.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,912.0 | 705.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,912.0 | 705.0 | 2.71× faster |
| frombuffer | 3 elements | 195.3 | 72.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,913.0 | 705.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,913.0 | 705.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,912.0 | 704.5 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,824.0 | 1,409.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,912.0 | 704.5 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,912.0 | 704.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,912.0 | 704.0 | 2.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,912.0 | 704.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,291.7 | 3,052.2 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,783.6 | 656.0 | 2.72× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,658.0 | 5,381.5 | 2.72× faster |
| frombuffer | 1,024 elements | 196.4 | 72.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,075.0 | 1,127.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,075.0 | 1,127.0 | 2.73× faster |
| unravel index | 1,024 elements | 1,737.2 | 636.2 | 2.73× faster |
| sinh | 1,024 elements | 5,818.0 | 2,128.7 | 2.73× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,665.0 | 974.0 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,788.0 | 2,114.0 | 2.74× faster |
| Output reuse: sin | 512 × 3, float64 | 4,995.9 | 1,824.4 | 2.74× faster |
| all | 1,024 elements | 1,144.9 | 417.4 | 2.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,382.0 | 1,230.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,536.0 | 2,013.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,536.0 | 2,013.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,322.0 | 1,207.5 | 2.75× faster |
| 2D vector addition | pre-existing rows | 237.2 | 86.2 | 2.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,839.0 | 2,113.0 | 2.76× faster |
| Output reuse: logical not | 512 × 3, float64 | 825.2 | 298.3 | 2.77× faster |
| 2D vector component-wise multiplication | pre-existing rows | 228.1 | 82.4 | 2.77× faster |
| Arguments: take wrap | 8 × 3, float64 | 715.9 | 258.5 | 2.77× faster |
| full like | 1,024 elements | 735.8 | 265.6 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,141.0 | 2,215.0 | 2.77× faster |
| divmod | 3 elements | 476.9 | 171.9 | 2.77× faster |
| squeeze | 1 × 3 | 204.5 | 73.5 | 2.78× faster |
| sin | 1,024 elements | 3,725.2 | 1,338.3 | 2.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,221.0 | 1,157.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,963.0 | 705.0 | 2.78× faster |
| Array method: any | 3 elements | 644.0 | 230.6 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,818.0 | 1,007.0 | 2.80× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,704.3 | 965.0 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,047.0 | 2,153.0 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,674.0 | 1,308.0 | 2.81× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 447.4 | 159.1 | 2.81× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 447.4 | 159.1 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,121.0 | 1,108.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,120.0 | 1,107.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,120.0 | 1,107.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,120.0 | 1,107.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,120.0 | 1,107.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,120.5 | 1,107.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,120.5 | 1,107.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,120.5 | 1,107.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,121.0 | 1,107.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,121.0 | 1,107.0 | 2.82× faster |
| 3D vector component-wise multiplication | pre-existing rows | 235.9 | 83.3 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,485.5 | 1,230.0 | 2.83× faster |
| Arguments: std ddof | 512 × 3, float64 | 12,870.0 | 4,538.6 | 2.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 536.9 | 188.9 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,724.0 | 1,308.5 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,724.0 | 1,308.0 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,714.0 | 2,358.0 | 2.85× faster |
| 2D vector subtraction | pre-existing rows | 235.2 | 82.4 | 2.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,013.0 | 705.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,050.5 | 718.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,020.0 | 1,057.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,013.0 | 704.5 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,013.0 | 704.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,013.0 | 704.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,013.0 | 704.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,170.5 | 1,108.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,170.5 | 1,107.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,170.5 | 1,107.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,170.5 | 1,107.0 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,408.0 | 1,538.0 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,408.0 | 1,538.0 | 2.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,322.0 | 1,157.5 | 2.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,988.7 | 692.0 | 2.87× faster |
| Output reuse: clip | 8 × 3, float64 | 1,242.7 | 432.4 | 2.87× faster |
| Output reuse: left shift | 8 × 3, int64 | 457.3 | 159.1 | 2.87× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 457.4 | 159.1 | 2.87× faster |
| Output reuse: right shift | 8 × 3, int64 | 457.4 | 159.0 | 2.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,090.0 | 2,114.0 | 2.88× faster |
| fliplr | 3 elements | 252.2 | 87.5 | 2.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,617.0 | 906.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,617.0 | 906.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,617.0 | 906.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,617.0 | 906.0 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,665.0 | 922.5 | 2.89× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 341.9 | 118.3 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,838.1 | 2,014.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,972.0 | 1,025.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,945.0 | 2,050.0 | 2.90× faster |
| diag | 3 elements | 677.3 | 233.5 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,684.0 | 4,715.0 | 2.90× faster |
| eye | 32 × 32 | 905.6 | 311.7 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,221.0 | 1,107.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,221.0 | 1,107.0 | 2.91× faster |
| Output reuse: stack | 8 × 3, float64 | 1,461.5 | 502.1 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,867.0 | 2,357.0 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,523.0 | 1,207.5 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,586.0 | 1,912.0 | 2.92× faster |
| stack | 1,024 elements | 1,562.4 | 532.7 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,838.0 | 4,715.0 | 2.93× faster |
| reshape | 3 elements | 489.8 | 166.7 | 2.94× faster |
| vstack | 3 elements | 1,132.4 | 384.7 | 2.94× faster |
| fliplr | 1,024 elements | 256.3 | 87.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,637.0 | 1,913.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,637.0 | 1,913.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,636.0 | 1,912.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,939.0 | 2,014.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,939.0 | 2,013.0 | 2.95× faster |
| Arguments: interp period | 512 elements | 8,068.0 | 2,734.1 | 2.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,969.0 | 1,006.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,241.0 | 2,113.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,543.0 | 2,215.0 | 2.95× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,640.1 | 553.6 | 2.96× faster |
| transpose | 16 × 64 | 285.8 | 96.3 | 2.97× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,829.4 | 616.4 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,735.5 | 4,612.0 | 2.98× faster |
| 3D vector addition | pre-existing rows | 261.9 | 87.7 | 2.99× faster |
| logical xor | 1,024 elements | 771.7 | 258.1 | 2.99× faster |
| Array protocol: iter | 3 int64 elements | 391.8 | 130.7 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,768.0 | 923.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,768.0 | 923.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.0 | 1,007.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,020.0 | 1,007.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,644.0 | 2,215.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,321.0 | 1,107.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,321.0 | 1,107.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,287.0 | 4,429.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,342.0 | 2,114.0 | 3.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 924.6 | 308.2 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,341.5 | 2,113.5 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.0 | 1,006.5 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,322.0 | 1,107.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,019.0 | 1,006.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,019.0 | 1,006.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,019.0 | 1,006.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,020.0 | 1,006.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,152.5 | 717.0 | 3.00× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 451.7 | 150.3 | 3.01× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,839.3 | 611.4 | 3.01× faster |
| positive | 1,024 elements | 526.1 | 174.8 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,337.5 | 4,429.0 | 3.01× faster |
| bool | scalar 3 | 195.3 | 64.8 | 3.01× faster |
| arange | 1,024 elements | 529.9 | 175.6 | 3.02× faster |
| outer | 1,024 elements | 6,130.3 | 2,029.3 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,388.0 | 4,429.0 | 3.02× faster |
| Arguments: index range | 8 × 3, float64 | 1,262.6 | 417.6 | 3.02× faster |
| integer power | 1,024 elements, int64 | 1,265.8 | 417.5 | 3.03× faster |
| intp | scalar 1,024 | 191.7 | 63.2 | 3.03× faster |
| Output reuse: right shift | 512 × 3, int64 | 815.3 | 268.6 | 3.04× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,096.7 | 358.8 | 3.06× faster |
| eye | 2 × 2 | 672.6 | 219.5 | 3.06× faster |
| Arguments: index tuple | 512 × 3, float64 | 914.7 | 298.3 | 3.07× faster |
| matmul | 3 elements | 397.2 | 129.3 | 3.07× faster |
| int64 | scalar 3 | 194.3 | 63.2 | 3.07× faster |
| integer pow | 1,024 elements, int64 | 1,280.0 | 416.3 | 3.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,724.0 | 1,208.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,724.5 | 1,208.0 | 3.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,793.0 | 1,230.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,724.0 | 1,207.0 | 3.09× faster |
| random.rand | 3 elements | 363.2 | 117.6 | 3.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,485.0 | 1,128.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,422.0 | 1,107.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,422.0 | 1,107.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,423.0 | 1,107.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,086.0 | 4,228.0 | 3.10× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,132.8 | 365.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,048.0 | 1,948.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,136.0 | 4,228.0 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,870.0 | 923.0 | 3.11× faster |
| nanmax | 1,024 elements, finite/NaN | 1,687.5 | 542.0 | 3.11× faster |
| int64 | scalar 1,024 | 196.9 | 63.2 | 3.12× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,711.8 | 548.4 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,516.0 | 805.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,516.0 | 805.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,516.0 | 805.0 | 3.13× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 456.1 | 145.6 | 3.13× faster |
| nanmin | 1,024 elements, finite/NaN | 1,697.4 | 540.9 | 3.14× faster |
| isneginf | 1,024 elements | 987.4 | 314.3 | 3.14× faster |
| in-place mod | 1,024 elements | 2,187.0 | 696.0 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,536.0 | 1,761.5 | 3.14× faster |
| Arguments: full like shape | 8 × 3, float64 | 765.5 | 243.5 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,214.0 | 704.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,341.5 | 2,013.5 | 3.15× faster |
| Output reuse: left shift | 512 × 3, int64 | 815.3 | 258.7 | 3.15× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,986.8 | 1,263.5 | 3.16× faster |
| integer operator.power | 1,024 elements, int64 | 1,282.5 | 406.3 | 3.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,814.4 | 574.1 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,824.0 | 1,208.0 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,895.0 | 1,230.0 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,895.0 | 1,230.0 | 3.17× faster |
| linspace: dtype=float64 | 512 samples | 2,900.7 | 912.2 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,523.0 | 1,107.0 | 3.18× faster |
| intp | scalar 3 | 200.0 | 62.7 | 3.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,280.0 | 1,026.0 | 3.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,901.6 | 594.6 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,221.0 | 1,007.1 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,221.0 | 1,007.0 | 3.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 765.5 | 238.6 | 3.21× faster |
| Arguments: ones like shape | 8 × 3, float64 | 765.6 | 238.6 | 3.21× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 444.5 | 138.4 | 3.21× faster |
| Array protocol: repr | 1,024 int64 elements | 15,767.0 | 4,903.2 | 3.22× faster |
| sort | 3 elements, non-monotonic | 503.6 | 156.5 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,973.0 | 922.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,573.0 | 1,108.0 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,536.5 | 1,712.0 | 3.23× faster |
| diagonal | 1 × 3 | 482.6 | 149.1 | 3.24× faster |
| array equiv | 3 elements | 980.7 | 301.9 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,997.0 | 1,230.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,997.0 | 1,230.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,998.0 | 1,230.0 | 3.25× faster |
| Arguments: searchsorted right | 8 elements | 646.2 | 198.8 | 3.25× faster |
| 2D vector addition | indexed row, tuple as left operand | 455.5 | 140.1 | 3.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 874.9 | 268.5 | 3.26× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 874.9 | 268.5 | 3.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,604.2 | 492.0 | 3.26× faster |
| random.randint | 1,024 elements | 9,413.7 | 2,880.2 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,623.0 | 1,107.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,623.5 | 1,107.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,624.0 | 1,107.0 | 3.27× faster |
| Output reuse: sum | 512 × 3, float64 | 4,831.8 | 1,472.5 | 3.28× faster |
| Arguments: searchsorted right | 512 elements | 686.0 | 208.8 | 3.29× faster |
| Output reuse: argmin | 8 × 3, float64 | 686.0 | 208.8 | 3.29× faster |
| Output reuse: argmax | 8 × 3, float64 | 686.0 | 208.8 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,715.0 | 1,435.0 | 3.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,619.5 | 492.0 | 3.29× faster |
| Array method: prod | 1,024 elements | 1,463.2 | 444.5 | 3.29× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,024.8 | 1,829.3 | 3.29× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 457.7 | 138.8 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,321.0 | 1,007.0 | 3.30× faster |
| Array method: any | 1,024 elements | 772.5 | 234.2 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,322.0 | 1,007.0 | 3.30× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 464.5 | 140.8 | 3.30× faster |
| diagonal | 32 × 32 | 494.0 | 149.6 | 3.30× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,799.1 | 543.3 | 3.31× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,432.5 | 1,938.7 | 3.32× faster |
| flip | 3 elements | 333.5 | 100.5 | 3.32× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,673.5 | 1,107.0 | 3.32× faster |
| integer mod | 1,024 elements, int64 | 1,387.4 | 417.7 | 3.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 458.9 | 138.1 | 3.32× faster |
| ix  | 1,024 elements | 1,480.8 | 445.1 | 3.33× faster |
| integer remainder | 1,024 elements, int64 | 1,380.8 | 415.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,019.0 | 906.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,019.0 | 906.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,019.0 | 906.0 | 3.33× faster |
| cumprod | 1,024 elements | 3,732.1 | 1,113.8 | 3.35× faster |
| 2D vector addition | indexed row, tuple as right operand | 464.6 | 138.5 | 3.35× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,818.0 | 1,436.0 | 3.36× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,547.8 | 461.2 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,818.0 | 1,435.0 | 3.36× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 464.6 | 138.0 | 3.37× faster |
| array equal | 3 elements | 782.9 | 232.0 | 3.37× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 474.5 | 140.4 | 3.38× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 475.3 | 140.5 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,429.0 | 1,308.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,429.0 | 1,308.0 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,422.0 | 1,007.0 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,422.5 | 1,007.0 | 3.40× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 467.5 | 137.5 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,485.0 | 1,025.0 | 3.40× faster |
| where | 1,024 elements | 964.6 | 283.2 | 3.41× faster |
| squared distance | 1,024 elements | 1,075.9 | 315.3 | 3.41× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,350.0 | 4,203.0 | 3.41× faster |
| 3D vector addition | indexed row, tuple as right operand | 480.4 | 140.4 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,460.0 | 718.0 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,460.0 | 718.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,920.5 | 1,435.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,921.0 | 1,435.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,921.0 | 1,435.0 | 3.43× faster |
| frombuffer.offset | 1,024 elements | 364.2 | 106.2 | 3.43× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,844.2 | 536.8 | 3.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,328.0 | 1,258.0 | 3.44× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 479.0 | 139.2 | 3.44× faster |
| deg2rad | 1,024 elements | 1,034.8 | 300.1 | 3.45× faster |
| argmax | 1,024 elements | 980.8 | 284.4 | 3.45× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,737.4 | 1,372.0 | 3.45× faster |
| frombuffer.offset | 3 elements | 367.3 | 106.2 | 3.46× faster |
| trace | 32 × 32 | 713.0 | 206.1 | 3.46× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,426.1 | 410.1 | 3.48× faster |
| Array method: sum | 1,024 elements | 508.4 | 145.9 | 3.48× faster |
| trace | 1 × 3 | 681.9 | 195.2 | 3.49× faster |
| Arguments: fromiter count | 512 Python integers | 5,905.6 | 1,690.2 | 3.49× faster |
| integer operator.matmul | 3 elements, int64 | 404.7 | 115.8 | 3.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,522.0 | 1,007.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,523.0 | 1,007.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,523.0 | 1,007.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,523.0 | 1,007.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,227.0 | 1,208.0 | 3.50× faster |
| nonzero | 1,024 elements | 2,008.0 | 573.7 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,228.0 | 1,207.5 | 3.50× faster |
| where | 3 elements | 435.0 | 124.0 | 3.51× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,570.9 | 447.4 | 3.51× faster |
| ix  | 3 elements | 1,485.4 | 422.9 | 3.51× faster |
| mod | 1,024 elements | 4,048.0 | 1,149.3 | 3.52× faster |
| remainder | 1,024 elements | 4,054.8 | 1,148.0 | 3.53× faster |
| stack | 3 elements | 1,230.4 | 347.6 | 3.54× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 705.9 | 198.8 | 3.55× faster |
| Output reuse: std | 512 × 3, float64 | 15,057.3 | 4,223.5 | 3.57× faster |
| ones like | 1,024 elements | 893.2 | 249.6 | 3.58× faster |
| linspace: retstep=True | 512 samples | 2,695.8 | 748.3 | 3.60× faster |
| linspace: dtype=bool | 512 samples | 3,146.8 | 871.3 | 3.61× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 374.7 | 103.7 | 3.61× faster |
| integer divide | 3 elements, int64 | 464.0 | 128.4 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,731.0 | 1,308.0 | 3.62× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,891.3 | 522.8 | 3.62× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 379.9 | 104.9 | 3.62× faster |
| linspace: dtype=int64 | 512 samples | 3,495.3 | 963.5 | 3.63× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,118.5 | 308.2 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,473.0 | 956.0 | 3.63× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,397.7 | 3,405.2 | 3.64× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,568.3 | 430.5 | 3.64× faster |
| Array method: sum | 3 elements | 325.0 | 89.2 | 3.64× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 471.7 | 129.4 | 3.65× faster |
| 3D vector addition | indexed row, tuple as left operand | 518.6 | 142.1 | 3.65× faster |
| matmul | 1,024 elements | 748.8 | 205.1 | 3.65× faster |
| log10 | 1,024 elements | 5,024.2 | 1,373.2 | 3.66× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,383.0 | 923.0 | 3.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,202.9 | 328.1 | 3.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,202.9 | 328.1 | 3.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,322.0 | 906.0 | 3.67× faster |
| broadcast arrays | 3 elements | 840.4 | 228.4 | 3.68× faster |
| flatnonzero | 3 elements | 695.9 | 188.5 | 3.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,831.0 | 1,308.0 | 3.69× faster |
| moveaxis | 16 × 64 | 1,861.0 | 503.3 | 3.70× faster |
| integer true divide | 3 elements, int64 | 470.6 | 127.1 | 3.70× faster |
| 2D vector subtraction | existing row, tuple as left operand | 385.1 | 104.0 | 3.70× faster |
| flatnonzero | 1,024 elements | 2,323.4 | 627.1 | 3.70× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 382.5 | 103.0 | 3.71× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,764.0 | 2,357.0 | 3.72× faster |
| Arguments: var correction | 512 × 3, float64 | 12,417.6 | 3,330.6 | 3.73× faster |
| 2D vector addition | existing row, tuple as left operand | 384.3 | 103.0 | 3.73× faster |
| broadcast shapes | 3 elements | 825.4 | 221.1 | 3.73× faster |
| linalg.norm | 1,024 elements | 1,012.2 | 271.1 | 3.73× faster |
| 2D vector addition | existing row, tuple as right operand | 385.3 | 103.1 | 3.74× faster |
| Output reuse: round | 512 × 3, float64 | 1,004.2 | 268.6 | 3.74× faster |
| vecdot | 3 elements | 366.3 | 97.9 | 3.74× faster |
| Output reuse: radians | 512 × 3, float64 | 1,451.5 | 387.8 | 3.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,019.5 | 806.0 | 3.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,019.5 | 806.0 | 3.75× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 391.8 | 104.3 | 3.76× faster |
| broadcast shapes | 1,024 elements | 800.0 | 212.8 | 3.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,485.0 | 923.0 | 3.78× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 398.4 | 105.5 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,422.0 | 906.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,455.5 | 2,767.0 | 3.78× faster |
| radians | 1,024 elements | 1,008.0 | 266.5 | 3.78× faster |
| fromiter | 1,024 elements | 11,940.0 | 3,151.7 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as right operand | 387.6 | 102.2 | 3.79× faster |
| hstack | 1,024 elements | 1,188.4 | 313.1 | 3.80× faster |
| ravel multi index | 3 elements | 545.1 | 143.5 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,824.5 | 1,006.0 | 3.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 5,960.2 | 1,560.9 | 3.82× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,606.5 | 3,295.7 | 3.83× faster |
| identity | 32 × 32 | 1,270.2 | 331.4 | 3.83× faster |
| 3D vector subtraction | existing row, tuple as left operand | 402.1 | 104.9 | 3.83× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,337.6 | 348.5 | 3.84× faster |
| meshgrid | two 32-element vectors | 7,174.9 | 1,868.9 | 3.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,451.5 | 377.8 | 3.84× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,496.6 | 389.5 | 3.84× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 382.5 | 99.5 | 3.84× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,563.0 | 666.0 | 3.85× faster |
| 3D vector addition | existing row, tuple as right operand | 400.3 | 103.2 | 3.88× faster |
| 3D vector addition | existing row, tuple as left operand | 405.8 | 104.4 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,522.5 | 906.0 | 3.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 403.6 | 103.8 | 3.89× faster |
| zeros like: dtype=bool | 8 elements | 717.5 | 184.5 | 3.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,998.0 | 1,025.0 | 3.90× faster |
| 3D vector subtraction | existing row, tuple as right operand | 402.6 | 103.1 | 3.90× faster |
| diff | 1,024 elements | 1,545.1 | 395.6 | 3.91× faster |
| moveaxis | 1 × 3 | 1,917.9 | 490.9 | 3.91× faster |
| rad2deg | 1,024 elements | 1,008.1 | 257.8 | 3.91× faster |
| diff | 3 elements | 1,243.2 | 317.9 | 3.91× faster |
| Array method: all | 3 elements | 536.0 | 136.9 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,865.0 | 2,767.5 | 3.93× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,304.9 | 1,093.6 | 3.94× faster |
| degrees | 1,024 elements | 1,033.7 | 262.5 | 3.94× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 397.4 | 100.8 | 3.94× faster |
| zeros like: dtype=float | 8 elements | 727.8 | 184.5 | 3.94× faster |
| broadcast arrays | 1,024 elements | 882.9 | 223.7 | 3.95× faster |
| integer operator.true divide | 3 elements, int64 | 485.9 | 123.1 | 3.95× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,257.7 | 318.4 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,558.0 | 2,665.0 | 3.96× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,334.8 | 1,093.7 | 3.96× faster |
| zeros like: dtype=int | 8 elements | 732.9 | 184.5 | 3.97× faster |
| isposinf | 1,024 elements | 1,250.5 | 313.8 | 3.99× faster |
| zeros like: dtype=bool | 512 elements | 779.0 | 194.8 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,623.5 | 906.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,624.0 | 906.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,460.0 | 615.0 | 4.00× faster |
| take | 3 elements | 595.3 | 148.2 | 4.02× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,395.2 | 845.0 | 4.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,762.0 | 2,665.5 | 4.04× faster |
| Output reuse: mean | 512 × 3, float64 | 6,039.9 | 1,482.4 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,433.0 | 1,332.0 | 4.08× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,588.8 | 389.5 | 4.08× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,042.3 | 745.7 | 4.08× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,410.1 | 835.1 | 4.08× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,864.0 | 2,415.0 | 4.08× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,247.7 | 4,945.9 | 4.09× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,302.4 | 318.1 | 4.09× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,993.1 | 727.8 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,523.0 | 856.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,523.0 | 855.5 | 4.12× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,029.6 | 492.0 | 4.13× faster |
| rollaxis | 1 × 3 | 455.1 | 110.3 | 4.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,919.0 | 704.0 | 4.15× faster |
| Array protocol: iter | 1,024 int64 elements | 20,222.1 | 4,872.1 | 4.15× faster |
| interp | 1,024 elements | 2,881.3 | 692.7 | 4.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,563.0 | 615.0 | 4.17× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,357.6 | 563.7 | 4.18× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,716.9 | 410.0 | 4.19× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,610.0 | 2,050.0 | 4.20× faster |
| Arguments: index memoryview | 512 × 3, float64 | 3,763.1 | 894.8 | 4.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,969.0 | 705.0 | 4.21× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,137.5 | 507.4 | 4.21× faster |
| identity | 2 × 2 | 993.1 | 235.6 | 4.22× faster |
| inner | 3 elements | 411.4 | 96.4 | 4.27× faster |
| linspace: endpoint=False | 512 samples | 2,542.0 | 594.5 | 4.28× faster |
| distance | 1,024 elements | 1,424.7 | 333.1 | 4.28× faster |
| around | 1,024 elements | 778.7 | 180.3 | 4.32× faster |
| unique: return index | 512 elements | 7,487.7 | 1,732.3 | 4.32× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,814.0 | 2,265.0 | 4.33× faster |
| cumsum | 1,024 elements | 3,866.9 | 891.7 | 4.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,772.3 | 1,094.4 | 4.36× faster |
| clip | 1,024 elements | 1,425.0 | 325.3 | 4.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,802.0 | 1,094.4 | 4.39× faster |
| ptp | 1,024 elements | 1,365.4 | 309.6 | 4.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,026.0 | 906.0 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,026.0 | 906.0 | 4.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,071.2 | 915.3 | 4.45× faster |
| Output reuse: var | 512 × 3, float64 | 14,510.4 | 3,253.4 | 4.46× faster |
| zeros like: dtype=float | 512 elements | 891.8 | 199.9 | 4.46× faster |
| 2D vector cross product | pre-existing rows | 296.1 | 66.3 | 4.47× faster |
| Output reuse: round | 8 × 3, float64 | 666.1 | 149.1 | 4.47× faster |
| operator.matmul | 3 elements | 387.0 | 86.5 | 4.47× faster |
| squared length | 1,024 elements | 694.7 | 154.9 | 4.48× faster |
| broadcast to | 1,024 elements | 1,505.8 | 335.0 | 4.49× faster |
| round | 1,024 elements | 780.4 | 173.4 | 4.50× faster |
| bincount | 1,024 elements | 1,100.0 | 244.0 | 4.51× faster |
| full like | 3 elements | 538.0 | 118.6 | 4.54× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,012.4 | 1,984.9 | 4.54× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,424.2 | 974.3 | 4.54× faster |
| rollaxis | 16 × 64 | 501.8 | 110.3 | 4.55× faster |
| array split | 1,024 elements | 4,054.4 | 890.6 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,127.0 | 906.0 | 4.56× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,060.3 | 451.0 | 4.57× faster |
| Output reuse: take | 512 × 3, float64 | 1,774.6 | 388.1 | 4.57× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,162.7 | 471.5 | 4.59× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 943.0 | 205.0 | 4.60× faster |
| repeat | 3 elements | 582.0 | 126.3 | 4.61× faster |
| vecdot | 1,024 elements | 752.3 | 163.2 | 4.61× faster |
| full | 3 elements | 432.9 | 93.7 | 4.62× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,060.3 | 445.9 | 4.62× faster |
| zeros like: dtype=int | 512 elements | 902.0 | 194.8 | 4.63× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,521.1 | 328.0 | 4.64× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,362.1 | 6,103.9 | 4.65× faster |
| interp.unordered | 3 elements | 491.2 | 105.7 | 4.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,227.0 | 906.0 | 4.67× faster |
| argwhere | 1,024 elements | 2,905.8 | 621.7 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,435.8 | 517.3 | 4.71× faster |
| interp | 3 elements | 488.1 | 103.6 | 4.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,036.5 | 855.0 | 4.72× faster |
| expand dims | 1,024 elements | 1,138.6 | 240.8 | 4.73× faster |
| expand dims | 3 elements | 1,145.9 | 242.3 | 4.73× faster |
| dot | 1,024 elements | 661.8 | 139.8 | 4.73× faster |
| array | 1,024 elements | 16,270.9 | 3,433.2 | 4.74× faster |
| dot | 3 elements | 307.6 | 64.1 | 4.80× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,159.0 | 5,237.8 | 4.80× faster |
| prod | 1,024 elements | 1,931.4 | 401.8 | 4.81× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,531.1 | 318.2 | 4.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,505.0 | 6,129.6 | 4.81× faster |
| Output reuse: logical and | 8 × 3, float64 | 865.0 | 178.9 | 4.84× faster |
| operator.matmul | 1,024 elements | 772.5 | 159.6 | 4.84× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,016.6 | 825.2 | 4.87× faster |
| meshgrid | two 3-element vectors | 6,453.2 | 1,324.3 | 4.87× faster |
| 3D vector dot product | pre-existing rows | 316.1 | 64.7 | 4.89× faster |
| split | 1,024 elements | 4,540.1 | 924.8 | 4.91× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.4 | 1,731.2 | 4.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,123.5 | 228.7 | 4.91× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,207.1 | 447.4 | 4.93× faster |
| Array method: mean | 1,024 elements | 1,381.8 | 279.3 | 4.95× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,890.5 | 584.2 | 4.95× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 25,753.5 | 5,196.8 | 4.96× faster |
| argmin | 1,024 elements | 950.2 | 191.2 | 4.97× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,292.5 | 258.7 | 5.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,143.3 | 228.7 | 5.00× faster |
| 2D vector dot product | pre-existing rows | 313.2 | 62.4 | 5.02× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,700.1 | 338.3 | 5.03× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,575.0 | 512.0 | 5.03× faster |
| broadcast to | 3 elements | 1,531.7 | 303.9 | 5.04× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,669.0 | 2,113.0 | 5.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,076.2 | 805.9 | 5.06× faster |
| array split | 3 elements | 3,512.2 | 692.3 | 5.07× faster |
| split | 3 elements | 3,994.8 | 782.9 | 5.10× faster |
| Output reuse: take | 8 × 3, float64 | 964.4 | 188.8 | 5.11× faster |
| Output reuse: logical xor | 8 × 3, float64 | 864.9 | 169.1 | 5.11× faster |
| inner | 1,024 elements | 805.2 | 157.0 | 5.13× faster |
| Output reuse: isneginf | 8 × 3, float64 | 765.5 | 149.1 | 5.13× faster |
| amin | 1,024 elements | 903.2 | 175.7 | 5.14× faster |
| Output reuse: prod | 512 × 3, float64 | 4,324.8 | 840.7 | 5.14× faster |
| Arguments: index memoryview | 8 × 3, float64 | 924.7 | 178.9 | 5.17× faster |
| Output reuse: logical or | 8 × 3, float64 | 874.9 | 169.1 | 5.17× faster |
| linalg.det | 32 × 32 | 5,363.2 | 1,031.1 | 5.20× faster |
| determinant | 32 × 32 | 5,370.1 | 1,030.5 | 5.21× faster |
| Output reuse: prod | 8 × 3, float64 | 1,093.6 | 208.8 | 5.24× faster |
| vector norm: ord=1, axis=0 | 8 elements | 968.6 | 184.5 | 5.25× faster |
| ravel multi index | 1,024 elements | 3,594.7 | 682.9 | 5.26× faster |
| amax | 1,024 elements | 920.2 | 174.5 | 5.27× faster |
| Output reuse: amax | 8 × 3, float64 | 1,207.9 | 228.6 | 5.28× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,859.2 | 348.2 | 5.34× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,148.0 | 1,896.0 | 5.35× faster |
| Output reuse: all | 8 × 3, float64 | 1,133.4 | 208.8 | 5.43× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,218.8 | 1,143.4 | 5.44× faster |
| 3D vector squared length | pre-existing rows | 343.9 | 63.0 | 5.46× faster |
| std | 1,024 elements | 5,477.5 | 1,002.6 | 5.46× faster |
| 2D vector squared length | pre-existing rows | 341.6 | 62.2 | 5.49× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,765.0 | 1,230.0 | 5.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,480.6 | 451.0 | 5.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,253.0 | 1,128.0 | 5.54× faster |
| Output reuse: amin | 8 × 3, float64 | 1,212.9 | 218.7 | 5.55× faster |
| squared length | 3 elements | 349.1 | 62.9 | 5.55× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,491.3 | 268.4 | 5.56× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,660.3 | 298.2 | 5.57× faster |
| hstack | 3 elements | 785.3 | 141.0 | 5.57× faster |
| Output reuse: any | 8 × 3, float64 | 1,163.3 | 208.8 | 5.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,304.0 | 1,127.5 | 5.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,355.0 | 1,128.0 | 5.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,355.0 | 1,127.9 | 5.63× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,928.7 | 338.2 | 5.70× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,398.5 | 420.2 | 5.71× faster |
| Array method: mean | 3 elements | 1,275.6 | 222.8 | 5.73× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,408.8 | 420.3 | 5.73× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,593.3 | 451.0 | 5.75× faster |
| Arguments: unique options | 512 elements | 14,038.1 | 2,435.8 | 5.76× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,660.5 | 1,845.0 | 5.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,698.7 | 2,542.1 | 5.78× faster |
| unique: return index | 8 elements | 2,449.8 | 420.2 | 5.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,091.9 | 1,558.0 | 5.84× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,137.8 | 194.8 | 5.84× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,836.3 | 1,506.9 | 5.86× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,856.9 | 1,506.9 | 5.88× faster |
| sum | 1,024 elements | 1,011.0 | 172.0 | 5.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,662.0 | 1,128.0 | 5.91× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,590.7 | 268.6 | 5.92× faster |
| isclose | 1,024 elements | 9,418.4 | 1,588.0 | 5.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,714.0 | 1,128.0 | 5.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,714.0 | 1,128.0 | 5.95× faster |
| diagflat | 32 elements | 2,295.4 | 383.2 | 5.99× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,047.2 | 1,482.4 | 6.10× faster |
| linspace: dtype=int64 | 8 samples | 2,880.3 | 471.5 | 6.11× faster |
| linspace: dtype=float64 | 8 samples | 2,521.6 | 410.0 | 6.15× faster |
| diagflat | 3 elements | 2,024.6 | 327.8 | 6.18× faster |
| around | 3 elements | 643.0 | 104.1 | 6.18× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,113.5 | 179.0 | 6.22× faster |
| Output reuse: isposinf | 8 × 3, float64 | 934.6 | 149.1 | 6.27× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,158.3 | 184.5 | 6.28× faster |
| zeros like | 1,024 elements | 816.8 | 129.6 | 6.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,787.5 | 906.0 | 6.39× faster |
| argmax | 3 elements | 714.0 | 111.4 | 6.41× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,536.0 | 238.6 | 6.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,838.5 | 906.0 | 6.44× faster |
| random.uniform | 3 elements | 1,138.8 | 176.7 | 6.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,945.0 | 922.0 | 6.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,889.0 | 906.0 | 6.50× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 13,267.7 | 2,038.1 | 6.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,241.0 | 956.0 | 6.53× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,168.2 | 1,094.4 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,939.0 | 906.0 | 6.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,939.0 | 906.0 | 6.56× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,568.5 | 1,610.0 | 6.56× faster |
| linspace: dtype=bool | 8 samples | 2,700.9 | 410.0 | 6.59× faster |
| linspace: retstep=True | 8 samples | 2,337.0 | 353.6 | 6.61× faster |
| linspace | 1,024 elements | 2,700.7 | 405.7 | 6.66× faster |
| argmin | 3 elements | 704.1 | 105.7 | 6.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,852.1 | 3,556.8 | 6.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,193.0 | 4,202.5 | 6.71× faster |
| searchsorted | 3 elements | 577.7 | 86.0 | 6.72× faster |
| round | 3 elements | 606.0 | 90.2 | 6.72× faster |
| ones like | 3 elements | 676.8 | 100.5 | 6.73× faster |
| linspace: endpoint=False | 8 samples | 2,152.5 | 317.8 | 6.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,141.0 | 906.0 | 6.78× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,212.9 | 178.9 | 6.78× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,551.0 | 228.6 | 6.78× faster |
| ones | 3 elements | 538.8 | 79.4 | 6.79× faster |
| Array protocol: contains | 1,024 int64 elements | 1,203.4 | 177.2 | 6.79× faster |
| isneginf | 3 elements | 720.8 | 105.6 | 6.83× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,503.0 | 3,567.1 | 6.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,537.0 | 805.0 | 6.88× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.5 | 1,233.7 | 6.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,291.0 | 906.0 | 6.94× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,931.6 | 420.2 | 6.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,341.0 | 906.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,637.0 | 805.0 | 7.00× faster |
| tile | 1,024 elements | 2,009.1 | 285.3 | 7.04× faster |
| argsort | 3 elements, non-monotonic | 811.4 | 114.0 | 7.12× faster |
| zeros like | 3 elements | 613.6 | 86.1 | 7.13× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,737.0 | 805.0 | 7.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,945.0 | 820.0 | 7.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,600.7 | 218.7 | 7.32× faster |
| outer | 3 elements | 1,012.8 | 137.2 | 7.38× faster |
| allclose | 1,024 elements | 10,743.2 | 1,449.2 | 7.41× faster |
| ptp | 3 elements | 1,208.0 | 162.6 | 7.43× faster |
| prod | 3 elements | 858.5 | 112.9 | 7.60× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 23,114.0 | 3,023.8 | 7.64× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,190.0 | 805.0 | 7.69× faster |
| any | 3 elements | 1,047.0 | 134.6 | 7.78× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,630.5 | 208.8 | 7.81× faster |
| 2D vector squared distance | pre-existing rows | 526.4 | 66.7 | 7.89× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,039.8 | 256.2 | 7.96× faster |
| nansum | 1,024 elements, finite/NaN | 3,888.2 | 486.7 | 7.99× faster |
| interp.unordered | 1,024 elements | 42,452.5 | 5,311.7 | 7.99× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,528.6 | 3,064.8 | 8.00× faster |
| amax | 3 elements | 762.7 | 95.1 | 8.02× faster |
| 3D vector squared distance | pre-existing rows | 534.0 | 66.4 | 8.04× faster |
| isposinf | 3 elements | 891.1 | 110.8 | 8.04× faster |
| cumprod | 3 elements | 845.5 | 104.9 | 8.06× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,492.0 | 805.0 | 8.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,649.3 | 1,435.0 | 8.12× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,051.4 | 3,075.1 | 8.15× faster |
| cumsum | 3 elements | 943.4 | 115.5 | 8.17× faster |
| Arguments: interp period | 8 elements | 5,860.8 | 715.8 | 8.19× faster |
| 2D vector distance | pre-existing rows | 862.2 | 104.7 | 8.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,029.5 | 246.0 | 8.25× faster |
| squared distance | 3 elements | 545.6 | 66.0 | 8.27× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,379.3 | 3,054.6 | 8.31× faster |
| amin | 3 elements | 804.0 | 95.6 | 8.41× faster |
| mean | 1,024 elements | 1,647.6 | 194.2 | 8.48× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,486.2 | 174.3 | 8.53× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,132.8 | 3,034.1 | 8.61× faster |
| any | 1,024 elements | 1,197.7 | 138.8 | 8.63× faster |
| clip | 3 elements | 1,152.4 | 132.8 | 8.68× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,995.5 | 805.0 | 8.69× faster |
| sum | 3 elements | 858.8 | 98.1 | 8.75× faster |
| Output reuse: mean | 8 × 3, float64 | 2,018.2 | 228.7 | 8.82× faster |
| indices | 2 × 2 | 1,541.4 | 169.9 | 9.07× faster |
| 3D vector length (norm) | pre-existing rows | 655.3 | 70.7 | 9.27× faster |
| fabs | 1,024 elements | 1,864.1 | 198.3 | 9.40× faster |
| linalg.norm | 3 elements | 668.4 | 70.7 | 9.45× faster |
| distance | 3 elements | 876.5 | 92.3 | 9.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,752.8 | 184.5 | 9.50× faster |
| 2D vector length (norm) | pre-existing rows | 678.9 | 70.6 | 9.62× faster |
| all | 3 elements | 983.3 | 101.2 | 9.72× faster |
| interp.periodic | 3 elements | 5,099.3 | 522.3 | 9.76× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,849.3 | 189.0 | 9.78× faster |
| roll | 1,024 elements | 4,030.6 | 411.1 | 9.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,380.1 | 748.3 | 9.86× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,624.7 | 258.5 | 10.15× faster |
| 3D vector distance | pre-existing rows | 902.1 | 88.7 | 10.17× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,245.0 | 1,672.0 | 10.31× faster |
| Output reuse: any | 512 × 3, float64 | 4,936.2 | 467.6 | 10.56× faster |
| cross | 1,024 × 3 | 15,828.5 | 1,498.8 | 10.56× faster |
| mean | 3 elements | 1,503.2 | 139.3 | 10.79× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,376.2 | 218.7 | 10.87× faster |
| nansum | 3 elements, finite/NaN | 2,054.1 | 185.9 | 11.05× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,721.6 | 963.5 | 11.13× faster |
| Output reuse: std | 8 × 3, float64 | 4,702.6 | 417.6 | 11.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,579.3 | 1,454.4 | 11.40× faster |
| unique: return counts | 8 elements | 4,458.8 | 389.5 | 11.45× faster |
| determinant | 3 × 3 | 1,267.3 | 109.9 | 11.53× faster |
| Output reuse: var | 8 × 3, float64 | 4,473.9 | 387.7 | 11.54× faster |
| normalize | 3 elements | 980.8 | 84.2 | 11.65× faster |
| Output reuse: all | 512 × 3, float64 | 5,010.8 | 427.8 | 11.71× faster |
| linspace | 3 elements | 2,124.3 | 178.4 | 11.91× faster |
| 3D vector normalization | pre-existing rows | 1,020.0 | 85.6 | 11.92× faster |
| Arguments: unique equal nan | 8 elements | 4,265.2 | 357.9 | 11.92× faster |
| 2D vector normalization | pre-existing rows | 1,016.3 | 84.3 | 12.06× faster |
| linalg.det | 3 × 3 | 1,329.8 | 110.0 | 12.09× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 24,077.6 | 1,865.5 | 12.91× faster |
| argwhere | 3 elements | 1,350.1 | 103.8 | 13.01× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,522.0 | 497.1 | 13.12× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,867.6 | 512.5 | 13.40× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,076.9 | 1,865.6 | 13.44× faster |
| Array protocol: contains | 3 int64 elements | 889.6 | 66.1 | 13.46× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,841.7 | 357.9 | 13.53× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,769.6 | 574.0 | 13.54× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 26,517.2 | 1,927.0 | 13.76× faster |
| random.randint | 3 elements | 2,892.1 | 209.8 | 13.79× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,697.6 | 338.0 | 13.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 25,979.1 | 1,834.8 | 14.16× faster |
| tile | 3 elements | 1,798.3 | 125.8 | 14.29× faster |
| Arguments: var correction | 8 × 3, float64 | 4,568.3 | 318.2 | 14.36× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 27,721.5 | 1,916.8 | 14.46× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,717.0 | 1,845.0 | 14.48× faster |
| Arguments: unique options | 8 elements | 7,635.5 | 526.9 | 14.49× faster |
| roll | 3 elements | 3,767.5 | 259.4 | 14.52× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,802.0 | 328.0 | 14.64× faster |
| Arguments: std correction | 8 × 3, float64 | 4,807.0 | 328.1 | 14.65× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,654.9 | 1,886.0 | 14.66× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,553.5 | 298.2 | 15.27× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,581.9 | 1,901.4 | 15.56× faster |
| nanmax | 3 elements, finite/NaN | 1,525.9 | 97.9 | 15.59× faster |
| nanmin | 3 elements, finite/NaN | 1,615.0 | 96.4 | 16.75× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,303.1 | 1,435.1 | 16.93× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,292.9 | 1,424.8 | 17.05× faster |
| unique | 1,024 elements | 6,900.5 | 401.4 | 17.19× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,317.8 | 1,394.0 | 18.16× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,420.3 | 1,394.0 | 18.24× faster |
| std | 3 elements | 4,646.5 | 211.4 | 21.98× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,195.6 | 716.3 | 22.61× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,459.0 | 606.5 | 27.14× faster |
| unique: axis=0, return index | 8 × 2 | 13,888.9 | 481.8 | 28.83× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,381.2 | 738.0 | 30.33× faster |
| unique: axis=0, return counts | 512 × 2 | 136,460.3 | 4,417.8 | 30.89× faster |
| unique: axis=0, return counts | 8 × 2 | 18,650.2 | 584.2 | 31.92× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 130,776.6 | 4,028.3 | 32.46× faster |
| unique | 3 elements | 6,195.0 | 190.3 | 32.55× faster |
| unique: axis=0, return index | 512 × 2 | 131,775.9 | 4,007.8 | 32.88× faster |
| isclose | 3 elements | 7,689.3 | 229.9 | 33.45× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 159,674.2 | 4,304.9 | 37.09× faster |
| allclose | 3 elements | 8,786.8 | 124.9 | 70.35× faster |
| 3D vector cross product | pre-existing rows | 9,685.6 | 101.3 | 95.61× faster |
| cross | 3 elements | 9,939.5 | 93.9 | 105.85× faster |
| Array protocol: repr | 3 int64 elements | 11,577.4 | 97.9 | 118.26× faster |
| coplanar | 4 points | 12,285.1 | 47.7 | 257.55× faster |
| coplanar | 1,024 points | 646,388.3 | 832.3 | 776.63× faster |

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

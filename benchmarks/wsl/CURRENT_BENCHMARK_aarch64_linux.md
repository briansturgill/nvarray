# nvarray full benchmark (aarch64, linux)

**2026-12-16 02:15 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.25× faster** · Average nvarray vs NumPy: **3.88× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 3D vector subtraction **NumPy wins** | existing row, tuple as left operand | 420.0 | 515.9 | 1.23× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.0 | 67.9 | 1.15× slower |
| Arguments: astype copy **NumPy wins** | 512 × 3, float64 | 158.5 | 168.4 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.5 | 61.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 58.0 | 59.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 58.5 | 59.5 | 1.02× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 899.0 | 899.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.4 | 51.4 | same speed |
| Array method: tobytes | 1,024 elements | 198.4 | 194.2 | 1.02× faster |
| Array method: tolist | 3 elements | 123.0 | 117.8 | 1.04× faster |
| Array method: transpose | 3 elements | 171.0 | 162.8 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 83,697.9 | 79,507.9 | 1.05× faster |
| Array method: tolist | 1,024 elements | 15,359.4 | 14,535.6 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 168.4 | 158.5 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 168.4 | 158.5 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 168.5 | 158.5 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,718.2 | 67,299.7 | 1.07× faster |
| Array protocol: len | 3 int64 elements | 54.0 | 49.6 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,099.0 | 999.0 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,099.0 | 998.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 91.4 | 82.9 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 153.6 | 138.7 | 1.11× faster |
| Output reuse: isfinite | 512 × 3, float64 | 406.2 | 366.6 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,930.8 | 62,520.6 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 910.0 | 809.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 910.0 | 809.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 910.0 | 809.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,031.5 | 909.9 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 193.9 | 169.9 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.5 | 138.7 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,712.1 | 49,543.6 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,230.5 | 1,059.5 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 253.4 | 217.9 | 1.16× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,416.0 | 1,214.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 708.0 | 607.0 | 1.17× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.1 | 356.7 | 1.17× faster |
| in-place power | 3 elements | 694.0 | 594.0 | 1.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,022.5 | 1,719.0 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,299.0 | 1,099.0 | 1.18× faster |
| Output reuse: logical not | 8 × 3, float64 | 287.3 | 242.7 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 128.2 | 107.9 | 1.19× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,213.0 | 1,011.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,199.0 | 998.5 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,466.5 | 1,213.0 | 1.21× faster |
| Array method: transpose | 1,024 elements | 196.4 | 162.3 | 1.21× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 859.5 | 708.0 | 1.21× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,099.0 | 899.0 | 1.22× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,099.0 | 899.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 898.0 | 1.22× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 999.0 | 799.5 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,011.0 | 809.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 1,011.0 | 809.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,490.0 | 7,591.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 999.0 | 799.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 999.0 | 799.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,011.0 | 808.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 822.3 | 653.9 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,591.0 | 6,793.0 | 1.26× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 326.9 | 257.6 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,416.0 | 1,113.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,997.0 | 2,347.5 | 1.28× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,148.5 | 899.0 | 1.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,236.0 | 2,528.0 | 1.28× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,618.0 | 1,264.0 | 1.28× faster |
| Output reuse: subtract | 512 × 3, float64 | 564.7 | 440.9 | 1.28× faster |
| Array method: prod | 1,024 elements | 1,498.4 | 1,169.7 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 910.0 | 708.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 910.0 | 708.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 910.0 | 708.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,096.0 | 2,397.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,179.0 | 1,684.0 | 1.29× faster |
| sqrt | 1,024 elements | 515.7 | 397.5 | 1.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,314.0 | 1,011.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,299.0 | 999.0 | 1.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 998.5 | 1.30× faster |
| Array method: reshape | 1,024 elements | 158.3 | 121.2 | 1.31× faster |
| Array method: ravel | 1,024 elements | 107.5 | 82.1 | 1.31× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,062.0 | 809.0 | 1.31× faster |
| zeros | 1,024 elements | 184.8 | 139.7 | 1.32× faster |
| Array method: ravel | 3 elements | 108.1 | 81.6 | 1.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,139.0 | 6,891.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,128.3 | 850.7 | 1.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,445.5 | 2,597.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 899.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 899.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,198.0 | 899.0 | 1.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,213.0 | 910.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,213.0 | 910.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,213.0 | 910.0 | 1.33× faster |
| Output reuse: isinf | 512 × 3, float64 | 475.5 | 356.6 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,213.5 | 910.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,213.5 | 910.0 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 277.4 | 208.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 899.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,199.0 | 899.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,199.0 | 899.0 | 1.33× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,618.0 | 1,213.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,214.0 | 910.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,214.0 | 910.0 | 1.33× faster |
| in-place bitwise and | 1,024 elements | 1,189.0 | 891.0 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,052.5 | 9,014.0 | 1.34× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,348.5 | 999.0 | 1.35× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,548.6 | 1,880.7 | 1.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 948.5 | 699.0 | 1.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,119.5 | 822.3 | 1.36× faster |
| minimum | 1,024 elements | 424.0 | 309.5 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 799.0 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 799.0 | 1.37× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,112.0 | 809.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,098.5 | 799.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,099.0 | 799.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,099.0 | 799.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 799.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 799.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 799.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 799.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 799.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 799.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,099.0 | 799.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,099.0 | 799.0 | 1.38× faster |
| Output reuse: radians | 8 × 3, float64 | 287.3 | 208.1 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,456.8 | 9,014.1 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,376.0 | 1,719.0 | 1.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,264.0 | 910.0 | 1.39× faster |
| maximum | 1,024 elements | 424.5 | 305.2 | 1.39× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,415.0 | 1,011.5 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,398.0 | 999.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,123.0 | 1,517.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,416.0 | 1,011.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,416.0 | 1,011.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,062.0 | 758.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,399.0 | 998.5 | 1.40× faster |
| random.seed | seed value | 1,158.5 | 826.3 | 1.40× faster |
| Arguments: fromiter count | 512 Python integers | 6,920.4 | 4,933.9 | 1.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,289.0 | 5,892.0 | 1.41× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 849.5 | 1.41× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,198.5 | 849.5 | 1.41× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 713.3 | 505.3 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,427.0 | 1,719.0 | 1.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 849.0 | 1.41× faster |
| Arguments: take clip | 512 × 3, float64 | 1,709.0 | 1,208.7 | 1.41× faster |
| Output reuse: sign | 8 × 3, float64 | 287.4 | 203.1 | 1.42× faster |
| fromiter | 1,024 elements | 13,846.0 | 9,784.3 | 1.42× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 859.5 | 607.0 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 336.9 | 237.8 | 1.42× faster |
| Output reuse: exp | 8 × 3, float64 | 336.9 | 237.8 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,351.4 | 5,181.6 | 1.42× faster |
| Output reuse: signbit | 8 × 3, float64 | 267.5 | 188.2 | 1.42× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.8 | 317.0 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,826.0 | 8,998.9 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 998.5 | 699.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 998.5 | 699.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 998.0 | 699.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 999.0 | 699.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 998.5 | 699.0 | 1.43× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,045.0 | 2,831.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 999.0 | 699.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 999.0 | 699.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 999.0 | 699.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,012.0 | 708.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,012.0 | 708.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,011.0 | 707.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,011.0 | 707.0 | 1.43× faster |
| in-place right shift | 3 elements | 991.0 | 693.0 | 1.43× faster |
| count nonzero | 1,024 elements | 438.9 | 306.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,296.0 | 2,297.0 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,325.0 | 1,618.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,325.0 | 1,618.0 | 1.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,298.0 | 1,598.0 | 1.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,298.0 | 1,598.0 | 1.44× faster |
| true divide | 1,024 elements | 432.5 | 300.4 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,298.0 | 899.0 | 1.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,298.0 | 899.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.5 | 899.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,314.5 | 910.0 | 1.44× faster |
| in-place power | 1,024 elements | 1,288.0 | 891.5 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.0 | 899.0 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.0 | 899.0 | 1.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,299.0 | 899.0 | 1.44× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,299.0 | 899.0 | 1.44× faster |
| divide | 1,024 elements | 449.1 | 310.5 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,124.0 | 1,466.5 | 1.45× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,448.5 | 998.0 | 1.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,448.5 | 998.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,196.0 | 2,197.0 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,236.0 | 2,224.0 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,236.0 | 2,224.0 | 1.46× faster |
| atleast 1d | 1,024 elements | 205.3 | 140.4 | 1.46× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 797.6 | 544.9 | 1.46× faster |
| Output reuse: add | 512 × 3, float64 | 653.8 | 445.9 | 1.47× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.8 | 307.2 | 1.47× faster |
| unique | 1,024 elements | 7,482.6 | 5,098.4 | 1.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,347.5 | 1,598.0 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,248.5 | 849.5 | 1.47× faster |
| Output reuse: isnan | 8 × 3, float64 | 277.4 | 188.3 | 1.47× faster |
| concatenate | 3 elements | 393.8 | 267.3 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,831.0 | 1,921.0 | 1.47× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,581.3 | 3,786.6 | 1.47× faster |
| Output reuse: trunc | 8 × 3, float64 | 277.4 | 188.2 | 1.47× faster |
| nvarray | 3 elements | 118.4 | 80.3 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,246.0 | 2,197.0 | 1.48× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 703.4 | 475.6 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 703.4 | 475.5 | 1.48× faster |
| sqrt out | 512 elements | 429.5 | 289.7 | 1.48× faster |
| flip | 1,024 elements | 345.7 | 233.1 | 1.48× faster |
| Output reuse: abs | 512 × 3, float64 | 426.1 | 287.3 | 1.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,597.0 | 1,748.5 | 1.49× faster |
| empty | 1,024 elements | 141.7 | 95.3 | 1.49× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 693.6 | 465.6 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,581.6 | 2,402.6 | 1.49× faster |
| empty | 3 elements | 116.4 | 78.0 | 1.49× faster |
| Array method: reshape | 3 elements | 157.9 | 105.4 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 910.0 | 607.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 910.0 | 607.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 910.0 | 607.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 910.0 | 607.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,123.0 | 1,416.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.0 | 799.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 799.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,213.0 | 809.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,213.0 | 809.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,498.0 | 999.0 | 1.50× faster |
| Output reuse: square | 512 × 3, float64 | 505.3 | 336.9 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 356.7 | 237.8 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 772.8 | 515.2 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,697.0 | 1,798.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,198.5 | 799.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,213.5 | 809.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,213.5 | 809.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,427.0 | 1,618.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,498.0 | 998.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,213.0 | 808.5 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,499.0 | 999.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,214.0 | 809.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,214.0 | 809.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,214.0 | 809.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.0 | 799.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,199.0 | 799.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 799.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,199.0 | 799.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,199.0 | 799.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.0 | 799.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 799.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,398.0 | 1,598.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,199.0 | 799.0 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 356.7 | 237.7 | 1.50× faster |
| in-place bitwise xor | 1,024 elements | 1,188.9 | 792.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 892.0 | 594.0 | 1.50× faster |
| squeeze | 1 × 3 | 230.1 | 152.8 | 1.51× faster |
| concatenate | 1,024 elements | 701.8 | 465.7 | 1.51× faster |
| atleast 1d | 3 elements | 204.8 | 135.4 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,797.0 | 1,847.5 | 1.51× faster |
| float64 | scalar 1,024 | 127.1 | 83.9 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,124.6 | 741.2 | 1.52× faster |
| zeros | 3 elements | 122.3 | 80.6 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,098.7 | 4,656.5 | 1.52× faster |
| where(condition): 1d | 8 elements | 289.7 | 189.8 | 1.53× faster |
| nvarray | 1,024 elements | 183.8 | 120.2 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,597.0 | 1,698.0 | 1.53× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,299.0 | 849.0 | 1.53× faster |
| isinf | 1,024 elements | 312.9 | 204.3 | 1.53× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,148.5 | 749.5 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,326.0 | 1,517.0 | 1.53× faster |
| in-place floor divide | 3 elements | 990.0 | 644.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,995.0 | 2,597.0 | 1.54× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 792.6 | 515.2 | 1.54× faster |
| Output reuse: arctan | 8 × 3, float64 | 396.3 | 257.6 | 1.54× faster |
| add | 1,024 elements | 422.1 | 274.3 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,741.0 | 2,426.0 | 1.54× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,527.5 | 989.3 | 1.54× faster |
| integer mod | 1,024 elements, int64 | 1,616.8 | 1,046.6 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,396.0 | 2,198.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,396.0 | 2,197.5 | 1.55× faster |
| Output reuse: floor | 512 × 3, float64 | 505.3 | 326.9 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,719.0 | 1,112.0 | 1.55× faster |
| iterable | 3 elements | 112.1 | 72.4 | 1.55× faster |
| random.rand | 1,024 elements | 3,897.4 | 2,514.0 | 1.55× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,140.0 | 5,243.0 | 1.55× faster |
| Output reuse: sign | 512 × 3, float64 | 847.1 | 544.9 | 1.55× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,415.0 | 910.0 | 1.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,398.0 | 899.0 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,398.0 | 899.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,398.0 | 899.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,398.0 | 899.0 | 1.56× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,398.0 | 899.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,797.0 | 1,798.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,416.0 | 910.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,416.0 | 910.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,416.0 | 910.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,416.0 | 910.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,416.0 | 910.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,488.5 | 6,092.0 | 1.56× faster |
| remainder | 1,024 elements | 4,152.4 | 2,665.9 | 1.56× faster |
| Array protocol: unpickle | 3 int64 elements | 2,308.8 | 1,479.0 | 1.56× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,264.0 | 809.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,264.0 | 809.0 | 1.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,229.2 | 1,426.7 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,248.5 | 799.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,248.5 | 799.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,248.5 | 799.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.5 | 799.0 | 1.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.5 | 799.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,248.5 | 799.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,248.5 | 799.0 | 1.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 247.7 | 158.5 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,264.0 | 808.5 | 1.56× faster |
| Output reuse: round | 512 × 3, float64 | 961.0 | 614.3 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,695.0 | 2,996.0 | 1.57× faster |
| floor divide | 1,024 elements | 4,463.9 | 2,847.0 | 1.57× faster |
| isnan | 1,024 elements | 322.9 | 205.8 | 1.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,386.0 | 7,891.5 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 700.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,112.0 | 708.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,112.0 | 708.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 699.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 699.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,112.5 | 708.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,337.0 | 2,123.0 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,099.0 | 699.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 699.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 699.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 699.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 699.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 699.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 699.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,099.0 | 699.0 | 1.57× faster |
| multiply | 1,024 elements | 429.0 | 272.8 | 1.57× faster |
| mod | 1,024 elements | 4,384.7 | 2,787.9 | 1.57× faster |
| var | 1,024 elements | 5,269.5 | 3,350.2 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,113.0 | 707.0 | 1.57× faster |
| Output reuse: vecdot | 8 × 3, float64 | 515.2 | 326.9 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,983.5 | 9,490.0 | 1.58× faster |
| sin out | 8 elements | 299.7 | 189.8 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,997.0 | 1,897.5 | 1.58× faster |
| Output reuse: trunc | 512 × 3, float64 | 485.4 | 307.2 | 1.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,488.0 | 5,992.0 | 1.58× faster |
| in-place left shift | 3 elements | 941.0 | 594.0 | 1.58× faster |
| Output reuse: clip | 512 × 3, float64 | 1,555.5 | 980.8 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 455.7 | 287.3 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,326.0 | 1,466.0 | 1.59× faster |
| Output reuse: sqrt | 8 × 3, float64 | 267.5 | 168.4 | 1.59× faster |
| Output reuse: log2 | 8 × 3, float64 | 346.7 | 217.9 | 1.59× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,789.0 | 6,143.5 | 1.59× faster |
| Output reuse: rint | 512 × 3, float64 | 505.3 | 317.1 | 1.59× faster |
| pow | 1,024 elements | 6,438.4 | 4,040.1 | 1.59× faster |
| var | 3 elements | 4,553.8 | 2,855.6 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 374.8 | 234.7 | 1.60× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,598.0 | 999.0 | 1.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,213.0 | 758.0 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,618.0 | 1,011.0 | 1.60× faster |
| take | 1,024 elements | 1,305.3 | 815.3 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,214.0 | 758.0 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,438.5 | 5,892.5 | 1.60× faster |
| integer remainder | 1,024 elements, int64 | 1,513.1 | 943.6 | 1.60× faster |
| power | 1,024 elements | 6,374.3 | 3,967.5 | 1.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 733.2 | 455.8 | 1.61× faster |
| Output reuse: divide | 512 × 3, float64 | 733.1 | 455.7 | 1.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,488.0 | 5,892.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,344.5 | 2,697.0 | 1.61× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,466.0 | 910.0 | 1.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,466.0 | 910.0 | 1.61× faster |
| Array method: copy | 1,024 elements | 310.3 | 192.5 | 1.61× faster |
| around.decimals | 1,024 elements | 2,046.4 | 1,268.4 | 1.61× faster |
| operator.divmod | 1,024 elements | 1,813.0 | 1,122.4 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 439.9 | 272.3 | 1.62× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 416.2 | 257.6 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,438.0 | 2,124.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,093.5 | 3,146.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,396.0 | 2,097.0 | 1.62× faster |
| integer less | 1,024 elements, int64 | 374.4 | 230.6 | 1.62× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,298.0 | 799.0 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.0 | 799.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,298.0 | 799.0 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,298.0 | 799.0 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.0 | 799.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,298.0 | 799.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.5 | 799.0 | 1.63× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,298.5 | 799.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,314.0 | 808.5 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,315.0 | 809.0 | 1.63× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,315.0 | 809.0 | 1.63× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,315.0 | 809.0 | 1.63× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,315.0 | 809.0 | 1.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,299.0 | 799.0 | 1.63× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,299.0 | 799.0 | 1.63× faster |
| arange | 1,024 elements | 607.0 | 373.2 | 1.63× faster |
| Arguments: bincount weights | 512 elements | 822.3 | 505.3 | 1.63× faster |
| integer less equal | 1,024 elements, int64 | 375.8 | 230.9 | 1.63× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 757.9 | 465.6 | 1.63× faster |
| Output reuse: logical not | 512 × 3, float64 | 822.4 | 505.2 | 1.63× faster |
| power | 3 elements | 235.0 | 144.2 | 1.63× faster |
| trunc | 3 elements | 220.7 | 135.4 | 1.63× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,864.4 | 3,594.6 | 1.63× faster |
| integer multiply | 1,024 elements, int64 | 565.0 | 345.6 | 1.63× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,087.0 | 7,392.0 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 356.6 | 218.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,797.0 | 1,098.5 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,797.5 | 1,098.0 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 584.5 | 356.7 | 1.64× faster |
| array | 3 elements | 202.3 | 123.3 | 1.64× faster |
| bincount | 3 elements | 242.5 | 147.8 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,148.5 | 699.5 | 1.64× faster |
| integer greater | 1,024 elements, int64 | 377.0 | 229.6 | 1.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,298.0 | 1,398.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,688.0 | 5,893.0 | 1.64× faster |
| Output reuse: positive | 8 × 3, float64 | 277.4 | 168.4 | 1.65× faster |
| flip | 3 elements | 342.7 | 207.8 | 1.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,186.0 | 7,991.0 | 1.65× faster |
| less | 1,024 elements | 391.2 | 236.9 | 1.65× faster |
| integer greater equal | 1,024 elements, int64 | 383.8 | 232.4 | 1.65× faster |
| integer divmod | 1,024 elements, int64 | 1,813.6 | 1,098.0 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,842.0 | 2,326.0 | 1.65× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,943.9 | 2,992.0 | 1.65× faster |
| equal | 1,024 elements | 390.4 | 236.0 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,185.0 | 1,921.0 | 1.66× faster |
| pow | 3 elements | 241.3 | 145.5 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,396.0 | 2,047.5 | 1.66× faster |
| Array method: astype | 1,024 elements | 432.1 | 260.3 | 1.66× faster |
| fmin | 1,024 elements | 452.9 | 272.4 | 1.66× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,011.0 | 607.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,011.0 | 607.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,516.0 | 910.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,516.0 | 910.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,516.0 | 910.0 | 1.67× faster |
| radians | 3 elements | 210.1 | 126.1 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,498.0 | 899.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,498.0 | 899.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,498.0 | 899.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,498.0 | 899.0 | 1.67× faster |
| Output reuse: degrees | 8 × 3, float64 | 346.8 | 208.1 | 1.67× faster |
| in-place bitwise or | 3 elements | 990.0 | 594.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,997.0 | 1,798.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 445.9 | 267.5 | 1.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,517.0 | 910.0 | 1.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,499.0 | 899.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,011.5 | 606.0 | 1.67× faster |
| deg2rad | 3 elements | 210.7 | 126.2 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,856.0 | 4,101.7 | 1.67× faster |
| greater equal | 1,024 elements | 392.2 | 234.6 | 1.67× faster |
| greater | 1,024 elements | 394.9 | 235.5 | 1.68× faster |
| less equal | 1,024 elements | 397.1 | 236.8 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 377.9 | 225.3 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,376.0 | 1,416.0 | 1.68× faster |
| Array method: flatten | 1,024 elements | 308.4 | 183.7 | 1.68× faster |
| logical xor | 1,024 elements | 851.8 | 507.0 | 1.68× faster |
| Array method: copy | 3 elements | 161.7 | 96.2 | 1.68× faster |
| indices | 32 × 32 | 2,217.7 | 1,317.0 | 1.68× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,590.0 | 5,694.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,196.0 | 1,897.0 | 1.68× faster |
| round.decimals | 1,024 elements | 2,143.6 | 1,272.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,696.0 | 1,598.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,730.0 | 1,618.0 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 267.5 | 158.5 | 1.69× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 535.0 | 317.0 | 1.69× faster |
| sqrt out | 8 elements | 269.7 | 159.8 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,697.0 | 1,598.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,348.5 | 799.0 | 1.69× faster |
| integer operator.less | 1,024 elements, int64 | 390.9 | 231.2 | 1.69× faster |
| subtract | 3 elements | 224.0 | 132.4 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,296.0 | 1,948.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,225.0 | 1,314.0 | 1.69× faster |
| integer operator.subtract | 1,024 elements, int64 | 459.6 | 271.3 | 1.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,138.5 | 5,394.0 | 1.69× faster |
| where(condition): 1d | 512 elements | 998.9 | 589.3 | 1.70× faster |
| Output reuse: floor | 8 × 3, float64 | 277.4 | 163.5 | 1.70× faster |
| degrees | 3 elements | 211.9 | 124.8 | 1.70× faster |
| fmax | 1,024 elements | 460.0 | 270.9 | 1.70× faster |
| rad2deg | 3 elements | 211.9 | 124.7 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 336.8 | 198.2 | 1.70× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,718.0 | 1,011.0 | 1.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 592.8 | 348.5 | 1.70× faster |
| integer floor divide | 1,024 elements, int64 | 1,187.1 | 697.7 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,688.0 | 5,693.0 | 1.70× faster |
| prod | 1,024 elements | 1,867.8 | 1,097.5 | 1.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 455.7 | 267.5 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,897.0 | 1,698.5 | 1.71× faster |
| multiply | 3 elements | 233.7 | 136.8 | 1.71× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,218.6 | 713.3 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,400.4 | 819.0 | 1.71× faster |
| add | 3 elements | 235.2 | 137.5 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.5 | 700.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,198.0 | 699.5 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,426.0 | 1,416.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,213.0 | 708.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,213.0 | 708.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,213.0 | 708.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,213.0 | 708.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,198.5 | 699.5 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,198.0 | 699.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.0 | 699.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 699.5 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,199.0 | 699.5 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.5 | 699.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.5 | 699.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,214.0 | 708.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 699.0 | 1.72× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 699.0 | 1.72× faster |
| in-place right shift | 1,024 elements | 1,189.0 | 693.0 | 1.72× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,966.7 | 2,308.7 | 1.72× faster |
| Output reuse: ceil | 8 × 3, float64 | 272.4 | 158.5 | 1.72× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 426.0 | 247.7 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,487.0 | 6,092.0 | 1.72× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 802.5 | 465.6 | 1.72× faster |
| integer operator.greater | 1,024 elements, int64 | 387.9 | 224.8 | 1.73× faster |
| isfinite | 1,024 elements | 301.5 | 174.6 | 1.73× faster |
| Array method: flatten | 3 elements | 166.9 | 96.6 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,189.0 | 5,894.0 | 1.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,267.1 | 4,195.8 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,597.0 | 1,498.5 | 1.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,597.0 | 1,498.0 | 1.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,597.0 | 1,498.0 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,597.0 | 1,498.0 | 1.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,597.0 | 1,498.0 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,597.0 | 1,498.0 | 1.73× faster |
| vecdot | 1,024 elements | 734.5 | 423.4 | 1.73× faster |
| integer operator.equal | 1,024 elements, int64 | 391.0 | 225.3 | 1.74× faster |
| Arguments: empty like shape | 512 × 3, float64 | 396.3 | 227.9 | 1.74× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,948.8 | 2,843.5 | 1.74× faster |
| Output reuse: fmax | 512 × 3, float64 | 733.2 | 421.1 | 1.74× faster |
| Arguments: fromiter count | 8 Python integers | 569.7 | 327.0 | 1.74× faster |
| Output reuse: multiply | 512 × 3, float64 | 673.7 | 386.4 | 1.74× faster |
| arctan | 3 elements | 205.8 | 118.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,190.0 | 4,694.0 | 1.74× faster |
| arctan | 1,024 elements | 3,288.7 | 1,881.2 | 1.75× faster |
| left shift | 1,024 elements | 499.7 | 285.8 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,398.0 | 799.5 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,398.0 | 799.5 | 1.75× faster |
| in-place bitwise or | 1,024 elements | 1,387.0 | 793.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 1,387.0 | 793.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,415.0 | 809.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,398.5 | 799.5 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,398.0 | 799.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,398.0 | 799.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,398.0 | 799.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,097.0 | 1,198.5 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,398.0 | 799.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,398.0 | 799.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,398.0 | 799.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,398.0 | 799.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,398.0 | 799.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,415.5 | 809.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,415.5 | 809.0 | 1.75× faster |
| Output reuse: equal | 512 × 3, float64 | 624.2 | 356.7 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,195.0 | 2,397.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,097.5 | 1,198.5 | 1.75× faster |
| Output reuse: invert | 8 × 3, int64 | 277.4 | 158.5 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,123.0 | 1,213.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,416.0 | 809.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,416.0 | 809.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,416.0 | 809.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,416.0 | 809.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,416.0 | 809.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,416.0 | 809.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,416.0 | 809.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,398.5 | 799.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,398.5 | 799.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,398.5 | 799.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,123.5 | 1,213.0 | 1.75× faster |
| signbit | 3 elements | 205.8 | 117.5 | 1.75× faster |
| Arguments: take clip | 8 × 3, float64 | 713.4 | 406.2 | 1.76× faster |
| fabs | 3 elements | 201.4 | 114.6 | 1.76× faster |
| Output reuse: less equal | 512 × 3, float64 | 540.0 | 307.1 | 1.76× faster |
| right shift | 1,024 elements | 507.6 | 288.5 | 1.76× faster |
| integer operator.greater equal | 1,024 elements, int64 | 402.4 | 228.7 | 1.76× faster |
| Output reuse: signbit | 512 × 3, float64 | 435.9 | 247.7 | 1.76× faster |
| Output reuse: log10 | 8 × 3, float64 | 366.6 | 208.0 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 515.2 | 292.2 | 1.76× faster |
| Output reuse: fabs | 8 × 3, float64 | 297.2 | 168.4 | 1.76× faster |
| ndim | 1,024 elements | 159.7 | 90.3 | 1.77× faster |
| operator.xor | 1,024 elements | 458.7 | 259.3 | 1.77× faster |
| bitwise xor | 1,024 elements | 474.0 | 267.4 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,747.5 | 1,548.5 | 1.77× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,172.3 | 3,477.5 | 1.77× faster |
| remainder | 3 elements | 231.6 | 130.3 | 1.78× faster |
| bitwise and | 1,024 elements | 471.7 | 265.3 | 1.78× faster |
| Array method: all | 1,024 elements | 723.8 | 407.0 | 1.78× faster |
| mod | 3 elements | 243.0 | 136.6 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 361.6 | 203.1 | 1.78× faster |
| Output reuse: negative | 8 × 3, float64 | 282.4 | 158.6 | 1.78× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,976.6 | 1,109.6 | 1.78× faster |
| expm1 | 3 elements | 214.7 | 120.5 | 1.78× faster |
| integer not equal | 1,024 elements, int64 | 407.5 | 228.7 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,095.0 | 2,297.5 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,248.5 | 700.0 | 1.78× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 497.0 | 278.4 | 1.79× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.5 | 699.0 | 1.79× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.0 | 1,398.0 | 1.79× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 469.5 | 262.6 | 1.79× faster |
| copysign | 3 elements | 261.8 | 146.4 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,396.0 | 1,898.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,438.0 | 1,921.0 | 1.79× faster |
| bitwise or | 1,024 elements | 474.2 | 264.9 | 1.79× faster |
| float64 | scalar 3 | 127.6 | 71.2 | 1.79× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 515.2 | 287.3 | 1.79× faster |
| Arguments: astype dtype | 512 × 3, float64 | 604.3 | 336.9 | 1.79× faster |
| not equal | 1,024 elements | 407.6 | 227.1 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 535.0 | 297.3 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,730.0 | 1,517.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 356.7 | 198.2 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,697.0 | 1,498.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,697.0 | 1,498.0 | 1.80× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,539.5 | 5,294.0 | 1.80× faster |
| 3D vector subtraction | pre-existing rows | 256.5 | 142.3 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.3 | 277.4 | 1.80× faster |
| arcsinh | 1,024 elements | 6,158.3 | 3,414.1 | 1.80× faster |
| integer divide | 1,024 elements, int64 | 1,127.2 | 624.9 | 1.80× faster |
| arcsin | 3 elements | 213.3 | 118.0 | 1.81× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,466.0 | 809.0 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,897.0 | 1,598.0 | 1.81× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,788.0 | 6,492.9 | 1.82× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,323.6 | 728.0 | 1.82× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,989.0 | 5,494.0 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 216.3 | 118.8 | 1.82× faster |
| square | 1,024 elements | 338.2 | 185.5 | 1.82× faster |
| iterable | 1,024 elements | 113.1 | 62.0 | 1.82× faster |
| trunc | 1,024 elements | 386.4 | 211.8 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,486.0 | 6,292.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,194.0 | 2,297.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,195.0 | 2,297.0 | 1.83× faster |
| arcsin | 1,024 elements | 3,847.1 | 2,105.8 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,489.0 | 5,194.0 | 1.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 249.2 | 136.3 | 1.83× faster |
| in-place mod | 3 elements | 1,090.0 | 595.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,112.0 | 607.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,112.0 | 607.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,112.0 | 607.0 | 1.83× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,112.0 | 607.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,112.0 | 607.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,112.5 | 607.0 | 1.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,747.5 | 1,499.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,296.0 | 1,798.0 | 1.83× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,781.0 | 1,517.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,112.0 | 606.5 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,113.0 | 607.0 | 1.83× faster |
| rint | 1,024 elements | 393.4 | 214.5 | 1.83× faster |
| frombuffer | 3 elements | 192.3 | 104.8 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,112.0 | 606.0 | 1.83× faster |
| in-place bitwise xor | 3 elements | 1,090.0 | 594.0 | 1.84× faster |
| square | 3 elements | 202.3 | 110.1 | 1.84× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,953.8 | 2,694.8 | 1.84× faster |
| arcsinh | 3 elements | 250.0 | 135.9 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 346.8 | 188.3 | 1.84× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,213.0 | 657.0 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,397.0 | 1,298.0 | 1.85× faster |
| ceil | 1,024 elements | 366.7 | 198.5 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,489.0 | 4,595.0 | 1.85× faster |
| integer minimum | 1,024 elements, int64 | 422.3 | 228.5 | 1.85× faster |
| integer maximum | 1,024 elements, int64 | 422.1 | 228.3 | 1.85× faster |
| size | 3 elements | 176.1 | 95.2 | 1.85× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,870.5 | 1,011.0 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 862.0 | 465.6 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,987.0 | 5,394.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,795.0 | 2,047.5 | 1.85× faster |
| floor | 1,024 elements | 367.1 | 198.0 | 1.85× faster |
| atleast 2d | 3 elements | 388.3 | 209.3 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,314.0 | 708.0 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,298.0 | 699.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.0 | 699.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,298.0 | 699.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 699.5 | 1.86× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,299.0 | 699.5 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,629.0 | 1,415.5 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,597.0 | 1,398.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.0 | 699.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.0 | 699.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,696.0 | 1,448.0 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,488.0 | 5,093.5 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,398.0 | 749.5 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,688.0 | 5,193.0 | 1.87× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,797.0 | 1,499.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,797.0 | 1,499.0 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,796.0 | 1,498.0 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,389.0 | 4,494.0 | 1.87× faster |
| integer add | 1,024 elements, int64 | 438.6 | 234.9 | 1.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,546.0 | 1,898.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,689.0 | 4,644.0 | 1.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 723.3 | 386.4 | 1.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 426.2 | 227.6 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,996.0 | 1,598.0 | 1.87× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,516.2 | 5,062.8 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,694.0 | 2,497.0 | 1.88× faster |
| signbit | 1,024 elements | 306.0 | 162.7 | 1.88× faster |
| subtract | 1,024 elements | 409.1 | 217.4 | 1.88× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,618.0 | 859.5 | 1.88× faster |
| operator.right shift | 1,024 elements | 550.8 | 292.4 | 1.88× faster |
| integer operator.power | 1,024 elements, int64 | 1,276.5 | 677.4 | 1.88× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,280.0 | 9,689.5 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,238.5 | 4,894.0 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,397.0 | 1,798.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,438.5 | 4,994.0 | 1.89× faster |
| 2D vector subtraction | pre-existing rows | 254.6 | 134.7 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,646.5 | 1,398.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,889.0 | 4,694.5 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 881.8 | 465.6 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,595.5 | 1,898.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,596.0 | 1,898.0 | 1.89× faster |
| Output reuse: sin | 8 × 3, float64 | 356.6 | 188.2 | 1.89× faster |
| sinh | 3 elements | 253.9 | 133.9 | 1.90× faster |
| 2D vector component-wise multiplication | pre-existing rows | 255.3 | 134.5 | 1.90× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 350.6 | 184.7 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,488.0 | 4,994.0 | 1.90× faster |
| integer power | 1,024 elements, int64 | 1,266.5 | 666.6 | 1.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,846.5 | 1,498.0 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,898.0 | 998.5 | 1.90× faster |
| Output reuse: minimum | 512 × 3, float64 | 866.9 | 455.8 | 1.90× faster |
| fmin.different | 3 elements | 215.5 | 113.3 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 1,272.8 | 668.0 | 1.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,047.0 | 1,598.0 | 1.91× faster |
| 3D vector addition | pre-existing rows | 257.2 | 134.8 | 1.91× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,841.5 | 7,772.5 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,197.0 | 1,148.5 | 1.91× faster |
| 2D vector addition | pre-existing rows | 255.7 | 133.6 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,297.0 | 1,199.0 | 1.92× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,163.0 | 607.0 | 1.92× faster |
| arctan2 | 3 elements | 248.4 | 129.6 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 455.8 | 237.8 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,488.5 | 1,820.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,297.0 | 1,198.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,163.0 | 606.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,426.0 | 1,264.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,528.0 | 1,315.0 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,497.0 | 1,298.0 | 1.92× faster |
| atleast 2d | 1,024 elements | 379.4 | 196.9 | 1.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,365.0 | 708.0 | 1.93× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,460.5 | 2,831.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,797.0 | 1,448.5 | 1.93× faster |
| Output reuse: invert | 512 × 3, int64 | 604.3 | 312.1 | 1.94× faster |
| empty like | 3 elements | 211.3 | 109.1 | 1.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,096.0 | 1,598.0 | 1.94× faster |
| isscalar | 3 elements | 505.3 | 260.8 | 1.94× faster |
| rint | 3 elements | 241.4 | 124.5 | 1.94× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,690.0 | 4,995.0 | 1.94× faster |
| isfinite | 3 elements | 206.8 | 106.6 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,296.0 | 1,698.0 | 1.94× faster |
| floor divide | 3 elements | 242.3 | 124.8 | 1.94× faster |
| divide | 3 elements | 228.8 | 117.8 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,695.0 | 1,898.0 | 1.95× faster |
| Output reuse: exp | 512 × 3, float64 | 4,592.1 | 2,358.0 | 1.95× faster |
| Output reuse: maximum | 8 × 3, float64 | 386.4 | 198.2 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,895.0 | 1,997.0 | 1.95× faster |
| Output reuse: expm1 | 8 × 3, float64 | 406.2 | 208.1 | 1.95× faster |
| abs | 1,024 elements | 350.5 | 179.4 | 1.95× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,348.0 | 2,225.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,295.0 | 2,197.0 | 1.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,147.5 | 1,098.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,694.0 | 2,397.0 | 1.96× faster |
| operator.left shift | 1,024 elements | 530.6 | 270.7 | 1.96× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,646.5 | 1,348.5 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,947.0 | 1,499.0 | 1.97× faster |
| integer operator.add | 1,024 elements, int64 | 461.2 | 234.4 | 1.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,832.9 | 931.3 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,786.0 | 6,493.0 | 1.97× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,346.5 | 1,698.0 | 1.97× faster |
| Array method: min | 1,024 elements | 434.8 | 220.6 | 1.97× faster |
| integer add | 3 elements, int64 | 226.7 | 114.9 | 1.97× faster |
| unique: return counts | 512 elements | 6,433.0 | 3,256.5 | 1.98× faster |
| diagonal | 32 × 32 | 496.0 | 251.0 | 1.98× faster |
| Array method: astype | 3 elements | 209.1 | 105.7 | 1.98× faster |
| logical xor | 3 elements | 237.5 | 120.0 | 1.98× faster |
| fromiter | 3 elements | 444.7 | 224.4 | 1.98× faster |
| logical and | 1,024 elements | 743.0 | 374.0 | 1.99× faster |
| true divide | 3 elements | 221.7 | 111.5 | 1.99× faster |
| log1p | 1,024 elements | 4,168.0 | 2,095.4 | 1.99× faster |
| integer subtract | 3 elements, int64 | 229.3 | 115.2 | 1.99× faster |
| log10 | 3 elements | 248.0 | 124.5 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,930.5 | 8,990.5 | 1.99× faster |
| integer multiply | 3 elements, int64 | 229.0 | 114.7 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,213.0 | 607.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,796.0 | 1,399.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,398.0 | 699.5 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,398.0 | 699.5 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,197.0 | 1,099.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,415.5 | 708.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,896.0 | 1,448.5 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.5 | 183.3 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,795.0 | 1,898.0 | 2.00× faster |
| Output reuse: less | 8 × 3, float64 | 396.3 | 198.2 | 2.00× faster |
| Output reuse: greater | 8 × 3, float64 | 396.3 | 198.2 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 416.1 | 208.1 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,095.0 | 2,047.5 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,994.0 | 2,497.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,996.0 | 1,498.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,897.0 | 948.5 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,997.0 | 998.5 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,398.0 | 699.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,398.0 | 699.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,398.0 | 699.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,196.0 | 1,598.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,236.0 | 1,618.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,618.0 | 809.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,416.0 | 708.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,214.0 | 607.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,427.0 | 1,213.5 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,096.5 | 1,548.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,397.0 | 1,698.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,795.5 | 1,897.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,397.0 | 1,198.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,898.0 | 948.5 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,898.0 | 948.5 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,997.5 | 998.0 | 2.00× faster |
| fmin.different | 1,024 elements | 430.5 | 215.0 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,014.7 | 506.0 | 2.01× faster |
| normalize | 1,024 elements | 1,751.0 | 871.1 | 2.01× faster |
| Output reuse: tan | 512 × 3, float64 | 5,776.1 | 2,873.2 | 2.01× faster |
| operator.divmod | 3 elements | 543.9 | 270.0 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 214.8 | 106.6 | 2.02× faster |
| isscalar | 1,024 elements | 524.6 | 260.2 | 2.02× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 599.5 | 297.3 | 2.02× faster |
| logical or | 3 elements | 237.8 | 117.8 | 2.02× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,068.8 | 529.4 | 2.02× faster |
| copy | 3 elements | 285.7 | 140.9 | 2.03× faster |
| arange | 3 elements | 243.2 | 119.8 | 2.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 914.0 | 449.5 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,630.6 | 1,785.4 | 2.03× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,046.5 | 1,498.0 | 2.03× faster |
| log2 | 3 elements | 241.0 | 118.5 | 2.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,988.0 | 5,394.0 | 2.04× faster |
| log1p | 3 elements | 215.2 | 105.6 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,587.0 | 5,194.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,188.0 | 4,994.0 | 2.04× faster |
| exp | 1,024 elements | 3,016.9 | 1,478.4 | 2.04× faster |
| Output reuse: sinh | 8 × 3, float64 | 465.7 | 227.9 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,247.5 | 1,099.0 | 2.05× faster |
| log | 3 elements | 241.5 | 118.0 | 2.05× faster |
| expm1 | 1,024 elements | 3,402.7 | 1,661.9 | 2.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,956.5 | 955.5 | 2.05× faster |
| integer divmod | 3 elements, int64 | 524.3 | 255.9 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 406.2 | 198.2 | 2.05× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,047.5 | 999.0 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,387.0 | 6,043.5 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,896.0 | 1,898.0 | 2.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,191.0 | 3,496.0 | 2.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,489.0 | 5,095.0 | 2.06× faster |
| Array method: max | 1,024 elements | 447.8 | 217.5 | 2.06× faster |
| Output reuse: isinf | 8 × 3, float64 | 336.8 | 163.5 | 2.06× faster |
| Output reuse: abs | 8 × 3, float64 | 326.9 | 158.5 | 2.06× faster |
| Output reuse: rint | 8 × 3, float64 | 326.9 | 158.5 | 2.06× faster |
| Output reuse: isfinite | 8 × 3, float64 | 327.0 | 158.5 | 2.06× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,431.6 | 693.5 | 2.06× faster |
| integer floor divide | 3 elements, int64 | 226.3 | 109.4 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,985.0 | 5,793.0 | 2.07× faster |
| exp | 3 elements | 204.3 | 98.7 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,489.0 | 4,095.0 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,489.5 | 4,095.0 | 2.07× faster |
| Output reuse: equal | 8 × 3, float64 | 411.1 | 198.2 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,730.0 | 1,315.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,697.0 | 1,299.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,697.0 | 1,299.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,697.0 | 1,299.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,697.0 | 1,299.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,696.0 | 1,298.0 | 2.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,697.0 | 1,298.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,697.0 | 1,298.0 | 2.08× faster |
| negative | 1,024 elements | 377.7 | 181.7 | 2.08× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,360.0 | 2,578.5 | 2.08× faster |
| isnan | 3 elements | 208.3 | 100.2 | 2.08× faster |
| logical or | 1,024 elements | 727.8 | 350.0 | 2.08× faster |
| where(condition): 2d | 8 × 2 | 519.5 | 249.7 | 2.08× faster |
| size | 1,024 elements | 197.4 | 94.7 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,545.5 | 1,698.0 | 2.09× faster |
| integer operator.negative | 1,024 elements, int64 | 363.5 | 174.0 | 2.09× faster |
| right shift | 3 elements | 221.5 | 105.9 | 2.09× faster |
| integer power | 3 elements, int64 | 224.7 | 107.4 | 2.09× faster |
| hypot | 3 elements | 237.7 | 113.6 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,387.0 | 1,618.0 | 2.09× faster |
| ndim | 3 elements | 161.2 | 76.9 | 2.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 634.1 | 302.2 | 2.10× faster |
| isinf | 3 elements | 209.3 | 99.7 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,046.5 | 1,448.5 | 2.10× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,997.0 | 948.5 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,997.0 | 948.5 | 2.11× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 396.3 | 188.2 | 2.11× faster |
| Output reuse: add | 8 × 3, float64 | 396.3 | 188.2 | 2.11× faster |
| Output reuse: fmax | 8 × 3, float64 | 396.3 | 188.2 | 2.11× faster |
| Output reuse: minimum | 8 × 3, float64 | 386.4 | 183.3 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,897.0 | 899.0 | 2.11× faster |
| maximum | 3 elements | 238.5 | 113.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,898.0 | 899.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,898.0 | 899.0 | 2.11× faster |
| minimum | 3 elements | 234.7 | 111.0 | 2.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,746.5 | 1,298.0 | 2.12× faster |
| integer pow | 3 elements, int64 | 228.0 | 107.7 | 2.12× faster |
| integer true divide | 1,024 elements, int64 | 1,140.6 | 538.7 | 2.12× faster |
| Output reuse: floor divide | 8 × 3, float64 | 535.0 | 252.6 | 2.12× faster |
| absolute | 1,024 elements | 371.0 | 175.0 | 2.12× faster |
| Output reuse: right shift | 512 × 3, int64 | 693.6 | 326.9 | 2.12× faster |
| sign | 1,024 elements | 680.7 | 320.8 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,437.5 | 1,618.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,438.0 | 1,618.0 | 2.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,888.0 | 4,644.5 | 2.13× faster |
| empty like | 1,024 elements | 229.1 | 107.6 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,485.5 | 5,393.0 | 2.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,237.0 | 5,743.5 | 2.13× faster |
| ceil | 3 elements | 214.7 | 100.7 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,437.5 | 4,894.0 | 2.13× faster |
| Output reuse: less | 512 × 3, float64 | 634.1 | 297.3 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,196.0 | 1,498.0 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,196.0 | 1,498.0 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,196.0 | 1,498.0 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,196.0 | 1,498.0 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,196.0 | 1,498.0 | 2.13× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,196.0 | 1,498.0 | 2.13× faster |
| 3D vector component-wise division | pre-existing rows | 252.1 | 118.0 | 2.14× faster |
| frombuffer.writable | 3 elements | 194.9 | 91.1 | 2.14× faster |
| bitwise xor | 3 elements | 232.3 | 108.5 | 2.14× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,516.5 | 708.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,487.0 | 4,894.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,487.0 | 4,894.0 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,487.5 | 4,894.0 | 2.14× faster |
| floor | 3 elements | 214.2 | 99.9 | 2.14× faster |
| Output reuse: take | 512 × 3, float64 | 2,021.1 | 941.2 | 2.15× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 574.7 | 267.5 | 2.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,147.5 | 999.0 | 2.15× faster |
| tan | 1,024 elements | 4,189.1 | 1,948.1 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,944.0 | 2,298.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,797.0 | 1,298.5 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,797.0 | 1,298.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,445.5 | 1,598.0 | 2.16× faster |
| logical and | 3 elements | 238.3 | 110.4 | 2.16× faster |
| shape | 3 elements | 155.2 | 71.9 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,137.5 | 4,694.0 | 2.16× faster |
| fmin | 3 elements | 273.5 | 126.6 | 2.16× faster |
| left shift | 3 elements | 238.1 | 110.1 | 2.16× faster |
| integer remainder | 3 elements, int64 | 220.7 | 101.9 | 2.17× faster |
| Output reuse: multiply | 8 × 3, float64 | 386.4 | 178.4 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,597.0 | 1,199.0 | 2.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,947.5 | 899.0 | 2.17× faster |
| tan | 3 elements | 215.0 | 99.2 | 2.17× faster |
| column stack | 1,024 elements | 1,712.5 | 790.1 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,597.0 | 1,198.0 | 2.17× faster |
| cos | 3 elements | 215.8 | 99.4 | 2.17× faster |
| bitwise or | 3 elements | 237.2 | 109.2 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,637.0 | 4,894.0 | 2.17× faster |
| frombuffer.writable | 1,024 elements | 195.9 | 90.1 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,695.0 | 1,698.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,695.0 | 1,698.0 | 2.18× faster |
| sin | 3 elements | 216.2 | 99.2 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,237.5 | 4,694.0 | 2.18× faster |
| integer less | 3 elements, int64 | 230.8 | 105.8 | 2.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,496.0 | 1,599.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,539.0 | 1,618.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,496.0 | 1,598.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,496.0 | 1,598.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,496.0 | 1,598.0 | 2.19× faster |
| bitwise and | 3 elements | 237.7 | 108.6 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,287.0 | 4,694.0 | 2.19× faster |
| Output reuse: not equal | 512 × 3, float64 | 673.7 | 307.1 | 2.19× faster |
| Output reuse: take | 8 × 3, float64 | 1,109.6 | 505.3 | 2.20× faster |
| in-place floor divide | 1,024 elements | 2,179.0 | 991.0 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,296.0 | 1,498.5 | 2.20× faster |
| fmax | 3 elements | 275.0 | 125.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,197.5 | 998.5 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,198.0 | 998.5 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,393.0 | 2,447.5 | 2.20× faster |
| integer mod | 3 elements, int64 | 224.9 | 102.0 | 2.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,646.5 | 1,198.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,647.0 | 1,198.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 21,880.5 | 9,900.8 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,195.0 | 1,898.0 | 2.21× faster |
| integer operator.multiply | 3 elements, int64 | 252.2 | 114.0 | 2.21× faster |
| integer equal | 3 elements, int64 | 229.2 | 103.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,096.0 | 1,398.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,097.0 | 1,398.0 | 2.22× faster |
| arccos | 3 elements | 210.3 | 94.7 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,997.0 | 899.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,997.0 | 899.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,997.0 | 899.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,997.0 | 899.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,997.0 | 899.0 | 2.22× faster |
| Output reuse: divide | 8 × 3, float64 | 396.3 | 178.4 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,997.5 | 899.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,022.0 | 910.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,998.0 | 899.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,998.0 | 899.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,998.0 | 899.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,998.0 | 899.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,998.0 | 899.0 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,022.5 | 910.0 | 2.22× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 396.3 | 178.3 | 2.22× faster |
| integer not equal | 3 elements, int64 | 230.6 | 103.7 | 2.22× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.8 | 198.2 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,889.0 | 3,995.0 | 2.23× faster |
| integer less equal | 3 elements, int64 | 232.3 | 104.4 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,788.0 | 4,395.0 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,897.0 | 1,299.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,897.0 | 1,299.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,897.0 | 1,299.0 | 2.23× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,898.0 | 848.5 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,694.0 | 2,097.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,797.0 | 1,249.0 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,797.0 | 1,248.5 | 2.24× faster |
| integer operator.subtract | 3 elements, int64 | 252.4 | 112.6 | 2.24× faster |
| random.uniform | 1,024 elements | 4,845.8 | 2,161.4 | 2.24× faster |
| logical not | 1,024 elements | 664.1 | 296.2 | 2.24× faster |
| integer operator.add | 3 elements, int64 | 252.4 | 112.5 | 2.24× faster |
| integer negative | 1,024 elements, int64 | 384.2 | 171.1 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,696.0 | 1,199.0 | 2.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,292.0 | 2,797.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,786.5 | 4,794.0 | 2.25× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,079.0 | 3,145.6 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,697.0 | 1,198.0 | 2.25× faster |
| equal | 3 elements | 237.8 | 105.6 | 2.25× faster |
| less | 3 elements | 242.0 | 107.4 | 2.25× faster |
| integer positive | 3 elements, int64 | 206.7 | 91.6 | 2.26× faster |
| integer greater | 3 elements, int64 | 231.4 | 102.5 | 2.26× faster |
| integer abs | 1,024 elements, int64 | 413.9 | 183.2 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 233.9 | 103.5 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,938.0 | 4,394.0 | 2.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,294.0 | 1,898.0 | 2.26× faster |
| 2D vector component-wise division | pre-existing rows | 251.2 | 110.9 | 2.27× faster |
| invert | 3 elements | 211.5 | 93.3 | 2.27× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,212.7 | 534.4 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,496.5 | 1,098.5 | 2.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 990.7 | 435.9 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,994.0 | 2,197.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,528.0 | 1,112.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,497.0 | 1,098.0 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,888.0 | 4,345.0 | 2.28× faster |
| not equal | 3 elements | 239.3 | 105.0 | 2.28× faster |
| less equal | 3 elements | 240.3 | 105.4 | 2.28× faster |
| sign | 3 elements | 214.8 | 94.1 | 2.28× faster |
| positive | 3 elements | 213.0 | 93.3 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,235.0 | 1,416.0 | 2.28× faster |
| integer absolute | 1,024 elements, int64 | 402.8 | 176.3 | 2.28× faster |
| integer operator.power | 3 elements, int64 | 246.3 | 107.8 | 2.28× faster |
| greater equal | 3 elements | 240.3 | 104.7 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,297.0 | 999.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,297.0 | 999.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,297.5 | 999.0 | 2.30× faster |
| bitwise not | 3 elements | 213.9 | 93.0 | 2.30× faster |
| integer operator.less | 3 elements, int64 | 233.0 | 101.3 | 2.30× faster |
| integer negative | 3 elements, int64 | 210.0 | 91.3 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,298.0 | 999.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,297.0 | 998.5 | 2.30× faster |
| diagonal | 1 × 3 | 500.9 | 217.7 | 2.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,782.0 | 7,292.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,297.0 | 998.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,036.0 | 4,794.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,888.0 | 4,295.0 | 2.30× faster |
| greater | 3 elements | 239.0 | 103.6 | 2.31× faster |
| bitwise invert | 3 elements | 214.1 | 92.8 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,997.0 | 1,299.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,997.0 | 1,298.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,996.0 | 1,298.0 | 2.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 899.1 | 389.5 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,847.5 | 799.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,847.5 | 799.0 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 409.2 | 176.9 | 2.31× faster |
| integer absolute | 3 elements, int64 | 210.5 | 91.0 | 2.31× faster |
| integer abs | 3 elements, int64 | 206.4 | 89.2 | 2.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 985.8 | 426.0 | 2.31× faster |
| integer maximum | 3 elements, int64 | 229.5 | 99.1 | 2.32× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,197.0 | 948.5 | 2.32× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,197.0 | 948.5 | 2.32× faster |
| integer minimum | 3 elements, int64 | 230.6 | 99.4 | 2.32× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,620.5 | 1,129.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,246.0 | 1,399.0 | 2.32× faster |
| arccos | 1,024 elements | 4,058.4 | 1,744.9 | 2.33× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,377.8 | 1,020.5 | 2.33× faster |
| operator.floordiv | 3 elements | 246.8 | 105.9 | 2.33× faster |
| integer operator.bitwise or | 3 elements, int64 | 258.0 | 110.7 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,415.5 | 607.0 | 2.33× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,416.0 | 607.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,097.5 | 899.0 | 2.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,845.0 | 1,647.5 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,796.5 | 1,198.0 | 2.33× faster |
| copy | 1,024 elements | 461.2 | 196.9 | 2.34× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,745.5 | 1,598.0 | 2.34× faster |
| integer operator.less equal | 3 elements, int64 | 252.0 | 107.4 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,046.5 | 1,298.0 | 2.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,084.5 | 1,314.0 | 2.35× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,788.0 | 4,595.0 | 2.35× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,789.0 | 4,595.0 | 2.35× faster |
| logical not | 3 elements | 220.6 | 93.9 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,347.5 | 999.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,347.5 | 998.0 | 2.35× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,997.0 | 848.5 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,587.0 | 4,495.0 | 2.36× faster |
| integer operator.remainder | 3 elements, int64 | 238.6 | 101.1 | 2.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,597.0 | 1,099.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,629.0 | 1,112.0 | 2.36× faster |
| operator.right shift | 3 elements | 249.7 | 105.6 | 2.36× faster |
| operator.xor | 3 elements | 250.9 | 106.1 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,597.0 | 1,098.0 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,390.4 | 2,699.8 | 2.37× faster |
| sqrt | 3 elements | 208.2 | 87.8 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,921.0 | 809.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,921.0 | 809.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| result type | 1,024 elements | 154.9 | 65.2 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,921.5 | 808.0 | 2.38× faster |
| result type | 3 elements | 154.5 | 64.9 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,096.0 | 1,299.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,334.0 | 5,593.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,097.0 | 1,299.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,096.0 | 1,298.5 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,837.0 | 4,544.5 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,096.5 | 1,298.5 | 2.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,096.0 | 1,298.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,096.0 | 1,298.0 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,096.0 | 1,298.0 | 2.39× faster |
| invert | 1,024 elements | 428.4 | 179.5 | 2.39× faster |
| hypot | 1,024 elements | 3,980.8 | 1,666.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,839.0 | 3,696.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,494.0 | 2,297.0 | 2.39× faster |
| Output reuse: round | 8 × 3, float64 | 663.8 | 277.4 | 2.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,693.6 | 707.7 | 2.39× faster |
| operator.left shift | 3 elements | 253.3 | 105.8 | 2.39× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,684.9 | 1,119.5 | 2.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,532.5 | 6,893.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,397.0 | 999.0 | 2.40× faster |
| Output reuse: power | 8 × 3, float64 | 594.4 | 247.7 | 2.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,397.0 | 998.5 | 2.40× faster |
| Output reuse: power | 512 × 3, float64 | 9,803.5 | 4,081.9 | 2.40× faster |
| around.decimals | 3 elements | 1,528.4 | 635.0 | 2.41× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,047.5 | 849.5 | 2.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,647.0 | 1,098.0 | 2.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 406.2 | 168.4 | 2.41× faster |
| integer operator.greater equal | 3 elements, int64 | 248.1 | 102.8 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,398.0 | 1,820.0 | 2.42× faster |
| integer operator.bitwise and | 3 elements, int64 | 258.7 | 106.9 | 2.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,297.0 | 949.0 | 2.42× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,297.0 | 948.5 | 2.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,079.9 | 445.8 | 2.42× faster |
| integer operator.not equal | 3 elements, int64 | 251.9 | 103.9 | 2.42× faster |
| integer operator.equal | 3 elements, int64 | 248.3 | 102.1 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 420.8 | 172.8 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,895.0 | 1,598.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,947.5 | 799.0 | 2.44× faster |
| negative | 3 elements | 214.5 | 88.0 | 2.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,093.0 | 2,497.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,684.0 | 5,193.5 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,197.0 | 899.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,197.0 | 899.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,224.0 | 910.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,197.5 | 899.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,198.0 | 899.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,198.0 | 899.0 | 2.44× faster |
| Array method: min | 3 elements | 341.2 | 139.4 | 2.45× faster |
| Output reuse: log | 512 × 3, float64 | 4,998.4 | 2,040.9 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 426.4 | 174.1 | 2.45× faster |
| 3D vector absolute value | pre-existing rows | 214.8 | 87.7 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,894.0 | 1,997.5 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,485.0 | 5,094.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,984.0 | 5,294.0 | 2.45× faster |
| 2D vector absolute value | pre-existing rows | 212.7 | 86.7 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,697.0 | 1,098.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,697.0 | 1,098.0 | 2.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,893.0 | 2,397.0 | 2.46× faster |
| vstack | 1,024 elements | 1,668.4 | 678.5 | 2.46× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,196.0 | 1,299.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,196.0 | 1,299.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,196.5 | 1,299.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,197.0 | 1,299.0 | 2.46× faster |
| divmod | 1,024 elements | 4,866.6 | 1,976.8 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,392.0 | 2,596.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,196.0 | 1,298.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,196.0 | 1,298.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,196.0 | 1,298.0 | 2.46× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,798.0 | 729.2 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,696.0 | 1,498.5 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,696.0 | 1,498.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,195.0 | 1,698.0 | 2.47× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,889.0 | 3,595.0 | 2.47× faster |
| Output reuse: subtract | 8 × 3, float64 | 465.6 | 188.3 | 2.47× faster |
| Output reuse: fmin | 8 × 3, float64 | 465.6 | 188.2 | 2.47× faster |
| round.decimals | 3 elements | 1,552.4 | 626.8 | 2.48× faster |
| unravel index | 3 elements | 498.6 | 200.8 | 2.48× faster |
| Output reuse: left shift | 512 × 3, int64 | 812.4 | 326.9 | 2.49× faster |
| bitwise invert | 1,024 elements | 428.6 | 172.4 | 2.49× faster |
| bitwise not | 1,024 elements | 430.9 | 172.9 | 2.49× faster |
| bool | scalar 1,024 | 191.6 | 76.8 | 2.49× faster |
| frombuffer | 1,024 elements | 224.9 | 90.1 | 2.50× faster |
| abs | 3 elements | 221.5 | 88.7 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,539.0 | 1,416.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,247.0 | 899.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,497.0 | 999.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,497.0 | 999.0 | 2.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 544.9 | 218.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,247.5 | 899.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,997.5 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,247.5 | 899.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,242.5 | 2,497.0 | 2.50× faster |
| absolute | 3 elements | 221.8 | 88.7 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,023.0 | 809.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,998.0 | 799.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,496.0 | 1,398.0 | 2.50× faster |
| Output reuse: left shift | 8 × 3, int64 | 445.9 | 178.3 | 2.50× faster |
| 3D vector unary plus | pre-existing rows | 230.8 | 91.8 | 2.51× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,260.9 | 2,090.5 | 2.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,585.0 | 5,394.0 | 2.52× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,248.3 | 495.4 | 2.52× faster |
| Array method: max | 3 elements | 343.5 | 136.3 | 2.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,793.0 | 2,297.0 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,646.5 | 1,048.5 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,551.8 | 1,406.9 | 2.52× faster |
| integer operator.invert | 3 elements, int64 | 224.2 | 88.8 | 2.52× faster |
| copysign | 1,024 elements | 689.8 | 273.0 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 228.3 | 90.3 | 2.53× faster |
| repeat | 1,024 elements | 1,719.5 | 680.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,296.0 | 1,299.0 | 2.54× faster |
| integer operator.negative | 3 elements, int64 | 222.9 | 87.7 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,046.5 | 1,198.0 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,831.0 | 1,112.0 | 2.55× faster |
| integer operator.positive | 3 elements, int64 | 224.8 | 88.3 | 2.55× faster |
| integer operator.invert | 1,024 elements, int64 | 426.6 | 167.3 | 2.55× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,515.8 | 594.4 | 2.55× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,987.0 | 4,695.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,297.0 | 899.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,297.0 | 899.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,297.0 | 899.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,297.0 | 899.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,297.0 | 899.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,297.0 | 899.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,297.0 | 899.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,297.0 | 899.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,297.0 | 899.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,297.0 | 899.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,297.0 | 899.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,297.0 | 899.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,297.5 | 899.0 | 2.56× faster |
| Output reuse: copysign | 8 × 3, float64 | 455.7 | 178.3 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,298.0 | 899.0 | 2.56× faster |
| arctan2 | 1,024 elements | 7,752.9 | 3,032.2 | 2.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,196.0 | 1,248.5 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,048.0 | 799.0 | 2.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,893.0 | 2,297.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,696.0 | 1,048.5 | 2.57× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,566.7 | 1,387.0 | 2.57× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,078.9 | 419.5 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,596.0 | 1,398.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,394.0 | 2,097.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,096.0 | 1,199.0 | 2.58× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,096.0 | 1,198.5 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,096.0 | 1,198.0 | 2.58× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 435.9 | 168.5 | 2.59× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,388.0 | 4,012.5 | 2.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,198.0 | 849.0 | 2.59× faster |
| Arguments: tobytes order | 512 × 3, float64 | 822.3 | 317.0 | 2.59× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,895.5 | 1,499.0 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,596.5 | 999.0 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,596.5 | 999.0 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,597.0 | 999.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,597.0 | 999.0 | 2.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,492.0 | 2,497.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,645.5 | 1,398.5 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,645.5 | 1,398.0 | 2.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,996.0 | 1,148.5 | 2.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,347.0 | 899.0 | 2.61× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,347.5 | 899.0 | 2.61× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,347.5 | 899.0 | 2.61× faster |
| unravel index | 1,024 elements | 1,809.5 | 692.3 | 2.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.0 | 1,299.0 | 2.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,438.0 | 1,314.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,084.0 | 4,994.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 224.9 | 85.8 | 2.62× faster |
| diag | 32 elements | 914.5 | 348.7 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,123.0 | 809.0 | 2.62× faster |
| Output reuse: positive | 512 × 3, float64 | 832.3 | 317.1 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,097.5 | 799.0 | 2.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,124.0 | 809.0 | 2.63× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,098.0 | 799.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,988.0 | 3,795.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,738.0 | 3,696.0 | 2.63× faster |
| intp | scalar 1,024 | 194.2 | 73.7 | 2.64× faster |
| outer | 1,024 elements | 5,956.4 | 2,260.1 | 2.64× faster |
| log | 1,024 elements | 3,605.1 | 1,367.8 | 2.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,793.0 | 2,197.0 | 2.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,592.0 | 2,497.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,695.0 | 1,398.5 | 2.64× faster |
| reshape | 1,024 elements | 481.1 | 182.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,696.0 | 1,398.0 | 2.64× faster |
| column stack | 3 elements | 1,133.7 | 428.5 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,836.5 | 4,095.0 | 2.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,275.0 | 859.5 | 2.65× faster |
| Output reuse: right shift | 8 × 3, int64 | 445.9 | 168.4 | 2.65× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 979.0 | 369.6 | 2.65× faster |
| sin out | 512 elements | 1,932.9 | 729.2 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,492.0 | 2,447.5 | 2.65× faster |
| cos | 1,024 elements | 4,193.0 | 1,580.0 | 2.65× faster |
| Arguments: index range | 512 × 3, float64 | 16,639.6 | 6,266.5 | 2.66× faster |
| Output reuse: cos | 512 × 3, float64 | 5,488.8 | 2,060.7 | 2.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,397.0 | 899.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,397.0 | 899.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,397.0 | 899.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,397.0 | 899.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,397.0 | 899.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,397.0 | 899.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,593.0 | 2,097.5 | 2.67× faster |
| int64 | scalar 3 | 196.7 | 73.7 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,334.0 | 4,994.0 | 2.67× faster |
| diag | 3 elements | 699.3 | 261.9 | 2.67× faster |
| full | 1,024 elements | 722.6 | 270.3 | 2.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,142.5 | 2,297.0 | 2.67× faster |
| nonzero | 3 elements | 405.2 | 151.3 | 2.68× faster |
| array equal | 1,024 elements | 904.1 | 337.2 | 2.68× faster |
| array equiv | 1,024 elements | 1,103.5 | 410.6 | 2.69× faster |
| integer operator.greater | 3 elements, int64 | 261.1 | 97.1 | 2.69× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 292.0 | 108.4 | 2.69× faster |
| searchsorted | 1,024 elements | 8,559.7 | 3,175.6 | 2.70× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,228.5 | 455.7 | 2.70× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,078.9 | 399.6 | 2.70× faster |
| Output reuse: less equal | 8 × 3, float64 | 455.8 | 168.5 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,298.0 | 849.0 | 2.71× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,122.3 | 414.6 | 2.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,492.0 | 2,397.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,795.5 | 1,399.0 | 2.71× faster |
| transpose | 1 × 3 | 288.2 | 106.1 | 2.72× faster |
| 3D vector negation | pre-existing rows | 232.0 | 85.4 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,344.5 | 1,598.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,996.0 | 1,099.0 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 5,835.5 | 2,135.0 | 2.73× faster |
| 2D vector negation | pre-existing rows | 231.6 | 84.7 | 2.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,938.2 | 1,436.5 | 2.74× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,197.0 | 799.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,197.0 | 799.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,197.0 | 799.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,198.0 | 799.0 | 2.75× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,070.0 | 386.4 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,595.0 | 1,298.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,596.0 | 1,298.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,596.0 | 1,298.0 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,596.0 | 1,298.0 | 2.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,596.0 | 1,298.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,596.0 | 1,298.0 | 2.77× faster |
| sin | 1,024 elements | 3,921.7 | 1,413.9 | 2.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,496.5 | 899.0 | 2.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,682.0 | 5,993.0 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,895.0 | 1,398.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,541.5 | 2,347.5 | 2.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,896.0 | 1,398.0 | 2.79× faster |
| random.randint | 1,024 elements | 7,744.5 | 2,778.6 | 2.79× faster |
| full like | 1,024 elements | 839.2 | 300.1 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,796.0 | 999.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,831.0 | 1,011.5 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,832.0 | 1,011.0 | 2.80× faster |
| count nonzero | 3 elements | 225.2 | 80.3 | 2.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,645.5 | 1,298.0 | 2.81× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,247.0 | 799.0 | 2.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,247.5 | 799.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,096.0 | 1,099.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,096.0 | 1,099.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,096.0 | 1,099.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,096.0 | 1,099.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,096.5 | 1,099.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,096.5 | 1,099.0 | 2.82× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,421.5 | 859.4 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,097.0 | 1,099.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,097.0 | 1,099.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,097.0 | 1,099.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,134.0 | 1,112.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,096.0 | 1,098.5 | 2.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,193.0 | 2,197.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,096.0 | 1,098.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,994.0 | 1,415.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,984.0 | 4,594.0 | 2.83× faster |
| Array method: prod | 3 elements | 455.4 | 160.8 | 2.83× faster |
| Arguments: index range | 8 × 3, float64 | 1,263.3 | 445.9 | 2.83× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,040.3 | 366.6 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,695.0 | 1,299.0 | 2.84× faster |
| shape | 1,024 elements | 183.5 | 64.5 | 2.84× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,187.9 | 2,526.4 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,695.0 | 1,298.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,696.0 | 1,298.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,696.0 | 1,298.0 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,881.5 | 1,011.0 | 2.85× faster |
| vstack | 3 elements | 1,297.4 | 454.8 | 2.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,997.0 | 699.0 | 2.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,997.0 | 1,048.5 | 2.86× faster |
| eye | 32 × 32 | 994.9 | 347.2 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,295.0 | 1,498.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,297.0 | 799.5 | 2.87× faster |
| Output reuse: argmax | 8 × 3, float64 | 683.6 | 237.8 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,297.0 | 799.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,297.0 | 799.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,297.0 | 799.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,297.0 | 799.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,297.0 | 799.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,297.0 | 799.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,297.0 | 799.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,297.0 | 799.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,297.0 | 799.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,297.0 | 799.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,297.0 | 799.0 | 2.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,297.0 | 799.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,297.0 | 799.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,297.0 | 799.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,297.5 | 799.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,446.0 | 1,198.0 | 2.88× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 713.3 | 247.7 | 2.88× faster |
| Arguments: unique equal nan | 512 elements | 6,420.0 | 2,229.2 | 2.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,596.5 | 899.0 | 2.89× faster |
| transpose | 16 × 64 | 305.5 | 105.6 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,493.0 | 1,898.0 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,494.0 | 1,898.0 | 2.89× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,807.8 | 3,041.6 | 2.90× faster |
| sinh | 1,024 elements | 5,990.1 | 2,066.6 | 2.90× faster |
| fliplr | 1,024 elements | 238.6 | 82.3 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,793.0 | 1,998.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,897.0 | 999.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,932.0 | 1,011.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,196.0 | 1,098.0 | 2.91× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,539.0 | 1,214.0 | 2.92× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,539.0 | 1,213.0 | 2.92× faster |
| intp | scalar 3 | 219.6 | 75.2 | 2.92× faster |
| Arguments: interp period | 512 elements | 8,926.7 | 3,056.4 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,072.5 | 708.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,095.0 | 1,398.0 | 2.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,224.0 | 758.0 | 2.93× faster |
| bool | scalar 3 | 192.6 | 65.6 | 2.94× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,347.0 | 799.0 | 2.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,347.5 | 799.0 | 2.94× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,347.5 | 799.0 | 2.94× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,347.5 | 799.0 | 2.94× faster |
| Array method: any | 3 elements | 709.3 | 241.2 | 2.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,056.0 | 1,719.0 | 2.94× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,587.0 | 3,595.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,593.0 | 1,898.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,284.0 | 4,494.0 | 2.96× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 762.9 | 257.6 | 2.96× faster |
| Output reuse: clip | 8 × 3, float64 | 1,208.7 | 406.2 | 2.98× faster |
| int64 | scalar 1,024 | 222.1 | 74.2 | 2.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,195.0 | 1,399.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,596.0 | 1,199.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,853.0 | 1,618.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,397.0 | 799.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,997.0 | 999.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,397.0 | 799.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,397.0 | 799.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,397.0 | 799.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,397.0 | 799.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,397.0 | 799.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,595.5 | 1,198.5 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 802.5 | 267.5 | 3.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,789.7 | 596.5 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,596.0 | 1,198.5 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,292.0 | 2,097.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 535.0 | 178.3 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,097.5 | 699.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,996.5 | 998.0 | 3.00× faster |
| Array method: sum | 1,024 elements | 489.8 | 163.1 | 3.00× faster |
| where(condition): 2d | 512 × 2 | 4,095.6 | 1,363.5 | 3.00× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,555.5 | 515.2 | 3.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,153.7 | 712.8 | 3.02× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,535.6 | 505.3 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,345.5 | 1,098.5 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,691.5 | 2,197.0 | 3.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,046.5 | 998.0 | 3.05× faster |
| array equiv | 3 elements | 904.1 | 296.1 | 3.05× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,089.8 | 356.6 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,434.0 | 4,395.0 | 3.06× faster |
| ones | 1,024 elements | 695.0 | 227.3 | 3.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,108.2 | 687.5 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,741.5 | 2,197.5 | 3.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,592.0 | 2,147.5 | 3.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 371.9 | 121.1 | 3.07× faster |
| divmod | 3 elements | 523.6 | 170.3 | 3.07× faster |
| sort | 3 elements, non-monotonic | 543.4 | 176.4 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,782.0 | 4,794.0 | 3.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,741.0 | 1,213.0 | 3.08× faster |
| Output reuse: radians | 512 × 3, float64 | 1,436.6 | 465.7 | 3.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,653.2 | 535.9 | 3.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,696.0 | 1,198.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,396.0 | 1,099.0 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,396.0 | 1,099.0 | 3.09× faster |
| log2 | 1,024 elements | 3,600.6 | 1,165.0 | 3.09× faster |
| stack | 1,024 elements | 1,665.9 | 538.2 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,096.5 | 999.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,096.0 | 998.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,593.0 | 1,798.0 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,841.5 | 2,198.0 | 3.11× faster |
| eye | 2 × 2 | 777.7 | 249.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,497.0 | 799.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,497.0 | 799.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,497.0 | 799.0 | 3.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,497.0 | 799.0 | 3.13× faster |
| positive | 1,024 elements | 574.5 | 183.4 | 3.13× faster |
| random.rand | 3 elements | 410.6 | 130.8 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,394.0 | 1,399.0 | 3.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,683.6 | 535.9 | 3.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,225.0 | 708.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,197.0 | 699.0 | 3.14× faster |
| Output reuse: std | 512 × 3, float64 | 14,598.7 | 4,636.7 | 3.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,189.1 | 692.6 | 3.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,855.4 | 586.5 | 3.16× faster |
| vecdot | 3 elements | 363.9 | 114.9 | 3.17× faster |
| reshape | 3 elements | 530.7 | 167.1 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,496.0 | 1,099.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,496.0 | 1,099.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,496.0 | 1,098.0 | 3.18× faster |
| Array protocol: iter | 3 int64 elements | 411.9 | 129.3 | 3.19× faster |
| argmax | 1,024 elements | 1,018.2 | 317.4 | 3.21× faster |
| Output reuse: sum | 512 × 3, float64 | 4,706.1 | 1,466.3 | 3.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,494.0 | 1,398.5 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,742.5 | 2,098.0 | 3.21× faster |
| trace | 1 × 3 | 713.2 | 221.7 | 3.22× faster |
| matmul | 3 elements | 416.2 | 129.2 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,897.0 | 899.0 | 3.22× faster |
| isneginf | 1,024 elements | 964.1 | 299.1 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,493.0 | 1,698.0 | 3.23× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,669.4 | 515.2 | 3.24× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,895.0 | 1,199.0 | 3.25× faster |
| nanmax | 1,024 elements, finite/NaN | 1,724.6 | 530.7 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 16,702.2 | 5,122.9 | 3.26× faster |
| Arguments: index tuple | 8 × 3, float64 | 921.4 | 282.4 | 3.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,340.5 | 2,247.5 | 3.27× faster |
| Arguments: std correction | 512 × 3, float64 | 14,251.9 | 4,359.3 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,596.0 | 1,099.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,596.0 | 1,099.0 | 3.27× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,395.6 | 4,394.0 | 3.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,297.0 | 699.0 | 3.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,297.0 | 699.0 | 3.29× faster |
| array equal | 3 elements | 722.6 | 219.7 | 3.29× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,519.8 | 2,278.7 | 3.30× faster |
| nanmin | 1,024 elements, finite/NaN | 1,756.2 | 531.2 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,292.0 | 1,898.0 | 3.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,996.0 | 899.0 | 3.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,882.4 | 564.7 | 3.33× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,089.8 | 326.9 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,995.0 | 1,198.0 | 3.33× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,349.8 | 404.4 | 3.34× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,370.8 | 4,290.0 | 3.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,905.9 | 566.2 | 3.37× faster |
| linspace: dtype=float64 | 512 samples | 2,896.8 | 859.1 | 3.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.7 | 556.1 | 3.38× faster |
| cumprod | 1,024 elements | 3,730.5 | 1,102.8 | 3.38× faster |
| flatnonzero | 3 elements | 713.2 | 210.8 | 3.38× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 871.8 | 257.6 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,394.0 | 1,298.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,396.0 | 999.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,745.5 | 1,098.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,397.0 | 699.0 | 3.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,397.0 | 699.0 | 3.43× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,718.2 | 499.5 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,096.0 | 899.0 | 3.44× faster |
| Arguments: searchsorted right | 512 elements | 802.5 | 232.8 | 3.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 683.6 | 198.2 | 3.45× faster |
| all | 1,024 elements | 1,261.5 | 364.9 | 3.46× faster |
| Array method: any | 1,024 elements | 876.7 | 252.9 | 3.47× faster |
| determinant | 32 × 32 | 5,606.9 | 1,614.2 | 3.47× faster |
| linalg.det | 32 × 32 | 5,664.4 | 1,626.3 | 3.48× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,845.5 | 1,099.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,955.0 | 1,416.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,496.0 | 999.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,496.0 | 999.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,496.0 | 998.0 | 3.50× faster |
| matmul | 1,024 elements | 740.6 | 210.3 | 3.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,713.0 | 1,618.0 | 3.53× faster |
| log10 | 1,024 elements | 5,254.1 | 1,487.9 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,359.0 | 1,517.0 | 3.53× faster |
| Array method: sum | 3 elements | 349.7 | 98.7 | 3.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,895.0 | 1,099.0 | 3.54× faster |
| stack | 3 elements | 1,221.3 | 343.9 | 3.55× faster |
| ones like | 1,024 elements | 1,018.2 | 286.7 | 3.55× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,835.2 | 515.7 | 3.56× faster |
| moveaxis | 16 × 64 | 1,905.5 | 535.1 | 3.56× faster |
| broadcast arrays | 3 elements | 883.3 | 248.0 | 3.56× faster |
| moveaxis | 1 × 3 | 1,899.5 | 533.2 | 3.56× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,813.1 | 505.3 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 480.5 | 133.0 | 3.61× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,932.0 | 809.0 | 3.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,865.5 | 1,618.0 | 3.63× faster |
| ravel multi index | 3 elements | 588.1 | 162.1 | 3.63× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 473.8 | 130.5 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,891.0 | 1,898.0 | 3.63× faster |
| squared distance | 1,024 elements | 1,112.0 | 306.2 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,995.0 | 1,099.0 | 3.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,911.0 | 525.7 | 3.64× faster |
| broadcast arrays | 1,024 elements | 881.8 | 242.5 | 3.64× faster |
| diff | 1,024 elements | 1,578.6 | 434.0 | 3.64× faster |
| Output reuse: stack | 8 × 3, float64 | 1,694.2 | 465.6 | 3.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,498.7 | 1,510.9 | 3.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,093.0 | 1,399.0 | 3.64× faster |
| broadcast shapes | 1,024 elements | 849.6 | 233.1 | 3.64× faster |
| trace | 32 × 32 | 733.0 | 200.4 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,394.0 | 1,199.0 | 3.66× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,394.0 | 1,199.0 | 3.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,493.0 | 1,498.0 | 3.67× faster |
| Arguments: full like shape | 8 × 3, float64 | 871.9 | 237.7 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,503.4 | 409.6 | 3.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 485.8 | 131.9 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 490.0 | 132.7 | 3.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,794.0 | 1,298.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,696.0 | 999.0 | 3.70× faster |
| 2D vector addition | indexed row, tuple as left operand | 487.6 | 131.7 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 498.2 | 134.5 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 490.1 | 131.9 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 494.7 | 133.0 | 3.72× faster |
| integer operator.matmul | 3 elements, int64 | 432.9 | 116.3 | 3.72× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 491.7 | 132.0 | 3.73× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,616.9 | 1,238.4 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,095.0 | 1,098.0 | 3.73× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,149.9 | 574.6 | 3.74× faster |
| 3D vector addition | indexed row, tuple as right operand | 500.5 | 133.3 | 3.75× faster |
| deg2rad | 1,024 elements | 1,056.6 | 281.4 | 3.75× faster |
| 3D vector addition | indexed row, tuple as left operand | 499.8 | 133.0 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 490.4 | 130.3 | 3.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,144.5 | 1,098.0 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,461.3 | 386.4 | 3.78× faster |
| radians | 1,024 elements | 1,058.4 | 279.7 | 3.78× faster |
| meshgrid | two 32-element vectors | 7,542.1 | 1,993.0 | 3.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 507.1 | 134.0 | 3.78× faster |
| linspace: dtype=bool | 512 samples | 3,151.5 | 829.1 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 508.7 | 133.3 | 3.82× faster |
| nonzero | 1,024 elements | 2,070.1 | 542.1 | 3.82× faster |
| identity | 32 × 32 | 1,404.5 | 366.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 493.9 | 128.7 | 3.84× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,994.7 | 1,818.0 | 3.85× faster |
| ix  | 3 elements | 1,475.3 | 381.8 | 3.86× faster |
| Arguments: searchsorted right | 8 elements | 728.2 | 188.2 | 3.87× faster |
| Arguments: ones like shape | 8 × 3, float64 | 881.7 | 227.8 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,987.0 | 3,097.0 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,987.0 | 3,097.0 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,645.5 | 1,199.0 | 3.87× faster |
| linspace: retstep=True | 512 samples | 2,712.1 | 699.3 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as left operand | 403.6 | 103.8 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,489.0 | 2,697.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,895.0 | 999.0 | 3.90× faster |
| linspace: dtype=int64 | 512 samples | 3,706.0 | 949.0 | 3.91× faster |
| where | 1,024 elements | 1,026.3 | 262.7 | 3.91× faster |
| where | 3 elements | 466.4 | 119.1 | 3.92× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,010.5 | 257.6 | 3.92× faster |
| fliplr | 3 elements | 278.2 | 70.9 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,538.3 | 389.6 | 3.95× faster |
| 2D vector addition | existing row, tuple as left operand | 402.8 | 101.9 | 3.95× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.1 | 133.8 | 3.95× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,020.5 | 257.6 | 3.96× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 396.7 | 99.9 | 3.97× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,104.7 | 277.4 | 3.98× faster |
| Array method: all | 3 elements | 568.7 | 142.4 | 3.99× faster |
| 3D vector subtraction | existing row, tuple as right operand | 420.0 | 105.1 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,663.0 | 1,416.0 | 4.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,382.0 | 4,096.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,044.0 | 1,011.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,195.0 | 1,048.5 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 410.0 | 102.3 | 4.01× faster |
| broadcast shapes | 3 elements | 856.5 | 213.3 | 4.02× faster |
| diff | 3 elements | 1,321.7 | 328.3 | 4.03× faster |
| Output reuse: var | 512 × 3, float64 | 13,905.2 | 3,452.7 | 4.03× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,125.2 | 525.1 | 4.05× faster |
| 2D vector addition | existing row, tuple as right operand | 406.1 | 100.2 | 4.05× faster |
| 2D vector subtraction | existing row, tuple as right operand | 407.9 | 100.6 | 4.05× faster |
| Output reuse: mean | 512 × 3, float64 | 5,954.4 | 1,466.3 | 4.06× faster |
| rollaxis | 16 × 64 | 506.4 | 124.5 | 4.07× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,060.8 | 505.3 | 4.08× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,193.9 | 292.3 | 4.08× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.4 | 232.6 | 4.09× faster |
| take | 3 elements | 679.1 | 166.2 | 4.09× faster |
| zeros like: dtype=int | 8 elements | 819.1 | 199.8 | 4.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,095.0 | 998.5 | 4.10× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 399.7 | 97.4 | 4.10× faster |
| isposinf | 1,024 elements | 1,228.5 | 299.1 | 4.11× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,013.2 | 1,218.6 | 4.11× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 418.1 | 101.5 | 4.12× faster |
| frombuffer.offset | 1,024 elements | 409.6 | 99.2 | 4.13× faster |
| 3D vector addition | existing row, tuple as left operand | 423.4 | 102.4 | 4.13× faster |
| flatnonzero | 1,024 elements | 2,445.5 | 590.7 | 4.14× faster |
| ix  | 1,024 elements | 1,616.1 | 390.3 | 4.14× faster |
| zeros like: dtype=float | 8 elements | 704.2 | 169.8 | 4.15× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,706.0 | 1,134.4 | 4.15× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,970.7 | 5,048.6 | 4.15× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,498.3 | 359.6 | 4.17× faster |
| 3D vector addition | existing row, tuple as right operand | 423.8 | 101.5 | 4.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 419.4 | 100.3 | 4.18× faster |
| zeros like: dtype=bool | 512 elements | 879.0 | 209.8 | 4.19× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,359.3 | 1,035.4 | 4.21× faster |
| identity | 2 × 2 | 1,130.8 | 268.3 | 4.21× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,312.4 | 1,971.6 | 4.22× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,063.7 | 3,319.0 | 4.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,396.0 | 799.5 | 4.25× faster |
| integer divide | 3 elements, int64 | 494.6 | 116.4 | 4.25× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,263.2 | 297.2 | 4.25× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,449.3 | 6,677.8 | 4.26× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,649.5 | 386.4 | 4.27× faster |
| around | 1,024 elements | 893.5 | 209.1 | 4.27× faster |
| unique: return index | 512 elements | 7,387.0 | 1,728.2 | 4.27× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,963.0 | 926.3 | 4.28× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 430.2 | 100.5 | 4.28× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,838.0 | 2,297.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,996.0 | 699.5 | 4.28× faster |
| frombuffer.offset | 3 elements | 425.9 | 98.7 | 4.32× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,865.9 | 1,590.1 | 4.32× faster |
| expand dims | 3 elements | 1,133.7 | 261.9 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,895.0 | 899.0 | 4.33× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,983.4 | 1,149.3 | 4.34× faster |
| Arguments: var correction | 512 × 3, float64 | 13,969.6 | 3,220.0 | 4.34× faster |
| bincount | 1,024 elements | 1,150.6 | 264.8 | 4.35× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 418.1 | 96.2 | 4.35× faster |
| full like | 3 elements | 599.6 | 137.9 | 4.35× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,292.9 | 297.2 | 4.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,957.9 | 449.5 | 4.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,202.4 | 3,249.7 | 4.37× faster |
| interp | 3 elements | 506.8 | 115.4 | 4.39× faster |
| integer true divide | 3 elements, int64 | 499.3 | 113.6 | 4.40× faster |
| Output reuse: logical and | 8 × 3, float64 | 832.2 | 188.3 | 4.42× faster |
| cumsum | 1,024 elements | 3,766.3 | 852.1 | 4.42× faster |
| dot | 1,024 elements | 654.6 | 148.0 | 4.42× faster |
| integer operator.true divide | 3 elements, int64 | 514.4 | 116.3 | 4.42× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,576.6 | 807.5 | 4.43× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,788.0 | 2,198.0 | 4.45× faster |
| hstack | 1,024 elements | 1,335.3 | 299.7 | 4.46× faster |
| operator.matmul | 3 elements | 370.5 | 82.8 | 4.47× faster |
| broadcast to | 1,024 elements | 1,542.9 | 344.7 | 4.48× faster |
| full | 3 elements | 484.5 | 108.1 | 4.48× faster |
| linspace: endpoint=False | 512 samples | 2,507.3 | 559.4 | 4.48× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,613.3 | 359.6 | 4.49× faster |
| degrees | 1,024 elements | 1,051.6 | 234.0 | 4.49× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,708.2 | 379.6 | 4.50× faster |
| interp | 1,024 elements | 3,157.0 | 700.4 | 4.51× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 407.1 | 90.3 | 4.51× faster |
| rad2deg | 1,024 elements | 1,054.9 | 233.9 | 4.51× faster |
| Array protocol: iter | 1,024 int64 elements | 21,712.4 | 4,813.4 | 4.51× faster |
| ptp | 1,024 elements | 1,350.5 | 297.6 | 4.54× faster |
| 2D vector cross product | pre-existing rows | 322.4 | 70.9 | 4.55× faster |
| round | 1,024 elements | 822.5 | 180.6 | 4.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,095.0 | 899.0 | 4.56× faster |
| clip | 1,024 elements | 1,519.7 | 332.2 | 4.57× faster |
| zeros like: dtype=float | 512 elements | 869.0 | 189.8 | 4.58× faster |
| Output reuse: stack | 512 × 3, float64 | 4,730.9 | 1,030.4 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,387.0 | 2,697.0 | 4.59× faster |
| repeat | 3 elements | 602.6 | 130.4 | 4.62× faster |
| array split | 1,024 elements | 4,146.2 | 896.7 | 4.62× faster |
| zeros like: dtype=int | 512 elements | 879.0 | 189.8 | 4.63× faster |
| zeros like: dtype=bool | 8 elements | 834.1 | 179.8 | 4.64× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,317.6 | 499.4 | 4.64× faster |
| rollaxis | 1 × 3 | 494.0 | 106.1 | 4.66× faster |
| distance | 1,024 elements | 1,552.2 | 333.3 | 4.66× faster |
| broadcast to | 3 elements | 1,539.9 | 329.3 | 4.68× faster |
| interp.unordered | 3 elements | 473.2 | 101.1 | 4.68× faster |
| dot | 3 elements | 323.5 | 69.1 | 4.68× faster |
| inner | 1,024 elements | 767.5 | 163.7 | 4.69× faster |
| squared length | 1,024 elements | 684.7 | 146.0 | 4.69× faster |
| Output reuse: amax | 8 × 3, float64 | 1,208.7 | 257.6 | 4.69× faster |
| Output reuse: prod | 8 × 3, float64 | 1,119.6 | 237.8 | 4.71× faster |
| 3D vector dot product | pre-existing rows | 333.3 | 70.5 | 4.73× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,777.1 | 5,449.1 | 4.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,192.0 | 1,298.0 | 4.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,192.5 | 1,298.0 | 4.77× faster |
| operator.matmul | 1,024 elements | 735.5 | 153.8 | 4.78× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,007.9 | 419.5 | 4.79× faster |
| 2D vector dot product | pre-existing rows | 334.8 | 69.8 | 4.80× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,313.3 | 6,108.3 | 4.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,621.3 | 5,534.0 | 4.81× faster |
| Output reuse: amax | 512 × 3, float64 | 8,337.2 | 1,719.0 | 4.85× faster |
| meshgrid | two 3-element vectors | 6,791.9 | 1,396.3 | 4.86× faster |
| array | 1,024 elements | 17,180.7 | 3,525.2 | 4.87× faster |
| split | 1,024 elements | 4,670.4 | 950.2 | 4.92× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,466.2 | 297.3 | 4.93× faster |
| expand dims | 1,024 elements | 1,118.9 | 225.2 | 4.97× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,972.9 | 394.6 | 5.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,227.5 | 444.5 | 5.01× faster |
| array split | 3 elements | 3,635.3 | 725.1 | 5.01× faster |
| split | 3 elements | 4,144.2 | 825.3 | 5.02× faster |
| Output reuse: logical xor | 8 × 3, float64 | 956.1 | 188.2 | 5.08× faster |
| argwhere | 1,024 elements | 3,105.8 | 610.8 | 5.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,847.0 | 559.4 | 5.09× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,636.7 | 906.5 | 5.11× faster |
| Output reuse: prod | 512 × 3, float64 | 4,275.1 | 832.2 | 5.14× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,738.8 | 336.8 | 5.16× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,088.8 | 209.8 | 5.19× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,801.9 | 539.4 | 5.19× faster |
| Arguments: unique options | 512 elements | 14,692.9 | 2,828.5 | 5.19× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,030.4 | 198.2 | 5.20× faster |
| inner | 3 elements | 452.4 | 86.4 | 5.24× faster |
| argmin | 1,024 elements | 968.1 | 184.0 | 5.26× faster |
| Array method: mean | 3 elements | 1,357.5 | 253.4 | 5.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,893.0 | 1,099.0 | 5.36× faster |
| Array method: mean | 1,024 elements | 1,553.4 | 289.5 | 5.37× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,161.8 | 961.0 | 5.37× faster |
| amax | 1,024 elements | 942.2 | 175.3 | 5.37× faster |
| std | 1,024 elements | 5,673.6 | 1,045.1 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,619.9 | 297.2 | 5.45× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,763.1 | 1,605.1 | 5.46× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,650.3 | 485.4 | 5.46× faster |
| squared length | 3 elements | 357.7 | 65.3 | 5.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,141.5 | 1,298.0 | 5.50× faster |
| 3D vector squared length | pre-existing rows | 365.0 | 66.0 | 5.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,093.0 | 1,099.0 | 5.54× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,671.4 | 842.2 | 5.55× faster |
| Output reuse: isneginf | 8 × 3, float64 | 901.6 | 158.6 | 5.68× faster |
| Output reuse: amin | 8 × 3, float64 | 1,188.9 | 208.1 | 5.71× faster |
| Output reuse: all | 8 × 3, float64 | 1,134.4 | 198.2 | 5.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,292.0 | 1,099.0 | 5.73× faster |
| amin | 1,024 elements | 986.5 | 171.7 | 5.75× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,676.3 | 812.4 | 5.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,540.5 | 1,298.0 | 5.81× faster |
| 2D vector squared length | pre-existing rows | 382.6 | 65.5 | 5.84× faster |
| diagflat | 32 elements | 2,416.3 | 413.6 | 5.84× faster |
| Output reuse: any | 8 × 3, float64 | 1,159.2 | 198.2 | 5.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,442.5 | 1,099.0 | 5.86× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,629.8 | 277.4 | 5.88× faster |
| Arguments: index memoryview | 8 × 3, float64 | 931.3 | 158.5 | 5.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,492.0 | 1,099.0 | 5.91× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,283.7 | 386.4 | 5.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,288.0 | 217.9 | 5.91× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,288.0 | 217.9 | 5.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,168.6 | 2,557.3 | 5.93× faster |
| Array protocol: contains | 1,024 int64 elements | 1,077.9 | 181.3 | 5.95× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,773.4 | 297.2 | 5.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,592.0 | 1,099.0 | 6.00× faster |
| argmin | 3 elements | 737.0 | 121.5 | 6.07× faster |
| Output reuse: sum | 8 × 3, float64 | 1,327.6 | 218.0 | 6.09× faster |
| ones | 3 elements | 481.9 | 79.0 | 6.10× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,377.4 | 389.6 | 6.10× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,512.3 | 409.5 | 6.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,742.0 | 1,098.0 | 6.14× faster |
| hstack | 3 elements | 849.7 | 137.2 | 6.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,826.3 | 1,099.7 | 6.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,841.5 | 1,099.0 | 6.23× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,312.5 | 369.6 | 6.26× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,637.0 | 1,698.0 | 6.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,891.0 | 1,098.5 | 6.27× faster |
| Output reuse: isposinf | 8 × 3, float64 | 995.7 | 158.6 | 6.28× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,687.0 | 1,697.0 | 6.30× faster |
| ravel multi index | 1,024 elements | 3,687.2 | 582.0 | 6.34× faster |
| argsort | 3 elements, non-monotonic | 837.2 | 131.7 | 6.36× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,935.2 | 1,089.9 | 6.36× faster |
| argmax | 3 elements | 735.0 | 115.1 | 6.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,392.0 | 998.5 | 6.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,792.0 | 899.0 | 6.44× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,238.7 | 192.1 | 6.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,580.3 | 1,476.2 | 6.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,192.5 | 948.5 | 6.53× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,838.1 | 1,506.6 | 6.53× faster |
| sum | 1,024 elements | 1,074.4 | 164.4 | 6.54× faster |
| Output reuse: amin | 512 × 3, float64 | 7,965.7 | 1,218.7 | 6.54× faster |
| isclose | 1,024 elements | 9,641.3 | 1,471.0 | 6.55× faster |
| random.uniform | 3 elements | 1,118.9 | 170.4 | 6.57× faster |
| tile | 1,024 elements | 2,082.0 | 316.9 | 6.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,241.0 | 1,099.0 | 6.59× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,634.8 | 247.7 | 6.60× faster |
| zeros like | 1,024 elements | 860.0 | 129.6 | 6.64× faster |
| unique: return index | 8 elements | 2,467.3 | 369.6 | 6.68× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,525.8 | 227.9 | 6.70× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,823.0 | 1,466.1 | 6.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,742.0 | 999.0 | 6.75× faster |
| ones like | 3 elements | 761.3 | 112.1 | 6.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,806.9 | 409.6 | 6.85× faster |
| searchsorted | 3 elements | 619.9 | 89.3 | 6.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,791.2 | 1,838.0 | 6.96× faster |
| linspace: dtype=bool | 8 samples | 2,717.0 | 389.6 | 6.97× faster |
| linspace: dtype=float64 | 8 samples | 2,522.3 | 359.7 | 7.01× faster |
| diagflat | 3 elements | 2,146.5 | 305.0 | 7.04× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,792.2 | 1,673.2 | 7.05× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,545.6 | 218.0 | 7.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,091.0 | 999.0 | 7.10× faster |
| Arguments: interp period | 8 elements | 5,142.1 | 723.2 | 7.11× faster |
| around | 3 elements | 715.4 | 100.2 | 7.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,442.5 | 899.0 | 7.17× faster |
| round | 3 elements | 656.4 | 91.5 | 7.17× faster |
| linspace | 1,024 elements | 2,857.1 | 395.9 | 7.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,793.0 | 799.0 | 7.25× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,324.5 | 182.0 | 7.28× faster |
| ptp | 3 elements | 1,155.1 | 156.7 | 7.37× faster |
| isneginf | 3 elements | 738.0 | 99.2 | 7.44× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,993.0 | 799.0 | 7.50× faster |
| linspace: endpoint=False | 8 samples | 2,187.6 | 289.7 | 7.55× faster |
| outer | 3 elements | 996.4 | 131.9 | 7.55× faster |
| linspace: dtype=int64 | 8 samples | 3,251.6 | 429.5 | 7.57× faster |
| any | 3 elements | 1,183.8 | 156.2 | 7.58× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,093.0 | 799.0 | 7.63× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,646.3 | 3,466.2 | 7.69× faster |
| prod | 3 elements | 811.4 | 104.7 | 7.75× faster |
| zeros like | 3 elements | 649.9 | 83.8 | 7.76× faster |
| allclose | 1,024 elements | 10,796.4 | 1,386.2 | 7.79× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,050.8 | 3,436.3 | 7.87× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,649.6 | 208.0 | 7.93× faster |
| nansum | 1,024 elements, finite/NaN | 3,718.7 | 468.2 | 7.94× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,392.0 | 799.0 | 8.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,842.8 | 227.9 | 8.09× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,511.4 | 3,266.5 | 8.12× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,091.7 | 379.6 | 8.14× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,624.8 | 198.2 | 8.20× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,759.4 | 212.4 | 8.28× faster |
| squared distance | 3 elements | 569.5 | 68.6 | 8.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,401.8 | 168.4 | 8.32× faster |
| 2D vector squared distance | pre-existing rows | 585.0 | 69.8 | 8.38× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,448.6 | 2,916.9 | 8.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,037.4 | 242.7 | 8.39× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,428.5 | 169.8 | 8.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,741.5 | 799.0 | 8.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,137.9 | 2,956.8 | 8.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,172.8 | 2,946.8 | 8.54× faster |
| amax | 3 elements | 840.7 | 98.3 | 8.55× faster |
| amin | 3 elements | 843.8 | 98.3 | 8.58× faster |
| linspace: retstep=True | 8 samples | 2,702.1 | 314.7 | 8.59× faster |
| Output reuse: any | 512 × 3, float64 | 4,616.9 | 535.0 | 8.63× faster |
| interp.unordered | 1,024 elements | 42,862.1 | 4,950.8 | 8.66× faster |
| cumprod | 3 elements | 896.3 | 103.0 | 8.70× faster |
| cumsum | 3 elements | 943.3 | 108.1 | 8.73× faster |
| mean | 1,024 elements | 1,588.0 | 181.0 | 8.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,872.1 | 2,936.8 | 8.81× faster |
| 3D vector squared distance | pre-existing rows | 616.7 | 69.8 | 8.84× faster |
| sum | 3 elements | 903.6 | 101.4 | 8.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,866.0 | 2,966.8 | 9.06× faster |
| linalg.norm | 3 elements | 672.8 | 73.8 | 9.12× faster |
| clip | 3 elements | 1,209.1 | 131.8 | 9.17× faster |
| isposinf | 3 elements | 920.0 | 99.7 | 9.23× faster |
| fabs | 1,024 elements | 1,803.8 | 194.9 | 9.26× faster |
| 3D vector length (norm) | pre-existing rows | 721.7 | 76.6 | 9.42× faster |
| 2D vector length (norm) | pre-existing rows | 727.4 | 76.9 | 9.46× faster |
| interp.periodic | 3 elements | 5,097.7 | 538.3 | 9.47× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,357.9 | 247.7 | 9.52× faster |
| linalg.det | 3 × 3 | 1,381.0 | 144.7 | 9.54× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,953.7 | 1,770.9 | 9.57× faster |
| determinant | 3 × 3 | 1,399.9 | 146.0 | 9.59× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,615.6 | 272.5 | 9.60× faster |
| Output reuse: all | 512 × 3, float64 | 4,795.2 | 495.4 | 9.68× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,355.9 | 242.6 | 9.71× faster |
| cross | 1,024 × 3 | 15,239.9 | 1,566.1 | 9.73× faster |
| distance | 3 elements | 949.7 | 96.9 | 9.80× faster |
| indices | 2 × 2 | 1,628.1 | 165.2 | 9.86× faster |
| 3D vector distance | pre-existing rows | 985.2 | 99.7 | 9.88× faster |
| roll | 1,024 elements | 3,889.8 | 388.8 | 10.00× faster |
| 2D vector distance | pre-existing rows | 990.9 | 98.9 | 10.02× faster |
| all | 3 elements | 1,061.0 | 104.3 | 10.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,991.4 | 754.2 | 10.60× faster |
| any | 1,024 elements | 1,421.9 | 132.9 | 10.70× faster |
| Output reuse: mean | 8 × 3, float64 | 2,358.0 | 218.0 | 10.82× faster |
| Arguments: unique equal nan | 8 elements | 4,245.3 | 386.4 | 10.99× faster |
| nansum | 3 elements, finite/NaN | 1,961.5 | 178.5 | 10.99× faster |
| Output reuse: var | 8 × 3, float64 | 4,661.4 | 421.1 | 11.07× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,315.3 | 1,444.1 | 11.30× faster |
| mean | 3 elements | 1,496.3 | 127.0 | 11.78× faster |
| random.randint | 3 elements | 2,315.0 | 187.2 | 12.37× faster |
| normalize | 3 elements | 1,060.8 | 84.0 | 12.63× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,590.2 | 2,147.7 | 12.85× faster |
| Output reuse: std | 8 × 3, float64 | 5,246.1 | 406.2 | 12.92× faster |
| linspace | 3 elements | 2,230.4 | 170.3 | 13.10× faster |
| 3D vector normalization | pre-existing rows | 1,138.0 | 86.5 | 13.16× faster |
| 2D vector normalization | pre-existing rows | 1,132.0 | 85.3 | 13.27× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,504.3 | 2,137.7 | 13.33× faster |
| unique: return counts | 8 elements | 4,405.3 | 329.7 | 13.36× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,725.9 | 346.7 | 13.63× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,191.2 | 599.3 | 13.67× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,018.1 | 366.6 | 13.69× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,852.7 | 499.4 | 13.72× faster |
| argwhere | 3 elements | 1,394.9 | 101.4 | 13.76× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,132.4 | 2,167.7 | 13.90× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,180.7 | 1,927.9 | 14.10× faster |
| roll | 3 elements | 3,665.6 | 258.9 | 14.16× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,447.1 | 2,127.7 | 14.31× faster |
| Array protocol: contains | 3 int64 elements | 945.0 | 65.4 | 14.45× faster |
| nanmin | 3 elements, finite/NaN | 1,622.5 | 111.8 | 14.51× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,399.6 | 356.7 | 15.14× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,955.9 | 1,743.2 | 15.46× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,170.7 | 1,728.1 | 15.72× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,836.1 | 1,683.2 | 15.94× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,365.0 | 327.0 | 16.41× faster |
| Arguments: unique options | 8 elements | 7,871.5 | 475.6 | 16.55× faster |
| Arguments: var correction | 8 × 3, float64 | 5,137.0 | 307.2 | 16.72× faster |
| nanmax | 3 elements, finite/NaN | 1,618.9 | 96.6 | 16.76× faster |
| tile | 3 elements | 1,884.1 | 112.1 | 16.81× faster |
| Arguments: std correction | 8 × 3, float64 | 5,320.3 | 307.1 | 17.32× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,237.8 | 1,448.4 | 17.42× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,387.6 | 1,438.5 | 17.65× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,281.6 | 1,273.7 | 20.63× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,051.9 | 1,228.7 | 21.20× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,510.2 | 703.5 | 22.05× faster |
| unique | 3 elements | 4,254.5 | 188.3 | 22.59× faster |
| std | 3 elements | 4,913.7 | 212.0 | 23.18× faster |
| isclose | 3 elements | 7,848.5 | 244.0 | 32.17× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,853.3 | 544.9 | 32.76× faster |
| unique: axis=0, return index | 8 × 2 | 14,589.2 | 429.6 | 33.96× faster |
| unique: axis=0, return counts | 512 × 2 | 128,446.4 | 3,656.0 | 35.13× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,868.5 | 559.4 | 35.52× faster |
| unique: axis=0, return counts | 8 × 2 | 15,533.3 | 434.5 | 35.75× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 181,589.8 | 4,963.6 | 36.58× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,985.8 | 3,885.8 | 36.80× faster |
| unique: axis=0, return index | 512 × 2 | 138,965.1 | 3,286.5 | 42.28× faster |
| allclose | 3 elements | 8,902.9 | 144.3 | 61.70× faster |
| cross | 3 elements | 10,241.7 | 86.5 | 118.40× faster |
| 3D vector cross product | pre-existing rows | 10,600.1 | 88.5 | 119.78× faster |
| Array protocol: repr | 3 int64 elements | 12,406.5 | 101.3 | 122.47× faster |
| coplanar | 4 points | 12,354.7 | 46.3 | 266.84× faster |
| coplanar | 1,024 points | 673,413.0 | 849.4 | 792.81× faster |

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

# nvarray full benchmark (aarch64, linux)

**2026-12-15 19:41 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.10× faster** · Average nvarray vs NumPy: **3.66× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tobytes **NumPy wins** | 1,024 elements | 187.2 | 195.7 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.0 | 61.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.0 | 61.5 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.0 | 53.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 58.5 | 60.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 59.5 | 61.0 | 1.03× slower |
| Array method: tolist | 3 elements | 122.2 | 120.6 | 1.01× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 123.8 | 121.8 | 1.02× faster |
| Array method: tobytes | 3 elements | 85.0 | 83.5 | 1.02× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.5 | 821.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,278.6 | 67,758.5 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 178.0 | 168.2 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,772.0 | 14,884.3 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 168.2 | 158.3 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 262.1 | 243.4 | 1.08× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 1,109.0 | 1.09× faster |
| Arguments: fromiter count | 512 Python integers | 6,924.0 | 6,345.3 | 1.09× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 1,008.0 | 1.10× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.0 | 1,008.0 | 1.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 1,008.0 | 1.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.0 | 1,008.0 | 1.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,109.0 | 1,008.0 | 1.10× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 1,008.0 | 1.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.0 | 1,008.0 | 1.10× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.0 | 1,008.0 | 1.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 1,008.0 | 1.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,109.0 | 1,008.0 | 1.10× faster |
| Array method: transpose | 3 elements | 175.0 | 158.6 | 1.10× faster |
| Array protocol: len | 1,024 int64 elements | 53.0 | 47.9 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,799.4 | 62,980.9 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,071.2 | 956.5 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 907.0 | 807.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 907.5 | 807.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 908.0 | 807.0 | 1.13× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 908.0 | 806.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,393.1 | 74,568.5 | 1.13× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,260.0 | 1,109.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,623.3 | 49,793.9 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 192.9 | 169.5 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,226.0 | 2,823.0 | 1.14× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 1,058.5 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,226.0 | 2,822.0 | 1.14× faster |
| interp | 1,024 elements | 3,129.6 | 2,734.3 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 192.9 | 168.1 | 1.15× faster |
| in-place mod | 1,024 elements | 2,275.0 | 1,978.0 | 1.15× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,159.5 | 1,008.0 | 1.15× faster |
| Output reuse: radians | 8 × 3, float64 | 286.9 | 247.3 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,225.5 | 2,772.0 | 1.16× faster |
| fromiter | 1,024 elements | 13,388.4 | 11,412.1 | 1.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.0 | 1,108.5 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 188.0 | 158.3 | 1.19× faster |
| Output reuse: sqrt | 512 × 3, float64 | 821.0 | 687.4 | 1.19× faster |
| Array method: transpose | 1,024 elements | 188.9 | 158.1 | 1.19× faster |
| zeros | 1,024 elements | 177.6 | 148.6 | 1.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,569.0 | 7,158.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,210.0 | 1,009.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,210.0 | 1,008.5 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,210.0 | 1,008.5 | 1.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.5 | 1,008.0 | 1.20× faster |
| Output reuse: divmod | 8 × 3, float64 | 712.2 | 593.5 | 1.20× faster |
| in-place power | 1,024 elements | 1,187.0 | 989.0 | 1.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 1,008.0 | 1.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,210.0 | 1,008.0 | 1.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.0 | 1,008.0 | 1.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.0 | 1,008.0 | 1.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 1,008.0 | 1.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 1,008.0 | 1.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 1,008.0 | 1.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 1,008.0 | 1.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 1,008.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,210.0 | 1,008.0 | 1.20× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 908.0 | 756.0 | 1.20× faster |
| Arguments: array copy | 8 × 3, float64 | 168.2 | 138.5 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 168.2 | 138.5 | 1.21× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 857.0 | 705.0 | 1.22× faster |
| Arguments: transpose axes | 512 × 3, float64 | 385.8 | 316.5 | 1.22× faster |
| Arguments: bincount weights | 8 elements | 356.1 | 291.7 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,109.0 | 908.0 | 1.22× faster |
| Output reuse: sign | 512 × 3, float64 | 979.2 | 801.2 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.0 | 907.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,109.0 | 907.0 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,109.0 | 907.0 | 1.22× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,109.0 | 907.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,125.0 | 2,520.0 | 1.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,182.0 | 8,165.5 | 1.25× faster |
| in-place mod | 3 elements | 988.9 | 792.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,008.0 | 807.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,008.0 | 807.0 | 1.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,288.8 | 9,035.1 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,421.6 | 1,137.7 | 1.25× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,426.6 | 10,744.3 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,008.0 | 806.5 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,024.5 | 2,419.0 | 1.25× faster |
| in-place floor divide | 3 elements | 989.0 | 791.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,008.0 | 806.0 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,317.9 | 1,053.4 | 1.25× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,076.2 | 2,458.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,169.5 | 10,446.8 | 1.26× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 958.0 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,420.0 | 1,916.0 | 1.26× faster |
| Output reuse: isnan | 512 × 3, float64 | 474.8 | 375.9 | 1.26× faster |
| Output reuse: isinf | 512 × 3, float64 | 474.8 | 375.9 | 1.26× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 613.2 | 484.7 | 1.27× faster |
| Arguments: empty like shape | 8 × 3, float64 | 306.7 | 242.3 | 1.27× faster |
| Arguments: astype dtype | 512 × 3, float64 | 514.3 | 405.5 | 1.27× faster |
| Array method: reshape | 1,024 elements | 161.1 | 126.7 | 1.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,411.0 | 1,109.0 | 1.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,411.0 | 1,109.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,411.0 | 1,109.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,411.0 | 1,109.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,412.0 | 1,109.5 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.0 | 1,109.0 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,412.0 | 1,109.0 | 1.27× faster |
| sqrt out | 512 elements | 468.9 | 368.1 | 1.27× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.5 | 908.0 | 1.28× faster |
| hypot | 1,024 elements | 3,933.6 | 3,075.0 | 1.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,227.0 | 2,520.5 | 1.28× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,880.0 | 7,712.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 907.0 | 706.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 907.0 | 706.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 907.0 | 706.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 907.0 | 706.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 907.5 | 706.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 907.5 | 706.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 907.5 | 706.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,629.0 | 2,822.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 908.0 | 706.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 908.0 | 706.0 | 1.29× faster |
| in-place bitwise and | 3 elements | 891.0 | 692.0 | 1.29× faster |
| empty | 1,024 elements | 142.1 | 110.1 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,126.0 | 2,420.0 | 1.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,108.5 | 857.0 | 1.29× faster |
| Arguments: take clip | 512 × 3, float64 | 1,612.3 | 1,246.3 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,109.0 | 857.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 108.5 | 83.7 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,529.0 | 2,722.0 | 1.30× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,310.0 | 1,009.0 | 1.30× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 1,009.0 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.0 | 1,008.0 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 1,008.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.0 | 1,008.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.0 | 1,008.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.0 | 1,008.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 1,008.0 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.0 | 1,008.0 | 1.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.0 | 1,008.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,311.0 | 1,008.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.0 | 1,008.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,311.0 | 1,008.0 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,311.0 | 1,008.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 1,008.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 1,008.0 | 1.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,336.0 | 3,328.0 | 1.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,336.0 | 3,328.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,512.0 | 1,159.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,512.0 | 1,159.0 | 1.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,714.0 | 1,311.0 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,427.0 | 2,621.0 | 1.31× faster |
| Array method: ravel | 3 elements | 109.8 | 83.7 | 1.31× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,260.0 | 958.0 | 1.32× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,941.0 | 3,731.0 | 1.32× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,295.8 | 974.3 | 1.33× faster |
| in-place power | 3 elements | 791.0 | 594.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,210.0 | 908.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,210.0 | 908.0 | 1.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,226.0 | 2,420.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 806.5 | 605.0 | 1.33× faster |
| Output reuse: trunc | 8 × 3, float64 | 276.9 | 207.7 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,226.5 | 2,420.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,210.0 | 907.5 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,227.0 | 2,420.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,209.5 | 907.0 | 1.33× faster |
| in-place bitwise xor | 1,024 elements | 1,187.0 | 890.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,210.0 | 907.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,210.0 | 907.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 907.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,210.0 | 907.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,210.0 | 907.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,210.0 | 907.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,210.0 | 907.0 | 1.33× faster |
| sign | 1,024 elements | 699.3 | 523.7 | 1.34× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,377.0 | 2,520.0 | 1.34× faster |
| where(condition): 2d | 8 × 2 | 433.6 | 322.7 | 1.34× faster |
| true divide | 1,024 elements | 451.8 | 336.2 | 1.34× faster |
| divide | 1,024 elements | 452.7 | 336.7 | 1.34× faster |
| Output reuse: arctan | 8 × 3, float64 | 346.2 | 257.2 | 1.35× faster |
| nvarray | 3 elements | 128.5 | 95.4 | 1.35× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,361.0 | 1,009.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,722.0 | 2,016.0 | 1.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,159.5 | 857.0 | 1.35× faster |
| Arguments: bincount weights | 512 elements | 830.8 | 613.3 | 1.35× faster |
| add | 1,024 elements | 435.3 | 320.8 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,629.0 | 2,671.5 | 1.36× faster |
| minimum | 1,024 elements | 441.0 | 324.3 | 1.36× faster |
| Arguments: empty like shape | 512 × 3, float64 | 336.3 | 247.3 | 1.36× faster |
| Output reuse: exp | 8 × 3, float64 | 336.3 | 247.3 | 1.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,368.0 | 6,149.0 | 1.36× faster |
| subtract | 1,024 elements | 433.9 | 318.7 | 1.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,025.0 | 2,219.0 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,512.0 | 1,109.0 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,512.0 | 1,109.0 | 1.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,512.0 | 1,109.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,512.0 | 1,109.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,512.0 | 1,109.0 | 1.36× faster |
| multiply | 1,024 elements | 437.7 | 319.8 | 1.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,175.5 | 2,319.0 | 1.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,175.5 | 2,318.0 | 1.37× faster |
| concatenate | 1,024 elements | 640.2 | 467.1 | 1.37× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,275.0 | 6,754.0 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,109.0 | 807.0 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,109.0 | 807.0 | 1.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 326.4 | 237.4 | 1.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,218.5 | 1,613.5 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 806.5 | 1.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,109.0 | 806.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,109.0 | 806.0 | 1.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,143.0 | 3,731.0 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,169.7 | 847.0 | 1.38× faster |
| where(condition): 1d | 8 elements | 292.4 | 211.7 | 1.38× faster |
| empty | 3 elements | 119.9 | 86.6 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 623.2 | 450.1 | 1.38× faster |
| maximum | 1,024 elements | 445.5 | 321.6 | 1.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,778.0 | 7,057.0 | 1.39× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,260.0 | 907.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,226.0 | 2,319.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,226.0 | 2,318.5 | 1.39× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,083.0 | 2,924.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.0 | 1,008.5 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.0 | 1,008.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.0 | 1,008.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.0 | 1,008.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,411.0 | 1,008.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.0 | 1,008.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.0 | 1,008.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.0 | 1,008.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.0 | 1,008.0 | 1.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.0 | 1,008.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,411.0 | 1,008.0 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,411.0 | 1,008.0 | 1.40× faster |
| Output reuse: expm1 | 8 × 3, float64 | 346.2 | 247.3 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.5 | 1,008.0 | 1.40× faster |
| Output reuse: isnan | 8 × 3, float64 | 277.0 | 197.8 | 1.40× faster |
| Output reuse: isfinite | 8 × 3, float64 | 277.0 | 197.8 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,412.0 | 1,008.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,412.0 | 1,008.0 | 1.40× faster |
| random.seed | seed value | 1,132.3 | 806.7 | 1.40× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,518.5 | 6,049.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,398.8 | 5,242.4 | 1.41× faster |
| Output reuse: trunc | 512 × 3, float64 | 489.6 | 346.2 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,713.5 | 1,210.0 | 1.42× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,206.0 | 851.4 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,714.0 | 1,209.5 | 1.42× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 999.1 | 702.3 | 1.42× faster |
| Output reuse: sqrt | 8 × 3, float64 | 281.9 | 197.8 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,008.0 | 706.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,008.0 | 706.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,008.5 | 706.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,008.5 | 706.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,008.0 | 705.5 | 1.43× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 395.7 | 276.9 | 1.43× faster |
| zeros | 3 elements | 130.4 | 90.8 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,940.8 | 3,437.3 | 1.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,133.0 | 2,873.0 | 1.44× faster |
| Output reuse: degrees | 8 × 3, float64 | 356.1 | 247.3 | 1.44× faster |
| Output reuse: add | 512 × 3, float64 | 662.7 | 460.0 | 1.44× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,226.6 | 850.6 | 1.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 908.0 | 1.44× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,310.5 | 908.0 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.0 | 908.0 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.0 | 907.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 907.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.0 | 907.0 | 1.44× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.0 | 907.0 | 1.44× faster |
| nvarray | 1,024 elements | 198.8 | 137.6 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,804.1 | 1,940.5 | 1.45× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 907.0 | 1.45× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,311.0 | 907.0 | 1.45× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 907.0 | 1.45× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,311.0 | 907.0 | 1.45× faster |
| arange | 1,024 elements | 581.7 | 401.9 | 1.45× faster |
| atleast 1d | 3 elements | 206.3 | 142.3 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,770.5 | 6,049.0 | 1.45× faster |
| Output reuse: subtract | 512 × 3, float64 | 652.8 | 450.0 | 1.45× faster |
| Array method: reshape | 3 elements | 160.0 | 110.2 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,033.0 | 2,773.0 | 1.45× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,033.0 | 2,773.0 | 1.45× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,613.0 | 1,109.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,614.0 | 1,109.5 | 1.45× faster |
| sqrt | 1,024 elements | 543.6 | 373.2 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,831.0 | 2,621.0 | 1.46× faster |
| Output reuse: signbit | 512 × 3, float64 | 435.2 | 296.7 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,327.0 | 2,268.0 | 1.47× faster |
| divmod | 1,024 elements | 4,970.1 | 3,386.1 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 929.8 | 633.1 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,521.0 | 1,714.0 | 1.47× faster |
| Output reuse: multiply | 512 × 3, float64 | 662.7 | 450.1 | 1.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.0 | 958.0 | 1.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,822.0 | 1,915.0 | 1.47× faster |
| Output reuse: rint | 8 × 3, float64 | 276.9 | 187.9 | 1.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,412.0 | 958.0 | 1.47× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,412.0 | 958.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,578.5 | 2,419.0 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,731.0 | 2,521.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,881.0 | 2,621.0 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,033.0 | 2,723.0 | 1.48× faster |
| Arguments: transpose axes | 8 × 3, float64 | 455.0 | 306.7 | 1.48× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 455.0 | 306.6 | 1.48× faster |
| concatenate | 3 elements | 399.2 | 268.8 | 1.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,858.6 | 1,918.9 | 1.49× faster |
| atleast 1d | 1,024 elements | 206.8 | 138.8 | 1.49× faster |
| unique | 1,024 elements | 8,000.5 | 5,369.1 | 1.49× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 811.1 | 544.1 | 1.49× faster |
| arctan | 1,024 elements | 3,325.9 | 2,219.6 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,209.5 | 807.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,209.5 | 807.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 907.5 | 605.5 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,361.0 | 908.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,975.3 | 3,318.6 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,210.0 | 807.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,210.0 | 807.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,210.0 | 807.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 807.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,210.0 | 807.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,210.0 | 807.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,210.0 | 807.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,210.0 | 807.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,210.0 | 807.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,210.0 | 807.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,210.0 | 807.0 | 1.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,210.0 | 807.0 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 415.4 | 277.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,722.0 | 1,815.0 | 1.50× faster |
| Output reuse: isfinite | 512 × 3, float64 | 474.7 | 316.5 | 1.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.3 | 1,493.6 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,931.5 | 2,621.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,234.5 | 2,823.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,360.5 | 907.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 907.5 | 605.0 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 356.1 | 237.4 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,361.0 | 907.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,209.5 | 806.0 | 1.50× faster |
| flip | 1,024 elements | 346.1 | 230.6 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,210.0 | 806.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,210.0 | 806.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,210.0 | 806.0 | 1.50× faster |
| bincount | 3 elements | 216.7 | 144.3 | 1.50× faster |
| float64 | scalar 1,024 | 124.5 | 82.8 | 1.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 820.9 | 544.0 | 1.51× faster |
| float64 | scalar 3 | 125.0 | 82.8 | 1.51× faster |
| Output reuse: floor | 512 × 3, float64 | 494.6 | 326.4 | 1.52× faster |
| array | 3 elements | 216.5 | 142.8 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,954.5 | 3,922.6 | 1.52× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,916.0 | 1,261.0 | 1.52× faster |
| isnan | 1,024 elements | 358.0 | 235.5 | 1.52× faster |
| Arguments: take wrap | 8 × 3, float64 | 736.9 | 484.7 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,680.0 | 2,419.0 | 1.52× faster |
| power | 3 elements | 256.9 | 168.7 | 1.52× faster |
| Output reuse: square | 8 × 3, float64 | 331.4 | 217.6 | 1.52× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,613.0 | 1,059.0 | 1.52× faster |
| Output reuse: fabs | 8 × 3, float64 | 286.8 | 188.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,537.0 | 2,974.0 | 1.53× faster |
| Arguments: tobytes order | 8 × 3, float64 | 272.0 | 178.1 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,772.5 | 1,815.0 | 1.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 857.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,107.0 | 4,649.0 | 1.53× faster |
| flip | 3 elements | 351.1 | 229.6 | 1.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,311.0 | 857.0 | 1.53× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,311.0 | 857.0 | 1.53× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,280.7 | 837.0 | 1.53× faster |
| Output reuse: rint | 512 × 3, float64 | 484.7 | 316.5 | 1.53× faster |
| Output reuse: round | 512 × 3, float64 | 969.4 | 633.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,319.0 | 1,513.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,319.0 | 1,512.0 | 1.53× faster |
| squeeze | 1 × 3 | 236.0 | 153.7 | 1.54× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,904.1 | 3,842.0 | 1.54× faster |
| iterable | 1,024 elements | 112.1 | 72.9 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 383.4 | 249.0 | 1.54× faster |
| operator.floordiv | 1,024 elements | 1,193.4 | 774.8 | 1.54× faster |
| frombuffer.writable | 1,024 elements | 158.6 | 102.9 | 1.54× faster |
| integer greater equal | 1,024 elements, int64 | 383.5 | 248.8 | 1.54× faster |
| less | 1,024 elements | 400.4 | 259.4 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,292.5 | 3,428.0 | 1.54× faster |
| iterable | 3 elements | 114.1 | 73.9 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,714.0 | 1,109.0 | 1.55× faster |
| Output reuse: abs | 512 × 3, float64 | 504.5 | 326.4 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,840.5 | 3,126.0 | 1.55× faster |
| isinf | 1,024 elements | 362.5 | 234.1 | 1.55× faster |
| radians | 3 elements | 210.2 | 135.7 | 1.55× faster |
| less equal | 1,024 elements | 400.2 | 258.2 | 1.55× faster |
| pow | 3 elements | 257.5 | 166.1 | 1.55× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,563.0 | 1,008.0 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 383.1 | 246.9 | 1.55× faster |
| Output reuse: right shift | 8 × 3, int64 | 445.2 | 286.8 | 1.55× faster |
| sqrt out | 8 elements | 297.5 | 191.6 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 382.6 | 246.3 | 1.55× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 791.3 | 509.4 | 1.55× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,411.0 | 908.0 | 1.55× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,411.0 | 907.5 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,823.0 | 1,815.5 | 1.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,412.0 | 908.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,412.0 | 908.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,412.0 | 908.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,412.0 | 908.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,412.0 | 908.0 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,880.0 | 6,351.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,411.0 | 907.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,411.0 | 907.0 | 1.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.0 | 907.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,822.0 | 1,814.0 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,411.0 | 907.0 | 1.56× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,411.0 | 907.0 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,411.0 | 907.0 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,685.5 | 1,726.0 | 1.56× faster |
| greater | 1,024 elements | 390.0 | 250.2 | 1.56× faster |
| vecdot | 1,024 elements | 758.7 | 486.5 | 1.56× faster |
| remainder | 1,024 elements | 4,234.3 | 2,713.5 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,260.0 | 807.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,260.5 | 807.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,040.5 | 3,226.0 | 1.56× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.6 | 544.0 | 1.56× faster |
| integer less | 1,024 elements, int64 | 382.8 | 244.5 | 1.57× faster |
| mod | 3 elements | 251.5 | 160.6 | 1.57× faster |
| in-place bitwise xor | 3 elements | 1,088.0 | 693.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,109.0 | 706.0 | 1.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,109.0 | 706.0 | 1.57× faster |
| deg2rad | 3 elements | 213.2 | 135.6 | 1.57× faster |
| multiply | 3 elements | 240.5 | 152.9 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,109.5 | 705.0 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,678.0 | 6,149.0 | 1.57× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,022.9 | 4,461.1 | 1.57× faster |
| equal | 1,024 elements | 402.4 | 255.4 | 1.58× faster |
| Output reuse: log2 | 8 × 3, float64 | 405.5 | 257.2 | 1.58× faster |
| Output reuse: log | 8 × 3, float64 | 405.6 | 257.2 | 1.58× faster |
| Output reuse: arcsin | 8 × 3, float64 | 405.6 | 257.2 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,025.0 | 1,916.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,025.0 | 1,916.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,024.0 | 1,915.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,024.5 | 1,915.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,025.0 | 1,915.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,025.0 | 1,915.0 | 1.58× faster |
| var | 3 elements | 4,648.0 | 2,938.1 | 1.58× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 958.0 | 605.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,831.0 | 2,419.0 | 1.58× faster |
| rad2deg | 3 elements | 216.4 | 136.5 | 1.59× faster |
| degrees | 3 elements | 215.5 | 135.9 | 1.59× faster |
| Output reuse: divide | 512 × 3, float64 | 722.1 | 455.0 | 1.59× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,722.0 | 1,714.0 | 1.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,722.0 | 1,714.0 | 1.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,722.0 | 1,714.0 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,722.0 | 1,714.0 | 1.59× faster |
| var | 1,024 elements | 5,373.5 | 3,377.5 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,529.0 | 2,218.0 | 1.59× faster |
| integer divmod | 1,024 elements, int64 | 1,840.1 | 1,156.0 | 1.59× faster |
| Array method: astype | 1,024 elements | 455.9 | 286.4 | 1.59× faster |
| integer mod | 1,024 elements, int64 | 1,548.4 | 972.4 | 1.59× faster |
| subtract | 3 elements | 240.8 | 151.1 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,282.5 | 6,452.0 | 1.59× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,572.3 | 986.5 | 1.59× faster |
| integer operator.less equal | 1,024 elements, int64 | 402.9 | 252.4 | 1.60× faster |
| integer floor divide | 1,024 elements, int64 | 1,163.5 | 727.6 | 1.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,419.5 | 1,513.0 | 1.60× faster |
| greater equal | 1,024 elements | 408.8 | 255.6 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,614.0 | 1,009.0 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,613.5 | 1,008.5 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,420.0 | 1,512.5 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,839.0 | 3,024.0 | 1.60× faster |
| mod | 1,024 elements | 4,670.2 | 2,918.3 | 1.60× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,210.0 | 756.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,227.0 | 2,016.0 | 1.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,210.5 | 756.0 | 1.60× faster |
| random.rand | 1,024 elements | 3,806.4 | 2,374.4 | 1.60× faster |
| fromiter | 3 elements | 393.7 | 245.5 | 1.60× faster |
| operator.divmod | 1,024 elements | 1,927.3 | 1,200.9 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 603.4 | 375.8 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,731.0 | 2,319.5 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,731.0 | 2,319.0 | 1.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,462.0 | 908.0 | 1.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,462.0 | 908.0 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 403.2 | 250.3 | 1.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,924.0 | 1,815.0 | 1.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,462.0 | 907.5 | 1.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,462.0 | 907.5 | 1.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,924.0 | 1,814.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,462.0 | 907.0 | 1.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,462.0 | 907.0 | 1.61× faster |
| Array method: flatten | 3 elements | 166.1 | 103.0 | 1.61× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 494.5 | 306.6 | 1.61× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 415.5 | 257.2 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,772.5 | 1,714.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,428.0 | 2,117.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,738.5 | 2,924.0 | 1.62× faster |
| integer operator.greater | 1,024 elements, int64 | 403.0 | 248.5 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 807.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.0 | 807.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 807.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 807.0 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,222.0 | 9,376.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.5 | 807.0 | 1.62× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,310.0 | 806.5 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.0 | 807.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 807.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,311.0 | 807.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,311.0 | 807.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,311.0 | 807.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,277.0 | 2,017.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,932.0 | 2,420.0 | 1.62× faster |
| Arguments: take clip | 8 × 3, float64 | 835.8 | 514.4 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,932.0 | 2,419.5 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,933.0 | 2,420.0 | 1.63× faster |
| in-place bitwise and | 1,024 elements | 1,286.0 | 791.0 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,455.3 | 1,509.7 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,311.0 | 806.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,311.0 | 806.0 | 1.63× faster |
| integer operator.equal | 1,024 elements, int64 | 404.1 | 247.9 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,470.0 | 1,513.0 | 1.63× faster |
| Array method: copy | 1,024 elements | 309.6 | 189.3 | 1.64× faster |
| Array method: copy | 3 elements | 168.5 | 103.0 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,445.0 | 3,328.0 | 1.64× faster |
| add | 3 elements | 246.4 | 150.6 | 1.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,722.0 | 1,663.5 | 1.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,888.0 | 6,654.0 | 1.64× faster |
| Output reuse: sin | 8 × 3, float64 | 356.1 | 217.6 | 1.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,630.0 | 2,218.0 | 1.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,722.0 | 1,663.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,232.5 | 6,250.5 | 1.64× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,577.0 | 5,847.0 | 1.64× faster |
| integer operator.less | 1,024 elements, int64 | 406.3 | 247.8 | 1.64× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 405.5 | 247.3 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,319.0 | 1,412.0 | 1.64× faster |
| Output reuse: logical not | 512 × 3, float64 | 959.5 | 583.6 | 1.64× faster |
| integer subtract | 1,024 elements, int64 | 444.3 | 269.9 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,787.0 | 6,552.5 | 1.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,823.0 | 1,714.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,824.0 | 1,714.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,336.0 | 2,622.0 | 1.65× faster |
| count nonzero | 1,024 elements | 507.8 | 307.0 | 1.65× faster |
| Array method: flatten | 1,024 elements | 313.8 | 189.7 | 1.65× faster |
| remainder | 3 elements | 263.9 | 159.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,838.0 | 2,924.0 | 1.65× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,678.0 | 5,847.0 | 1.66× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,840.0 | 2,924.0 | 1.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,672.0 | 1,614.0 | 1.66× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 524.3 | 316.5 | 1.66× faster |
| power | 1,024 elements | 6,698.7 | 4,040.2 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,778.5 | 5,897.5 | 1.66× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,512.0 | 908.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,520.0 | 1,513.0 | 1.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,512.5 | 908.0 | 1.67× faster |
| floor divide | 1,024 elements | 4,877.7 | 2,928.2 | 1.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,513.0 | 908.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 494.6 | 296.8 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,025.0 | 1,815.0 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,577.5 | 5,746.0 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,512.0 | 907.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,512.0 | 907.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,512.0 | 907.0 | 1.67× faster |
| integer not equal | 1,024 elements, int64 | 417.3 | 250.2 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,513.0 | 907.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,513.0 | 907.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,426.5 | 5,646.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,881.0 | 2,319.0 | 1.67× faster |
| prod | 1,024 elements | 1,840.7 | 1,098.9 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,894.3 | 4,114.8 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,125.0 | 1,865.0 | 1.68× faster |
| Arguments: astype dtype | 8 × 3, float64 | 281.9 | 168.2 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 575.8 | 343.1 | 1.68× faster |
| left shift | 1,024 elements | 506.2 | 301.6 | 1.68× faster |
| operator.xor | 1,024 elements | 490.1 | 291.7 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,234.0 | 2,520.0 | 1.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,252.4 | 3,125.7 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 5,252.3 | 3,125.6 | 1.68× faster |
| not equal | 1,024 elements | 434.4 | 258.4 | 1.68× faster |
| logical xor | 1,024 elements | 862.4 | 512.9 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,343.0 | 3,175.5 | 1.68× faster |
| Output reuse: ceil | 8 × 3, float64 | 316.5 | 188.0 | 1.68× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,613.0 | 958.0 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,227.0 | 1,916.0 | 1.68× faster |
| pow | 1,024 elements | 6,774.7 | 4,019.5 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,723.0 | 1,614.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,722.0 | 1,613.0 | 1.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,722.0 | 1,613.0 | 1.69× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,361.0 | 806.5 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,722.5 | 1,613.0 | 1.69× faster |
| round.decimals | 1,024 elements | 2,109.5 | 1,249.6 | 1.69× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,097.5 | 7,158.0 | 1.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 1,109.0 | 655.5 | 1.69× faster |
| Output reuse: positive | 8 × 3, float64 | 326.4 | 192.9 | 1.69× faster |
| Output reuse: isinf | 8 × 3, float64 | 326.4 | 192.9 | 1.69× faster |
| around.decimals | 1,024 elements | 2,106.5 | 1,243.1 | 1.69× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,932.0 | 2,319.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,931.0 | 2,318.0 | 1.70× faster |
| right shift | 1,024 elements | 538.4 | 317.3 | 1.70× faster |
| bitwise and | 1,024 elements | 483.8 | 284.6 | 1.70× faster |
| Output reuse: sign | 8 × 3, float64 | 336.3 | 197.8 | 1.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,006.6 | 1,179.8 | 1.70× faster |
| Output reuse: take | 8 × 3, float64 | 1,127.7 | 662.7 | 1.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 455.0 | 267.1 | 1.70× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,077.2 | 2,392.6 | 1.70× faster |
| bitwise or | 1,024 elements | 487.7 | 285.3 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,486.5 | 2,621.0 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,420.0 | 1,412.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,210.0 | 706.0 | 1.71× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,210.0 | 706.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,210.0 | 706.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,420.5 | 1,412.0 | 1.71× faster |
| log | 1,024 elements | 3,515.4 | 2,048.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,773.0 | 1,613.0 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,126.0 | 1,815.0 | 1.72× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 267.0 | 1.72× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 801.2 | 464.9 | 1.72× faster |
| Output reuse: ceil | 512 × 3, float64 | 494.6 | 286.9 | 1.72× faster |
| bitwise and | 3 elements | 205.0 | 118.8 | 1.73× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,326.7 | 8,872.6 | 1.73× faster |
| log2 | 1,024 elements | 3,546.1 | 2,052.5 | 1.73× faster |
| floor divide | 3 elements | 251.1 | 145.3 | 1.73× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,270.2 | 4,203.8 | 1.73× faster |
| Array method: all | 1,024 elements | 773.8 | 447.4 | 1.73× faster |
| Output reuse: log10 | 8 × 3, float64 | 445.1 | 257.2 | 1.73× faster |
| bitwise xor | 1,024 elements | 493.2 | 284.9 | 1.73× faster |
| integer minimum | 1,024 elements, int64 | 414.9 | 239.6 | 1.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,889.0 | 2,823.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,932.0 | 2,268.0 | 1.73× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,311.0 | 756.0 | 1.73× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 583.6 | 336.3 | 1.74× faster |
| Output reuse: greater | 512 × 3, float64 | 618.2 | 356.1 | 1.74× faster |
| Output reuse: signbit | 8 × 3, float64 | 326.4 | 188.0 | 1.74× faster |
| Output reuse: negative | 8 × 3, float64 | 326.4 | 187.9 | 1.74× faster |
| Output reuse: floor | 8 × 3, float64 | 326.4 | 187.9 | 1.74× faster |
| Output reuse: invert | 8 × 3, int64 | 326.4 | 187.9 | 1.74× faster |
| take | 1,024 elements | 1,341.9 | 772.1 | 1.74× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 484.9 | 278.9 | 1.74× faster |
| Output reuse: add | 8 × 3, float64 | 395.6 | 227.5 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,385.0 | 2,520.0 | 1.74× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,477.0 | 5,444.0 | 1.74× faster |
| 2D vector subtraction | pre-existing rows | 261.2 | 150.0 | 1.74× faster |
| integer operator.not equal | 1,024 elements, int64 | 438.0 | 251.4 | 1.74× faster |
| 2D vector component-wise multiplication | pre-existing rows | 262.6 | 150.6 | 1.74× faster |
| 3D vector addition | pre-existing rows | 262.7 | 150.6 | 1.74× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.0 | 126.0 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 486.4 | 278.4 | 1.75× faster |
| 3D vector subtraction | pre-existing rows | 262.6 | 150.3 | 1.75× faster |
| isfinite | 1,024 elements | 350.1 | 200.3 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.0 | 807.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.0 | 807.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,411.0 | 807.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,411.5 | 807.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,411.5 | 807.0 | 1.75× faster |
| ceil | 1,024 elements | 363.2 | 207.6 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,234.0 | 2,420.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,412.0 | 807.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,412.0 | 807.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,412.0 | 807.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,412.0 | 807.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,412.0 | 807.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,412.0 | 807.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,412.0 | 807.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,412.0 | 807.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,412.0 | 807.0 | 1.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,412.0 | 807.0 | 1.75× faster |
| Output reuse: greater equal | 512 × 3, float64 | 623.1 | 356.1 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,471.0 | 1,412.0 | 1.75× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 952.9 | 544.5 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,938.0 | 6,250.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,646.0 | 3,226.0 | 1.75× faster |
| Output reuse: arccos | 8 × 3, float64 | 415.5 | 237.4 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,824.0 | 1,613.5 | 1.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,059.0 | 605.0 | 1.75× faster |
| 3D vector component-wise multiplication | pre-existing rows | 262.4 | 149.9 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,412.0 | 806.5 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,412.0 | 806.5 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,117.0 | 1,209.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,412.0 | 806.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,412.0 | 806.0 | 1.75× faster |
| trunc | 1,024 elements | 395.7 | 225.6 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,081.5 | 5,746.0 | 1.75× faster |
| fmax | 1,024 elements | 464.6 | 264.8 | 1.75× faster |
| fmin | 1,024 elements | 464.6 | 264.8 | 1.75× faster |
| where(condition): 1d | 512 elements | 1,089.1 | 620.2 | 1.76× faster |
| integer operator.multiply | 1,024 elements, int64 | 606.3 | 344.6 | 1.76× faster |
| integer operator.subtract | 1,024 elements, int64 | 479.0 | 271.8 | 1.76× faster |
| Output reuse: less equal | 512 × 3, float64 | 628.1 | 356.1 | 1.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,024.0 | 1,714.0 | 1.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,024.0 | 1,714.0 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,025.0 | 1,714.0 | 1.76× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,024.0 | 1,713.0 | 1.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,980.0 | 5,646.0 | 1.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,980.0 | 5,646.0 | 1.77× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,125.0 | 1,764.5 | 1.77× faster |
| integer remainder | 1,024 elements, int64 | 1,561.0 | 881.3 | 1.77× faster |
| Output reuse: multiply | 8 × 3, float64 | 385.8 | 217.6 | 1.77× faster |
| Output reuse: floor divide | 8 × 3, float64 | 464.9 | 262.1 | 1.77× faster |
| operator.left shift | 1,024 elements | 531.7 | 299.5 | 1.78× faster |
| square | 1,024 elements | 388.3 | 218.7 | 1.78× faster |
| fabs | 3 elements | 236.0 | 132.9 | 1.78× faster |
| 2D vector addition | pre-existing rows | 267.5 | 150.6 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,613.0 | 908.0 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,613.0 | 908.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,613.5 | 908.0 | 1.78× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,613.0 | 907.5 | 1.78× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,613.0 | 907.0 | 1.78× faster |
| frombuffer.writable | 3 elements | 183.9 | 103.4 | 1.78× faster |
| Output reuse: cos | 8 × 3, float64 | 405.5 | 227.5 | 1.78× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,260.5 | 705.5 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,521.0 | 1,411.0 | 1.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,728.0 | 5,444.0 | 1.79× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,896.0 | 6,654.0 | 1.79× faster |
| trunc | 3 elements | 239.5 | 133.9 | 1.79× faster |
| Output reuse: abs | 8 × 3, float64 | 336.3 | 188.0 | 1.79× faster |
| integer maximum | 1,024 elements, int64 | 420.6 | 235.1 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,243.0 | 2,923.0 | 1.79× faster |
| ndim | 1,024 elements | 160.2 | 89.3 | 1.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,075.0 | 1,714.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,982.0 | 2,218.0 | 1.80× faster |
| signbit | 1,024 elements | 331.3 | 184.5 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,891.0 | 2,722.5 | 1.80× faster |
| fmin.different | 1,024 elements | 418.5 | 232.6 | 1.80× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,445.0 | 3,026.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,537.0 | 2,521.0 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,723.0 | 1,513.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,723.0 | 1,513.0 | 1.80× faster |
| logical xor | 3 elements | 243.0 | 134.9 | 1.80× faster |
| log1p | 1,024 elements | 4,992.6 | 2,770.5 | 1.80× faster |
| floor | 1,024 elements | 372.8 | 206.6 | 1.80× faster |
| Output reuse: less | 512 × 3, float64 | 642.9 | 356.1 | 1.81× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,462.0 | 807.0 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,923.0 | 1,613.0 | 1.81× faster |
| arcsinh | 1,024 elements | 6,529.9 | 3,601.1 | 1.81× faster |
| fmin | 3 elements | 265.3 | 146.3 | 1.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,462.0 | 806.0 | 1.81× faster |
| arctan2 | 3 elements | 255.9 | 141.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,032.0 | 2,218.0 | 1.82× faster |
| logical and | 1,024 elements | 747.9 | 411.2 | 1.82× faster |
| ndim | 3 elements | 160.7 | 88.3 | 1.82× faster |
| Output reuse: negative | 512 × 3, float64 | 504.5 | 276.9 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,125.0 | 1,714.0 | 1.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,125.0 | 1,714.0 | 1.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,125.0 | 1,714.0 | 1.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,125.0 | 1,714.0 | 1.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,125.0 | 1,714.0 | 1.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,125.0 | 1,713.5 | 1.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,125.0 | 1,713.0 | 1.82× faster |
| Output reuse: clip | 512 × 3, float64 | 1,805.1 | 989.2 | 1.82× faster |
| frombuffer | 3 elements | 187.9 | 102.9 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,589.6 | 2,512.4 | 1.83× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,795.0 | 6,452.0 | 1.83× faster |
| operator.right shift | 1,024 elements | 581.4 | 317.7 | 1.83× faster |
| in-place right shift | 3 elements | 1,088.0 | 594.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,217.5 | 1,210.0 | 1.83× faster |
| in-place floor divide | 1,024 elements | 2,176.0 | 1,187.0 | 1.83× faster |
| in-place left shift | 3 elements | 1,088.0 | 593.5 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,109.5 | 605.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,110.0 | 605.0 | 1.83× faster |
| in-place bitwise or | 3 elements | 1,088.0 | 593.0 | 1.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,617.0 | 7,964.0 | 1.84× faster |
| true divide | 3 elements | 236.4 | 128.8 | 1.84× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,601.0 | 6,855.0 | 1.84× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,502.5 | 816.8 | 1.84× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.6 | 217.6 | 1.84× faster |
| divide | 3 elements | 235.5 | 127.9 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,528.0 | 1,915.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,528.0 | 1,915.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,528.0 | 1,915.0 | 1.84× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,420.0 | 1,311.0 | 1.85× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,420.0 | 1,311.0 | 1.85× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.5 | 464.9 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.5 | 464.9 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 5,776.6 | 3,115.8 | 1.85× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,162.4 | 3,323.5 | 1.85× faster |
| in-place right shift | 1,024 elements | 1,286.0 | 693.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,621.0 | 1,412.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,311.0 | 706.0 | 1.86× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,932.0 | 2,117.0 | 1.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,179.3 | 15,145.9 | 1.86× faster |
| integer true divide | 1,024 elements, int64 | 1,161.1 | 623.8 | 1.86× faster |
| square | 3 elements | 239.0 | 128.4 | 1.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,089.1 | 584.9 | 1.86× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,066.5 | 1,109.0 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,863.6 | 4,218.7 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,089.5 | 5,948.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,823.0 | 1,512.0 | 1.87× faster |
| indices | 32 × 32 | 2,298.9 | 1,230.8 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,579.0 | 1,916.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,493.0 | 6,149.5 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 870.4 | 464.9 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.4 | 464.9 | 1.87× faster |
| integer floor divide | 3 elements, int64 | 206.7 | 110.4 | 1.87× faster |
| copysign | 3 elements | 261.8 | 139.8 | 1.87× faster |
| fmax | 3 elements | 270.3 | 144.3 | 1.87× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,512.0 | 807.0 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,512.0 | 807.0 | 1.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,512.5 | 807.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,024.0 | 1,613.0 | 1.87× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,024.0 | 1,613.0 | 1.87× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,513.0 | 807.0 | 1.87× faster |
| arange | 3 elements | 270.8 | 144.4 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,787.0 | 5,747.0 | 1.88× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,125.0 | 1,663.0 | 1.88× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,125.0 | 1,663.0 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,125.0 | 1,663.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,190.0 | 5,948.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,226.0 | 1,714.0 | 1.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,226.0 | 1,714.0 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,226.0 | 1,714.0 | 1.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,226.0 | 1,714.0 | 1.88× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,226.0 | 1,714.0 | 1.88× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,226.0 | 1,713.5 | 1.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,226.0 | 1,713.0 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,226.0 | 1,713.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,226.0 | 1,713.0 | 1.88× faster |
| Array method: astype | 3 elements | 215.7 | 114.4 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,837.0 | 5,746.0 | 1.89× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 662.7 | 351.1 | 1.89× faster |
| logical or | 3 elements | 243.5 | 129.0 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,714.0 | 908.0 | 1.89× faster |
| sinh | 3 elements | 251.9 | 133.4 | 1.89× faster |
| arcsin | 1,024 elements | 4,014.7 | 2,125.9 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,428.0 | 1,815.0 | 1.89× faster |
| arcsinh | 3 elements | 252.9 | 133.9 | 1.89× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.5 | 455.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,686.0 | 5,645.0 | 1.89× faster |
| exp | 1,024 elements | 3,149.4 | 1,663.2 | 1.89× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,236.4 | 652.9 | 1.89× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,016.3 | 15,322.3 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,630.0 | 1,916.0 | 1.89× faster |
| integer power | 1,024 elements, int64 | 1,324.4 | 697.7 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,291.0 | 5,948.0 | 1.90× faster |
| integer operator.power | 1,024 elements, int64 | 1,345.1 | 708.1 | 1.90× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,915.0 | 1,008.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,747.0 | 3,025.0 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 1,324.5 | 697.0 | 1.90× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,493.0 | 6,048.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,974.0 | 1,563.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,140.0 | 5,847.0 | 1.91× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,198.0 | 6,401.5 | 1.91× faster |
| rint | 1,024 elements | 389.3 | 204.3 | 1.91× faster |
| bincount | 1,024 elements | 1,211.5 | 635.7 | 1.91× faster |
| integer divmod | 3 elements, int64 | 531.1 | 278.6 | 1.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,075.0 | 1,613.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,234.0 | 2,218.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 415.4 | 217.6 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,644.0 | 6,099.0 | 1.91× faster |
| log2 | 3 elements | 226.6 | 118.5 | 1.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,318.5 | 1,210.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,319.0 | 1,210.0 | 1.92× faster |
| atleast 2d | 1,024 elements | 376.9 | 195.9 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,803.5 | 6,653.0 | 1.92× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,361.0 | 706.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,722.0 | 1,411.0 | 1.93× faster |
| abs | 1,024 elements | 364.2 | 188.7 | 1.93× faster |
| hypot | 3 elements | 242.2 | 125.3 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 593.5 | 306.7 | 1.94× faster |
| ceil | 3 elements | 218.5 | 112.8 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,613.0 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,125.5 | 1,613.0 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,326.0 | 1,714.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,327.0 | 1,714.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,327.0 | 1,713.0 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,428.0 | 1,764.0 | 1.94× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,384.8 | 712.2 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,529.0 | 1,814.0 | 1.95× faster |
| minimum | 3 elements | 243.6 | 125.2 | 1.95× faster |
| sin out | 8 elements | 363.0 | 186.5 | 1.95× faster |
| exp | 3 elements | 240.5 | 123.5 | 1.95× faster |
| logical and | 3 elements | 244.1 | 125.3 | 1.95× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,931.0 | 2,016.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,795.0 | 6,049.0 | 1.95× faster |
| rint | 3 elements | 239.0 | 122.5 | 1.95× faster |
| random.uniform | 1,024 elements | 4,743.8 | 2,427.6 | 1.95× faster |
| integer negative | 1,024 elements, int64 | 358.0 | 183.2 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,335.0 | 2,218.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,335.0 | 2,218.0 | 1.95× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,369.0 | 1,210.0 | 1.96× faster |
| Array method: max | 1,024 elements | 442.8 | 225.8 | 1.96× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 524.3 | 267.1 | 1.96× faster |
| integer add | 1,024 elements, int64 | 451.1 | 229.6 | 1.96× faster |
| linalg.norm | 1,024 elements | 1,124.7 | 572.2 | 1.97× faster |
| floor | 3 elements | 218.6 | 111.2 | 1.97× faster |
| maximum | 3 elements | 239.4 | 121.7 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 603.4 | 306.7 | 1.97× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,176.5 | 1,614.0 | 1.97× faster |
| expm1 | 3 elements | 239.5 | 121.5 | 1.97× faster |
| Output reuse: round | 8 × 3, float64 | 682.5 | 346.2 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,543.0 | 5,847.0 | 1.97× faster |
| negative | 1,024 elements | 373.0 | 188.9 | 1.97× faster |
| Output reuse: right shift | 512 × 3, int64 | 821.0 | 415.5 | 1.98× faster |
| diagonal | 32 × 32 | 498.9 | 252.4 | 1.98× faster |
| integer power | 3 elements, int64 | 229.4 | 115.7 | 1.98× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,294.8 | 1,157.3 | 1.98× faster |
| isfinite | 3 elements | 228.1 | 115.0 | 1.98× faster |
| integer pow | 3 elements, int64 | 230.5 | 116.1 | 1.99× faster |
| log10 | 3 elements | 246.5 | 124.0 | 1.99× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,599.4 | 15,367.7 | 1.99× faster |
| left shift | 3 elements | 240.6 | 120.8 | 1.99× faster |
| isinf | 3 elements | 226.6 | 113.6 | 1.99× faster |
| bitwise xor | 3 elements | 239.8 | 120.2 | 2.00× faster |
| arctan | 3 elements | 235.5 | 118.0 | 2.00× faster |
| bitwise or | 3 elements | 239.7 | 120.1 | 2.00× faster |
| isnan | 3 elements | 206.8 | 103.6 | 2.00× faster |
| integer less | 3 elements, int64 | 230.2 | 115.3 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,384.0 | 693.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,822.0 | 1,412.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,815.0 | 908.0 | 2.00× faster |
| integer equal | 3 elements, int64 | 231.7 | 115.9 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,621.0 | 1,311.0 | 2.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,621.0 | 1,311.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,931.0 | 1,966.0 | 2.00× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,097.0 | 6,049.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,097.5 | 6,049.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,823.0 | 1,411.5 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,016.0 | 1,008.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,016.0 | 1,008.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,218.0 | 1,109.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,629.0 | 1,814.5 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,016.0 | 1,008.0 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,016.0 | 1,008.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,226.0 | 1,613.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,226.0 | 1,613.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,024.0 | 1,512.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,032.0 | 2,016.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,210.0 | 605.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,412.0 | 706.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,016.5 | 1,008.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,823.0 | 1,411.0 | 2.00× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,173.3 | 5,084.2 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,815.0 | 907.0 | 2.00× faster |
| log1p | 3 elements | 245.5 | 122.5 | 2.00× faster |
| right shift | 3 elements | 238.4 | 118.9 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,271.0 | 10,585.5 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,601.0 | 6,250.0 | 2.02× faster |
| integer not equal | 3 elements, int64 | 234.3 | 116.2 | 2.02× faster |
| normalize | 1,024 elements | 1,796.5 | 890.2 | 2.02× faster |
| copy | 1,024 elements | 457.2 | 226.1 | 2.02× faster |
| sin | 3 elements | 214.2 | 105.8 | 2.02× faster |
| arcsin | 3 elements | 246.0 | 121.5 | 2.02× faster |
| integer operator.negative | 1,024 elements, int64 | 368.1 | 181.6 | 2.03× faster |
| arccos | 3 elements | 209.9 | 103.2 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,872.5 | 1,412.0 | 2.03× faster |
| equal | 3 elements | 243.9 | 119.8 | 2.04× faster |
| integer greater | 3 elements, int64 | 234.1 | 114.9 | 2.04× faster |
| greater | 3 elements | 244.3 | 119.9 | 2.04× faster |
| integer less equal | 3 elements, int64 | 232.9 | 114.3 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,887.5 | 5,343.0 | 2.04× faster |
| log | 3 elements | 242.5 | 119.0 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,344.0 | 2,622.0 | 2.04× faster |
| integer divide | 1,024 elements, int64 | 1,166.6 | 572.3 | 2.04× faster |
| greater equal | 3 elements | 246.2 | 120.7 | 2.04× faster |
| not equal | 3 elements | 247.3 | 121.1 | 2.04× faster |
| cos | 3 elements | 218.9 | 107.1 | 2.04× faster |
| less | 3 elements | 245.5 | 120.1 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,013.0 | 6,855.0 | 2.04× faster |
| integer multiply | 3 elements, int64 | 231.2 | 113.1 | 2.04× faster |
| Array method: min | 1,024 elements | 454.7 | 222.4 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,073.0 | 4,436.0 | 2.05× faster |
| signbit | 3 elements | 232.6 | 113.6 | 2.05× faster |
| tan | 3 elements | 219.6 | 107.2 | 2.05× faster |
| logical or | 1,024 elements | 751.8 | 366.9 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,601.0 | 6,149.0 | 2.05× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,067.0 | 1,008.0 | 2.05× faster |
| absolute | 1,024 elements | 361.7 | 176.3 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,931.0 | 1,915.0 | 2.05× faster |
| less equal | 3 elements | 248.8 | 121.2 | 2.05× faster |
| Output reuse: take | 512 × 3, float64 | 2,052.6 | 999.0 | 2.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,501.9 | 15,327.4 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,730.0 | 1,814.5 | 2.06× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,866.0 | 907.5 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,529.0 | 1,714.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,530.0 | 1,714.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,192.0 | 2,520.0 | 2.06× faster |
| integer greater equal | 3 elements, int64 | 235.5 | 114.3 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,328.0 | 1,614.0 | 2.06× faster |
| Output reuse: equal | 512 × 3, float64 | 633.0 | 306.7 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,226.0 | 1,562.5 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,125.0 | 1,512.5 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,125.0 | 1,512.0 | 2.07× faster |
| integer remainder | 3 elements, int64 | 230.0 | 111.2 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,024.0 | 1,462.0 | 2.07× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,189.2 | 574.9 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,923.0 | 1,411.0 | 2.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,031.0 | 4,839.0 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,722.5 | 1,311.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,722.0 | 1,310.0 | 2.08× faster |
| isscalar | 1,024 elements | 527.1 | 253.4 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,520.5 | 1,210.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.5 | 5,998.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,400.0 | 5,948.0 | 2.08× faster |
| Output reuse: vecdot | 8 × 3, float64 | 598.4 | 286.8 | 2.09× faster |
| 3D vector component-wise division | pre-existing rows | 258.3 | 123.6 | 2.09× faster |
| integer mod | 3 elements, int64 | 231.6 | 110.8 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,318.5 | 1,109.0 | 2.09× faster |
| Output reuse: subtract | 8 × 3, float64 | 455.0 | 217.6 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,319.0 | 1,109.0 | 2.09× faster |
| expm1 | 1,024 elements | 3,751.9 | 1,793.6 | 2.09× faster |
| integer add | 3 elements, int64 | 232.0 | 110.9 | 2.09× faster |
| 2D vector component-wise division | pre-existing rows | 256.4 | 122.5 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,871.5 | 4,234.0 | 2.10× faster |
| integer subtract | 3 elements, int64 | 232.4 | 110.6 | 2.10× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,016.5 | 958.0 | 2.10× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,017.0 | 958.0 | 2.11× faster |
| isscalar | 3 elements | 525.6 | 249.4 | 2.11× faster |
| logical not | 1,024 elements | 674.3 | 319.9 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,915.0 | 908.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,915.0 | 908.0 | 2.11× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,801.3 | 2,749.8 | 2.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,915.5 | 907.5 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,915.0 | 907.0 | 2.11× faster |
| copy | 3 elements | 299.5 | 141.8 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 907.0 | 2.11× faster |
| size | 1,024 elements | 196.9 | 93.2 | 2.11× faster |
| fmin.different | 3 elements | 238.0 | 112.6 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,629.0 | 1,714.0 | 2.12× faster |
| integer minimum | 3 elements, int64 | 232.6 | 109.8 | 2.12× faster |
| integer negative | 3 elements, int64 | 208.0 | 97.9 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,715.0 | 807.0 | 2.13× faster |
| frombuffer | 1,024 elements | 218.7 | 102.9 | 2.13× faster |
| size | 3 elements | 199.3 | 93.7 | 2.13× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,795.0 | 5,545.0 | 2.13× faster |
| interp.periodic | 1,024 elements | 24,373.0 | 11,445.1 | 2.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,083.0 | 1,915.0 | 2.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,225.5 | 1,512.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,226.0 | 1,512.0 | 2.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,226.0 | 1,512.0 | 2.13× faster |
| tan | 1,024 elements | 4,381.5 | 2,053.2 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,190.5 | 5,243.0 | 2.13× faster |
| integer operator.add | 1,024 elements, int64 | 490.4 | 229.7 | 2.13× faster |
| operator.xor | 3 elements | 257.0 | 120.0 | 2.14× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,513.0 | 706.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,025.0 | 1,411.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,384.0 | 4,839.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,335.0 | 2,016.0 | 2.15× faster |
| logical not | 3 elements | 219.7 | 102.1 | 2.15× faster |
| in-place left shift | 1,024 elements | 1,384.0 | 643.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,823.0 | 1,311.0 | 2.15× faster |
| squeeze | 1 × 16 × 64 | 233.1 | 108.1 | 2.16× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,562.9 | 3,041.5 | 2.16× faster |
| Output reuse: remainder | 8 × 3, float64 | 534.1 | 247.3 | 2.16× faster |
| bitwise invert | 3 elements | 212.4 | 98.3 | 2.16× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 356.9 | 165.0 | 2.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,621.0 | 1,210.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,621.0 | 1,210.0 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,621.0 | 1,210.0 | 2.17× faster |
| Output reuse: fmin | 8 × 3, float64 | 385.8 | 178.1 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,932.0 | 1,815.0 | 2.17× faster |
| integer positive | 3 elements, int64 | 206.7 | 95.4 | 2.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 385.8 | 178.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,621.5 | 1,209.5 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,621.0 | 1,209.0 | 2.17× faster |
| sign | 3 elements | 219.2 | 101.1 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,621.5 | 1,209.0 | 2.17× faster |
| bitwise not | 3 elements | 214.1 | 98.7 | 2.17× faster |
| integer maximum | 3 elements, int64 | 233.0 | 107.4 | 2.17× faster |
| column stack | 1,024 elements | 1,647.8 | 758.7 | 2.17× faster |
| positive | 3 elements | 216.7 | 99.7 | 2.17× faster |
| operator.floordiv | 3 elements | 261.7 | 120.3 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,730.0 | 1,713.5 | 2.18× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,036.6 | 1,394.7 | 2.18× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,075.0 | 1,411.0 | 2.18× faster |
| unique: return counts | 512 elements | 7,285.6 | 3,327.7 | 2.19× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,274.5 | 4,234.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,873.0 | 1,311.0 | 2.19× faster |
| invert | 3 elements | 214.4 | 97.8 | 2.19× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,218.0 | 1,008.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,218.0 | 1,008.0 | 2.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,218.0 | 1,008.0 | 2.20× faster |
| operator.right shift | 3 elements | 265.4 | 120.6 | 2.20× faster |
| integer operator.equal | 3 elements, int64 | 256.8 | 116.5 | 2.20× faster |
| operator.left shift | 3 elements | 265.1 | 120.1 | 2.21× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,671.0 | 1,210.0 | 2.21× faster |
| Output reuse: left shift | 8 × 3, int64 | 524.3 | 237.4 | 2.21× faster |
| Output reuse: not equal | 512 × 3, float64 | 677.5 | 306.6 | 2.21× faster |
| absolute | 3 elements | 201.0 | 90.9 | 2.21× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 415.5 | 187.9 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,484.0 | 4,738.5 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,680.0 | 1,663.0 | 2.21× faster |
| integer operator.not equal | 3 elements, int64 | 256.8 | 115.9 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,675.0 | 9,779.0 | 2.22× faster |
| integer operator.greater | 3 elements, int64 | 260.9 | 117.7 | 2.22× faster |
| Array protocol: pickle | 3 int64 elements | 3,866.2 | 1,743.8 | 2.22× faster |
| Output reuse: stack | 512 × 3, float64 | 4,698.4 | 2,116.8 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,190.0 | 5,040.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,016.0 | 908.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,016.0 | 908.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,016.0 | 908.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,016.5 | 908.0 | 2.22× faster |
| integer operator.less equal | 3 elements, int64 | 257.3 | 115.8 | 2.22× faster |
| Output reuse: invert | 512 × 3, int64 | 593.5 | 267.1 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,016.5 | 907.5 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,017.0 | 907.5 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,016.0 | 907.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,016.0 | 907.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,016.5 | 907.0 | 2.22× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,364.1 | 1,063.3 | 2.22× faster |
| integer operator.greater equal | 3 elements, int64 | 258.3 | 116.0 | 2.23× faster |
| sqrt | 3 elements | 211.1 | 94.7 | 2.23× faster |
| integer operator.power | 3 elements, int64 | 258.7 | 116.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,925.0 | 1,311.0 | 2.23× faster |
| atleast 2d | 3 elements | 375.9 | 168.1 | 2.24× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.0 | 116.7 | 2.24× faster |
| integer operator.absolute | 3 elements, int64 | 206.3 | 92.2 | 2.24× faster |
| Output reuse: positive | 512 × 3, float64 | 732.0 | 326.4 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 259.5 | 115.7 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.3 | 116.5 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,182.0 | 4,537.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,721.0 | 1,210.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,815.0 | 807.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,175.0 | 1,411.5 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,722.0 | 1,210.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,629.0 | 1,613.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,629.0 | 1,613.0 | 2.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,268.0 | 1,008.0 | 2.25× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,759.0 | 8,771.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.5 | 5,545.0 | 2.25× faster |
| integer absolute | 3 elements, int64 | 210.4 | 93.2 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,334.5 | 1,916.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,335.0 | 1,916.0 | 2.26× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 425.3 | 187.9 | 2.26× faster |
| negative | 3 elements | 218.3 | 96.3 | 2.27× faster |
| Arguments: tobytes order | 512 × 3, float64 | 830.9 | 366.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,520.0 | 1,109.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,521.0 | 1,109.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,521.0 | 1,109.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,082.0 | 4,435.0 | 2.27× faster |
| integer abs | 3 elements, int64 | 211.6 | 93.0 | 2.28× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,327.0 | 1,462.0 | 2.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,067.0 | 908.0 | 2.28× faster |
| Output reuse: minimum | 8 × 3, float64 | 405.5 | 178.1 | 2.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,067.0 | 907.0 | 2.28× faster |
| diagonal | 1 × 3 | 509.3 | 223.2 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 5,489.7 | 2,403.6 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,226.0 | 1,411.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,226.0 | 1,411.0 | 2.29× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,517.4 | 3,284.0 | 2.29× faster |
| integer operator.multiply | 3 elements, int64 | 256.3 | 111.9 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 423.7 | 184.4 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,318.0 | 1,008.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,318.0 | 1,008.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,318.0 | 1,008.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,318.5 | 1,008.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,319.0 | 1,008.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,797.5 | 2,520.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,319.0 | 1,008.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,319.0 | 1,008.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,319.0 | 1,008.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,319.0 | 1,008.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,319.0 | 1,008.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,671.5 | 1,159.0 | 2.31× faster |
| Output reuse: left shift | 512 × 3, int64 | 821.0 | 356.1 | 2.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,024.0 | 1,311.0 | 2.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,025.0 | 1,311.0 | 2.31× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,849.7 | 801.2 | 2.31× faster |
| integer operator.positive | 3 elements, int64 | 224.6 | 97.2 | 2.31× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,533.1 | 662.7 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 254.3 | 109.9 | 2.31× faster |
| empty like | 3 elements | 215.7 | 93.2 | 2.31× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,217.5 | 958.0 | 2.31× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,845.9 | 4,678.7 | 2.32× faster |
| bitwise not | 1,024 elements | 438.5 | 188.6 | 2.33× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 963.0 | 413.4 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,117.0 | 908.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,117.0 | 907.5 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,646.0 | 2,419.5 | 2.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,117.0 | 907.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,117.0 | 907.0 | 2.33× faster |
| bitwise invert | 1,024 elements | 441.3 | 188.6 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 217.8 | 92.8 | 2.35× faster |
| 3D vector unary plus | pre-existing rows | 231.5 | 98.6 | 2.35× faster |
| 2D vector unary plus | pre-existing rows | 230.4 | 98.1 | 2.35× faster |
| integer operator.positive | 1,024 elements, int64 | 431.5 | 183.7 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,738.5 | 2,016.0 | 2.35× faster |
| Output reuse: less equal | 8 × 3, float64 | 395.7 | 168.2 | 2.35× faster |
| Output reuse: greater | 8 × 3, float64 | 395.7 | 168.2 | 2.35× faster |
| integer operator.subtract | 3 elements, int64 | 258.9 | 109.9 | 2.36× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,326.5 | 1,412.0 | 2.36× faster |
| integer operator.add | 3 elements, int64 | 258.9 | 109.8 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,394.8 | 2,710.2 | 2.36× faster |
| 2D vector absolute value | pre-existing rows | 217.7 | 92.2 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,621.5 | 1,109.0 | 2.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,557.0 | 8,266.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,268.0 | 958.0 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 445.1 | 188.0 | 2.37× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,078.1 | 455.0 | 2.37× faster |
| integer operator.invert | 3 elements, int64 | 227.1 | 95.8 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,915.5 | 807.0 | 2.37× faster |
| copysign | 1,024 elements | 710.1 | 299.0 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,831.0 | 1,613.0 | 2.38× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,533.0 | 6,956.0 | 2.38× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,058.4 | 445.1 | 2.38× faster |
| result type | 3 elements | 164.1 | 69.0 | 2.38× faster |
| result type | 1,024 elements | 164.0 | 68.9 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,039.5 | 4,637.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,083.0 | 1,714.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,125.0 | 1,311.0 | 2.38× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,067.2 | 867.2 | 2.38× faster |
| invert | 1,024 elements | 449.2 | 188.4 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,125.0 | 1,310.0 | 2.39× faster |
| integer operator.invert | 1,024 elements, int64 | 446.3 | 186.9 | 2.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,167.0 | 907.0 | 2.39× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,572.8 | 657.7 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,636.0 | 4,436.0 | 2.40× faster |
| integer absolute | 1,024 elements, int64 | 433.9 | 180.9 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,629.0 | 1,512.5 | 2.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,419.0 | 1,008.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,629.0 | 1,512.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,629.0 | 1,512.0 | 2.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,419.5 | 1,008.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,420.0 | 1,008.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,420.0 | 1,008.0 | 2.40× faster |
| Output reuse: power | 512 × 3, float64 | 10,024.9 | 4,174.1 | 2.40× faster |
| Array method: max | 3 elements | 351.2 | 145.8 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,671.5 | 1,109.0 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,672.0 | 1,109.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,904.0 | 5,343.0 | 2.42× faster |
| integer operator.absolute | 1,024 elements, int64 | 429.9 | 178.0 | 2.42× faster |
| integer operator.negative | 3 elements, int64 | 229.7 | 95.1 | 2.42× faster |
| log10 | 1,024 elements | 5,163.7 | 2,136.3 | 2.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,318.0 | 958.0 | 2.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,318.0 | 958.0 | 2.42× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,318.0 | 958.0 | 2.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,319.0 | 958.0 | 2.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,176.0 | 1,311.0 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,282.0 | 4,234.0 | 2.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,250.0 | 2,571.0 | 2.43× faster |
| integer abs | 1,024 elements, int64 | 437.3 | 179.7 | 2.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,104.1 | 453.7 | 2.43× faster |
| abs | 3 elements | 227.4 | 93.4 | 2.43× faster |
| Output reuse: power | 8 × 3, float64 | 603.4 | 247.3 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,217.5 | 908.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,218.0 | 908.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,218.0 | 908.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,218.0 | 908.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,218.0 | 908.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,218.0 | 908.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,218.0 | 908.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,218.0 | 908.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,218.0 | 908.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,218.0 | 908.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,217.5 | 907.5 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,218.0 | 907.5 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,218.0 | 907.5 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,435.0 | 1,814.5 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,218.5 | 907.5 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,217.5 | 907.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,217.5 | 907.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,218.0 | 907.0 | 2.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,218.0 | 907.0 | 2.45× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,218.0 | 907.0 | 2.45× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,218.0 | 907.0 | 2.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,218.0 | 907.0 | 2.45× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,218.0 | 907.0 | 2.45× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,218.5 | 907.0 | 2.45× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 187.9 | 2.45× faster |
| arccos | 1,024 elements | 4,350.4 | 1,771.2 | 2.46× faster |
| vstack | 1,024 elements | 1,569.0 | 638.7 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,652.0 | 5,141.5 | 2.46× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,227.0 | 1,311.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,452.0 | 2,621.0 | 2.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,226.0 | 1,310.5 | 2.46× faster |
| shape | 3 elements | 182.0 | 73.9 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 8,468.0 | 3,428.0 | 2.47× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,476.5 | 3,831.0 | 2.47× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,551.0 | 1,434.2 | 2.48× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,127.6 | 455.0 | 2.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,998.0 | 2,420.0 | 2.48× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,976.5 | 796.7 | 2.48× faster |
| Output reuse: fmax | 8 × 3, float64 | 455.0 | 183.0 | 2.49× faster |
| empty like | 1,024 elements | 225.1 | 90.3 | 2.49× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,268.0 | 908.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,016.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,016.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,016.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,016.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,024.0 | 1,210.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,024.5 | 1,210.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,276.0 | 1,310.5 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,602.0 | 5,041.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,553.0 | 2,621.0 | 2.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,553.0 | 2,621.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,089.0 | 4,435.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,268.0 | 907.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,528.5 | 1,411.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,521.0 | 1,008.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,016.0 | 806.0 | 2.50× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,226.6 | 489.6 | 2.51× faster |
| Arguments: interp period | 512 elements | 8,279.0 | 3,303.8 | 2.51× faster |
| bool | scalar 3 | 186.5 | 74.4 | 2.51× faster |
| shape | 1,024 elements | 183.0 | 72.9 | 2.51× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,038.6 | 413.5 | 2.51× faster |
| bool | scalar 1,024 | 187.4 | 74.4 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,091.0 | 2,016.0 | 2.53× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 474.8 | 187.9 | 2.53× faster |
| Array method: min | 3 elements | 354.6 | 140.2 | 2.53× faster |
| int64 | scalar 3 | 187.0 | 73.9 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,831.0 | 1,512.0 | 2.53× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,075.0 | 1,210.0 | 2.54× faster |
| repeat | 1,024 elements | 1,825.4 | 717.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,823.0 | 1,109.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,318.0 | 908.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,318.0 | 908.0 | 2.55× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,318.0 | 908.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,318.5 | 908.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,319.0 | 908.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,319.0 | 908.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,319.0 | 908.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,319.0 | 908.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,319.0 | 908.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,319.0 | 908.0 | 2.55× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,319.0 | 908.0 | 2.55× faster |
| 3D vector negation | pre-existing rows | 237.3 | 92.9 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,319.0 | 907.5 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,319.0 | 907.5 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,319.0 | 907.5 | 2.56× faster |
| Arguments: index tuple | 512 × 3, float64 | 910.0 | 356.1 | 2.56× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,137.5 | 445.1 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,318.5 | 907.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,319.0 | 907.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,319.0 | 907.0 | 2.56× faster |
| Output reuse: hypot | 8 × 3, float64 | 544.0 | 212.7 | 2.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,452.0 | 2,520.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,067.0 | 807.0 | 2.56× faster |
| column stack | 3 elements | 1,104.8 | 429.4 | 2.57× faster |
| unravel index | 3 elements | 502.3 | 194.9 | 2.58× faster |
| Arguments: index tuple | 8 × 3, float64 | 919.9 | 356.1 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,125.0 | 1,209.0 | 2.58× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,811.5 | 5,343.0 | 2.58× faster |
| 2D vector negation | pre-existing rows | 238.8 | 92.3 | 2.59× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,905.8 | 736.1 | 2.59× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,248.7 | 867.2 | 2.59× faster |
| Array method: prod | 3 elements | 441.9 | 170.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,931.0 | 1,512.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,621.0 | 1,008.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,621.5 | 1,008.0 | 2.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,301.0 | 2,419.0 | 2.60× faster |
| unravel index | 1,024 elements | 1,774.8 | 680.4 | 2.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,369.0 | 908.0 | 2.61× faster |
| diag | 32 elements | 934.3 | 358.0 | 2.61× faster |
| array equiv | 1,024 elements | 1,264.5 | 484.5 | 2.61× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,370.0 | 908.0 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,179.7 | 1,598.3 | 2.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,831.0 | 1,462.0 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,117.0 | 807.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,117.0 | 807.0 | 2.62× faster |
| nonzero | 3 elements | 404.6 | 154.2 | 2.62× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,622.2 | 618.2 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,118.0 | 807.0 | 2.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,905.8 | 726.1 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,117.0 | 806.5 | 2.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,351.0 | 2,419.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,004.5 | 4,939.5 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,730.0 | 1,412.0 | 2.64× faster |
| around.decimals | 3 elements | 1,544.3 | 583.5 | 2.65× faster |
| array equal | 1,024 elements | 1,058.2 | 399.7 | 2.65× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,859.6 | 702.3 | 2.65× faster |
| vstack | 3 elements | 1,216.9 | 458.2 | 2.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,420.0 | 908.0 | 2.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,420.0 | 908.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,419.0 | 907.0 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 16,869.8 | 6,315.7 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,561.0 | 2,823.0 | 2.68× faster |
| round.decimals | 3 elements | 1,544.3 | 576.1 | 2.68× faster |
| sin out | 512 elements | 2,299.1 | 857.1 | 2.68× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,932.0 | 1,462.0 | 2.69× faster |
| cos | 1,024 elements | 4,242.0 | 1,576.7 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,529.0 | 1,311.0 | 2.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,334.4 | 867.2 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,528.0 | 1,310.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,528.5 | 1,310.0 | 2.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,382.0 | 3,471.9 | 2.70× faster |
| arctan2 | 1,024 elements | 8,131.8 | 3,008.6 | 2.70× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,318.5 | 857.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,319.0 | 857.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,319.0 | 857.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,915.0 | 706.0 | 2.71× faster |
| Arguments: full like shape | 8 × 3, float64 | 751.7 | 277.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,951.6 | 1,454.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,155.5 | 4,839.0 | 2.72× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,266.1 | 464.9 | 2.72× faster |
| Output reuse: stack | 8 × 3, float64 | 1,671.7 | 613.3 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 5,826.0 | 2,136.5 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,024.5 | 1,109.0 | 2.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,025.0 | 1,109.0 | 2.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,796.5 | 2,117.0 | 2.74× faster |
| reshape | 1,024 elements | 505.3 | 184.5 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,703.0 | 4,638.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,777.0 | 5,746.0 | 2.75× faster |
| operator.divmod | 3 elements | 786.7 | 286.5 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,217.5 | 807.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,218.0 | 807.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,218.0 | 807.0 | 2.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,218.0 | 807.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,218.0 | 807.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,218.0 | 807.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,218.0 | 806.5 | 2.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,218.0 | 806.5 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,218.0 | 806.5 | 2.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,436.0 | 1,613.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,218.0 | 806.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,218.0 | 806.0 | 2.75× faster |
| count nonzero | 3 elements | 222.6 | 80.8 | 2.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,401.5 | 2,319.0 | 2.76× faster |
| Output reuse: equal | 8 × 3, float64 | 464.9 | 168.2 | 2.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 464.9 | 168.2 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 464.9 | 168.2 | 2.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 464.9 | 168.2 | 2.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,629.0 | 1,310.0 | 2.77× faster |
| sin | 1,024 elements | 3,955.9 | 1,428.0 | 2.77× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,520.0 | 907.5 | 2.78× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 771.6 | 277.0 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,309.0 | 2,621.0 | 2.79× faster |
| searchsorted | 1,024 elements | 8,858.1 | 3,173.7 | 2.79× faster |
| diag | 3 elements | 728.5 | 260.3 | 2.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,936.5 | 6,049.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,823.0 | 1,008.0 | 2.80× faster |
| sinh | 1,024 elements | 6,250.2 | 2,227.5 | 2.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,653.0 | 2,369.5 | 2.81× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.8 | 103.9 | 2.81× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,268.0 | 807.0 | 2.81× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,268.0 | 807.0 | 2.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,537.0 | 1,613.0 | 2.81× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,268.0 | 806.0 | 2.81× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,470.5 | 877.3 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,125.0 | 1,109.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,125.0 | 1,109.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,125.0 | 1,109.0 | 2.82× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 771.5 | 272.0 | 2.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 534.1 | 187.9 | 2.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,730.0 | 1,311.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,730.0 | 1,311.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,730.0 | 1,311.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,730.0 | 1,311.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,730.0 | 1,310.5 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,730.0 | 1,310.5 | 2.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,730.0 | 1,310.0 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,874.0 | 1,008.0 | 2.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,329.3 | 816.8 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,762.5 | 2,722.0 | 2.85× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,897.5 | 2,067.0 | 2.85× faster |
| Output reuse: argmax | 8 × 3, float64 | 692.4 | 242.3 | 2.86× faster |
| Array method: any | 3 elements | 722.7 | 252.0 | 2.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,653.0 | 2,318.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,318.0 | 807.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,318.0 | 807.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,318.0 | 807.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,319.0 | 807.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,319.0 | 807.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,319.0 | 807.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,319.0 | 807.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,319.0 | 807.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,319.0 | 807.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,318.5 | 806.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,319.0 | 806.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,319.0 | 806.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,319.0 | 806.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,319.0 | 806.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,319.0 | 806.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,319.0 | 806.0 | 2.88× faster |
| Arguments: unique equal nan | 512 elements | 6,518.4 | 2,265.2 | 2.88× faster |
| intp | scalar 1,024 | 214.2 | 74.4 | 2.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 382.3 | 132.7 | 2.88× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,567.8 | 544.0 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,454.0 | 504.4 | 2.88× faster |
| all | 1,024 elements | 1,302.7 | 451.4 | 2.89× faster |
| int64 | scalar 1,024 | 213.7 | 73.9 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 801.2 | 277.0 | 2.89× faster |
| array equiv | 3 elements | 1,012.1 | 349.1 | 2.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,385.0 | 1,512.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,924.0 | 1,008.0 | 2.90× faster |
| nonzero | 1,024 elements | 2,141.8 | 737.9 | 2.90× faster |
| squared distance | 1,024 elements | 1,205.4 | 414.1 | 2.91× faster |
| intp | scalar 3 | 215.7 | 73.9 | 2.92× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,529.0 | 1,209.0 | 2.92× faster |
| transpose | 16 × 64 | 309.9 | 106.1 | 2.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,831.0 | 1,311.0 | 2.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,831.0 | 1,310.5 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,662.0 | 2,621.0 | 2.92× faster |
| transpose | 1 × 3 | 310.9 | 106.1 | 2.93× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,635.0 | 3,629.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,369.0 | 807.0 | 2.94× faster |
| stack | 1,024 elements | 1,807.4 | 614.9 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,970.5 | 5,091.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,099.0 | 2,067.0 | 2.95× faster |
| eye | 2 × 2 | 717.1 | 243.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,276.0 | 1,109.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,020.5 | 5,041.0 | 2.98× faster |
| divmod | 3 elements | 562.3 | 188.5 | 2.98× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,228.5 | 746.2 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,978.5 | 5,343.0 | 2.99× faster |
| eye | 32 × 32 | 986.3 | 329.8 | 2.99× faster |
| outer | 1,024 elements | 6,271.0 | 2,096.1 | 2.99× faster |
| fliplr | 1,024 elements | 255.4 | 85.3 | 2.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,653.0 | 2,218.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,956.0 | 2,319.0 | 3.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,536.0 | 1,512.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,107.5 | 2,369.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,419.0 | 806.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,180.5 | 5,343.0 | 3.03× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,738.0 | 1,563.0 | 3.03× faster |
| Arguments: index range | 8 × 3, float64 | 1,261.2 | 415.5 | 3.04× faster |
| ones | 1,024 elements | 769.8 | 253.6 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,133.0 | 1,361.0 | 3.04× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,740.2 | 7,154.8 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,359.5 | 2,420.0 | 3.04× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,966.4 | 645.4 | 3.05× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,767.7 | 1,562.8 | 3.05× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,147.4 | 375.9 | 3.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,619.0 | 2,823.0 | 3.05× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,158.0 | 705.9 | 3.06× faster |
| Array protocol: iter | 3 int64 elements | 466.7 | 152.5 | 3.06× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,167.5 | 706.0 | 3.07× faster |
| array equal | 3 elements | 816.7 | 265.8 | 3.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,730.0 | 1,210.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,553.0 | 2,117.0 | 3.10× faster |
| Array protocol: iter | 1,024 int64 elements | 21,859.2 | 7,056.1 | 3.10× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,839.8 | 593.5 | 3.10× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,385.0 | 1,412.0 | 3.11× faster |
| trace | 32 × 32 | 724.0 | 233.1 | 3.11× faster |
| Array method: sum | 1,024 elements | 510.6 | 164.1 | 3.11× faster |
| nanmin | 1,024 elements, finite/NaN | 1,763.9 | 566.8 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,186.0 | 702.3 | 3.11× faster |
| diff | 1,024 elements | 1,591.8 | 510.8 | 3.12× faster |
| trace | 1 × 3 | 717.6 | 230.1 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,520.0 | 807.0 | 3.12× faster |
| flatnonzero | 1,024 elements | 2,502.3 | 798.9 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,956.0 | 2,218.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,869.5 | 4,738.0 | 3.14× faster |
| full | 1,024 elements | 708.6 | 225.6 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,218.0 | 706.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,218.0 | 705.0 | 3.15× faster |
| matmul | 3 elements | 445.5 | 141.4 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,133.0 | 1,311.0 | 3.15× faster |
| reshape | 3 elements | 525.6 | 166.6 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,133.0 | 1,310.0 | 3.15× faster |
| positive | 1,024 elements | 595.6 | 188.4 | 3.16× faster |
| full like | 1,024 elements | 830.1 | 262.3 | 3.16× faster |
| linspace: dtype=float64 | 512 samples | 3,337.8 | 1,053.8 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.9 | 413.5 | 3.17× faster |
| random.randint | 1,024 elements | 8,614.8 | 2,714.4 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,360.0 | 2,319.0 | 3.17× faster |
| argmax | 1,024 elements | 1,016.1 | 319.8 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,528.0 | 1,109.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,528.0 | 1,109.0 | 3.18× faster |
| stack | 3 elements | 1,293.9 | 406.7 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,529.0 | 1,109.0 | 3.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,087.4 | 655.5 | 3.18× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,698.4 | 1,473.8 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,827.5 | 4,940.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,730.0 | 1,159.0 | 3.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,924.0 | 907.0 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 17,315.9 | 5,371.0 | 3.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,855.5 | 574.8 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,932.0 | 1,210.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,931.0 | 1,209.5 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,932.0 | 1,209.0 | 3.25× faster |
| sort | 3 elements, non-monotonic | 561.4 | 172.6 | 3.25× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.5 | 574.8 | 3.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,906.2 | 4,574.7 | 3.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,284.5 | 1,311.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,629.0 | 1,109.0 | 3.27× faster |
| random.rand | 3 elements | 415.5 | 126.7 | 3.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,319.0 | 706.0 | 3.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,319.0 | 706.0 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,474.5 | 4,688.0 | 3.30× faster |
| Arguments: ones like shape | 8 × 3, float64 | 751.8 | 227.5 | 3.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,335.0 | 1,310.0 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,359.0 | 2,218.0 | 3.32× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,680.0 | 1,109.0 | 3.32× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,392.7 | 1,018.8 | 3.33× faster |
| cumprod | 1,024 elements | 3,753.5 | 1,124.7 | 3.34× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 495.2 | 148.3 | 3.34× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 498.1 | 148.2 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,730.0 | 1,109.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,460.0 | 2,217.5 | 3.36× faster |
| fliplr | 3 elements | 283.6 | 84.3 | 3.36× faster |
| Arguments: searchsorted right | 512 elements | 801.2 | 237.4 | 3.37× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 505.3 | 149.7 | 3.38× faster |
| zeros like: dtype=float | 8 elements | 716.0 | 211.8 | 3.38× faster |
| Output reuse: argmin | 8 × 3, float64 | 806.1 | 237.4 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,429.0 | 1,008.5 | 3.40× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 505.5 | 148.4 | 3.41× faster |
| nanmax | 1,024 elements, finite/NaN | 1,774.3 | 520.7 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,133.0 | 1,210.0 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,133.0 | 1,210.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,133.5 | 1,210.0 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,133.0 | 1,209.5 | 3.42× faster |
| Array method: sum | 3 elements | 349.9 | 102.2 | 3.42× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,067.3 | 603.3 | 3.43× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.0 | 149.1 | 3.43× faster |
| 2D vector addition | indexed row, tuple as right operand | 503.8 | 146.5 | 3.44× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 517.8 | 150.4 | 3.44× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,875.6 | 544.6 | 3.44× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,146.4 | 623.2 | 3.44× faster |
| Array method: any | 1,024 elements | 834.0 | 242.1 | 3.44× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 498.2 | 144.5 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,956.0 | 2,016.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,956.0 | 2,016.0 | 3.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,774.7 | 514.3 | 3.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,478.5 | 1,008.0 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 517.6 | 149.8 | 3.46× faster |
| 3D vector addition | indexed row, tuple as left operand | 518.6 | 150.0 | 3.46× faster |
| Arguments: searchsorted right | 8 elements | 771.5 | 222.6 | 3.47× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 503.9 | 145.2 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,033.0 | 1,159.0 | 3.48× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,178.1 | 625.2 | 3.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,881.0 | 1,109.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,940.0 | 1,411.0 | 3.50× faster |
| Output reuse: std | 512 × 3, float64 | 16,939.1 | 4,836.9 | 3.50× faster |
| Output reuse: sum | 512 × 3, float64 | 5,751.8 | 1,642.0 | 3.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,839.8 | 524.2 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,754.0 | 1,915.5 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,097.0 | 3,428.0 | 3.53× faster |
| frombuffer.offset | 3 elements | 411.6 | 116.3 | 3.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,931.5 | 1,109.0 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,932.0 | 1,109.0 | 3.55× faster |
| ix  | 1,024 elements | 1,667.9 | 469.7 | 3.55× faster |
| frombuffer.offset | 1,024 elements | 413.0 | 116.3 | 3.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,077.2 | 584.8 | 3.55× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 526.5 | 147.7 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.3 | 145.1 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 508.2 | 141.9 | 3.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,982.0 | 1,109.0 | 3.59× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 524.5 | 146.0 | 3.59× faster |
| isneginf | 1,024 elements | 1,057.7 | 293.6 | 3.60× faster |
| moveaxis | 1 × 3 | 1,971.7 | 545.5 | 3.61× faster |
| flatnonzero | 3 elements | 756.7 | 209.3 | 3.62× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,073.3 | 296.8 | 3.62× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,400.0 | 3,427.0 | 3.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,923.0 | 806.0 | 3.63× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,923.5 | 806.0 | 3.63× faster |
| broadcast arrays | 3 elements | 915.9 | 252.4 | 3.63× faster |
| vecdot | 3 elements | 405.1 | 111.6 | 3.63× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,566.3 | 705.9 | 3.64× faster |
| linspace: dtype=int64 | 512 samples | 4,033.5 | 1,109.2 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,033.0 | 1,109.0 | 3.64× faster |
| broadcast arrays | 1,024 elements | 906.0 | 248.9 | 3.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,359.0 | 2,016.5 | 3.65× faster |
| zeros like: dtype=bool | 8 elements | 847.1 | 231.9 | 3.65× faster |
| where | 3 elements | 486.2 | 133.1 | 3.65× faster |
| moveaxis | 16 × 64 | 1,971.7 | 539.5 | 3.65× faster |
| 3D vector addition | indexed row, tuple as right operand | 523.1 | 143.1 | 3.66× faster |
| matmul | 1,024 elements | 819.8 | 224.1 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,436.0 | 1,210.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,198.0 | 3,327.0 | 3.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,305.7 | 356.0 | 3.67× faster |
| Arguments: std correction | 512 × 3, float64 | 17,107.2 | 4,663.8 | 3.67× faster |
| ix  | 3 elements | 1,659.4 | 451.5 | 3.68× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,054.5 | 1,374.9 | 3.68× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,733.1 | 1,285.9 | 3.68× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,914.2 | 4,589.6 | 3.69× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,049.5 | 1,365.0 | 3.70× faster |
| integer true divide | 3 elements, int64 | 491.7 | 132.4 | 3.71× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,573.0 | 423.5 | 3.71× faster |
| distance | 1,024 elements | 1,675.1 | 450.5 | 3.72× faster |
| broadcast shapes | 3 elements | 880.2 | 236.5 | 3.72× faster |
| deg2rad | 1,024 elements | 1,113.3 | 299.1 | 3.72× faster |
| integer divide | 3 elements, int64 | 493.5 | 132.5 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,133.0 | 1,109.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,133.0 | 1,109.0 | 3.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,133.5 | 1,109.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,133.5 | 1,109.0 | 3.73× faster |
| integer operator.matmul | 3 elements, int64 | 454.7 | 121.9 | 3.73× faster |
| diff | 3 elements | 1,337.4 | 358.0 | 3.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.0 | 111.0 | 3.74× faster |
| radians | 1,024 elements | 1,117.8 | 298.4 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,024.0 | 806.0 | 3.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 420.4 | 111.9 | 3.76× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,501.0 | 3,327.0 | 3.76× faster |
| where | 1,024 elements | 1,067.5 | 283.9 | 3.76× faster |
| broadcast shapes | 1,024 elements | 883.7 | 234.1 | 3.77× faster |
| identity | 32 × 32 | 1,347.8 | 356.1 | 3.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,724.4 | 453.8 | 3.80× faster |
| 2D vector subtraction | existing row, tuple as left operand | 423.9 | 111.5 | 3.80× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,241.4 | 326.4 | 3.80× faster |
| 2D vector addition | existing row, tuple as left operand | 423.2 | 111.1 | 3.81× faster |
| meshgrid | two 32-element vectors | 7,525.1 | 1,973.1 | 3.81× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 429.5 | 112.5 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,234.0 | 1,109.0 | 3.82× faster |
| linspace: retstep=True | 512 samples | 3,065.5 | 801.7 | 3.82× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,031.0 | 2,621.0 | 3.83× faster |
| hstack | 1,024 elements | 1,365.1 | 355.8 | 3.84× faster |
| ones like | 1,024 elements | 912.9 | 237.5 | 3.84× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,081.0 | 2,621.5 | 3.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 435.3 | 113.1 | 3.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 422.4 | 109.6 | 3.85× faster |
| 2D vector addition | existing row, tuple as right operand | 423.5 | 109.6 | 3.86× faster |
| zeros like: dtype=int | 512 elements | 897.4 | 231.9 | 3.87× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,563.0 | 403.4 | 3.87× faster |
| ravel multi index | 3 elements | 616.9 | 158.7 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,529.0 | 907.5 | 3.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,528.5 | 907.0 | 3.89× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 850.7 | 217.6 | 3.91× faster |
| rollaxis | 1 × 3 | 489.9 | 125.0 | 3.92× faster |
| 2D vector subtraction | existing row, tuple as right operand | 430.3 | 109.2 | 3.94× faster |
| Array method: all | 3 elements | 603.9 | 153.2 | 3.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 420.3 | 106.6 | 3.94× faster |
| 3D vector addition | existing row, tuple as left operand | 444.6 | 112.2 | 3.96× faster |
| zeros like: dtype=int | 8 elements | 847.1 | 211.8 | 4.00× faster |
| 3D vector subtraction | existing row, tuple as left operand | 449.9 | 112.4 | 4.00× faster |
| rollaxis | 16 × 64 | 496.9 | 124.0 | 4.01× faster |
| integer operator.true divide | 3 elements, int64 | 518.7 | 129.4 | 4.01× faster |
| operator.matmul | 3 elements | 392.7 | 97.7 | 4.02× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,825.1 | 453.8 | 4.02× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,035.7 | 999.0 | 4.04× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 437.3 | 107.9 | 4.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 448.4 | 110.4 | 4.06× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.0 | 109.9 | 4.08× faster |
| identity | 2 × 2 | 1,083.0 | 264.8 | 4.09× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,538.1 | 375.9 | 4.09× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,051.5 | 7,094.0 | 4.10× faster |
| 3D vector addition | existing row, tuple as right operand | 438.0 | 106.9 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,133.0 | 1,008.0 | 4.10× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,914.3 | 705.9 | 4.13× faster |
| Output reuse: radians | 512 × 3, float64 | 1,691.5 | 405.6 | 4.17× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,378.1 | 806.7 | 4.19× faster |
| take | 3 elements | 670.9 | 158.7 | 4.23× faster |
| Output reuse: mean | 512 × 3, float64 | 7,097.1 | 1,676.6 | 4.23× faster |
| linspace: dtype=bool | 512 samples | 3,640.3 | 857.1 | 4.25× faster |
| linspace: endpoint=False | 512 samples | 2,848.6 | 670.6 | 4.25× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,357.1 | 1,009.0 | 4.32× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,676.6 | 385.8 | 4.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,940.9 | 3,432.3 | 4.35× faster |
| unique: return index | 512 elements | 8,656.9 | 1,986.5 | 4.36× faster |
| expand dims | 3 elements | 1,158.4 | 265.8 | 4.36× faster |
| ptp | 1,024 elements | 1,509.5 | 346.1 | 4.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,434.8 | 6,060.4 | 4.36× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,384.8 | 316.5 | 4.38× faster |
| expand dims | 1,024 elements | 1,156.9 | 263.8 | 4.39× faster |
| cumsum | 1,024 elements | 3,755.9 | 850.5 | 4.42× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,535.5 | 6,670.4 | 4.43× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,948.7 | 1,562.8 | 4.45× faster |
| rad2deg | 1,024 elements | 1,106.5 | 247.0 | 4.48× faster |
| inner | 1,024 elements | 790.9 | 176.5 | 4.48× faster |
| degrees | 1,024 elements | 1,114.1 | 248.4 | 4.49× faster |
| round | 1,024 elements | 841.1 | 187.4 | 4.49× faster |
| interp | 3 elements | 515.2 | 114.5 | 4.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,961.5 | 880.3 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,678.6 | 1,038.6 | 4.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,226.2 | 6,040.2 | 4.51× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,877.5 | 1,968.4 | 4.51× faster |
| around | 1,024 elements | 902.6 | 199.3 | 4.53× faster |
| broadcast to | 1,024 elements | 1,577.4 | 348.1 | 4.53× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,133.0 | 907.0 | 4.56× faster |
| 2D vector cross product | pre-existing rows | 331.2 | 72.5 | 4.57× faster |
| vector norm: ord=1, axis=0 | 8 elements | 968.1 | 211.8 | 4.57× faster |
| broadcast to | 3 elements | 1,593.3 | 346.6 | 4.60× faster |
| zeros like: dtype=float | 512 elements | 927.7 | 201.7 | 4.60× faster |
| Output reuse: var | 512 × 3, float64 | 16,306.0 | 3,541.2 | 4.60× faster |
| dot | 1,024 elements | 728.4 | 157.6 | 4.62× faster |
| zeros like: dtype=bool | 512 elements | 897.4 | 191.6 | 4.68× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,089.0 | 231.9 | 4.70× faster |
| Arguments: var correction | 512 × 3, float64 | 16,518.7 | 3,501.5 | 4.72× faster |
| isposinf | 1,024 elements | 1,389.5 | 293.6 | 4.73× faster |
| array split | 1,024 elements | 4,299.4 | 908.0 | 4.74× faster |
| 3D vector dot product | pre-existing rows | 352.1 | 74.0 | 4.76× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,483.9 | 3,462.0 | 4.76× faster |
| Output reuse: logical xor | 8 × 3, float64 | 895.2 | 187.9 | 4.76× faster |
| repeat | 3 elements | 632.3 | 131.9 | 4.79× faster |
| argwhere | 1,024 elements | 3,235.9 | 674.5 | 4.80× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,132.8 | 443.7 | 4.81× faster |
| clip | 1,024 elements | 1,668.6 | 346.8 | 4.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,334.4 | 484.0 | 4.82× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,532.2 | 524.3 | 4.83× faster |
| dot | 3 elements | 351.5 | 72.5 | 4.85× faster |
| split | 1,024 elements | 4,794.8 | 987.3 | 4.86× faster |
| Output reuse: amax | 512 × 3, float64 | 8,368.1 | 1,716.1 | 4.88× faster |
| array split | 3 elements | 3,715.7 | 761.7 | 4.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,402.0 | 1,310.0 | 4.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,305.6 | 267.1 | 4.89× faster |
| inner | 3 elements | 453.7 | 92.7 | 4.89× faster |
| operator.matmul | 1,024 elements | 789.0 | 161.2 | 4.89× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,557.8 | 316.5 | 4.92× faster |
| squared length | 1,024 elements | 756.8 | 153.6 | 4.93× faster |
| array | 1,024 elements | 18,630.5 | 3,777.3 | 4.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,904.1 | 385.8 | 4.94× faster |
| 2D vector dot product | pre-existing rows | 356.8 | 72.2 | 4.94× faster |
| Arguments: unique options | 512 elements | 14,535.3 | 2,898.1 | 5.02× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,701.3 | 336.3 | 5.06× faster |
| meshgrid | two 3-element vectors | 6,992.0 | 1,373.6 | 5.09× faster |
| full | 3 elements | 458.2 | 89.8 | 5.10× faster |
| Output reuse: prod | 8 × 3, float64 | 1,266.1 | 247.2 | 5.12× faster |
| Output reuse: prod | 512 × 3, float64 | 4,263.2 | 830.9 | 5.13× faster |
| full like | 3 elements | 595.6 | 116.0 | 5.13× faster |
| interp.unordered | 3 elements | 502.8 | 97.7 | 5.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,250.0 | 1,210.0 | 5.17× faster |
| Output reuse: sum | 8 × 3, float64 | 1,355.2 | 262.1 | 5.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,805.0 | 1,311.0 | 5.19× faster |
| split | 3 elements | 4,312.8 | 829.1 | 5.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,314.2 | 443.7 | 5.22× faster |
| Output reuse: isneginf | 8 × 3, float64 | 880.3 | 168.2 | 5.23× faster |
| amin | 1,024 elements | 1,013.5 | 191.8 | 5.28× faster |
| amax | 1,024 elements | 1,018.0 | 192.6 | 5.29× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,048.5 | 197.8 | 5.30× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,763.8 | 1,642.0 | 5.34× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,490.7 | 463.9 | 5.37× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,151.4 | 1,325.4 | 5.40× faster |
| std | 1,024 elements | 5,734.5 | 1,058.2 | 5.42× faster |
| hstack | 3 elements | 901.6 | 164.9 | 5.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,258.5 | 1,310.0 | 5.54× faster |
| 3D vector squared length | pre-existing rows | 385.7 | 69.3 | 5.57× faster |
| squared length | 3 elements | 386.3 | 69.2 | 5.58× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,933.8 | 346.2 | 5.59× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,406.4 | 2,929.3 | 5.60× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,712.5 | 484.0 | 5.60× faster |
| Array method: mean | 3 elements | 1,406.1 | 250.5 | 5.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,359.5 | 1,311.0 | 5.61× faster |
| 2D vector squared length | pre-existing rows | 383.8 | 68.3 | 5.62× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,287.3 | 584.9 | 5.62× faster |
| determinant | 32 × 32 | 5,769.6 | 1,017.4 | 5.67× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,463.9 | 257.2 | 5.69× faster |
| argmin | 1,024 elements | 1,039.9 | 182.5 | 5.70× faster |
| interp.unordered | 1,024 elements | 35,368.3 | 6,198.6 | 5.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,351.0 | 1,109.0 | 5.73× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,331.1 | 232.0 | 5.74× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,225.0 | 1,774.8 | 5.76× faster |
| linalg.det | 32 × 32 | 5,820.9 | 1,008.3 | 5.77× faster |
| Array protocol: contains | 1,024 int64 elements | 1,196.1 | 207.1 | 5.78× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,219.9 | 1,764.7 | 5.79× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,717.5 | 468.9 | 5.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,452.5 | 1,109.0 | 5.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,709.0 | 1,835.3 | 5.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,662.0 | 1,310.0 | 5.85× faster |
| Output reuse: amin | 512 × 3, float64 | 8,407.7 | 1,434.3 | 5.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,048.5 | 178.1 | 5.89× faster |
| Array method: mean | 1,024 elements | 1,574.1 | 266.4 | 5.91× faster |
| ones | 3 elements | 544.1 | 91.9 | 5.92× faster |
| diagflat | 32 elements | 2,519.6 | 422.5 | 5.96× faster |
| ravel multi index | 1,024 elements | 3,679.0 | 614.9 | 5.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,654.0 | 1,109.0 | 6.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,732.7 | 453.7 | 6.02× faster |
| unique: return index | 8 elements | 2,858.7 | 473.9 | 6.03× faster |
| around | 3 elements | 696.4 | 115.3 | 6.04× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,806.3 | 959.5 | 6.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,616.3 | 430.3 | 6.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,754.0 | 1,109.0 | 6.09× faster |
| zeros like | 1,024 elements | 831.1 | 135.7 | 6.12× faster |
| Output reuse: amax | 8 × 3, float64 | 1,394.7 | 227.5 | 6.13× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,547.6 | 2,208.3 | 6.13× faster |
| argmax | 3 elements | 758.7 | 123.5 | 6.14× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,285.9 | 207.8 | 6.19× faster |
| linspace: dtype=float64 | 8 samples | 2,934.4 | 473.9 | 6.19× faster |
| linspace: dtype=int64 | 8 samples | 2,999.9 | 484.0 | 6.20× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,173.2 | 830.9 | 6.23× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,956.0 | 1,109.0 | 6.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,746.5 | 908.0 | 6.33× faster |
| Output reuse: all | 8 × 3, float64 | 1,315.5 | 207.7 | 6.33× faster |
| ones like | 3 elements | 722.0 | 113.6 | 6.36× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,780.4 | 276.9 | 6.43× faster |
| argmin | 3 elements | 763.2 | 118.5 | 6.44× faster |
| Output reuse: any | 8 × 3, float64 | 1,340.3 | 207.7 | 6.45× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,879.0 | 443.6 | 6.49× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,450.0 | 1,916.0 | 6.50× faster |
| linspace: retstep=True | 8 samples | 2,692.3 | 413.4 | 6.51× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,098.0 | 168.2 | 6.53× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,098.0 | 168.2 | 6.53× faster |
| linspace: dtype=bool | 8 samples | 3,115.9 | 474.0 | 6.57× faster |
| sum | 1,024 elements | 1,131.5 | 171.8 | 6.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,309.0 | 1,109.0 | 6.59× faster |
| argsort | 3 elements, non-monotonic | 845.0 | 127.4 | 6.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,359.5 | 1,109.0 | 6.64× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,150.5 | 1,211.7 | 6.73× faster |
| Output reuse: amin | 8 × 3, float64 | 1,404.6 | 207.8 | 6.76× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,404.6 | 207.7 | 6.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,561.0 | 1,109.0 | 6.82× faster |
| isclose | 1,024 elements | 10,026.4 | 1,469.3 | 6.82× faster |
| searchsorted | 3 elements | 599.5 | 87.8 | 6.83× faster |
| round | 3 elements | 670.7 | 98.2 | 6.83× faster |
| ptp | 3 elements | 1,270.5 | 185.5 | 6.85× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 908.0 | 6.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,662.0 | 1,109.0 | 6.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,240.5 | 1,613.0 | 6.97× faster |
| tile | 1,024 elements | 2,152.2 | 308.4 | 6.98× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,351.0 | 908.0 | 6.99× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,001.7 | 282.4 | 7.09× faster |
| linspace | 1,024 elements | 3,159.1 | 442.5 | 7.14× faster |
| zeros like | 3 elements | 687.7 | 95.7 | 7.19× faster |
| isneginf | 3 elements | 814.2 | 113.1 | 7.20× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,372.9 | 1,714.2 | 7.22× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,310.9 | 181.5 | 7.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,553.0 | 907.0 | 7.22× faster |
| diagflat | 3 elements | 2,247.9 | 310.4 | 7.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,956.0 | 958.0 | 7.26× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,815.1 | 247.3 | 7.34× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,754.5 | 907.0 | 7.45× faster |
| outer | 3 elements | 1,128.6 | 151.2 | 7.46× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,389.3 | 3,519.3 | 7.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,855.0 | 907.0 | 7.56× faster |
| random.uniform | 3 elements | 1,061.2 | 140.2 | 7.57× faster |
| any | 3 elements | 1,174.3 | 154.7 | 7.59× faster |
| cumsum | 3 elements | 991.8 | 129.9 | 7.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,955.5 | 908.0 | 7.66× faster |
| prod | 3 elements | 947.6 | 122.0 | 7.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,057.0 | 908.0 | 7.77× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,716.2 | 217.6 | 7.89× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,928.8 | 3,383.1 | 7.96× faster |
| linspace: endpoint=False | 8 samples | 2,490.8 | 312.6 | 7.97× faster |
| cumprod | 3 elements | 937.4 | 117.0 | 8.01× faster |
| nansum | 1,024 elements, finite/NaN | 4,198.2 | 520.2 | 8.07× faster |
| allclose | 1,024 elements | 11,194.7 | 1,386.0 | 8.08× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,007.8 | 3,448.6 | 8.12× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,854.6 | 227.5 | 8.15× faster |
| Arguments: interp period | 8 elements | 5,746.9 | 702.3 | 8.18× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,344.5 | 282.3 | 8.30× faster |
| amax | 3 elements | 895.3 | 107.5 | 8.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,033.0 | 3,347.8 | 8.37× faster |
| squared distance | 3 elements | 607.4 | 71.9 | 8.45× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,855.0 | 806.0 | 8.50× faster |
| amin | 3 elements | 910.4 | 107.0 | 8.51× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,886.8 | 3,272.3 | 8.52× faster |
| any | 1,024 elements | 1,334.4 | 156.2 | 8.54× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,401.0 | 3,322.7 | 8.55× faster |
| 2D vector squared distance | pre-existing rows | 611.1 | 71.4 | 8.56× faster |
| mean | 1,024 elements | 1,834.3 | 214.2 | 8.56× faster |
| isposinf | 3 elements | 987.3 | 114.6 | 8.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,349.1 | 3,020.2 | 8.72× faster |
| sum | 3 elements | 947.2 | 108.5 | 8.73× faster |
| indices | 2 × 2 | 1,633.0 | 186.5 | 8.76× faster |
| 3D vector squared distance | pre-existing rows | 603.8 | 68.3 | 8.84× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,681.8 | 2,964.7 | 9.00× faster |
| clip | 3 elements | 1,296.5 | 143.6 | 9.03× faster |
| roll | 1,024 elements | 4,242.8 | 469.6 | 9.03× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,879.4 | 207.7 | 9.05× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,999.1 | 1,875.9 | 9.06× faster |
| Output reuse: any | 512 × 3, float64 | 4,866.5 | 534.1 | 9.11× faster |
| Output reuse: mean | 8 × 3, float64 | 2,354.1 | 257.2 | 9.15× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,684.0 | 181.5 | 9.28× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,006.9 | 321.5 | 9.35× faster |
| cross | 1,024 × 3 | 16,080.5 | 1,713.1 | 9.39× faster |
| 2D vector length (norm) | pre-existing rows | 746.1 | 78.9 | 9.46× faster |
| fabs | 1,024 elements | 1,889.8 | 199.3 | 9.48× faster |
| 3D vector length (norm) | pre-existing rows | 741.9 | 78.2 | 9.49× faster |
| all | 3 elements | 1,108.5 | 116.2 | 9.54× faster |
| linalg.norm | 3 elements | 743.4 | 77.7 | 9.57× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,793.1 | 1,627.0 | 9.71× faster |
| interp.periodic | 3 elements | 5,431.0 | 557.4 | 9.74× faster |
| Output reuse: all | 512 × 3, float64 | 4,965.5 | 504.5 | 9.84× faster |
| 3D vector distance | pre-existing rows | 1,033.8 | 104.2 | 9.92× faster |
| 2D vector distance | pre-existing rows | 1,046.4 | 104.5 | 10.01× faster |
| distance | 3 elements | 1,037.1 | 103.3 | 10.04× faster |
| nansum | 3 elements, finite/NaN | 2,260.3 | 209.3 | 10.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,354.4 | 766.4 | 10.90× faster |
| unique: return counts | 8 elements | 4,729.3 | 433.6 | 10.91× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,042.0 | 181.5 | 11.25× faster |
| mean | 3 elements | 1,687.0 | 149.8 | 11.26× faster |
| linalg.det | 3 × 3 | 1,400.4 | 124.0 | 11.29× faster |
| determinant | 3 × 3 | 1,397.5 | 122.4 | 11.42× faster |
| normalize | 3 elements | 1,143.4 | 96.7 | 11.82× faster |
| Arguments: unique equal nan | 8 elements | 5,000.1 | 415.4 | 12.04× faster |
| linspace | 3 elements | 2,401.0 | 198.2 | 12.11× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,041.4 | 2,137.7 | 12.18× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,651.0 | 217.6 | 12.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,105.5 | 1,058.5 | 12.38× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,970.8 | 2,062.1 | 12.59× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,540.6 | 2,077.3 | 12.78× faster |
| random.randint | 3 elements | 2,591.6 | 201.3 | 12.87× faster |
| 3D vector normalization | pre-existing rows | 1,169.6 | 89.8 | 13.02× faster |
| Output reuse: std | 8 × 3, float64 | 5,539.2 | 415.5 | 13.33× faster |
| argwhere | 3 elements | 1,547.8 | 115.5 | 13.40× faster |
| 2D vector normalization | pre-existing rows | 1,171.9 | 87.3 | 13.42× faster |
| Output reuse: var | 8 × 3, float64 | 5,257.2 | 385.8 | 13.63× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,420.5 | 385.8 | 14.05× faster |
| roll | 3 elements | 4,047.0 | 287.1 | 14.10× faster |
| Arguments: var correction | 8 × 3, float64 | 4,619.2 | 316.5 | 14.59× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,480.1 | 1,805.0 | 14.67× faster |
| nanmax | 3 elements, finite/NaN | 1,653.8 | 112.6 | 14.69× faster |
| Arguments: std correction | 8 × 3, float64 | 4,812.1 | 326.4 | 14.74× faster |
| tile | 3 elements | 1,910.7 | 129.4 | 14.77× faster |
| Array protocol: contains | 3 int64 elements | 994.4 | 66.4 | 14.98× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,930.9 | 524.4 | 15.12× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,571.2 | 564.8 | 15.18× faster |
| nanmin | 3 elements, finite/NaN | 1,632.5 | 107.1 | 15.24× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,317.1 | 1,588.1 | 15.31× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,648.0 | 366.0 | 15.43× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,216.3 | 1,568.0 | 15.44× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,159.1 | 1,613.4 | 15.59× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,707.3 | 346.2 | 16.49× faster |
| Arguments: unique options | 8 elements | 8,645.1 | 514.4 | 16.81× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,336.4 | 316.5 | 16.86× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,987.7 | 1,371.4 | 18.22× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,905.4 | 830.9 | 19.14× faster |
| unique | 3 elements | 5,149.0 | 221.9 | 23.20× faster |
| std | 3 elements | 4,967.8 | 209.3 | 23.74× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,665.0 | 721.0 | 30.05× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,902.4 | 603.4 | 31.33× faster |
| unique: axis=0, return counts | 8 × 2 | 17,772.7 | 549.6 | 32.34× faster |
| isclose | 3 elements | 8,218.4 | 252.9 | 32.50× faster |
| unique: axis=0, return index | 8 × 2 | 15,519.1 | 473.9 | 32.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,070.8 | 4,285.6 | 34.55× faster |
| unique: axis=0, return counts | 512 × 2 | 134,498.0 | 3,882.2 | 34.64× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,139.7 | 5,084.2 | 36.81× faster |
| unique: axis=0, return index | 512 × 2 | 139,847.4 | 3,589.9 | 38.96× faster |
| allclose | 3 elements | 9,335.6 | 144.3 | 64.70× faster |
| cross | 3 elements | 10,758.8 | 94.7 | 113.61× faster |
| 3D vector cross product | pre-existing rows | 10,865.2 | 93.9 | 115.71× faster |
| Array protocol: repr | 3 int64 elements | 12,719.2 | 106.2 | 119.77× faster |
| coplanar | 4 points | 12,914.7 | 53.7 | 240.50× faster |
| coplanar | 1,024 points | 663,722.8 | 951.8 | 697.33× faster |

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

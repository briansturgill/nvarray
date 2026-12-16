# nvarray full benchmark (aarch64, linux)

**2026-12-16 03:44 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1984/1997**
Median nvarray vs NumPy: **2.27× faster** · Average nvarray vs NumPy: **3.84× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D operator addition with reversed rows **NumPy wins** | 8 × 12 source, int64, transposed-strided | 1,300.0 | 4,500.0 | 3.46× slower |
| 2D prod reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,149.5 | 11,699.0 | 2.82× slower |
| 2D any reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 6,099.0 | 2.60× slower |
| sum method: dtype=int64 **NumPy wins** | 8 × 4 × 3, float64 | 1,290.0 | 1,949.9 | 1.51× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 169.0 | 188.8 | 1.12× slower |
| asarray **NumPy wins** | 1,024 elements | 65.2 | 67.6 | 1.04× slower |
| Array method: tolist.rows.int **NumPy wins** | 3 × 3 int64 | 124.5 | 128.4 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 65.2 | 67.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 65.2 | 67.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.2 | 67.7 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 71.8 | 72.4 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 72.7 | 73.0 | 1.00× slower |
| Arguments: asarray copy | 512 × 3, float64 | 159.0 | 159.0 | same speed |
| Array method: tobytes | 1,024 elements | 223.8 | 213.4 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 198.7 | 188.8 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 83,631.6 | 79,267.9 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 70,631.2 | 66,670.8 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,606.7 | 14,717.9 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 168.9 | 159.0 | 1.06× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 800.0 | 750.0 | 1.07× faster |
| Array method: tolist | 3 elements | 151.6 | 141.4 | 1.07× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,200.0 | 1.08× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 111.3 | 100.9 | 1.10× faster |
| Array method: ravel | 3 elements | 119.9 | 108.2 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,746.8 | 61,948.7 | 1.11× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 800.0 | 1.12× faster |
| Arguments: astype copy | 8 × 3, float64 | 178.9 | 159.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 325.9 | 286.2 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 191.2 | 167.8 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 800.0 | 700.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,057.0 | 923.3 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,445.4 | 49,177.8 | 1.15× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,150.0 | 1,000.0 | 1.15× faster |
| bitwise not | 3 elements | 228.3 | 198.3 | 1.15× faster |
| Array method: reshape | 1,024 elements | 181.6 | 157.6 | 1.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,800.0 | 1.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,800.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 189.7 | 161.3 | 1.18× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 950.0 | 800.0 | 1.19× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,275.7 | 1,058.8 | 1.20× faster |
| Array method: ravel | 1,024 elements | 125.5 | 104.1 | 1.21× faster |
| in-place power | 1,024 elements | 1,093.0 | 895.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 899.5 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,450.0 | 1,999.0 | 1.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,700.0 | 1.24× faster |
| atleast 1d | 3 elements | 173.6 | 140.3 | 1.24× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 1,200.0 | 1.25× faster |
| Arguments: astype copy | 512 × 3, float64 | 198.8 | 159.0 | 1.25× faster |
| atleast 1d | 1,024 elements | 176.1 | 140.8 | 1.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,950.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 700.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,187.0 | 1,690.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 850.0 | 1.29× faster |
| Output reuse: isfinite | 512 × 3, float64 | 437.3 | 337.9 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 849.5 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 849.5 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 646.0 | 496.9 | 1.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 298.2 | 228.6 | 1.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,050.0 | 800.0 | 1.31× faster |
| Output reuse: add | 512 × 3, float64 | 616.2 | 467.1 | 1.32× faster |
| zeros | 1,024 elements | 202.5 | 153.0 | 1.32× faster |
| Array method: reshape | 3 elements | 180.8 | 135.8 | 1.33× faster |
| in-place power | 3 elements | 795.0 | 597.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,199.5 | 899.9 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 900.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 900.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 900.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 800.0 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 899.9 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 899.9 | 1.33× faster |
| isinf | 1,024 elements | 334.3 | 248.7 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,449.5 | 3,300.0 | 1.35× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 850.0 | 1.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,550.0 | 1.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,500.0 | 1.36× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 636.1 | 467.1 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,499.0 | 1,100.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,499.5 | 3,300.0 | 1.36× faster |
| Output reuse: rint | 512 × 3, float64 | 447.3 | 328.0 | 1.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 950.0 | 1.37× faster |
| nvarray | 1,024 elements | 204.4 | 148.8 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,099.5 | 800.0 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 800.0 | 1.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 799.9 | 1.38× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 799.5 | 1.38× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,189.4 | 863.2 | 1.38× faster |
| count nonzero | 1,024 elements | 452.2 | 326.3 | 1.39× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,250.0 | 900.0 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 5,300.0 | 3,800.0 | 1.39× faster |
| empty | 1,024 elements | 160.3 | 114.9 | 1.40× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,899.0 | 1.41× faster |
| nvarray | 3 elements | 139.8 | 99.2 | 1.41× faster |
| flip | 1,024 elements | 352.2 | 249.7 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,699.5 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,749.5 | 6,899.0 | 1.41× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,182.7 | 834.9 | 1.42× faster |
| minimum | 1,024 elements | 448.9 | 315.7 | 1.42× faster |
| Arguments: empty like shape | 512 × 3, float64 | 367.8 | 258.4 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,400.0 | 5,900.0 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,473.9 | 5,237.7 | 1.43× faster |
| in-place mod | 3 elements | 994.0 | 696.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,500.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,150.0 | 1,500.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,149.5 | 800.0 | 1.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 799.9 | 1.44× faster |
| empty | 3 elements | 136.3 | 94.5 | 1.44× faster |
| random.seed | seed value | 1,169.0 | 810.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,299.0 | 900.0 | 1.44× faster |
| Array method: transpose | 3 elements | 197.6 | 136.9 | 1.44× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,299.5 | 900.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| zeros | 3 elements | 140.4 | 97.2 | 1.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 899.9 | 1.44× faster |
| frombuffer.writable | 3 elements | 172.8 | 119.0 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,830.0 | 1,946.7 | 1.45× faster |
| divide | 1,024 elements | 480.9 | 330.7 | 1.45× faster |
| Output reuse: maximum | 512 × 3, float64 | 795.1 | 546.6 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,099.5 | 1.46× faster |
| 2D vector subtraction | pre-existing rows | 250.4 | 171.9 | 1.46× faster |
| flip | 3 elements | 348.7 | 239.3 | 1.46× faster |
| maximum | 1,024 elements | 467.0 | 318.6 | 1.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.9 | 457.2 | 1.47× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,166.6 | 1,475.9 | 1.47× faster |
| true divide | 1,024 elements | 478.3 | 325.1 | 1.47× faster |
| 2D vector addition | pre-existing rows | 247.3 | 168.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,899.5 | 1.47× faster |
| isnan | 1,024 elements | 312.4 | 211.9 | 1.47× faster |
| Output reuse: radians | 8 × 3, float64 | 308.1 | 208.7 | 1.48× faster |
| Output reuse: degrees | 8 × 3, float64 | 308.1 | 208.7 | 1.48× faster |
| radians | 3 elements | 231.6 | 155.3 | 1.49× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,299.0 | 6,899.5 | 1.49× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,349.5 | 900.0 | 1.50× faster |
| Output reuse: logical not | 512 × 3, float64 | 924.3 | 616.2 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 1,200.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 1,200.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 900.0 | 600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,399.5 | 1,599.5 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 1,193.0 | 795.0 | 1.50× faster |
| in-place bitwise xor | 1,024 elements | 1,193.0 | 795.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 799.5 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 999.0 | 1.50× faster |
| fabs | 3 elements | 207.4 | 137.8 | 1.51× faster |
| var | 3 elements | 4,488.1 | 2,975.2 | 1.51× faster |
| var | 1,024 elements | 5,221.0 | 3,445.6 | 1.52× faster |
| deg2rad | 3 elements | 228.3 | 150.6 | 1.52× faster |
| frombuffer.writable | 1,024 elements | 181.2 | 119.5 | 1.52× faster |
| sqrt out | 512 elements | 455.0 | 300.0 | 1.52× faster |
| Arguments: bincount weights | 8 elements | 407.5 | 268.3 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,499.0 | 1.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 536.7 | 352.8 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 864.6 | 566.5 | 1.53× faster |
| Output reuse: isnan | 512 × 3, float64 | 516.8 | 337.9 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,155.8 | 4,676.2 | 1.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,600.0 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,761.9 | 2,454.8 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: sqrt | 512 × 3, float64 | 854.7 | 556.5 | 1.54× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 999.9 | 650.0 | 1.54× faster |
| in-place bitwise and | 3 elements | 994.0 | 646.0 | 1.54× faster |
| float64 | scalar 1,024 | 125.0 | 81.1 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,100.0 | 1.55× faster |
| integer floor divide | 1,024 elements, int64 | 1,141.3 | 737.7 | 1.55× faster |
| Output reuse: signbit | 512 × 3, float64 | 477.0 | 308.1 | 1.55× faster |
| operator.floordiv | 1,024 elements | 1,171.8 | 756.6 | 1.55× faster |
| sin out | 8 elements | 310.0 | 200.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,999.5 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 293.2 | 188.8 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,799.0 | 1,800.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 834.9 | 536.7 | 1.56× faster |
| sqrt | 1,024 elements | 538.1 | 345.9 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 899.9 | 1.56× faster |
| random.rand | 1,024 elements | 3,818.0 | 2,449.9 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,650.0 | 1,700.0 | 1.56× faster |
| Output reuse: log10 | 8 × 3, float64 | 387.6 | 248.4 | 1.56× faster |
| rint | 3 elements | 197.6 | 126.5 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| in-place bitwise and | 1,024 elements | 1,242.5 | 795.0 | 1.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,600.0 | 5,500.0 | 1.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,599.5 | 5,499.5 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 357.8 | 228.6 | 1.57× faster |
| Array method: copy | 3 elements | 182.9 | 116.5 | 1.57× faster |
| in-place floor divide | 3 elements | 1,093.0 | 696.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,099.5 | 700.0 | 1.57× faster |
| Output reuse: square | 512 × 3, float64 | 546.6 | 347.9 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| where(condition): 1d | 8 elements | 330.0 | 210.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 626.1 | 397.5 | 1.58× faster |
| 3D vector subtraction | pre-existing rows | 270.7 | 171.7 | 1.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 950.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,800.0 | 6,199.0 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,499.0 | 7,899.5 | 1.58× faster |
| take | 1,024 elements | 1,284.0 | 811.0 | 1.58× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 600.0 | 1.58× faster |
| Array method: flatten | 3 elements | 187.7 | 118.5 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,049.0 | 9,499.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 2,049.5 | 1.59× faster |
| fmin | 1,024 elements | 440.6 | 277.8 | 1.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,449.5 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 362.8 | 228.6 | 1.59× faster |
| rad2deg | 3 elements | 231.0 | 145.5 | 1.59× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,050.0 | 5,700.0 | 1.59× faster |
| array | 3 elements | 231.2 | 145.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| atleast 2d | 3 elements | 344.7 | 216.4 | 1.59× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,549.5 | 1,600.0 | 1.59× faster |
| iterable | 3 elements | 113.4 | 71.1 | 1.59× faster |
| Output reuse: greater | 512 × 3, float64 | 586.5 | 367.7 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,374.9 | 860.0 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 387.0 | 242.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| floor divide | 1,024 elements | 4,330.9 | 2,706.0 | 1.60× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,594.7 | 3,494.8 | 1.60× faster |
| concatenate | 1,024 elements | 637.2 | 396.4 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,199.5 | 5,099.0 | 1.61× faster |
| add | 1,024 elements | 472.8 | 293.6 | 1.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,800.0 | 1.61× faster |
| sqrt out | 8 elements | 290.0 | 180.0 | 1.61× faster |
| degrees | 3 elements | 232.8 | 144.4 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 352.8 | 218.7 | 1.61× faster |
| Output reuse: abs | 512 × 3, float64 | 457.2 | 283.3 | 1.61× faster |
| multiply | 1,024 elements | 457.6 | 283.2 | 1.62× faster |
| atleast 2d | 1,024 elements | 350.7 | 216.9 | 1.62× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 546.6 | 337.9 | 1.62× faster |
| operator.divmod | 1,024 elements | 1,854.3 | 1,146.3 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| Output reuse: fmax | 512 × 3, float64 | 790.2 | 487.0 | 1.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,899.3 | 7,944.6 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,299.0 | 800.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,599.0 | 1,600.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,299.5 | 800.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: astype dtype | 8 × 3, float64 | 258.5 | 159.0 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 13,349.5 | 8,199.0 | 1.63× faster |
| arctan | 1,024 elements | 3,294.4 | 2,022.5 | 1.63× faster |
| round.decimals | 1,024 elements | 2,041.2 | 1,252.6 | 1.63× faster |
| pow | 3 elements | 263.6 | 161.6 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,900.0 | 1.63× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 859.7 | 526.8 | 1.63× faster |
| isfinite | 1,024 elements | 344.2 | 210.9 | 1.63× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 795.1 | 487.0 | 1.63× faster |
| fmax | 1,024 elements | 456.0 | 279.3 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 357.8 | 218.7 | 1.64× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 536.7 | 328.0 | 1.64× faster |
| multiply | 3 elements | 236.8 | 144.6 | 1.64× faster |
| integer divmod | 1,024 elements, int64 | 1,849.8 | 1,129.3 | 1.64× faster |
| add | 3 elements | 257.2 | 156.9 | 1.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,139.3 | 8,009.5 | 1.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,034.3 | 7,939.5 | 1.64× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,149.5 | 7,399.0 | 1.64× faster |
| 3D vector addition | pre-existing rows | 273.0 | 166.2 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,449.5 | 2,100.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,150.0 | 700.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,050.0 | 1.64× faster |
| around.decimals | 1,024 elements | 2,056.6 | 1,251.1 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,949.5 | 2,399.5 | 1.65× faster |
| Array method: astype | 1,024 elements | 467.0 | 283.4 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 377.6 | 228.5 | 1.65× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 805.0 | 487.0 | 1.65× faster |
| logical xor | 1,024 elements | 847.8 | 512.7 | 1.65× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 427.4 | 258.4 | 1.65× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 477.1 | 288.2 | 1.66× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 477.1 | 288.2 | 1.66× faster |
| Output reuse: floor | 512 × 3, float64 | 526.8 | 318.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,750.0 | 1.66× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,999.2 | 3,016.4 | 1.66× faster |
| trunc | 3 elements | 241.3 | 145.3 | 1.66× faster |
| power | 3 elements | 264.2 | 158.8 | 1.66× faster |
| in-place bitwise xor | 3 elements | 993.0 | 596.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,499.5 | 900.0 | 1.67× faster |
| in-place right shift | 3 elements | 994.0 | 596.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 899.9 | 1.67× faster |
| Arguments: tobytes order | 8 × 3, float64 | 298.2 | 178.9 | 1.67× faster |
| Output reuse: sign | 8 × 3, float64 | 298.2 | 178.9 | 1.67× faster |
| Output reuse: exp | 8 × 3, float64 | 347.9 | 208.7 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 899.5 | 1.67× faster |
| in-place bitwise or | 3 elements | 994.0 | 596.0 | 1.67× faster |
| in-place left shift | 3 elements | 994.0 | 596.0 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,349.5 | 5,600.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,849.5 | 5,899.0 | 1.67× faster |
| Output reuse: divmod | 8 × 3, float64 | 854.7 | 511.8 | 1.67× faster |
| Array method: flatten | 1,024 elements | 353.2 | 210.9 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,349.5 | 1,400.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,400.0 | 5,000.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,249.5 | 1.68× faster |
| fmax | 3 elements | 267.3 | 158.8 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| integer less equal | 1,024 elements, int64 | 418.1 | 248.1 | 1.69× faster |
| fmin.different | 1,024 elements | 435.6 | 258.4 | 1.69× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,349.5 | 800.0 | 1.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: ceil | 512 × 3, float64 | 536.7 | 318.0 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,599.5 | 1.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,599.5 | 1.69× faster |
| mod | 3 elements | 254.4 | 150.6 | 1.69× faster |
| subtract | 3 elements | 251.2 | 148.7 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,800.0 | 5,799.0 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,665.4 | 1,573.9 | 1.69× faster |
| integer less | 1,024 elements, int64 | 415.0 | 244.9 | 1.69× faster |
| 2D vector component-wise multiplication | pre-existing rows | 278.6 | 164.4 | 1.69× faster |
| greater | 1,024 elements | 436.3 | 257.3 | 1.70× faster |
| copysign | 3 elements | 255.9 | 150.9 | 1.70× faster |
| Array method: copy | 1,024 elements | 346.9 | 204.4 | 1.70× faster |
| arcsin | 3 elements | 217.9 | 128.3 | 1.70× faster |
| integer greater equal | 1,024 elements, int64 | 420.8 | 247.6 | 1.70× faster |
| remainder | 3 elements | 255.3 | 150.1 | 1.70× faster |
| Output reuse: sqrt | 8 × 3, float64 | 288.2 | 169.0 | 1.71× faster |
| Output reuse: rint | 8 × 3, float64 | 288.2 | 169.0 | 1.71× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,038.9 | 2,951.9 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,193.0 | 696.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 280.0 | 1.71× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 477.1 | 278.3 | 1.71× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,999.0 | 10,499.0 | 1.71× faster |
| Output reuse: log | 8 × 3, float64 | 357.8 | 208.7 | 1.71× faster |
| square | 3 elements | 240.8 | 140.3 | 1.72× faster |
| greater equal | 1,024 elements | 416.4 | 242.3 | 1.72× faster |
| Output reuse: expm1 | 8 × 3, float64 | 367.7 | 213.7 | 1.72× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| square | 1,024 elements | 373.6 | 216.9 | 1.72× faster |
| integer greater | 1,024 elements, int64 | 423.7 | 245.8 | 1.72× faster |
| fmin | 3 elements | 268.8 | 155.8 | 1.73× faster |
| Output reuse: log1p | 8 × 3, float64 | 377.7 | 218.7 | 1.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| in-place floor divide | 1,024 elements | 1,888.0 | 1,093.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,399.0 | 6,000.0 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,185.7 | 4,144.4 | 1.73× faster |
| less | 1,024 elements | 423.0 | 243.9 | 1.73× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 749.5 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| pow | 1,024 elements | 6,540.7 | 3,761.2 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,999.0 | 5,749.5 | 1.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 554.1 | 318.4 | 1.74× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,049.5 | 600.0 | 1.75× faster |
| Arguments: transpose axes | 8 × 3, float64 | 487.0 | 278.3 | 1.75× faster |
| Arguments: transpose axes | 512 × 3, float64 | 487.0 | 278.3 | 1.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.0 | 1,200.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 799.9 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 556.6 | 318.0 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 1,749.2 | 998.8 | 1.75× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,306.9 | 745.4 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 367.7 | 208.7 | 1.76× faster |
| isfinite | 3 elements | 213.9 | 121.4 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,099.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,349.5 | 1,900.0 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 298.1 | 169.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 298.1 | 169.0 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 298.2 | 169.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 298.2 | 169.0 | 1.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 298.2 | 169.0 | 1.76× faster |
| Output reuse: invert | 8 × 3, int64 | 298.2 | 169.0 | 1.76× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,500.0 | 850.0 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 298.1 | 168.9 | 1.76× faster |
| Output reuse: trunc | 8 × 3, float64 | 298.1 | 168.9 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 298.1 | 168.9 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 298.2 | 168.9 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 849.5 | 1.77× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 849.5 | 1.77× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 526.7 | 298.2 | 1.77× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,649.5 | 1,500.0 | 1.77× faster |
| integer operator.less equal | 1,024 elements, int64 | 439.8 | 248.8 | 1.77× faster |
| integer operator.greater equal | 1,024 elements, int64 | 445.5 | 252.0 | 1.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,300.0 | 1.77× faster |
| fromiter | 3 elements | 433.6 | 244.9 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,899.5 | 2,200.0 | 1.77× faster |
| integer subtract | 1,024 elements, int64 | 506.3 | 285.3 | 1.77× faster |
| isinf | 3 elements | 211.9 | 119.4 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,599.5 | 900.0 | 1.78× faster |
| bincount | 3 elements | 243.2 | 136.8 | 1.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 237.5 | 133.3 | 1.78× faster |
| diagonal | 32 × 32 | 501.9 | 281.5 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,249.5 | 700.0 | 1.78× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,249.5 | 700.0 | 1.78× faster |
| integer operator.multiply | 1,024 elements, int64 | 643.2 | 360.2 | 1.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,250.0 | 700.0 | 1.79× faster |
| float64 | scalar 3 | 124.5 | 69.7 | 1.79× faster |
| integer operator.greater | 1,024 elements, int64 | 444.1 | 248.6 | 1.79× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 950.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,900.0 | 1.79× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 508.1 | 283.7 | 1.79× faster |
| integer multiply | 1,024 elements, int64 | 646.8 | 361.0 | 1.79× faster |
| indices | 32 × 32 | 2,245.3 | 1,251.6 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 606.3 | 337.9 | 1.79× faster |
| rint | 1,024 elements | 381.8 | 212.6 | 1.80× faster |
| arctan | 3 elements | 225.3 | 125.3 | 1.80× faster |
| Output reuse: sin | 8 × 3, float64 | 357.8 | 198.8 | 1.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 510.8 | 283.8 | 1.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,899.5 | 5,499.5 | 1.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,249.5 | 6,799.5 | 1.80× faster |
| arcsin | 1,024 elements | 4,005.3 | 2,219.5 | 1.80× faster |
| integer operator.less | 1,024 elements, int64 | 457.1 | 253.1 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,100.0 | 1.81× faster |
| integer operator.equal | 1,024 elements, int64 | 450.7 | 249.4 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,600.0 | 1.81× faster |
| Output reuse: arccos | 8 × 3, float64 | 377.6 | 208.7 | 1.81× faster |
| ndim | 3 elements | 160.2 | 88.5 | 1.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,449.5 | 800.0 | 1.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,899.0 | 1,599.5 | 1.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,899.0 | 1,599.5 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,600.0 | 1.81× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,994.7 | 3,304.8 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,981.5 | 8,800.7 | 1.82× faster |
| operator.xor | 1,024 elements | 503.6 | 277.2 | 1.82× faster |
| not equal | 1,024 elements | 444.4 | 244.6 | 1.82× faster |
| abs | 1,024 elements | 369.4 | 203.3 | 1.82× faster |
| less equal | 1,024 elements | 435.7 | 239.7 | 1.82× faster |
| bitwise and | 1,024 elements | 497.9 | 273.8 | 1.82× faster |
| Array method: astype | 3 elements | 234.7 | 128.9 | 1.82× faster |
| bitwise or | 1,024 elements | 498.6 | 273.8 | 1.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,784.9 | 980.0 | 1.82× faster |
| 2D vector component-wise division | pre-existing rows | 269.8 | 148.1 | 1.82× faster |
| sinh | 3 elements | 254.7 | 139.8 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 308.1 | 168.9 | 1.82× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,514.9 | 830.0 | 1.83× faster |
| Output reuse: sinh | 8 × 3, float64 | 417.4 | 228.6 | 1.83× faster |
| Output reuse: fmax | 8 × 3, float64 | 417.4 | 228.6 | 1.83× faster |
| ndim | 1,024 elements | 160.7 | 88.0 | 1.83× faster |
| Output reuse: divide | 8 × 3, float64 | 417.5 | 228.6 | 1.83× faster |
| Array method: all | 1,024 elements | 784.4 | 429.4 | 1.83× faster |
| Output reuse: isinf | 512 × 3, float64 | 526.7 | 288.2 | 1.83× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,699.0 | 6,400.0 | 1.83× faster |
| integer multiply | 3 elements, int64 | 249.5 | 136.3 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,899.0 | 6,499.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,460.0 | 2,431.0 | 1.83× faster |
| bitwise xor | 1,024 elements | 502.9 | 273.8 | 1.84× faster |
| integer not equal | 1,024 elements, int64 | 449.6 | 244.7 | 1.84× faster |
| 3D vector component-wise division | pre-existing rows | 270.7 | 147.2 | 1.84× faster |
| integer add | 3 elements, int64 | 246.8 | 134.1 | 1.84× faster |
| log10 | 3 elements | 243.7 | 132.3 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| log1p | 3 elements | 237.3 | 128.8 | 1.84× faster |
| Output reuse: vecdot | 8 × 3, float64 | 531.7 | 288.3 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 649.5 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,699.0 | 2,000.0 | 1.85× faster |
| Output reuse: cos | 8 × 3, float64 | 367.7 | 198.8 | 1.85× faster |
| power | 1,024 elements | 6,693.2 | 3,617.7 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,700.0 | 4,700.0 | 1.85× faster |
| trunc | 1,024 elements | 400.4 | 215.9 | 1.85× faster |
| floor divide | 3 elements | 251.5 | 135.6 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 959.0 | 516.8 | 1.86× faster |
| in-place left shift | 1,024 elements | 1,292.0 | 696.0 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 457.6 | 246.5 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| iterable | 1,024 elements | 113.9 | 61.2 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 407.5 | 218.7 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,799.0 | 1,500.0 | 1.87× faster |
| divide | 3 elements | 240.6 | 128.9 | 1.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,499.5 | 1.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 2,300.0 | 1.87× faster |
| empty like | 3 elements | 193.5 | 103.5 | 1.87× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,549.5 | 1.87× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.6 | 551.6 | 1.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,249.5 | 1,200.0 | 1.87× faster |
| equal | 1,024 elements | 427.6 | 228.1 | 1.87× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,500.0 | 800.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 447.3 | 238.5 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,941.0 | 4,233.9 | 1.88× faster |
| arcsinh | 1,024 elements | 6,384.9 | 3,403.4 | 1.88× faster |
| true divide | 3 elements | 242.2 | 128.8 | 1.88× faster |
| operator.divmod | 3 elements | 556.0 | 295.6 | 1.88× faster |
| integer minimum | 1,024 elements, int64 | 461.2 | 245.1 | 1.88× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,449.5 | 1,300.0 | 1.88× faster |
| size | 3 elements | 175.6 | 93.0 | 1.89× faster |
| Output reuse: greater equal | 512 × 3, float64 | 675.8 | 357.8 | 1.89× faster |
| Output reuse: less equal | 512 × 3, float64 | 675.9 | 357.8 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,799.0 | 5,699.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| expm1 | 3 elements | 240.3 | 126.8 | 1.90× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 949.5 | 1.90× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 924.3 | 487.0 | 1.90× faster |
| Output reuse: fmin | 512 × 3, float64 | 924.3 | 487.0 | 1.90× faster |
| log2 | 3 elements | 238.8 | 125.8 | 1.90× faster |
| 3D vector unary plus | pre-existing rows | 226.0 | 119.0 | 1.90× faster |
| diagonal | 1 × 3 | 501.4 | 263.6 | 1.90× faster |
| logical or | 1,024 elements | 740.7 | 389.0 | 1.90× faster |
| integer operator.not equal | 1,024 elements, int64 | 480.4 | 252.1 | 1.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,049.5 | 1,600.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,049.5 | 1,600.0 | 1.91× faster |
| Arguments: bincount weights | 512 elements | 1,023.7 | 536.7 | 1.91× faster |
| Output reuse: exp | 512 × 3, float64 | 4,651.3 | 2,435.0 | 1.91× faster |
| integer divmod | 3 elements, int64 | 535.3 | 280.2 | 1.91× faster |
| integer add | 1,024 elements, int64 | 483.9 | 253.1 | 1.91× faster |
| signbit | 3 elements | 232.3 | 121.4 | 1.91× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,099.0 | 5,800.0 | 1.91× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,099.0 | 5,799.5 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,099.5 | 5,799.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,299.5 | 1,200.0 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 1,316.6 | 687.0 | 1.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,499.0 | 5,999.0 | 1.92× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 457.2 | 238.5 | 1.92× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,500.0 | 4,949.5 | 1.92× faster |
| integer subtract | 3 elements, int64 | 250.8 | 130.6 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: floor divide | 8 × 3, float64 | 497.0 | 258.4 | 1.92× faster |
| integer operator.power | 1,024 elements, int64 | 1,321.4 | 686.9 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,299.5 | 1.92× faster |
| random.uniform | 1,024 elements | 4,802.3 | 2,495.7 | 1.92× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 631.2 | 328.0 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,399.0 | 7,999.5 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,349.5 | 700.0 | 1.93× faster |
| Output reuse: trunc | 512 × 3, float64 | 536.7 | 278.3 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| arctan2 | 3 elements | 271.2 | 140.6 | 1.93× faster |
| integer power | 1,024 elements, int64 | 1,313.7 | 680.5 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,450.0 | 1.93× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,749.5 | 6,600.0 | 1.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.0 | 144.4 | 1.93× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 331.1 | 171.3 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,441.0 | 740.4 | 1.95× faster |
| fmin.different | 3 elements | 239.5 | 123.0 | 1.95× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,949.5 | 1,000.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| maximum | 3 elements | 246.3 | 126.3 | 1.95× faster |
| sin | 3 elements | 217.8 | 111.6 | 1.95× faster |
| integer operator.subtract | 3 elements, int64 | 272.7 | 139.5 | 1.95× faster |
| Output reuse: remainder | 8 × 3, float64 | 487.0 | 248.5 | 1.96× faster |
| frombuffer | 3 elements | 196.2 | 100.1 | 1.96× faster |
| minimum | 3 elements | 251.7 | 128.4 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,599.0 | 5,400.0 | 1.96× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,988.4 | 5,083.6 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,399.0 | 5,799.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,799.0 | 5,999.0 | 1.97× faster |
| empty like | 1,024 elements | 211.4 | 107.4 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,149.5 | 1,600.0 | 1.97× faster |
| Output reuse: concatenate | 8 × 3, float64 | 626.1 | 318.0 | 1.97× faster |
| Arguments: tobytes order | 512 × 3, float64 | 745.4 | 377.7 | 1.97× faster |
| Output reuse: divide | 512 × 3, float64 | 785.1 | 397.5 | 1.98× faster |
| right shift | 3 elements | 249.8 | 126.4 | 1.98× faster |
| Output reuse: minimum | 512 × 3, float64 | 924.3 | 467.1 | 1.98× faster |
| isnan | 3 elements | 208.9 | 105.5 | 1.98× faster |
| integer pow | 3 elements, int64 | 244.3 | 123.3 | 1.98× faster |
| exp | 3 elements | 243.7 | 122.9 | 1.98× faster |
| logical or | 3 elements | 254.1 | 128.1 | 1.98× faster |
| unique: return counts | 512 elements | 6,664.7 | 3,359.8 | 1.98× faster |
| copy | 3 elements | 298.0 | 150.2 | 1.98× faster |
| Output reuse: equal | 512 × 3, float64 | 680.8 | 342.9 | 1.99× faster |
| logical and | 1,024 elements | 755.5 | 380.4 | 1.99× faster |
| Output reuse: not equal | 512 × 3, float64 | 730.5 | 367.7 | 1.99× faster |
| integer operator.multiply | 3 elements, int64 | 266.0 | 133.6 | 1.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,799.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,799.0 | 1,400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,399.5 | 700.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,599.5 | 800.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,999.5 | 1,000.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,799.5 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,999.5 | 1,500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| subtract | 1,024 elements | 465.2 | 232.6 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,699.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,449.5 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 1,049.5 | 2.00× faster |
| integer floor divide | 3 elements, int64 | 248.4 | 123.9 | 2.00× faster |
| left shift | 3 elements | 248.6 | 123.8 | 2.01× faster |
| logical xor | 3 elements | 246.1 | 122.4 | 2.01× faster |
| bitwise invert | 3 elements | 218.2 | 108.2 | 2.02× faster |
| bitwise or | 3 elements | 244.5 | 121.1 | 2.02× faster |
| where(condition): 1d | 512 elements | 1,049.9 | 520.0 | 2.02× faster |
| arccos | 3 elements | 234.4 | 115.9 | 2.02× faster |
| integer operator.subtract | 1,024 elements, int64 | 534.9 | 264.2 | 2.02× faster |
| integer power | 3 elements, int64 | 246.4 | 121.6 | 2.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,449.0 | 8,599.0 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,550.0 | 2.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,199.0 | 5,999.0 | 2.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,231.6 | 3,061.1 | 2.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,119.9 | 550.0 | 2.04× faster |
| cos | 3 elements | 237.2 | 116.4 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,649.5 | 1,300.0 | 2.04× faster |
| signbit | 1,024 elements | 344.7 | 169.1 | 2.04× faster |
| absolute | 1,024 elements | 401.4 | 196.9 | 2.04× faster |
| exp | 1,024 elements | 3,127.3 | 1,532.6 | 2.04× faster |
| copy | 1,024 elements | 432.3 | 211.4 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,899.5 | 4,349.5 | 2.05× faster |
| logical and | 3 elements | 249.1 | 121.7 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 427.4 | 208.7 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 417.4 | 203.8 | 2.05× faster |
| bitwise xor | 3 elements | 250.5 | 122.3 | 2.05× faster |
| Arguments: take clip | 512 × 3, float64 | 1,853.6 | 904.5 | 2.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,249.5 | 3,049.5 | 2.05× faster |
| bitwise and | 3 elements | 253.6 | 123.7 | 2.05× faster |
| hypot | 3 elements | 249.0 | 121.2 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,549.5 | 6,100.0 | 2.06× faster |
| isscalar | 3 elements | 512.3 | 248.9 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,499.5 | 1,699.5 | 2.06× faster |
| Output reuse: signbit | 8 × 3, float64 | 347.8 | 168.9 | 2.06× faster |
| isscalar | 1,024 elements | 510.8 | 247.9 | 2.06× faster |
| integer operator.add | 1,024 elements, int64 | 515.1 | 249.9 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,999.5 | 4,849.5 | 2.06× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,650.0 | 800.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,599.5 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| integer remainder | 3 elements, int64 | 246.2 | 119.0 | 2.07× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 422.4 | 203.8 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,949.5 | 4,800.0 | 2.07× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,140.0 | 549.9 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 4,105.3 | 1,978.4 | 2.08× faster |
| invert | 3 elements | 232.2 | 111.9 | 2.08× faster |
| expm1 | 1,024 elements | 3,616.3 | 1,742.5 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| integer operator.power | 3 elements, int64 | 273.2 | 131.4 | 2.08× faster |
| negative | 1,024 elements | 412.3 | 198.3 | 2.08× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,249.5 | 600.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| tan | 3 elements | 235.7 | 113.1 | 2.08× faster |
| integer operator.bitwise and | 3 elements, int64 | 277.5 | 132.9 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 408.2 | 195.3 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: less | 512 × 3, float64 | 665.9 | 318.0 | 2.09× faster |
| integer not equal | 3 elements, int64 | 251.1 | 119.9 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| log1p | 1,024 elements | 4,719.6 | 2,249.3 | 2.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,099.0 | 1,000.0 | 2.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: fmin | 8 × 3, float64 | 417.5 | 198.8 | 2.10× faster |
| integer equal | 3 elements, int64 | 250.1 | 119.0 | 2.10× faster |
| sign | 1,024 elements | 743.7 | 353.8 | 2.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,850.0 | 2.11× faster |
| positive | 3 elements | 234.3 | 111.1 | 2.11× faster |
| integer less | 3 elements, int64 | 248.3 | 117.7 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| integer abs | 3 elements, int64 | 227.6 | 107.8 | 2.11× faster |
| column stack | 1,024 elements | 1,640.0 | 775.5 | 2.11× faster |
| greater equal | 3 elements | 239.2 | 113.0 | 2.12× faster |
| integer negative | 3 elements, int64 | 230.1 | 108.7 | 2.12× faster |
| not equal | 3 elements | 251.6 | 118.8 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 4,249.5 | 2.12× faster |
| integer less equal | 3 elements, int64 | 251.1 | 118.5 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D vector unary plus | pre-existing rows | 255.1 | 120.0 | 2.13× faster |
| arcsinh | 3 elements | 257.2 | 120.9 | 2.13× faster |
| less equal | 3 elements | 253.4 | 119.0 | 2.13× faster |
| Output reuse: round | 512 × 3, float64 | 1,143.0 | 536.7 | 2.13× faster |
| Array method: max | 1,024 elements | 508.5 | 238.6 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,600.0 | 4,500.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| integer greater equal | 3 elements, int64 | 256.2 | 120.0 | 2.13× faster |
| size | 1,024 elements | 196.5 | 92.0 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,446.4 | 2,549.3 | 2.14× faster |
| integer positive | 3 elements, int64 | 232.5 | 108.8 | 2.14× faster |
| concatenate | 3 elements | 378.5 | 177.1 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,999.5 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| integer absolute | 3 elements, int64 | 219.5 | 102.4 | 2.14× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 427.3 | 198.8 | 2.15× faster |
| Output reuse: add | 8 × 3, float64 | 427.3 | 198.8 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| operator.floordiv | 3 elements | 266.4 | 123.9 | 2.15× faster |
| equal | 3 elements | 248.4 | 115.5 | 2.15× faster |
| ceil | 1,024 elements | 399.4 | 185.7 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,799.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,799.5 | 1,300.0 | 2.15× faster |
| vstack | 1,024 elements | 1,520.1 | 705.8 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,849.0 | 5,500.0 | 2.15× faster |
| Output reuse: copysign | 8 × 3, float64 | 407.5 | 188.9 | 2.16× faster |
| integer operator.negative | 1,024 elements, int64 | 422.2 | 195.5 | 2.16× faster |
| integer true divide | 1,024 elements, int64 | 1,211.1 | 560.3 | 2.16× faster |
| 2D vector absolute value | pre-existing rows | 226.5 | 104.6 | 2.17× faster |
| tan | 1,024 elements | 4,309.7 | 1,989.5 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| integer maximum | 3 elements, int64 | 255.0 | 117.6 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,150.0 | 2.17× faster |
| less | 3 elements | 254.4 | 117.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,699.5 | 4,000.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,700.0 | 1,700.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,700.0 | 1,700.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,700.0 | 1,700.0 | 2.18× faster |
| Output reuse: tan | 512 × 3, float64 | 5,844.0 | 2,683.5 | 2.18× faster |
| right shift | 1,024 elements | 555.8 | 255.0 | 2.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| integer greater | 3 elements, int64 | 253.2 | 115.8 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,600.0 | 2.19× faster |
| floor | 1,024 elements | 416.0 | 190.1 | 2.19× faster |
| operator.xor | 3 elements | 277.2 | 126.6 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,200.0 | 4,199.5 | 2.19× faster |
| 3D vector absolute value | pre-existing rows | 232.1 | 105.9 | 2.19× faster |
| operator.left shift | 3 elements | 278.2 | 126.9 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,399.0 | 1,549.5 | 2.19× faster |
| frombuffer | 1,024 elements | 219.6 | 100.1 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,399.5 | 1,549.5 | 2.19× faster |
| operator.right shift | 3 elements | 278.9 | 127.1 | 2.19× faster |
| logical not | 3 elements | 236.4 | 107.6 | 2.20× faster |
| left shift | 1,024 elements | 517.6 | 235.5 | 2.20× faster |
| copysign | 1,024 elements | 688.5 | 313.1 | 2.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,199.0 | 1,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,999.0 | 5,000.0 | 2.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 546.7 | 248.5 | 2.20× faster |
| logical not | 1,024 elements | 689.7 | 313.3 | 2.20× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,899.5 | 5,399.5 | 2.20× faster |
| integer operator.bitwise or | 3 elements, int64 | 281.3 | 127.6 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,749.5 | 1,700.0 | 2.21× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,272.1 | 576.4 | 2.21× faster |
| integer operator.remainder | 3 elements, int64 | 269.0 | 121.8 | 2.21× faster |
| absolute | 3 elements | 221.4 | 100.2 | 2.21× faster |
| Output reuse: subtract | 8 × 3, float64 | 417.4 | 188.9 | 2.21× faster |
| Output reuse: minimum | 8 × 3, float64 | 417.4 | 188.8 | 2.21× faster |
| integer operator.less | 3 elements, int64 | 275.3 | 124.5 | 2.21× faster |
| abs | 3 elements | 237.3 | 107.1 | 2.22× faster |
| log | 3 elements | 233.8 | 105.5 | 2.22× faster |
| integer minimum | 3 elements, int64 | 253.1 | 114.1 | 2.22× faster |
| negative | 3 elements | 235.4 | 106.0 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,449.0 | 8,300.0 | 2.22× faster |
| sqrt | 3 elements | 225.2 | 101.3 | 2.22× faster |
| interp.periodic | 1,024 elements | 21,757.1 | 9,769.3 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,899.0 | 1,300.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,299.0 | 5,500.0 | 2.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 422.4 | 188.8 | 2.24× faster |
| integer operator.greater | 3 elements, int64 | 279.5 | 124.9 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| operator.right shift | 1,024 elements | 584.0 | 260.1 | 2.25× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,252.7 | 557.4 | 2.25× faster |
| integer operator.invert | 3 elements, int64 | 252.0 | 112.1 | 2.25× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,230.4 | 3,215.1 | 2.25× faster |
| reshape | 1,024 elements | 484.5 | 215.4 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| integer operator.equal | 3 elements, int64 | 283.5 | 126.0 | 2.25× faster |
| sign | 3 elements | 243.5 | 108.2 | 2.25× faster |
| integer operator.positive | 3 elements, int64 | 249.9 | 110.8 | 2.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 18,299.0 | 8,100.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 1,350.0 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,949.5 | 1,300.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,299.0 | 1,450.0 | 2.28× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,215.5 | 3,170.5 | 2.28× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,471.0 | 646.0 | 2.28× faster |
| integer operator.greater equal | 3 elements, int64 | 278.1 | 122.1 | 2.28× faster |
| integer operator.not equal | 3 elements, int64 | 282.0 | 123.8 | 2.28× faster |
| integer positive | 1,024 elements, int64 | 446.9 | 195.8 | 2.28× faster |
| operator.left shift | 1,024 elements | 546.6 | 239.2 | 2.29× faster |
| Output reuse: invert | 512 × 3, int64 | 636.1 | 278.3 | 2.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,545.8 | 2,425.1 | 2.29× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,099.9 | 480.0 | 2.29× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,668.6 | 1,162.8 | 2.29× faster |
| squeeze | 1 × 16 × 64 | 241.3 | 105.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,649.5 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,699.5 | 1,600.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,099.0 | 4,799.5 | 2.31× faster |
| ceil | 3 elements | 228.3 | 98.7 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,199.5 | 4,400.0 | 2.32× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,152.9 | 496.9 | 2.32× faster |
| arccos | 1,024 elements | 4,219.9 | 1,817.4 | 2.32× faster |
| integer operator.negative | 3 elements, int64 | 249.1 | 107.2 | 2.32× faster |
| integer operator.absolute | 3 elements, int64 | 246.0 | 105.7 | 2.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,099.0 | 900.0 | 2.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,099.5 | 900.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 899.5 | 2.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 899.5 | 2.33× faster |
| integer mod | 3 elements, int64 | 260.1 | 111.3 | 2.34× faster |
| floor | 3 elements | 234.2 | 100.2 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,900.0 | 3,800.0 | 2.34× faster |
| Array method: min | 1,024 elements | 524.6 | 223.9 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 437.1 | 186.1 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,299.0 | 1,400.0 | 2.36× faster |
| bitwise not | 1,024 elements | 433.7 | 184.0 | 2.36× faster |
| Output reuse: sin | 512 × 3, float64 | 5,083.6 | 2,156.7 | 2.36× faster |
| 2D vector negation | pre-existing rows | 254.9 | 108.0 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| integer operator.positive | 1,024 elements, int64 | 460.3 | 194.2 | 2.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,699.5 | 2.37× faster |
| integer divide | 1,024 elements, int64 | 1,282.6 | 540.7 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,000.0 | 2,100.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,499.0 | 4,399.5 | 2.39× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,699.5 | 4,900.0 | 2.39× faster |
| Output reuse: equal | 8 × 3, float64 | 427.3 | 178.9 | 2.39× faster |
| Output reuse: greater equal | 8 × 3, float64 | 427.3 | 178.9 | 2.39× faster |
| Output reuse: less | 8 × 3, float64 | 427.4 | 178.9 | 2.39× faster |
| Output reuse: greater | 8 × 3, float64 | 427.4 | 178.9 | 2.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,350.0 | 1,400.0 | 2.39× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 4,500.0 | 2.40× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 999.9 | 2.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 999.5 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 293.2 | 121.8 | 2.41× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 999.9 | 415.0 | 2.41× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,099.0 | 1,700.0 | 2.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,099.0 | 1,700.0 | 2.41× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,849.5 | 4,499.5 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 551.5 | 228.6 | 2.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| bitwise invert | 1,024 elements | 458.5 | 189.6 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,149.5 | 1,300.0 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,149.5 | 1,300.0 | 2.42× faster |
| Output reuse: power | 512 × 3, float64 | 9,953.6 | 4,104.7 | 2.42× faster |
| greater | 3 elements | 267.4 | 110.2 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,100.0 | 2,100.0 | 2.43× faster |
| divmod | 1,024 elements | 4,683.2 | 1,927.8 | 2.43× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,415.1 | 993.9 | 2.43× faster |
| transpose | 1 × 3 | 283.0 | 115.9 | 2.44× faster |
| invert | 1,024 elements | 468.9 | 191.9 | 2.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 437.3 | 178.9 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,600.0 | 2,700.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,200.0 | 900.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,200.0 | 899.9 | 2.44× faster |
| result type | 1,024 elements | 202.2 | 82.7 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,199.5 | 899.5 | 2.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,349.5 | 2.45× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,449.5 | 999.9 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 695.7 | 283.3 | 2.46× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,123.0 | 457.1 | 2.46× faster |
| arange | 3 elements | 288.5 | 117.4 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,949.5 | 1,200.0 | 2.46× faster |
| result type | 3 elements | 196.4 | 79.9 | 2.46× faster |
| integer operator.less equal | 3 elements, int64 | 291.1 | 118.4 | 2.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,100.0 | 850.0 | 2.47× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 849.5 | 2.47× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,699.5 | 1,900.0 | 2.47× faster |
| Array method: prod | 3 elements | 440.1 | 177.7 | 2.48× faster |
| Array method: max | 3 elements | 397.1 | 160.2 | 2.48× faster |
| unravel index | 3 elements | 509.8 | 205.6 | 2.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,500.0 | 2.48× faster |
| count nonzero | 3 elements | 197.5 | 79.6 | 2.48× faster |
| array equiv | 1,024 elements | 1,210.2 | 487.5 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,699.9 | 3,500.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,700.0 | 3,500.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,199.0 | 4,100.0 | 2.49× faster |
| column stack | 3 elements | 1,073.9 | 431.3 | 2.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 477.3 | 191.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,499.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,249.5 | 1,300.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,249.5 | 1,300.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,499.5 | 1,400.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,999.5 | 4,400.0 | 2.50× faster |
| Output reuse: log | 512 × 3, float64 | 5,317.2 | 2,126.9 | 2.50× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,200.0 | 2.50× faster |
| hypot | 1,024 elements | 3,888.4 | 1,555.2 | 2.50× faster |
| diag | 3 elements | 726.7 | 290.0 | 2.51× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,450.2 | 2,569.2 | 2.51× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,049.5 | 3,600.0 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,647.5 | 1,451.0 | 2.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 2,600.0 | 2.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,599.0 | 5,000.0 | 2.52× faster |
| squeeze | 1 × 3 | 197.0 | 78.1 | 2.52× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,109.9 | 440.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,599.0 | 4,200.0 | 2.52× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,099.5 | 3,600.0 | 2.53× faster |
| Array method: min | 3 elements | 392.9 | 155.4 | 2.53× faster |
| Output reuse: not equal | 8 × 3, float64 | 427.4 | 169.0 | 2.53× faster |
| around.decimals | 3 elements | 1,501.5 | 592.9 | 2.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,299.0 | 4,850.0 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,299.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,327.2 | 2,097.1 | 2.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,399.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,949.5 | 4,300.0 | 2.55× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,099.0 | 4,749.5 | 2.55× faster |
| Output reuse: left shift | 512 × 3, int64 | 735.5 | 288.2 | 2.55× faster |
| bool | scalar 3 | 185.7 | 72.7 | 2.55× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 1,800.0 | 2.56× faster |
| round.decimals | 3 elements | 1,517.5 | 592.9 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,250.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,049.5 | 800.0 | 2.56× faster |
| bool | scalar 1,024 | 187.7 | 73.2 | 2.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,647.5 | 1,421.2 | 2.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,699.0 | 6,499.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,049.5 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,199.5 | 4,349.5 | 2.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 2,600.0 | 2.58× faster |
| log2 | 1,024 elements | 3,500.9 | 1,356.5 | 2.58× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,514.5 | 974.0 | 2.58× faster |
| unravel index | 1,024 elements | 1,758.4 | 681.1 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| repeat | 1,024 elements | 1,789.2 | 692.4 | 2.58× faster |
| log | 1,024 elements | 3,486.4 | 1,349.0 | 2.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,200.0 | 850.0 | 2.59× faster |
| fliplr | 1,024 elements | 238.8 | 92.0 | 2.60× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,490.4 | 4,040.1 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,899.5 | 1,500.0 | 2.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,500.0 | 2.60× faster |
| shape | 3 elements | 181.1 | 69.6 | 2.60× faster |
| Array method: any | 3 elements | 689.5 | 264.9 | 2.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| integer abs | 1,024 elements, int64 | 476.7 | 182.1 | 2.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,099.5 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,099.5 | 800.0 | 2.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,099.5 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| Arguments: take clip | 8 × 3, float64 | 834.8 | 318.0 | 2.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,599.5 | 2.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 799.5 | 2.63× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,499.0 | 950.0 | 2.63× faster |
| Output reuse: maximum | 8 × 3, float64 | 497.0 | 188.8 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| sin out | 512 elements | 1,979.9 | 749.9 | 2.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| transpose | 16 × 64 | 306.4 | 115.9 | 2.64× faster |
| full | 1,024 elements | 634.2 | 239.8 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,499.5 | 1,700.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,499.0 | 5,100.0 | 2.65× faster |
| Arguments: index range | 512 × 3, float64 | 16,811.4 | 6,350.8 | 2.65× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,618.9 | 988.9 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,199.0 | 4,600.0 | 2.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,099.5 | 2,300.0 | 2.65× faster |
| 3D vector negation | pre-existing rows | 260.0 | 98.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,849.5 | 1,450.0 | 2.65× faster |
| cos | 1,024 elements | 4,201.2 | 1,582.2 | 2.66× faster |
| array equiv | 3 elements | 996.8 | 375.1 | 2.66× faster |
| diag | 32 elements | 952.1 | 358.1 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,049.5 | 4,899.0 | 2.66× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 1,200.0 | 2.67× faster |
| Output reuse: left shift | 8 × 3, int64 | 477.1 | 178.9 | 2.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 556.6 | 208.7 | 2.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,049.5 | 2.67× faster |
| arctan2 | 1,024 elements | 7,842.9 | 2,928.2 | 2.68× faster |
| Output reuse: positive | 512 × 3, float64 | 745.4 | 278.3 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,949.0 | 5,200.0 | 2.68× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,149.5 | 800.0 | 2.69× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,499.5 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: right shift | 8 × 3, int64 | 482.1 | 178.9 | 2.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,699.9 | 629.9 | 2.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,299.5 | 850.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,499.0 | 2,400.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,799.5 | 1,400.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,299.0 | 4,900.0 | 2.71× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,133.0 | 417.4 | 2.71× faster |
| searchsorted | 1,024 elements | 8,661.7 | 3,189.0 | 2.72× faster |
| Output reuse: round | 8 × 3, float64 | 810.0 | 298.2 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,350.0 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,999.5 | 1,100.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,549.5 | 2,400.0 | 2.73× faster |
| shape | 1,024 elements | 183.6 | 67.2 | 2.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,024.9 | 740.0 | 2.74× faster |
| Arguments: interp period | 512 elements | 8,641.8 | 3,150.6 | 2.74× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,199.5 | 800.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,849.5 | 1,400.0 | 2.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,599.5 | 2,400.0 | 2.75× faster |
| nonzero | 3 elements | 414.4 | 150.7 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,094.9 | 759.9 | 2.76× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,166.7 | 785.1 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,599.0 | 1,300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,799.0 | 3,900.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,099.0 | 2,200.0 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,049.5 | 1,100.0 | 2.77× faster |
| reshape | 3 elements | 504.9 | 182.1 | 2.77× faster |
| integer operator.invert | 1,024 elements, int64 | 493.5 | 177.9 | 2.77× faster |
| Arguments: reshape copy | 8 × 3, float64 | 854.7 | 308.1 | 2.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,799.5 | 2,450.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,499.0 | 900.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,499.5 | 900.0 | 2.78× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,499.5 | 900.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,500.0 | 900.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,499.0 | 899.5 | 2.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,029.9 | 730.0 | 2.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,150.0 | 2.78× faster |
| Arguments: unique equal nan | 512 elements | 6,475.0 | 2,325.6 | 2.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,900.0 | 3,900.0 | 2.79× faster |
| sinh | 1,024 elements | 6,081.5 | 2,172.3 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 999.9 | 2.80× faster |
| Output reuse: clip | 8 × 3, float64 | 1,421.3 | 506.9 | 2.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,099.0 | 1,100.0 | 2.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,099.5 | 1,100.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| intp | scalar 1,024 | 196.6 | 69.7 | 2.82× faster |
| divmod | 3 elements | 526.1 | 186.4 | 2.82× faster |
| eye | 32 × 32 | 940.6 | 332.8 | 2.83× faster |
| arange | 1,024 elements | 562.2 | 198.7 | 2.83× faster |
| sin | 1,024 elements | 3,981.3 | 1,406.9 | 2.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,099.5 | 1,800.0 | 2.83× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,098.3 | 387.6 | 2.83× faster |
| random.randint | 1,024 elements | 7,678.4 | 2,703.3 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| array equal | 1,024 elements | 1,035.1 | 363.6 | 2.85× faster |
| vstack | 3 elements | 1,222.7 | 429.3 | 2.85× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,279.9 | 800.0 | 2.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 397.3 | 139.4 | 2.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,149.5 | 1,800.0 | 2.86× faster |
| eye | 2 × 2 | 674.5 | 235.3 | 2.87× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,049.5 | 2,100.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,349.5 | 2,200.0 | 2.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,899.5 | 1,350.0 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,919.9 | 660.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,054.9 | 699.9 | 2.94× faster |
| trace | 1 × 3 | 706.3 | 240.3 | 2.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 850.0 | 2.94× faster |
| trace | 32 × 32 | 747.1 | 253.7 | 2.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,199.5 | 3,800.0 | 2.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,499.0 | 3,899.5 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,699.0 | 5,299.5 | 2.96× faster |
| Output reuse: right shift | 512 × 3, int64 | 854.7 | 288.2 | 2.97× faster |
| full like | 1,024 elements | 771.0 | 259.7 | 2.97× faster |
| array equal | 3 elements | 809.8 | 270.6 | 2.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,099.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,299.0 | 1,100.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,099.5 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,599.5 | 1,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,049.5 | 2,350.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 279.3 | 93.1 | 3.00× faster |
| where(condition): 2d | 512 × 2 | 4,169.8 | 1,389.9 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,449.5 | 1,149.5 | 3.00× faster |
| fliplr | 3 elements | 275.1 | 91.5 | 3.01× faster |
| Output reuse: sum | 512 × 3, float64 | 4,939.6 | 1,634.9 | 3.02× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,719.4 | 566.5 | 3.04× faster |
| int64 | scalar 1,024 | 213.1 | 70.2 | 3.04× faster |
| frombuffer.offset | 3 elements | 391.3 | 128.9 | 3.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,249.5 | 3.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,650.0 | 1,200.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,699.0 | 2,200.0 | 3.04× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,049.5 | 3.05× faster |
| intp | scalar 3 | 217.1 | 71.2 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| normalize | 1,024 elements | 1,813.4 | 593.8 | 3.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 849.5 | 3.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,500.0 | 4,400.0 | 3.07× faster |
| Array method: sum | 1,024 elements | 559.2 | 182.2 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,899.5 | 4,199.5 | 3.07× faster |
| positive | 1,024 elements | 616.7 | 200.6 | 3.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,352.4 | 3,041.3 | 3.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,000.0 | 1,300.0 | 3.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 517.7 | 168.1 | 3.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,699.5 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,699.9 | 549.9 | 3.09× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 522.8 | 168.9 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,099.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 4,999.5 | 3.10× faster |
| vecdot | 3 elements | 343.0 | 110.5 | 3.10× faster |
| isneginf | 1,024 elements | 1,059.5 | 340.7 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,549.0 | 5,000.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,000.0 | 2,249.5 | 3.11× faster |
| Output reuse: std | 512 × 3, float64 | 14,759.0 | 4,725.9 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,774.0 | 566.5 | 3.13× faster |
| sort | 3 elements, non-monotonic | 541.2 | 172.8 | 3.13× faster |
| 2D vector addition | indexed row, tuple as left operand | 535.9 | 170.7 | 3.14× faster |
| outer | 1,024 elements | 6,227.2 | 1,983.2 | 3.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,199.5 | 700.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 1,400.0 | 3.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,949.9 | 620.0 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,150.0 | 1,000.0 | 3.15× faster |
| stack | 1,024 elements | 1,815.1 | 575.6 | 3.15× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,136.8 | 675.9 | 3.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 541.1 | 171.1 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,199.5 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,199.5 | 3.17× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,262.2 | 397.6 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,499.5 | 1,100.0 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,499.5 | 1,100.0 | 3.18× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,252.3 | 392.6 | 3.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 2,099.5 | 3.19× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,967.9 | 616.2 | 3.19× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,055.0 | 1,262.2 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,399.5 | 3.22× faster |
| ones | 1,024 elements | 800.0 | 248.6 | 3.22× faster |
| Arguments: take wrap | 8 × 3, float64 | 864.6 | 268.3 | 3.22× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,768.9 | 4,576.8 | 3.23× faster |
| flatnonzero | 3 elements | 735.2 | 227.8 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,599.0 | 3,900.0 | 3.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,499.5 | 1,700.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,299.0 | 3,800.0 | 3.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 800.0 | 3.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| Array method: sum | 3 elements | 395.5 | 121.5 | 3.26× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 745.4 | 228.6 | 3.26× faster |
| random.rand | 3 elements | 423.7 | 129.9 | 3.26× faster |
| broadcast arrays | 1,024 elements | 887.9 | 272.1 | 3.26× faster |
| nanmax | 1,024 elements, finite/NaN | 1,709.6 | 523.2 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,099.0 | 3.28× faster |
| Array method: any | 1,024 elements | 856.3 | 261.4 | 3.28× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 556.8 | 169.6 | 3.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 700.0 | 3.29× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 536.3 | 163.1 | 3.29× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,249.9 | 379.9 | 3.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,949.5 | 1,200.0 | 3.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,982.6 | 4,542.0 | 3.30× faster |
| nanmin | 1,024 elements, finite/NaN | 1,713.6 | 519.3 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,300.0 | 1,299.5 | 3.31× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,919.9 | 579.9 | 3.31× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 545.9 | 164.7 | 3.31× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 534.3 | 160.7 | 3.32× faster |
| Arguments: index range | 8 × 3, float64 | 1,391.5 | 417.5 | 3.33× faster |
| 3D vector addition | indexed row, tuple as left operand | 574.9 | 172.4 | 3.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,349.5 | 1,600.0 | 3.34× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,399.0 | 4,899.0 | 3.35× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,700.0 | 1,400.0 | 3.36× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 548.5 | 163.3 | 3.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,999.9 | 595.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| moveaxis | 16 × 64 | 1,892.7 | 562.6 | 3.36× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,593.1 | 2,256.1 | 3.37× faster |
| diff | 3 elements | 1,317.7 | 391.5 | 3.37× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,449.5 | 3,100.0 | 3.37× faster |
| Array method: prod | 1,024 elements | 1,450.2 | 430.1 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,050.0 | 1,200.0 | 3.38× faster |
| integer mod | 1,024 elements, int64 | 1,524.6 | 451.4 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,399.5 | 1,300.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,799.0 | 1,700.0 | 3.41× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 568.1 | 166.4 | 3.41× faster |
| integer remainder | 1,024 elements, int64 | 1,547.2 | 453.1 | 3.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| int64 | scalar 3 | 214.6 | 62.7 | 3.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,049.5 | 3.43× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,582.6 | 461.3 | 3.43× faster |
| 2D vector dot product | pre-existing rows | 387.2 | 112.8 | 3.43× faster |
| argmax | 1,024 elements | 1,035.1 | 301.4 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 27,499.0 | 8,000.0 | 3.44× faster |
| ravel multi index | 3 elements | 586.5 | 170.3 | 3.44× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,028.6 | 298.2 | 3.45× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,449.5 | 1,000.0 | 3.45× faster |
| matmul | 3 elements | 473.0 | 137.1 | 3.45× faster |
| moveaxis | 1 × 3 | 1,946.4 | 564.1 | 3.45× faster |
| 3D vector addition | indexed row, tuple as right operand | 560.1 | 162.2 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,904.9 | 550.0 | 3.46× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,033.6 | 298.1 | 3.47× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 566.6 | 163.3 | 3.47× faster |
| Arguments: searchsorted right | 512 elements | 795.1 | 228.6 | 3.48× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 556.5 | 159.6 | 3.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,709.9 | 489.9 | 3.49× faster |
| 2D vector addition | indexed row, tuple as right operand | 543.6 | 155.6 | 3.49× faster |
| Arguments: fromiter count | 512 Python integers | 7,056.5 | 2,017.6 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| log10 | 1,024 elements | 5,139.4 | 1,463.4 | 3.51× faster |
| broadcast arrays | 3 elements | 900.3 | 256.2 | 3.51× faster |
| linspace: dtype=float64 | 512 samples | 3,134.8 | 890.0 | 3.52× faster |
| cumprod | 1,024 elements | 3,886.8 | 1,102.3 | 3.53× faster |
| identity | 32 × 32 | 1,306.2 | 370.1 | 3.53× faster |
| all | 1,024 elements | 1,363.5 | 386.0 | 3.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,299.0 | 1,500.0 | 3.53× faster |
| Array protocol: iter | 3 int64 elements | 541.7 | 153.2 | 3.54× faster |
| remainder | 1,024 elements | 4,297.9 | 1,213.0 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,800.0 | 2,200.0 | 3.55× faster |
| diff | 1,024 elements | 1,601.7 | 451.7 | 3.55× faster |
| integer operator.matmul | 3 elements, int64 | 465.3 | 131.2 | 3.55× faster |
| matmul | 1,024 elements | 768.3 | 216.6 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,099.0 | 2,000.0 | 3.55× faster |
| Arguments: std correction | 512 × 3, float64 | 14,659.7 | 4,124.5 | 3.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| radians | 1,024 elements | 1,051.1 | 295.1 | 3.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,813.8 | 506.9 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| meshgrid | two 32-element vectors | 7,573.2 | 2,112.4 | 3.59× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,033.6 | 288.2 | 3.59× faster |
| stack | 3 elements | 1,368.1 | 381.1 | 3.59× faster |
| deg2rad | 1,024 elements | 1,094.1 | 304.3 | 3.60× faster |
| squared distance | 1,024 elements | 1,210.5 | 336.3 | 3.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| Array protocol: repr | 1,024 int64 elements | 18,694.0 | 5,171.6 | 3.61× faster |
| 2D vector addition | existing row, tuple as right operand | 452.3 | 125.1 | 3.62× faster |
| broadcast shapes | 1,024 elements | 859.5 | 237.3 | 3.62× faster |
| 2D vector addition | existing row, tuple as left operand | 448.5 | 123.8 | 3.62× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 864.7 | 238.6 | 3.62× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 454.3 | 125.2 | 3.63× faster |
| Output reuse: radians | 512 × 3, float64 | 1,520.6 | 417.4 | 3.64× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 468.4 | 128.3 | 3.65× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.9 | 124.0 | 3.65× faster |
| 3D vector addition | existing row, tuple as left operand | 469.2 | 128.1 | 3.66× faster |
| nonzero | 1,024 elements | 2,092.2 | 571.0 | 3.66× faster |
| Arguments: ones like shape | 8 × 3, float64 | 874.6 | 238.6 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,399.0 | 1,200.0 | 3.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,399.0 | 4,200.0 | 3.67× faster |
| broadcast shapes | 3 elements | 852.1 | 232.3 | 3.67× faster |
| ones like | 1,024 elements | 888.9 | 242.3 | 3.67× faster |
| where | 3 elements | 501.4 | 136.6 | 3.67× faster |
| 2D vector subtraction | existing row, tuple as right operand | 458.4 | 124.7 | 3.68× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 452.1 | 122.7 | 3.68× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,950.0 | 800.0 | 3.69× faster |
| Output reuse: stack | 8 × 3, float64 | 1,908.2 | 516.8 | 3.69× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 459.5 | 124.4 | 3.69× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.3 | 127.5 | 3.70× faster |
| Output reuse: argmax | 8 × 3, float64 | 844.8 | 228.5 | 3.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,700.0 | 3.70× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,964.9 | 530.0 | 3.71× faster |
| operator.matmul | 3 elements | 367.1 | 99.0 | 3.71× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,360.4 | 636.1 | 3.71× faster |
| 3D vector addition | existing row, tuple as right operand | 474.5 | 127.4 | 3.72× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 468.5 | 124.8 | 3.75× faster |
| frombuffer.offset | 1,024 elements | 413.2 | 110.0 | 3.76× faster |
| Arguments: searchsorted right | 8 elements | 785.2 | 208.7 | 3.76× faster |
| fromiter | 1,024 elements | 13,443.0 | 3,568.1 | 3.77× faster |
| linalg.norm | 1,024 elements | 1,149.7 | 304.8 | 3.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,659.9 | 440.0 | 3.77× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,242.4 | 328.0 | 3.79× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 457.6 | 120.6 | 3.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 473.6 | 124.6 | 3.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,869.9 | 490.0 | 3.82× faster |
| Array method: all | 3 elements | 612.5 | 160.5 | 3.82× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,138.0 | 298.2 | 3.82× faster |
| 3D vector subtraction | existing row, tuple as left operand | 471.1 | 123.4 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| identity | 2 × 2 | 1,060.0 | 277.1 | 3.83× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,754.2 | 457.2 | 3.84× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,878.7 | 1,530.5 | 3.84× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 468.7 | 121.7 | 3.85× faster |
| Output reuse: argmin | 8 × 3, float64 | 844.8 | 218.7 | 3.86× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,091.3 | 1,833.7 | 3.87× faster |
| linspace: retstep=True | 512 samples | 2,864.8 | 739.9 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,287.4 | 1,361.6 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,049.5 | 3,100.0 | 3.89× faster |
| ptp | 1,024 elements | 1,452.0 | 373.1 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,499.0 | 3,200.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| mod | 1,024 elements | 4,773.2 | 1,215.9 | 3.93× faster |
| where | 1,024 elements | 1,100.3 | 280.0 | 3.93× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,689.9 | 430.0 | 3.93× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,038.9 | 1,282.1 | 3.93× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,049.0 | 2,300.0 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,299.0 | 1,600.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| integer true divide | 3 elements, int64 | 525.6 | 133.1 | 3.95× faster |
| integer divide | 3 elements, int64 | 527.7 | 133.6 | 3.95× faster |
| expand dims | 3 elements | 1,139.1 | 287.5 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,299.0 | 3,099.5 | 3.97× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,119.9 | 530.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,399.5 | 4.00× faster |
| ix  | 1,024 elements | 1,938.9 | 483.2 | 4.01× faster |
| linspace: dtype=bool | 512 samples | 3,384.8 | 840.0 | 4.03× faster |
| integer operator.true divide | 3 elements, int64 | 540.3 | 133.0 | 4.06× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,465.0 | 360.0 | 4.07× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,013.7 | 248.5 | 4.08× faster |
| Output reuse: mean | 512 × 3, float64 | 6,082.5 | 1,490.8 | 4.08× faster |
| broadcast to | 3 elements | 1,570.9 | 385.0 | 4.08× faster |
| flatnonzero | 1,024 elements | 2,487.1 | 605.4 | 4.11× faster |
| ix  | 3 elements | 1,921.5 | 467.4 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| broadcast to | 1,024 elements | 1,562.9 | 377.5 | 4.14× faster |
| linspace: dtype=int64 | 512 samples | 3,944.8 | 949.9 | 4.15× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,482.4 | 1,073.3 | 4.18× faster |
| hstack | 1,024 elements | 1,438.9 | 343.5 | 4.19× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 199.9 | 4.20× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,216.4 | 526.8 | 4.21× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,297.0 | 308.1 | 4.21× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,759.1 | 417.4 | 4.21× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,262.5 | 1,247.3 | 4.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,519.4 | 5,095.9 | 4.22× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,490.8 | 352.8 | 4.23× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,568.5 | 6,744.6 | 4.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,054.9 | 485.0 | 4.24× faster |
| Array protocol: iter | 1,024 int64 elements | 21,730.9 | 5,120.1 | 4.24× faster |
| Output reuse: var | 512 × 3, float64 | 14,197.5 | 3,339.4 | 4.25× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,659.9 | 390.0 | 4.26× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,326.6 | 3,334.4 | 4.30× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,411.3 | 328.0 | 4.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 1,300.0 | 4.31× faster |
| degrees | 1,024 elements | 1,089.4 | 252.6 | 4.31× faster |
| rad2deg | 1,024 elements | 1,092.5 | 253.0 | 4.32× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,548.4 | 6,839.6 | 4.32× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,564.8 | 590.0 | 4.35× faster |
| unique: return index | 512 elements | 7,699.6 | 1,769.9 | 4.35× faster |
| full | 3 elements | 424.3 | 97.5 | 4.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,575.1 | 3,339.5 | 4.36× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 190.0 | 4.37× faster |
| take | 3 elements | 661.1 | 151.3 | 4.37× faster |
| Arguments: var correction | 512 × 3, float64 | 14,122.9 | 3,225.1 | 4.38× faster |
| rollaxis | 16 × 64 | 501.9 | 114.4 | 4.39× faster |
| cumsum | 1,024 elements | 3,772.5 | 859.5 | 4.39× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,810.6 | 1,997.7 | 4.41× faster |
| zeros like: dtype=bool | 512 elements | 889.9 | 200.0 | 4.45× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,711.0 | 1,058.5 | 4.45× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,919.7 | 1,103.2 | 4.46× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 12,050.0 | 2,700.0 | 4.46× faster |
| interp | 1,024 elements | 3,100.1 | 694.0 | 4.47× faster |
| zeros like: dtype=float | 8 elements | 850.0 | 190.0 | 4.47× faster |
| isposinf | 1,024 elements | 1,371.4 | 306.4 | 4.48× faster |
| array split | 1,024 elements | 4,282.8 | 955.6 | 4.48× faster |
| array split | 3 elements | 3,697.9 | 823.7 | 4.49× faster |
| split | 1,024 elements | 4,680.3 | 1,041.6 | 4.49× faster |
| dot | 1,024 elements | 701.8 | 156.0 | 4.50× faster |
| zeros like: dtype=int | 512 elements | 990.0 | 219.9 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,599.5 | 799.5 | 4.50× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,759.9 | 389.9 | 4.51× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,975.5 | 879.6 | 4.52× faster |
| repeat | 3 elements | 618.3 | 136.8 | 4.52× faster |
| Output reuse: stack | 512 × 3, float64 | 4,919.7 | 1,088.3 | 4.52× faster |
| meshgrid | two 3-element vectors | 6,831.6 | 1,510.7 | 4.52× faster |
| rollaxis | 1 × 3 | 519.8 | 114.4 | 4.54× faster |
| Output reuse: prod | 512 × 3, float64 | 4,517.2 | 993.9 | 4.54× faster |
| expand dims | 1,024 elements | 1,154.5 | 253.2 | 4.56× faster |
| split | 3 elements | 4,114.7 | 899.8 | 4.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,461.0 | 318.0 | 4.59× faster |
| interp.unordered | 3 elements | 471.5 | 102.6 | 4.60× faster |
| full like | 3 elements | 558.1 | 121.4 | 4.60× faster |
| Output reuse: logical and | 8 × 3, float64 | 914.4 | 198.8 | 4.60× faster |
| dot | 3 elements | 383.0 | 82.9 | 4.62× faster |
| 3D vector dot product | pre-existing rows | 387.5 | 83.8 | 4.62× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,852.4 | 616.2 | 4.63× faster |
| distance | 1,024 elements | 1,695.9 | 366.3 | 4.63× faster |
| linspace: endpoint=False | 512 samples | 2,699.9 | 580.0 | 4.66× faster |
| unique with inverse indices | 512 elements, int64, reversed | 12,649.5 | 2,700.0 | 4.68× faster |
| bincount | 1,024 elements | 1,200.8 | 255.2 | 4.71× faster |
| vecdot | 1,024 elements | 735.3 | 155.8 | 4.72× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,129.6 | 874.6 | 4.72× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,219.9 | 470.0 | 4.72× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 220.0 | 4.73× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,003.5 | 5,699.7 | 4.74× faster |
| zeros like: dtype=float | 512 elements | 995.0 | 210.0 | 4.74× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,099.9 | 440.0 | 4.77× faster |
| Output reuse: amax | 512 × 3, float64 | 8,308.7 | 1,739.3 | 4.78× faster |
| 2D vector cross product | pre-existing rows | 368.5 | 76.9 | 4.79× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,084.8 | 435.0 | 4.79× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,620.0 | 337.9 | 4.79× faster |
| Output reuse: sum | 8 × 3, float64 | 1,336.8 | 278.3 | 4.80× faster |
| inner | 3 elements | 442.1 | 91.6 | 4.83× faster |
| Output reuse: logical or | 8 × 3, float64 | 914.4 | 188.8 | 4.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| Array method: mean | 1,024 elements | 1,551.3 | 318.6 | 4.87× faster |
| clip | 1,024 elements | 1,712.0 | 351.5 | 4.87× faster |
| Output reuse: isneginf | 8 × 3, float64 | 824.9 | 169.0 | 4.88× faster |
| around | 1,024 elements | 857.8 | 175.7 | 4.88× faster |
| array | 1,024 elements | 17,556.1 | 3,591.6 | 4.89× faster |
| round | 1,024 elements | 968.0 | 197.4 | 4.90× faster |
| squared length | 1,024 elements | 758.9 | 154.6 | 4.91× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,610.1 | 328.0 | 4.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| inner | 1,024 elements | 748.3 | 151.8 | 4.93× faster |
| prod | 1,024 elements | 1,866.3 | 378.0 | 4.94× faster |
| operator.matmul | 1,024 elements | 738.7 | 147.7 | 5.00× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,101.3 | 1,416.3 | 5.01× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,734.3 | 337.9 | 5.13× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,449.8 | 670.0 | 5.15× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,114.9 | 410.0 | 5.16× faster |
| 2D vector squared length | pre-existing rows | 423.2 | 81.7 | 5.18× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,414.8 | 460.0 | 5.25× faster |
| Arguments: unique options | 512 elements | 15,360.3 | 2,917.1 | 5.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 1,300.0 | 5.27× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,729.4 | 328.0 | 5.27× faster |
| Output reuse: take | 512 × 3, float64 | 2,161.6 | 407.5 | 5.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,899.0 | 1,300.0 | 5.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,399.5 | 1,200.0 | 5.33× faster |
| argwhere | 1,024 elements | 3,458.3 | 644.9 | 5.36× faster |
| interp | 3 elements | 542.7 | 100.6 | 5.39× faster |
| 3D vector squared length | pre-existing rows | 443.9 | 81.9 | 5.42× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,510.6 | 278.3 | 5.43× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,297.0 | 238.5 | 5.44× faster |
| argmin | 1,024 elements | 1,021.7 | 187.5 | 5.45× faster |
| squared length | 3 elements | 438.3 | 80.3 | 5.46× faster |
| std | 1,024 elements | 5,567.0 | 1,018.6 | 5.47× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,446.4 | 988.9 | 5.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,150.8 | 1,287.1 | 5.56× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,053.5 | 188.9 | 5.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,199.5 | 5.59× faster |
| Output reuse: prod | 8 × 3, float64 | 1,277.1 | 228.6 | 5.59× faster |
| diagflat | 32 elements | 2,447.3 | 436.2 | 5.61× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,003.8 | 178.9 | 5.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,939.5 | 874.6 | 5.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| Array method: mean | 3 elements | 1,371.1 | 239.5 | 5.72× faster |
| ones | 3 elements | 582.1 | 101.3 | 5.75× faster |
| amax | 1,024 elements | 1,130.4 | 195.4 | 5.79× faster |
| argsort | 3 elements, non-monotonic | 786.1 | 135.4 | 5.81× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,212.5 | 208.7 | 5.81× faster |
| linalg.det | 32 × 32 | 5,800.5 | 997.3 | 5.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,100.0 | 5.82× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,860.0 | 834.9 | 5.82× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,494.6 | 427.4 | 5.84× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,569.8 | 440.0 | 5.84× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,459.8 | 420.0 | 5.86× faster |
| argmin | 3 elements | 718.8 | 122.4 | 5.87× faster |
| determinant | 32 × 32 | 5,823.1 | 991.0 | 5.88× faster |
| amin | 1,024 elements | 1,136.9 | 192.6 | 5.90× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,599.8 | 440.0 | 5.91× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,810.7 | 1,490.8 | 5.91× faster |
| Output reuse: amax | 8 × 3, float64 | 1,411.3 | 238.5 | 5.92× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,334.2 | 2,559.9 | 5.99× faster |
| searchsorted | 3 elements | 583.5 | 97.0 | 6.02× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,972.0 | 1,157.8 | 6.02× faster |
| Array protocol: contains | 1,024 int64 elements | 1,211.7 | 201.0 | 6.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,849.5 | 1,300.0 | 6.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,049.5 | 1,000.0 | 6.05× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,210.0 | 200.0 | 6.05× faster |
| hstack | 3 elements | 993.9 | 163.9 | 6.06× faster |
| argmax | 3 elements | 748.6 | 123.4 | 6.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,699.5 | 1,100.0 | 6.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| ravel multi index | 1,024 elements | 3,645.3 | 597.4 | 6.10× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,033.7 | 169.0 | 6.12× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,229.9 | 200.0 | 6.15× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,898.3 | 308.1 | 6.16× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,000.0 | 2,099.5 | 6.19× faster |
| unique: return index | 8 elements | 2,609.8 | 419.9 | 6.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,849.5 | 1,100.0 | 6.23× faster |
| outer | 3 elements | 1,069.0 | 170.6 | 6.27× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,684.6 | 268.3 | 6.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,749.5 | 1,539.9 | 6.33× faster |
| isclose | 1,024 elements | 9,791.3 | 1,536.5 | 6.37× faster |
| Output reuse: take | 8 × 3, float64 | 1,272.2 | 198.7 | 6.40× faster |
| random.uniform | 3 elements | 1,111.7 | 173.3 | 6.41× faster |
| Output reuse: amin | 8 × 3, float64 | 1,485.8 | 228.6 | 6.50× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,439.9 | 219.9 | 6.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,900.0 | 900.0 | 6.56× faster |
| diagflat | 3 elements | 2,178.2 | 330.8 | 6.58× faster |
| any | 3 elements | 1,095.3 | 166.1 | 6.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,799.4 | 1,480.0 | 6.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,999.0 | 900.0 | 6.67× faster |
| isneginf | 3 elements | 816.8 | 122.4 | 6.67× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 13,400.0 | 1,999.0 | 6.70× faster |
| ones like | 3 elements | 674.5 | 100.5 | 6.71× faster |
| sum | 1,024 elements | 1,238.7 | 183.9 | 6.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,644.3 | 2,019.9 | 6.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 900.0 | 6.78× faster |
| Output reuse: amin | 512 × 3, float64 | 8,428.1 | 1,242.3 | 6.78× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,654.8 | 243.5 | 6.80× faster |
| Output reuse: all | 8 × 3, float64 | 1,490.8 | 218.7 | 6.82× faster |
| around | 3 elements | 703.0 | 101.6 | 6.92× faster |
| Output reuse: any | 8 × 3, float64 | 1,515.6 | 218.7 | 6.93× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,284.4 | 1,474.9 | 6.97× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,859.9 | 410.0 | 6.98× faster |
| zeros like | 1,024 elements | 968.5 | 138.5 | 6.99× faster |
| tile | 1,024 elements | 2,126.5 | 303.9 | 7.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,739.3 | 248.5 | 7.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 7,049.5 | 1,000.0 | 7.05× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,969.8 | 420.0 | 7.07× faster |
| linspace: retstep=True | 8 samples | 2,479.9 | 350.0 | 7.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,139.9 | 300.0 | 7.13× faster |
| cumsum | 3 elements | 969.0 | 135.3 | 7.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,749.5 | 800.0 | 7.19× faster |
| linspace: endpoint=False | 8 samples | 2,344.9 | 325.0 | 7.22× faster |
| linspace: dtype=int64 | 8 samples | 3,214.8 | 445.0 | 7.22× faster |
| prod | 3 elements | 904.8 | 124.9 | 7.24× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,389.3 | 1,709.9 | 7.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 7,300.0 | 1,000.0 | 7.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,381.5 | 188.8 | 7.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,349.0 | 1,000.0 | 7.35× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,818.6 | 3,509.8 | 7.36× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,818.6 | 3,494.8 | 7.39× faster |
| round | 3 elements | 777.8 | 105.0 | 7.41× faster |
| linspace | 1,024 elements | 3,082.5 | 415.7 | 7.42× faster |
| zeros like | 3 elements | 748.0 | 100.4 | 7.45× faster |
| ptp | 3 elements | 1,284.4 | 171.6 | 7.48× faster |
| fabs | 1,024 elements | 1,794.7 | 238.3 | 7.53× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,599.5 | 1,000.0 | 7.60× faster |
| squared distance | 3 elements | 651.7 | 84.0 | 7.76× faster |
| linspace: dtype=bool | 8 samples | 3,189.8 | 410.0 | 7.78× faster |
| any | 1,024 elements | 1,282.9 | 164.6 | 7.79× faster |
| 2D vector squared distance | pre-existing rows | 660.9 | 84.7 | 7.80× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,789.0 | 228.6 | 7.83× faster |
| interp.unordered | 1,024 elements | 35,154.8 | 4,481.7 | 7.84× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,850.0 | 1,000.0 | 7.85× faster |
| linspace: dtype=float64 | 8 samples | 3,189.9 | 400.0 | 7.97× faster |
| allclose | 1,024 elements | 11,136.3 | 1,394.8 | 7.98× faster |
| nansum | 1,024 elements, finite/NaN | 4,044.1 | 504.4 | 8.02× faster |
| mean | 1,024 elements | 1,754.4 | 217.4 | 8.07× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,653.7 | 327.9 | 8.09× faster |
| 3D vector squared distance | pre-existing rows | 691.1 | 84.7 | 8.16× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,358.7 | 2,944.8 | 8.27× faster |
| Arguments: interp period | 8 elements | 5,615.4 | 675.8 | 8.31× faster |
| interp.periodic | 3 elements | 5,000.4 | 593.9 | 8.42× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,853.5 | 218.6 | 8.48× faster |
| indices | 2 × 2 | 1,559.3 | 183.7 | 8.49× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,129.9 | 250.0 | 8.52× faster |
| amax | 3 elements | 1,002.3 | 116.1 | 8.63× faster |
| cumprod | 3 elements | 1,057.2 | 121.8 | 8.68× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,669.9 | 190.0 | 8.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,158.6 | 2,959.9 | 8.84× faster |
| Output reuse: any | 512 × 3, float64 | 5,009.1 | 566.5 | 8.84× faster |
| amin | 3 elements | 1,013.0 | 114.1 | 8.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,803.5 | 2,999.9 | 8.93× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,918.5 | 2,999.9 | 8.97× faster |
| 3D vector length (norm) | pre-existing rows | 845.7 | 94.0 | 9.00× faster |
| sum | 3 elements | 1,047.9 | 116.2 | 9.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,003.5 | 2,979.9 | 9.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,933.5 | 2,959.9 | 9.10× faster |
| isposinf | 3 elements | 1,007.8 | 107.9 | 9.34× faster |
| 2D vector length (norm) | pre-existing rows | 844.4 | 90.3 | 9.35× faster |
| Output reuse: mean | 8 × 3, float64 | 2,231.3 | 238.5 | 9.36× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,614.8 | 1,773.3 | 9.37× faster |
| linalg.norm | 3 elements | 820.2 | 87.3 | 9.40× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,889.9 | 200.0 | 9.45× faster |
| roll | 1,024 elements | 4,194.8 | 443.2 | 9.46× faster |
| clip | 3 elements | 1,390.9 | 146.7 | 9.48× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,888.4 | 198.8 | 9.50× faster |
| 2D vector distance | pre-existing rows | 1,070.4 | 112.4 | 9.52× faster |
| 3D vector distance | pre-existing rows | 1,107.7 | 115.7 | 9.57× faster |
| all | 3 elements | 1,194.8 | 121.7 | 9.82× faster |
| distance | 3 elements | 1,111.8 | 111.0 | 10.02× faster |
| cross | 1,024 × 3 | 16,313.5 | 1,609.8 | 10.13× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,909.6 | 780.0 | 10.14× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,836.7 | 1,518.4 | 10.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 52,282.2 | 4,904.7 | 10.66× faster |
| 2D vector normalization | pre-existing rows | 1,262.4 | 115.3 | 10.95× faster |
| normalize | 3 elements | 1,197.1 | 107.2 | 11.17× faster |
| 3D vector normalization | pre-existing rows | 1,261.1 | 111.9 | 11.27× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,633.8 | 228.6 | 11.52× faster |
| Output reuse: var | 8 × 3, float64 | 5,272.5 | 457.1 | 11.53× faster |
| Output reuse: all | 512 × 3, float64 | 6,032.7 | 516.8 | 11.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,799.0 | 1,000.0 | 11.80× faster |
| nansum | 3 elements, finite/NaN | 2,228.5 | 187.5 | 11.89× faster |
| mean | 3 elements | 1,624.6 | 132.3 | 12.28× faster |
| random.randint | 3 elements | 2,754.1 | 223.0 | 12.35× faster |
| roll | 3 elements | 3,895.8 | 313.9 | 12.41× faster |
| unique: return counts | 8 elements | 4,749.7 | 380.0 | 12.50× faster |
| determinant | 3 × 3 | 1,545.1 | 123.6 | 12.50× faster |
| linalg.det | 3 × 3 | 1,546.8 | 123.2 | 12.56× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,978.5 | 2,199.9 | 12.72× faster |
| Arguments: unique equal nan | 8 elements | 4,720.9 | 367.7 | 12.84× faster |
| Output reuse: std | 8 × 3, float64 | 5,545.9 | 427.4 | 12.98× faster |
| Array protocol: contains | 3 int64 elements | 1,010.2 | 77.7 | 13.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,138.3 | 387.6 | 13.26× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,883.5 | 2,164.9 | 13.34× faster |
| tile | 3 elements | 1,874.3 | 140.3 | 13.36× faster |
| Arguments: var correction | 8 × 3, float64 | 5,183.1 | 387.6 | 13.37× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,304.6 | 529.9 | 13.78× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,283.4 | 2,189.8 | 13.83× faster |
| linspace | 3 elements | 2,538.7 | 181.2 | 14.01× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 23,893.7 | 1,669.9 | 14.31× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,217.8 | 357.8 | 14.58× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,194.5 | 560.0 | 14.63× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,163.2 | 352.8 | 14.63× faster |
| nanmax | 3 elements, finite/NaN | 1,617.5 | 110.0 | 14.70× faster |
| nanmin | 3 elements, finite/NaN | 1,600.6 | 108.0 | 14.82× faster |
| argwhere | 3 elements | 1,780.0 | 119.4 | 14.91× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,914.7 | 318.0 | 15.46× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 28,938.4 | 1,864.9 | 15.52× faster |
| Arguments: unique options | 8 elements | 8,388.2 | 536.7 | 15.63× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,078.5 | 1,699.9 | 15.93× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,173.6 | 1,699.9 | 15.99× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,673.6 | 1,659.9 | 16.07× faster |
| Arguments: std correction | 8 × 3, float64 | 5,501.0 | 328.0 | 16.77× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,333.6 | 1,549.9 | 16.99× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,943.6 | 1,489.9 | 17.41× faster |
| unique | 1,024 elements | 7,781.0 | 437.4 | 17.79× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,533.5 | 1,459.9 | 18.17× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,747.8 | 854.7 | 18.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,898.5 | 1,000.0 | 19.90× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,288.7 | 1,264.9 | 19.99× faster |
| unique | 3 elements | 4,667.0 | 216.6 | 21.55× faster |
| std | 3 elements | 4,898.4 | 223.5 | 21.92× faster |
| isclose | 3 elements | 7,926.0 | 266.1 | 29.79× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,514.7 | 616.2 | 31.67× faster |
| unique: axis=0, return index | 8 × 2 | 15,294.2 | 479.9 | 31.87× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,208.8 | 619.9 | 34.21× faster |
| unique: axis=0, return counts | 8 × 2 | 17,894.1 | 480.0 | 37.28× faster |
| unique: axis=0, return counts | 512 × 2 | 141,232.4 | 3,719.8 | 37.97× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,596.5 | 4,049.8 | 38.42× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 201,532.3 | 5,048.8 | 39.92× faster |
| unique: axis=0, return index | 512 × 2 | 147,217.0 | 3,379.8 | 43.56× faster |
| allclose | 3 elements | 9,052.1 | 138.8 | 65.22× faster |
| Array protocol: repr | 3 int64 elements | 12,795.8 | 133.3 | 95.99× faster |
| cross | 3 elements | 11,271.3 | 101.9 | 110.61× faster |
| 3D vector cross product | pre-existing rows | 12,294.8 | 101.6 | 121.01× faster |
| coplanar | 4 points | 12,406.5 | 55.3 | 224.35× faster |
| coplanar | 1,024 points | 649,959.5 | 868.9 | 748.03× faster |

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

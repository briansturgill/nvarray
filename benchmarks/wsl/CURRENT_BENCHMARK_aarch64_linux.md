# nvarray full benchmark (aarch64, linux)

**2026-12-16 04:57 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **2.33× faster** · Average nvarray vs NumPy: **3.87× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| integer operator.matmul **NumPy wins** | 1,024 elements, int64 | 1,130.2 | 2,072.0 | 1.83× slower |
| Array method: all **NumPy wins** | 1,024 elements | 677.4 | 987.0 | 1.46× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 149.2 | 169.0 | 1.13× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 149.2 | 159.1 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.2 | 61.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.2 | 59.7 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 57.7 | 58.7 | 1.02× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 528.4 | 536.2 | 1.01× slower |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 700.0 | 700.0 | same speed |
| asarray | 1,024 elements | 58.7 | 58.7 | same speed |
| Array protocol: len | 3 int64 elements | 51.2 | 51.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.6 | 51.2 | 1.01× faster |
| Array method: tolist | 3 elements | 120.2 | 118.3 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 194.8 | 191.7 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 80,170.2 | 76,624.1 | 1.05× faster |
| Array method: tolist | 1,024 elements | 15,225.7 | 14,324.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 67,828.0 | 63,734.7 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 149.1 | 139.2 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 149.2 | 139.2 | 1.07× faster |
| Array method: transpose | 1,024 elements | 178.2 | 165.8 | 1.07× faster |
| Array method: tobytes | 3 elements | 89.1 | 81.2 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,842.9 | 59,397.5 | 1.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 900.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 255.0 | 229.4 | 1.11× faster |
| Array method: reshape | 1,024 elements | 152.2 | 136.5 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,181.6 | 1,047.5 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 123.5 | 109.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,038.9 | 915.5 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,143.0 | 47,587.1 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.1 | 139.2 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 191.7 | 166.3 | 1.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,200.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Output reuse: square | 512 × 3, float64 | 427.7 | 358.0 | 1.19× faster |
| Array method: ravel | 1,024 elements | 105.8 | 86.9 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 750.0 | 600.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 799.9 | 1.25× faster |
| Arguments: astype dtype | 512 × 3, float64 | 512.2 | 407.8 | 1.26× faster |
| Array method: reshape | 3 elements | 144.6 | 115.0 | 1.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 900.0 | 1.28× faster |
| Array method: ravel | 3 elements | 105.2 | 82.3 | 1.28× faster |
| square | 1,024 elements | 335.9 | 260.7 | 1.29× faster |
| Output reuse: add | 512 × 3, float64 | 576.8 | 447.5 | 1.29× faster |
| zeros | 1,024 elements | 180.8 | 140.2 | 1.29× faster |
| Array method: transpose | 3 elements | 185.2 | 143.4 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 706.1 | 537.1 | 1.31× faster |
| nvarray | 3 elements | 119.2 | 89.7 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 799.9 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 750.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 600.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,650.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 899.9 | 1.33× faster |
| in-place power | 3 elements | 795.0 | 596.0 | 1.33× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 348.0 | 258.6 | 1.35× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 616.6 | 457.5 | 1.35× faster |
| Arguments: bincount weights | 512 elements | 835.4 | 616.6 | 1.35× faster |
| empty | 1,024 elements | 138.9 | 102.3 | 1.36× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,110.8 | 5,236.2 | 1.36× faster |
| indices | 32 × 32 | 2,122.8 | 1,562.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,300.0 | 950.0 | 1.37× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 800.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 799.9 | 1.38× faster |
| true divide | 1,024 elements | 435.4 | 316.4 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,450.0 | 1.38× faster |
| Output reuse: degrees | 8 × 3, float64 | 288.4 | 208.8 | 1.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,150.5 | 5,900.0 | 1.38× faster |
| divide | 1,024 elements | 433.7 | 313.0 | 1.39× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,436.0 | 2,456.4 | 1.40× faster |
| random.seed | seed value | 1,131.2 | 808.1 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| maximum | 1,024 elements | 418.1 | 298.6 | 1.40× faster |
| Output reuse: radians | 8 × 3, float64 | 278.5 | 198.9 | 1.40× faster |
| Output reuse: trunc | 512 × 3, float64 | 432.6 | 308.3 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,300.0 | 5,900.0 | 1.41× faster |
| count nonzero | 1,024 elements | 436.4 | 310.0 | 1.41× faster |
| empty | 3 elements | 115.1 | 81.6 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,150.1 | 7,900.1 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| add | 1,024 elements | 405.0 | 286.6 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,240.1 | 7,950.1 | 1.41× faster |
| zeros | 3 elements | 119.4 | 84.4 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,380.1 | 8,020.1 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,400.0 | 5,900.0 | 1.42× faster |
| atleast 1d | 3 elements | 188.1 | 131.9 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,750.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,000.5 | 2,100.0 | 1.43× faster |
| Arguments: astype copy | 512 × 3, float64 | 198.9 | 139.2 | 1.43× faster |
| minimum | 1,024 elements | 424.2 | 296.3 | 1.43× faster |
| Output reuse: divide | 512 × 3, float64 | 626.6 | 437.6 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,450.0 | 5,900.0 | 1.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,200.0 | 7,100.0 | 1.44× faster |
| Arguments: transpose axes | 512 × 3, float64 | 457.4 | 318.3 | 1.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,600.0 | 1.44× faster |
| Arguments: bincount weights | 8 elements | 358.0 | 248.7 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: transpose axes | 8 × 3, float64 | 387.9 | 268.5 | 1.44× faster |
| where(condition): 1d | 8 elements | 290.0 | 200.0 | 1.45× faster |
| multiply | 1,024 elements | 391.3 | 269.7 | 1.45× faster |
| nvarray | 1,024 elements | 182.2 | 125.4 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| Array method: copy | 1,024 elements | 291.1 | 197.8 | 1.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,100.0 | 5,500.0 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 805.6 | 547.0 | 1.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 950.0 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 950.0 | 1.47× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 338.2 | 228.7 | 1.48× faster |
| signbit | 1,024 elements | 282.1 | 190.6 | 1.48× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,929.3 | 1,302.9 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 397.8 | 268.6 | 1.48× faster |
| Arguments: empty like shape | 8 × 3, float64 | 318.2 | 213.8 | 1.49× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,302.8 | 875.2 | 1.49× faster |
| isnan | 1,024 elements | 316.0 | 211.0 | 1.50× faster |
| sqrt | 1,024 elements | 493.7 | 329.6 | 1.50× faster |
| take | 1,024 elements | 1,241.0 | 827.5 | 1.50× faster |
| Output reuse: isnan | 512 × 3, float64 | 417.7 | 278.5 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,619.8 | 1,746.6 | 1.50× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,981.5 | 4,654.4 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 328.2 | 218.8 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 900.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.0 | 900.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 895.5 | 597.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| in-place bitwise or | 3 elements | 895.0 | 596.5 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.5 | 600.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 895.0 | 596.0 | 1.50× faster |
| in-place right shift | 3 elements | 895.0 | 596.0 | 1.50× faster |
| isinf | 1,024 elements | 309.5 | 206.0 | 1.50× faster |
| greater | 1,024 elements | 375.7 | 249.5 | 1.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,300.0 | 5,500.0 | 1.51× faster |
| float64 | scalar 3 | 107.0 | 70.7 | 1.51× faster |
| Output reuse: subtract | 512 × 3, float64 | 557.0 | 368.0 | 1.51× faster |
| operator.divmod | 1,024 elements | 1,633.0 | 1,078.3 | 1.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,500.0 | 6,250.0 | 1.52× faster |
| array | 3 elements | 200.9 | 132.0 | 1.52× faster |
| Array protocol: unpickle | 3 int64 elements | 2,188.7 | 1,435.8 | 1.52× faster |
| Output reuse: multiply | 512 × 3, float64 | 576.8 | 377.9 | 1.53× faster |
| Output reuse: equal | 512 × 3, float64 | 532.1 | 348.0 | 1.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 850.0 | 1.53× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 6,600.0 | 1.53× faster |
| integer floor divide | 1,024 elements, int64 | 1,074.3 | 701.2 | 1.53× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,361.0 | 2,844.4 | 1.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,150.0 | 750.0 | 1.53× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 650.0 | 1.54× faster |
| deg2rad | 3 elements | 197.3 | 127.8 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| sqrt out | 512 elements | 510.0 | 330.0 | 1.55× faster |
| fmin | 3 elements | 226.9 | 146.8 | 1.55× faster |
| float64 | scalar 1,024 | 107.0 | 69.2 | 1.55× faster |
| rad2deg | 3 elements | 196.1 | 126.8 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.5 | 1,000.0 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,010.0 | 3,230.0 | 1.55× faster |
| integer operator.less equal | 1,024 elements, int64 | 397.1 | 256.0 | 1.55× faster |
| Output reuse: signbit | 512 × 3, float64 | 377.9 | 243.6 | 1.55× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,000.1 | 3,220.1 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| flip | 3 elements | 317.5 | 204.0 | 1.56× faster |
| degrees | 3 elements | 200.3 | 128.6 | 1.56× faster |
| equal | 1,024 elements | 338.5 | 217.3 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 790.7 | 507.2 | 1.56× faster |
| radians | 3 elements | 191.3 | 122.6 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,250.0 | 800.0 | 1.56× faster |
| remainder | 3 elements | 230.6 | 147.4 | 1.56× faster |
| flip | 1,024 elements | 340.9 | 217.5 | 1.57× faster |
| fabs | 3 elements | 207.0 | 131.9 | 1.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,400.0 | 7,900.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 699.9 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 699.9 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 699.9 | 1.57× faster |
| in-place power | 1,024 elements | 1,094.0 | 696.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,236.7 | 2,695.1 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.5 | 700.0 | 1.57× faster |
| bitwise or | 1,024 elements | 393.9 | 250.5 | 1.57× faster |
| Array method: copy | 3 elements | 155.9 | 99.1 | 1.57× faster |
| Output reuse: fmin | 512 × 3, float64 | 736.0 | 467.4 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 9,500.0 | 1.58× faster |
| mod | 3 elements | 233.2 | 147.4 | 1.58× faster |
| in-place floor divide | 3 elements | 945.0 | 597.0 | 1.58× faster |
| atleast 1d | 1,024 elements | 189.1 | 119.4 | 1.58× faster |
| operator.floordiv | 1,024 elements | 1,097.5 | 692.8 | 1.58× faster |
| integer less | 1,024 elements, int64 | 345.9 | 218.0 | 1.59× faster |
| Array method: flatten | 3 elements | 160.1 | 100.8 | 1.59× faster |
| integer subtract | 1,024 elements, int64 | 434.6 | 273.5 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 365.6 | 229.9 | 1.59× faster |
| sin out | 8 elements | 350.0 | 220.0 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 348.1 | 218.8 | 1.59× faster |
| Output reuse: rint | 512 × 3, float64 | 427.6 | 268.5 | 1.59× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 270.0 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 427.7 | 268.5 | 1.59× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 507.2 | 318.3 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 368.4 | 231.0 | 1.59× faster |
| Output reuse: fmax | 512 × 3, float64 | 745.8 | 467.4 | 1.60× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 745.9 | 467.4 | 1.60× faster |
| floor divide | 1,024 elements | 4,230.9 | 2,648.7 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 363.4 | 227.4 | 1.60× faster |
| in-place bitwise or | 1,024 elements | 1,193.0 | 746.0 | 1.60× faster |
| in-place bitwise xor | 1,024 elements | 1,193.0 | 746.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 750.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 750.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 999.9 | 1.60× faster |
| Arguments: empty like shape | 512 × 3, float64 | 397.8 | 248.6 | 1.60× faster |
| integer multiply | 1,024 elements, int64 | 561.5 | 350.4 | 1.60× faster |
| random.rand | 1,024 elements | 3,673.6 | 2,291.4 | 1.60× faster |
| var | 1,024 elements | 5,074.1 | 3,163.8 | 1.60× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 750.9 | 467.5 | 1.61× faster |
| Array method: astype | 1,024 elements | 396.1 | 246.6 | 1.61× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,658.3 | 4,137.2 | 1.61× faster |
| less | 1,024 elements | 371.8 | 230.7 | 1.61× faster |
| greater equal | 1,024 elements | 373.7 | 231.6 | 1.61× faster |
| less equal | 1,024 elements | 378.4 | 234.5 | 1.61× faster |
| var | 3 elements | 4,278.9 | 2,649.3 | 1.62× faster |
| Output reuse: floor | 512 × 3, float64 | 417.7 | 258.6 | 1.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.5 | 1,700.0 | 1.62× faster |
| Output reuse: expm1 | 8 × 3, float64 | 338.2 | 208.9 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,100.0 | 1.62× faster |
| Output reuse: ceil | 512 × 3, float64 | 427.6 | 263.5 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 800.0 | 1.62× faster |
| logical xor | 1,024 elements | 821.7 | 504.9 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,900.0 | 1.63× faster |
| integer divmod | 1,024 elements, int64 | 1,742.5 | 1,067.2 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,500.0 | 5,800.5 | 1.64× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 701.2 | 427.6 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,300.0 | 8,100.5 | 1.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 735.9 | 447.5 | 1.64× faster |
| Arguments: fromiter count | 8 Python integers | 507.2 | 308.3 | 1.65× faster |
| Output reuse: concatenate | 8 × 3, float64 | 507.2 | 308.3 | 1.65× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 6,750.0 | 4,100.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 850.0 | 1.65× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: divmod | 8 × 3, float64 | 835.4 | 507.2 | 1.65× faster |
| pow | 1,024 elements | 6,065.7 | 3,679.6 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 328.2 | 198.9 | 1.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 706.1 | 427.6 | 1.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,900.0 | 6,600.0 | 1.65× faster |
| fmax | 3 elements | 241.3 | 145.8 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 446.2 | 269.4 | 1.66× faster |
| arcsin | 1,024 elements | 3,842.5 | 2,314.4 | 1.66× faster |
| around.decimals | 1,024 elements | 1,952.8 | 1,175.6 | 1.66× faster |
| bitwise xor | 1,024 elements | 436.5 | 262.4 | 1.66× faster |
| Array method: flatten | 1,024 elements | 309.1 | 185.7 | 1.66× faster |
| in-place left shift | 3 elements | 994.0 | 597.0 | 1.66× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.6 | 149.2 | 1.67× faster |
| in-place mod | 3 elements | 994.0 | 596.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 900.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| bitwise and | 1,024 elements | 435.5 | 261.1 | 1.67× faster |
| power | 1,024 elements | 6,317.5 | 3,776.5 | 1.67× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,550.5 | 6,300.0 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,550.0 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 417.6 | 248.6 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 384.6 | 228.7 | 1.68× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 5,700.0 | 1.68× faster |
| sqrt out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| fmin.different | 1,024 elements | 402.6 | 238.8 | 1.69× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,670.1 | 990.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| isfinite | 1,024 elements | 300.6 | 178.1 | 1.69× faster |
| integer operator.less | 1,024 elements, int64 | 388.9 | 230.3 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 367.7 | 217.7 | 1.69× faster |
| floor divide | 3 elements | 224.5 | 132.9 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,800.0 | 5,800.5 | 1.69× faster |
| integer add | 3 elements, int64 | 216.6 | 128.1 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 391.8 | 231.7 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 650.5 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,000.5 | 5,900.0 | 1.70× faster |
| fmin | 1,024 elements | 394.1 | 232.4 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 392.8 | 231.4 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 338.1 | 198.9 | 1.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,550.0 | 1,500.0 | 1.70× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 507.2 | 298.3 | 1.70× faster |
| Output reuse: log | 8 × 3, float64 | 338.2 | 198.9 | 1.70× faster |
| frombuffer.writable | 1,024 elements | 155.8 | 91.6 | 1.70× faster |
| Output reuse: square | 8 × 3, float64 | 288.4 | 169.0 | 1.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 527.1 | 308.3 | 1.71× faster |
| operator.xor | 1,024 elements | 448.8 | 262.5 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,193.0 | 696.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,193.0 | 696.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,000.5 | 10,500.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 699.9 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 358.0 | 208.8 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,194.0 | 696.0 | 1.72× faster |
| frombuffer.writable | 3 elements | 156.3 | 91.1 | 1.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,269.9 | 4,236.7 | 1.72× faster |
| round.decimals | 1,024 elements | 1,957.8 | 1,140.2 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 449.4 | 261.6 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,801.0 | 5,700.0 | 1.72× faster |
| concatenate | 3 elements | 322.9 | 187.6 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,450.0 | 1.72× faster |
| not equal | 1,024 elements | 378.5 | 219.5 | 1.72× faster |
| square | 3 elements | 206.0 | 119.4 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 450.2 | 260.9 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,500.0 | 5,500.0 | 1.73× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,892.5 | 3,411.2 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 447.6 | 258.6 | 1.73× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.5 | 1,300.0 | 1.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 750.0 | 1.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,601.0 | 6,100.0 | 1.74× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 726.0 | 417.7 | 1.74× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,123.8 | 646.4 | 1.74× faster |
| arcsinh | 1,024 elements | 5,957.8 | 3,426.0 | 1.74× faster |
| Arguments: tobytes order | 8 × 3, float64 | 268.5 | 154.1 | 1.74× faster |
| arctan | 1,024 elements | 3,188.2 | 1,825.2 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.5 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,450.5 | 5,400.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.5 | 1,200.0 | 1.75× faster |
| Output reuse: logical not | 8 × 3, float64 | 278.5 | 159.1 | 1.75× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 214.2 | 122.3 | 1.75× faster |
| arcsin | 3 elements | 215.0 | 122.4 | 1.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,950.7 | 5,072.0 | 1.76× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,150.0 | 650.0 | 1.77× faster |
| Output reuse: sign | 8 × 3, float64 | 283.4 | 159.2 | 1.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,800.0 | 5,500.0 | 1.78× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 656.3 | 368.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 609.1 | 340.0 | 1.79× faster |
| logical not | 1,024 elements | 628.6 | 350.2 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,950.5 | 6,100.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,900.0 | 5,500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,350.0 | 750.0 | 1.80× faster |
| log10 | 3 elements | 217.9 | 120.9 | 1.80× faster |
| trunc | 3 elements | 244.8 | 135.3 | 1.81× faster |
| divide | 3 elements | 216.5 | 119.6 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: negative | 8 × 3, float64 | 288.4 | 159.1 | 1.81× faster |
| Output reuse: isnan | 8 × 3, float64 | 288.4 | 159.1 | 1.81× faster |
| concatenate | 1,024 elements | 589.7 | 324.4 | 1.82× faster |
| true divide | 3 elements | 220.4 | 121.2 | 1.82× faster |
| integer multiply | 3 elements, int64 | 224.9 | 123.5 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,550.0 | 1,400.0 | 1.82× faster |
| integer operator.not equal | 1,024 elements, int64 | 417.6 | 229.2 | 1.82× faster |
| subtract | 1,024 elements | 415.5 | 227.9 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| integer subtract | 3 elements, int64 | 222.9 | 122.1 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 401.2 | 219.7 | 1.83× faster |
| logical xor | 3 elements | 226.0 | 123.7 | 1.83× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,060.0 | 580.0 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 1,601.2 | 875.1 | 1.83× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,300.0 | 10,000.0 | 1.83× faster |
| fmax | 1,024 elements | 426.4 | 232.9 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 400.0 | 218.4 | 1.83× faster |
| sinh | 3 elements | 248.8 | 135.8 | 1.83× faster |
| Output reuse: rint | 8 × 3, float64 | 273.5 | 149.2 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 547.0 | 298.3 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 547.0 | 298.3 | 1.83× faster |
| integer add | 1,024 elements, int64 | 436.6 | 237.9 | 1.84× faster |
| ndim | 1,024 elements | 160.2 | 87.1 | 1.84× faster |
| Output reuse: log2 | 8 × 3, float64 | 348.1 | 189.0 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 348.1 | 189.0 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 348.1 | 188.9 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,600.0 | 5,750.0 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,700.0 | 5,800.0 | 1.84× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,900.0 | 5,900.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,900.0 | 5,900.0 | 1.85× faster |
| Output reuse: isinf | 512 × 3, float64 | 487.3 | 263.5 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| iterable | 3 elements | 112.5 | 60.7 | 1.85× faster |
| rint | 3 elements | 197.5 | 106.5 | 1.85× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 699.9 | 1.86× faster |
| integer power | 3 elements, int64 | 217.2 | 116.8 | 1.86× faster |
| iterable | 1,024 elements | 113.0 | 60.7 | 1.86× faster |
| Output reuse: tan | 512 × 3, float64 | 4,962.7 | 2,665.3 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 547.0 | 293.4 | 1.86× faster |
| squeeze | 1 × 16 × 64 | 200.5 | 107.5 | 1.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 278.4 | 149.2 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 278.4 | 149.2 | 1.87× faster |
| Output reuse: abs | 8 × 3, float64 | 278.5 | 149.2 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 278.5 | 149.2 | 1.87× faster |
| Output reuse: floor | 8 × 3, float64 | 278.5 | 149.2 | 1.87× faster |
| Output reuse: ceil | 8 × 3, float64 | 278.5 | 149.2 | 1.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 750.0 | 1.87× faster |
| arcsinh | 3 elements | 254.8 | 136.3 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,300.0 | 5,500.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,300.5 | 5,500.0 | 1.87× faster |
| logical or | 3 elements | 227.3 | 121.3 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| integer pow | 3 elements, int64 | 220.1 | 117.3 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,370.0 | 730.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 467.5 | 248.7 | 1.88× faster |
| empty like | 3 elements | 176.7 | 94.0 | 1.88× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,964.5 | 2,108.1 | 1.88× faster |
| Array method: astype | 3 elements | 217.4 | 115.6 | 1.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| integer divmod | 3 elements, int64 | 499.6 | 265.0 | 1.89× faster |
| Output reuse: sign | 512 × 3, float64 | 845.3 | 447.6 | 1.89× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,700.5 | 900.0 | 1.89× faster |
| operator.divmod | 3 elements | 566.8 | 299.9 | 1.89× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,919.4 | 1,014.4 | 1.89× faster |
| Output reuse: tan | 8 × 3, float64 | 358.0 | 189.0 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 358.0 | 189.0 | 1.89× faster |
| Output reuse: less | 512 × 3, float64 | 546.9 | 288.4 | 1.90× faster |
| Output reuse: positive | 8 × 3, float64 | 283.4 | 149.2 | 1.90× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 377.9 | 198.9 | 1.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.5 | 1,500.0 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.5 | 1,000.0 | 1.90× faster |
| negative | 1,024 elements | 316.2 | 166.3 | 1.90× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,902.8 | 7,836.8 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.5 | 5,200.0 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.5 | 1,600.0 | 1.91× faster |
| Arguments: take clip | 512 × 3, float64 | 1,725.5 | 905.0 | 1.91× faster |
| Output reuse: sinh | 8 × 3, float64 | 407.7 | 213.8 | 1.91× faster |
| random.uniform | 1,024 elements | 4,574.8 | 2,391.0 | 1.91× faster |
| integer operator.subtract | 3 elements, int64 | 243.0 | 126.9 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,200.0 | 4,800.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| unique: return counts | 512 elements | 6,370.1 | 3,315.1 | 1.92× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,100.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,000.0 | 520.0 | 1.92× faster |
| size | 3 elements | 176.2 | 91.6 | 1.92× faster |
| integer negative | 1,024 elements, int64 | 342.9 | 178.1 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,400.0 | 1.93× faster |
| trunc | 1,024 elements | 405.0 | 210.0 | 1.93× faster |
| bitwise and | 3 elements | 209.2 | 108.3 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 288.4 | 149.2 | 1.93× faster |
| Output reuse: fabs | 8 × 3, float64 | 288.4 | 149.2 | 1.93× faster |
| Output reuse: minimum | 512 × 3, float64 | 865.2 | 447.6 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 288.4 | 149.1 | 1.93× faster |
| exp | 3 elements | 226.4 | 116.9 | 1.94× faster |
| logical and | 1,024 elements | 706.2 | 364.3 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,700.5 | 1.94× faster |
| bincount | 3 elements | 240.3 | 123.4 | 1.95× faster |
| right shift | 3 elements | 222.4 | 114.2 | 1.95× faster |
| hypot | 3 elements | 225.7 | 115.2 | 1.96× faster |
| integer operator.negative | 1,024 elements, int64 | 340.0 | 173.5 | 1.96× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,327.7 | 676.3 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 6,100.0 | 3,100.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 1,600.0 | 1.97× faster |
| integer mod | 3 elements, int64 | 203.2 | 103.0 | 1.97× faster |
| integer operator.add | 1,024 elements, int64 | 461.0 | 233.1 | 1.98× faster |
| left shift | 3 elements | 224.5 | 113.3 | 1.98× faster |
| logical or | 1,024 elements | 698.5 | 352.4 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 220.1 | 111.0 | 1.98× faster |
| log2 | 3 elements | 238.8 | 120.4 | 1.98× faster |
| abs | 1,024 elements | 364.3 | 183.6 | 1.98× faster |
| expm1 | 3 elements | 239.9 | 120.9 | 1.98× faster |
| Array method: min | 1,024 elements | 443.9 | 223.5 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,245.6 | 3,142.7 | 1.99× faster |
| Array method: max | 1,024 elements | 437.2 | 219.9 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,950.5 | 5,000.0 | 1.99× faster |
| bitwise xor | 3 elements | 216.5 | 108.7 | 1.99× faster |
| integer less equal | 3 elements, int64 | 204.8 | 102.8 | 1.99× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,950.5 | 8,500.0 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,612.6 | 1,808.0 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 377.9 | 189.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 950.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 950.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,500.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 358.0 | 179.0 | 2.00× faster |
| isnan | 3 elements | 206.0 | 103.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 999.9 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,600.5 | 1,300.0 | 2.00× faster |
| 3D vector component-wise division | pre-existing rows | 252.5 | 125.7 | 2.01× faster |
| integer operator.add | 3 elements, int64 | 245.4 | 122.1 | 2.01× faster |
| bitwise or | 3 elements | 219.8 | 109.3 | 2.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,050.5 | 3,000.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,100.0 | 4,500.0 | 2.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 910.0 | 450.0 | 2.02× faster |
| fmin.different | 3 elements | 236.4 | 116.9 | 2.02× faster |
| logical and | 3 elements | 226.7 | 112.1 | 2.02× faster |
| arctan | 3 elements | 204.5 | 101.0 | 2.02× faster |
| isfinite | 3 elements | 207.0 | 102.0 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 314.2 | 154.8 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 3,200.0 | 2.03× faster |
| integer true divide | 1,024 elements, int64 | 1,097.7 | 540.1 | 2.03× faster |
| sin | 3 elements | 203.1 | 99.9 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,050.0 | 1,500.0 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 586.7 | 288.5 | 2.03× faster |
| log | 3 elements | 207.5 | 102.0 | 2.03× faster |
| integer operator.power | 3 elements, int64 | 232.3 | 114.1 | 2.04× faster |
| integer operator.multiply | 3 elements, int64 | 245.2 | 120.3 | 2.04× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,550.5 | 1,250.0 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 477.3 | 233.7 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 4,550.0 | 2.04× faster |
| ceil | 1,024 elements | 346.7 | 169.6 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 2,000.5 | 2.05× faster |
| atleast 2d | 3 elements | 342.4 | 166.7 | 2.05× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 900.0 | 2.06× faster |
| arccos | 3 elements | 210.4 | 102.3 | 2.06× faster |
| floor | 1,024 elements | 349.3 | 169.7 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| exp | 1,024 elements | 3,054.8 | 1,482.4 | 2.06× faster |
| isinf | 3 elements | 208.5 | 101.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 6,400.0 | 3,100.0 | 2.06× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,273.0 | 616.6 | 2.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| fromiter | 3 elements | 391.4 | 189.2 | 2.07× faster |
| tan | 3 elements | 205.6 | 99.3 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 576.9 | 278.4 | 2.07× faster |
| integer less | 3 elements, int64 | 210.1 | 101.2 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| cos | 3 elements | 212.5 | 102.3 | 2.08× faster |
| integer not equal | 3 elements, int64 | 205.4 | 98.8 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,150.0 | 4,400.5 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,050.0 | 5,300.0 | 2.08× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 4,600.0 | 2.09× faster |
| 2D vector component-wise division | pre-existing rows | 250.1 | 119.7 | 2.09× faster |
| right shift | 1,024 elements | 512.3 | 245.1 | 2.09× faster |
| not equal | 3 elements | 205.4 | 98.2 | 2.09× faster |
| log1p | 1,024 elements | 4,469.0 | 2,134.7 | 2.09× faster |
| greater equal | 3 elements | 223.8 | 106.9 | 2.09× faster |
| integer equal | 3 elements, int64 | 221.3 | 105.7 | 2.09× faster |
| integer greater equal | 3 elements, int64 | 224.7 | 107.3 | 2.09× faster |
| logical not | 3 elements | 206.4 | 98.5 | 2.10× faster |
| positive | 3 elements | 189.1 | 90.1 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,972.6 | 2,367.0 | 2.10× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 925.1 | 440.1 | 2.10× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 950.0 | 2.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 950.0 | 2.11× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 397.8 | 188.9 | 2.11× faster |
| Output reuse: fmin | 8 × 3, float64 | 397.8 | 188.9 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| arctan2 | 3 elements | 251.5 | 119.1 | 2.11× faster |
| less | 3 elements | 224.0 | 106.0 | 2.11× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,136.2 | 536.9 | 2.12× faster |
| Output reuse: power | 512 × 3, float64 | 9,169.5 | 4,326.1 | 2.12× faster |
| integer greater | 3 elements, int64 | 223.8 | 105.4 | 2.12× faster |
| integer minimum | 3 elements, int64 | 221.8 | 104.4 | 2.12× faster |
| rint | 1,024 elements | 383.7 | 180.6 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.5 | 800.0 | 2.13× faster |
| signbit | 3 elements | 217.9 | 102.5 | 2.13× faster |
| absolute | 1,024 elements | 383.3 | 180.2 | 2.13× faster |
| Output reuse: exp | 512 × 3, float64 | 4,485.3 | 2,108.4 | 2.13× faster |
| Output reuse: fmax | 8 × 3, float64 | 402.8 | 189.0 | 2.13× faster |
| greater | 3 elements | 225.8 | 105.9 | 2.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 402.8 | 188.9 | 2.13× faster |
| integer positive | 3 elements, int64 | 203.7 | 95.5 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.5 | 1,500.0 | 2.13× faster |
| left shift | 1,024 elements | 496.6 | 232.6 | 2.13× faster |
| Output reuse: log | 512 × 3, float64 | 4,505.2 | 2,108.3 | 2.14× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,510.2 | 2,108.3 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.5 | 2.14× faster |
| empty like | 1,024 elements | 200.5 | 93.6 | 2.14× faster |
| copy | 1,024 elements | 438.9 | 204.5 | 2.15× faster |
| expm1 | 1,024 elements | 3,503.1 | 1,632.1 | 2.15× faster |
| less equal | 3 elements | 229.0 | 106.6 | 2.15× faster |
| bool | scalar 3 | 156.3 | 72.7 | 2.15× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 1,000.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 650.0 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| sign | 3 elements | 204.4 | 94.9 | 2.15× faster |
| operator.left shift | 3 elements | 246.2 | 114.2 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,250.0 | 2.16× faster |
| bitwise not | 3 elements | 208.0 | 96.1 | 2.16× faster |
| maximum | 3 elements | 226.9 | 104.8 | 2.17× faster |
| bitwise invert | 3 elements | 207.0 | 95.6 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 387.9 | 179.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.5 | 1,200.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,550.5 | 4,400.0 | 2.17× faster |
| invert | 3 elements | 201.8 | 92.9 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,200.0 | 2,850.0 | 2.18× faster |
| operator.right shift | 3 elements | 245.6 | 112.7 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| sum method: out | 8 × 4 × 3, float64 | 895.0 | 410.0 | 2.18× faster |
| operator.floordiv | 3 elements | 239.5 | 109.7 | 2.18× faster |
| ndim | 3 elements | 160.7 | 73.6 | 2.18× faster |
| integer operator.bitwise or | 3 elements, int64 | 243.5 | 111.5 | 2.18× faster |
| minimum | 3 elements | 228.2 | 104.4 | 2.19× faster |
| integer negative | 3 elements, int64 | 204.4 | 93.5 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,600.0 | 2.19× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,894.0 | 1,322.7 | 2.19× faster |
| Arguments: full like shape | 512 × 3, float64 | 979.6 | 447.6 | 2.19× faster |
| operator.xor | 3 elements | 241.7 | 110.4 | 2.19× faster |
| tan | 1,024 elements | 4,117.3 | 1,879.3 | 2.19× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 7,550.0 | 2.20× faster |
| Output reuse: invert | 8 × 3, int64 | 328.2 | 149.2 | 2.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| integer operator.bitwise and | 3 elements, int64 | 244.9 | 111.2 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,800.0 | 4,900.0 | 2.20× faster |
| atleast 2d | 1,024 elements | 376.7 | 170.7 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,600.0 | 4,800.0 | 2.21× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,750.5 | 4,400.0 | 2.22× faster |
| integer abs | 3 elements, int64 | 201.9 | 91.1 | 2.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,550.5 | 1,150.0 | 2.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 397.8 | 179.1 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 397.8 | 179.0 | 2.22× faster |
| Output reuse: subtract | 8 × 3, float64 | 397.8 | 179.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.5 | 900.0 | 2.22× faster |
| integer absolute | 3 elements, int64 | 201.8 | 90.6 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.5 | 1,100.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 4,800.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| sqrt | 3 elements | 196.7 | 88.0 | 2.24× faster |
| integer operator.equal | 3 elements, int64 | 235.3 | 105.1 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| isscalar | 3 elements | 472.7 | 211.0 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 399.5 | 178.1 | 2.24× faster |
| operator.left shift | 1,024 elements | 503.7 | 224.2 | 2.25× faster |
| Output reuse: power | 8 × 3, float64 | 537.0 | 238.7 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,400.0 | 2.25× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 805.6 | 358.0 | 2.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,250.5 | 1,000.0 | 2.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,250.5 | 1,000.0 | 2.25× faster |
| column stack | 1,024 elements | 1,565.0 | 694.7 | 2.25× faster |
| interp.periodic | 1,024 elements | 21,021.2 | 9,307.4 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,079.1 | 477.4 | 2.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,150.0 | 2.26× faster |
| integer operator.less | 3 elements, int64 | 242.5 | 107.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| power | 3 elements | 232.6 | 102.4 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: cos | 512 × 3, float64 | 4,694.2 | 2,058.6 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,650.0 | 1,600.0 | 2.28× faster |
| integer operator.less equal | 3 elements, int64 | 245.8 | 107.5 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 397.9 | 174.0 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 243.7 | 106.5 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 243.1 | 106.2 | 2.29× faster |
| negative | 3 elements | 197.1 | 86.1 | 2.29× faster |
| zeros like | 3 elements | 627.4 | 273.8 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D vector absolute value | pre-existing rows | 211.8 | 92.4 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 401.6 | 175.1 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,396.8 | 1,044.2 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,250.0 | 4,900.0 | 2.30× faster |
| arange | 3 elements | 245.8 | 107.0 | 2.30× faster |
| copysign | 1,024 elements | 650.9 | 283.1 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 403.4 | 175.4 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: hypot | 8 × 3, float64 | 457.5 | 198.9 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.5 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.5 | 999.9 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 245.4 | 106.6 | 2.30× faster |
| integer operator.greater | 3 elements, int64 | 245.9 | 106.7 | 2.30× faster |
| log1p | 3 elements | 244.3 | 106.0 | 2.30× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,352.5 | 586.8 | 2.30× faster |
| copy | 3 elements | 292.6 | 126.9 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,300.0 | 2.31× faster |
| equal | 3 elements | 225.2 | 97.5 | 2.31× faster |
| result type | 1,024 elements | 152.7 | 66.1 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,700.0 | 1,600.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,850.0 | 800.0 | 2.31× faster |
| result type | 3 elements | 153.8 | 66.5 | 2.31× faster |
| isscalar | 1,024 elements | 496.1 | 214.5 | 2.31× faster |
| integer operator.invert | 1,024 elements, int64 | 385.4 | 166.6 | 2.31× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 950.0 | 2.32× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 950.0 | 2.32× faster |
| abs | 3 elements | 209.0 | 90.2 | 2.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,500.0 | 2.32× faster |
| unravel index | 3 elements | 462.8 | 199.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,950.0 | 4,700.0 | 2.33× faster |
| Arguments: tobytes order | 512 × 3, float64 | 835.4 | 358.1 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,398.2 | 4,027.8 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 213.4 | 91.3 | 2.34× faster |
| add | 3 elements | 208.0 | 88.9 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,550.0 | 4,500.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,850.5 | 4,200.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,050.5 | 1,300.0 | 2.35× faster |
| integer operator.positive | 1,024 elements, int64 | 412.3 | 175.7 | 2.35× faster |
| Output reuse: invert | 512 × 3, int64 | 606.7 | 258.5 | 2.35× faster |
| pow | 3 elements | 230.5 | 98.2 | 2.35× faster |
| arccos | 1,024 elements | 4,105.8 | 1,747.5 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 999.9 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,350.5 | 2,700.5 | 2.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 397.8 | 169.1 | 2.35× faster |
| Output reuse: minimum | 8 × 3, float64 | 397.9 | 169.1 | 2.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,500.0 | 2.36× faster |
| integer operator.positive | 3 elements, int64 | 218.3 | 92.5 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,700.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,650.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| absolute | 3 elements | 219.4 | 92.8 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,479.8 | 2,317.2 | 2.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.0 | 790.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,250.5 | 950.0 | 2.37× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 447.5 | 188.9 | 2.37× faster |
| in-place floor divide | 1,024 elements | 1,889.0 | 796.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,700.0 | 4,500.0 | 2.38× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 975.0 | 410.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,800.0 | 3,700.0 | 2.38× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,800.0 | 5,800.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,050.0 | 2.38× faster |
| 3D vector unary plus | pre-existing rows | 228.6 | 96.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| bitwise not | 1,024 elements | 422.3 | 177.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,300.0 | 1,800.0 | 2.39× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,633.4 | 2,774.7 | 2.39× faster |
| sign | 1,024 elements | 656.1 | 274.1 | 2.39× faster |
| integer operator.negative | 3 elements, int64 | 201.0 | 83.9 | 2.40× faster |
| integer operator.invert | 3 elements, int64 | 233.9 | 97.5 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 4,500.0 | 2.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.5 | 1,000.0 | 2.40× faster |
| bitwise invert | 1,024 elements | 424.5 | 176.7 | 2.40× faster |
| around.decimals | 3 elements | 1,433.5 | 595.5 | 2.41× faster |
| 2D vector unary plus | pre-existing rows | 229.6 | 95.2 | 2.41× faster |
| Arguments: reshape copy | 8 × 3, float64 | 696.2 | 288.4 | 2.41× faster |
| Array method: max | 3 elements | 327.1 | 135.5 | 2.41× faster |
| round.decimals | 3 elements | 1,427.0 | 590.5 | 2.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| integer operator.absolute | 3 elements, int64 | 217.9 | 90.0 | 2.42× faster |
| invert | 1,024 elements | 412.4 | 170.3 | 2.42× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,397.3 | 576.8 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,950.0 | 4,100.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| integer remainder | 3 elements, int64 | 238.9 | 98.1 | 2.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,950.0 | 800.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 800.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.5 | 800.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,800.0 | 3,600.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,800.0 | 3,600.0 | 2.44× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 656.4 | 268.5 | 2.44× faster |
| Array method: min | 3 elements | 336.0 | 137.3 | 2.45× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,300.0 | 3,800.0 | 2.45× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 1,000.0 | 2.45× faster |
| count nonzero | 3 elements | 191.6 | 78.1 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,080.0 | 440.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,900.0 | 2,400.0 | 2.46× faster |
| Output reuse: copysign | 512 × 3, float64 | 929.9 | 377.9 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,400.0 | 2.46× faster |
| Array method: prod | 3 elements | 399.3 | 161.8 | 2.47× faster |
| integer maximum | 3 elements, int64 | 256.7 | 104.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,200.0 | 1,700.0 | 2.47× faster |
| multiply | 3 elements | 203.7 | 82.4 | 2.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,350.0 | 1,350.5 | 2.48× faster |
| reshape | 3 elements | 456.8 | 184.1 | 2.48× faster |
| Output reuse: right shift | 512 × 3, int64 | 691.2 | 278.5 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,850.0 | 1,550.0 | 2.48× faster |
| hypot | 1,024 elements | 3,799.1 | 1,527.4 | 2.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 2,250.5 | 2.49× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 17,950.0 | 7,200.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,850.5 | 4,350.0 | 2.49× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 799.9 | 2.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 397.8 | 159.1 | 2.50× faster |
| Output reuse: greater | 8 × 3, float64 | 397.8 | 159.1 | 2.50× faster |
| repeat | 1,024 elements | 1,863.0 | 742.9 | 2.51× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,550.0 | 5,400.0 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.5 | 4,850.0 | 2.52× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 1,350.0 | 2.52× faster |
| arctan2 | 1,024 elements | 7,134.2 | 2,825.4 | 2.53× faster |
| log | 1,024 elements | 3,327.5 | 1,317.2 | 2.53× faster |
| bool | scalar 1,024 | 157.2 | 62.2 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.5 | 1,700.0 | 2.53× faster |
| transpose | 16 × 64 | 272.2 | 107.5 | 2.53× faster |
| diag | 32 elements | 962.9 | 380.2 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,133.7 | 447.5 | 2.53× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,000.0 | 3,550.0 | 2.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,400.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,550.0 | 1,400.0 | 2.54× faster |
| Arguments: ones like shape | 512 × 3, float64 | 984.6 | 387.8 | 2.54× faster |
| floor | 3 elements | 211.2 | 83.1 | 2.54× faster |
| array equal | 1,024 elements | 938.5 | 369.2 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 899.9 | 2.56× faster |
| subtract | 3 elements | 225.8 | 88.3 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,250.0 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 407.8 | 159.2 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| Output reuse: equal | 8 × 3, float64 | 407.7 | 159.1 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.5 | 800.0 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 407.8 | 159.1 | 2.56× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,590.0 | 620.0 | 2.56× faster |
| divmod | 3 elements | 496.5 | 193.5 | 2.57× faster |
| Arguments: unique equal nan | 512 elements | 5,947.2 | 2,317.2 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.5 | 3,700.0 | 2.57× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,839.9 | 716.1 | 2.57× faster |
| size | 1,024 elements | 199.5 | 77.6 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 3,550.0 | 1,380.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,400.0 | 5,200.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.5 | 1,300.0 | 2.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,580.0 | 610.0 | 2.59× faster |
| copysign | 3 elements | 241.3 | 93.1 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,450.0 | 2,100.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,800.0 | 5,300.0 | 2.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,875.1 | 720.0 | 2.60× faster |
| 3D vector negation | pre-existing rows | 233.9 | 89.8 | 2.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,150.0 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 1,800.0 | 2.61× faster |
| cos | 1,024 elements | 3,836.8 | 1,469.3 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,350.5 | 5,100.0 | 2.62× faster |
| integer operator.absolute | 1,024 elements, int64 | 417.8 | 159.3 | 2.62× faster |
| log2 | 1,024 elements | 3,393.2 | 1,293.3 | 2.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| Output reuse: not equal | 8 × 3, float64 | 417.7 | 159.1 | 2.63× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,550.0 | 1,350.5 | 2.63× faster |
| vstack | 1,024 elements | 1,477.4 | 561.8 | 2.63× faster |
| Arguments: take clip | 8 × 3, float64 | 706.1 | 268.5 | 2.63× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 950.0 | 2.63× faster |
| searchsorted | 1,024 elements | 8,269.7 | 3,142.4 | 2.63× faster |
| 2D vector negation | pre-existing rows | 232.2 | 88.2 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| full | 1,024 elements | 606.1 | 229.9 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,300.0 | 3,900.0 | 2.64× faster |
| Output reuse: left shift | 512 × 3, int64 | 696.2 | 263.5 | 2.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| reshape | 1,024 elements | 473.7 | 179.1 | 2.64× faster |
| nonzero | 3 elements | 411.0 | 155.3 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,000.0 | 2.65× faster |
| sin out | 512 elements | 2,280.0 | 860.0 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.5 | 2,300.0 | 2.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,850.0 | 2,200.0 | 2.66× faster |
| Arguments: interp period | 512 elements | 8,040.7 | 3,023.3 | 2.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,550.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 1,200.0 | 2.67× faster |
| ceil | 3 elements | 218.0 | 81.7 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,090.1 | 780.0 | 2.68× faster |
| unravel index | 1,024 elements | 1,719.2 | 641.4 | 2.68× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,150.5 | 800.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,300.0 | 4,200.0 | 2.69× faster |
| Output reuse: sin | 512 × 3, float64 | 4,992.5 | 1,854.8 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,550.5 | 2,800.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,450.0 | 3,500.0 | 2.70× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 6,000.0 | 2.70× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,850.5 | 4,000.0 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,400.0 | 4,200.0 | 2.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| column stack | 3 elements | 1,059.9 | 389.6 | 2.72× faster |
| Output reuse: logical not | 512 × 3, float64 | 825.5 | 303.3 | 2.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,570.3 | 1,307.8 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,289.3 | 3,033.3 | 2.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,700.0 | 3,900.0 | 2.74× faster |
| Arguments: index range | 512 × 3, float64 | 16,484.2 | 6,006.9 | 2.74× faster |
| frombuffer | 3 elements | 187.2 | 68.2 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 799.9 | 2.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,770.0 | 640.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,300.5 | 2.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,601.0 | 1,300.0 | 2.77× faster |
| frombuffer | 1,024 elements | 187.7 | 67.7 | 2.77× faster |
| Output reuse: positive | 512 × 3, float64 | 731.0 | 263.6 | 2.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,600.0 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| sin | 1,024 elements | 3,765.7 | 1,351.5 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,800.0 | 4,950.0 | 2.79× faster |
| 3D vector addition | pre-existing rows | 255.4 | 91.6 | 2.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 251.4 | 90.1 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.5 | 2,000.0 | 2.80× faster |
| divmod | 1,024 elements | 5,062.0 | 1,807.1 | 2.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 726.0 | 258.6 | 2.81× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| arange | 1,024 elements | 526.1 | 186.9 | 2.81× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.1 | 954.8 | 2.82× faster |
| 2D vector addition | pre-existing rows | 254.7 | 90.4 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| full like | 1,024 elements | 719.5 | 255.3 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.5 | 1,100.0 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 3,900.0 | 2.82× faster |
| Output reuse: stack | 8 × 3, float64 | 1,432.2 | 507.2 | 2.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| normalize | 1,024 elements | 1,643.7 | 581.1 | 2.83× faster |
| vstack | 3 elements | 1,150.5 | 406.0 | 2.83× faster |
| squeeze | 1 × 3 | 199.0 | 70.2 | 2.83× faster |
| sinh | 1,024 elements | 5,764.3 | 2,033.2 | 2.84× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 1,250.0 | 2.84× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,300.5 | 2.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,935.0 | 680.0 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| diag | 3 elements | 740.4 | 259.7 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,700.0 | 2.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.5 | 700.0 | 2.86× faster |
| array equiv | 1,024 elements | 1,221.1 | 426.0 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,150.0 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,150.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 800.5 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,450.5 | 1,200.0 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.5 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,900.0 | 1,000.0 | 2.90× faster |
| integer power | 1,024 elements, int64 | 1,259.0 | 433.7 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D vector component-wise multiplication | pre-existing rows | 254.4 | 87.4 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,950.5 | 1,700.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| stack | 1,024 elements | 1,641.2 | 560.5 | 2.93× faster |
| random.randint | 1,024 elements | 7,844.5 | 2,677.8 | 2.93× faster |
| 2D vector subtraction | pre-existing rows | 254.0 | 86.7 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 467.4 | 159.1 | 2.94× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,590.0 | 540.0 | 2.94× faster |
| integer operator.power | 1,024 elements, int64 | 1,272.9 | 432.2 | 2.95× faster |
| sort | 3 elements, non-monotonic | 518.0 | 175.7 | 2.95× faster |
| 3D vector subtraction | pre-existing rows | 255.4 | 86.6 | 2.95× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,819.9 | 616.6 | 2.95× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,100.0 | 2.95× faster |
| array equiv | 3 elements | 969.3 | 327.9 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,250.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,850.0 | 1,300.0 | 2.96× faster |
| eye | 32 × 32 | 872.8 | 294.1 | 2.97× faster |
| ones | 1,024 elements | 713.9 | 240.2 | 2.97× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,243.2 | 417.7 | 2.98× faster |
| positive | 1,024 elements | 508.1 | 170.7 | 2.98× faster |
| Array method: any | 3 elements | 660.2 | 221.6 | 2.98× faster |
| int64 | scalar 3 | 181.1 | 60.7 | 2.98× faster |
| shape | 3 elements | 182.6 | 61.2 | 2.98× faster |
| diagonal | 1 × 3 | 501.1 | 167.7 | 2.99× faster |
| int64 | scalar 1,024 | 183.1 | 61.2 | 2.99× faster |
| intp | scalar 1,024 | 185.1 | 61.7 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,700.0 | 900.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.5 | 1,400.0 | 3.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,659.8 | 1,218.3 | 3.00× faster |
| intp | scalar 3 | 184.1 | 61.2 | 3.01× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.1 | 417.7 | 3.01× faster |
| shape | 1,024 elements | 183.1 | 60.7 | 3.02× faster |
| eye | 2 × 2 | 632.5 | 209.5 | 3.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,732.9 | 2,227.7 | 3.02× faster |
| integer mod | 1,024 elements, int64 | 1,439.3 | 474.3 | 3.03× faster |
| diagonal | 32 × 32 | 507.6 | 167.2 | 3.04× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,074.0 | 353.1 | 3.04× faster |
| Array protocol: iter | 3 int64 elements | 423.2 | 139.1 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,960.0 | 640.0 | 3.06× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,883.7 | 1,268.0 | 3.06× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 449.8 | 146.7 | 3.07× faster |
| Arguments: index tuple | 8 × 3, float64 | 915.0 | 298.4 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,200.0 | 4,300.0 | 3.07× faster |
| matmul | 3 elements | 413.7 | 134.7 | 3.07× faster |
| Array method: sum | 1,024 elements | 495.7 | 161.1 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,600.5 | 4,400.0 | 3.09× faster |
| array equal | 3 elements | 734.0 | 236.9 | 3.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.5 | 1,000.0 | 3.10× faster |
| trace | 32 × 32 | 739.9 | 238.4 | 3.10× faster |
| 3D vector component-wise multiplication | pre-existing rows | 258.6 | 83.3 | 3.10× faster |
| random.rand | 3 elements | 341.6 | 110.0 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 575.0 | 3.11× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,840.0 | 590.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,110.0 | 355.0 | 3.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.5 | 1,100.0 | 3.14× faster |
| in-place mod | 1,024 elements | 2,188.0 | 696.5 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| Output reuse: round | 512 × 3, float64 | 845.3 | 268.5 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,000.0 | 3.15× faster |
| linspace: dtype=float64 | 512 samples | 2,835.1 | 900.0 | 3.15× faster |
| nanmin | 1,024 elements, finite/NaN | 1,644.1 | 521.0 | 3.16× faster |
| outer | 1,024 elements | 6,060.3 | 1,919.3 | 3.16× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,519.8 | 480.5 | 3.16× faster |
| Arguments: full like shape | 8 × 3, float64 | 755.8 | 238.7 | 3.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 755.9 | 238.7 | 3.17× faster |
| Output reuse: sum | 512 × 3, float64 | 4,704.1 | 1,481.8 | 3.17× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,014.4 | 318.3 | 3.19× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 760.8 | 238.7 | 3.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.5 | 2,400.0 | 3.21× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 474.6 | 147.8 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 1,150.5 | 3.22× faster |
| nanmax | 1,024 elements, finite/NaN | 1,682.4 | 523.0 | 3.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 550.0 | 3.22× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 865.2 | 268.6 | 3.22× faster |
| isneginf | 1,024 elements | 966.8 | 300.1 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,580.0 | 490.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| stack | 3 elements | 1,216.6 | 374.5 | 3.25× faster |
| all | 1,024 elements | 1,208.7 | 372.0 | 3.25× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 473.1 | 145.6 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| 3D vector addition | indexed row, tuple as left operand | 478.4 | 147.1 | 3.25× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 469.8 | 144.2 | 3.26× faster |
| broadcast arrays | 3 elements | 831.0 | 254.3 | 3.27× faster |
| Output reuse: std | 512 × 3, float64 | 13,918.2 | 4,256.5 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 16,375.2 | 4,996.0 | 3.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,575.1 | 480.0 | 3.28× faster |
| Array method: prod | 1,024 elements | 1,408.6 | 429.2 | 3.28× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| Output reuse: clip | 8 × 3, float64 | 1,442.1 | 437.6 | 3.30× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 479.0 | 145.3 | 3.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 376.5 | 113.8 | 3.31× faster |
| frombuffer.offset | 1,024 elements | 389.4 | 117.5 | 3.31× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 497.8 | 150.2 | 3.31× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 626.6 | 189.0 | 3.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,150.0 | 950.0 | 3.32× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,074.1 | 323.3 | 3.32× faster |
| Output reuse: argmin | 8 × 3, float64 | 696.1 | 208.9 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 696.1 | 208.9 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| ix  | 1,024 elements | 1,561.3 | 467.9 | 3.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,350.0 | 1,300.0 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| cumprod | 1,024 elements | 3,713.1 | 1,101.0 | 3.37× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 537.0 | 159.2 | 3.37× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 488.8 | 144.9 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 484.8 | 143.7 | 3.37× faster |
| Output reuse: left shift | 8 × 3, int64 | 537.1 | 159.2 | 3.37× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 537.0 | 159.1 | 3.38× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 537.0 | 159.1 | 3.38× faster |
| transpose | 1 × 3 | 307.5 | 91.1 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,050.5 | 1,200.0 | 3.38× faster |
| trace | 1 × 3 | 741.4 | 219.4 | 3.38× faster |
| integer remainder | 1,024 elements, int64 | 1,427.7 | 422.3 | 3.38× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 497.7 | 147.0 | 3.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,750.5 | 1,400.0 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,750.0 | 1,100.0 | 3.41× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.1 | 527.1 | 3.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,350.0 | 4,200.0 | 3.42× faster |
| Array method: sum | 3 elements | 333.6 | 97.6 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| frombuffer.offset | 3 elements | 348.5 | 101.1 | 3.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,500.0 | 435.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 508.6 | 146.9 | 3.46× faster |
| ix  | 3 elements | 1,546.7 | 446.7 | 3.46× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,844.9 | 532.1 | 3.47× faster |
| argmax | 1,024 elements | 943.5 | 271.7 | 3.47× faster |
| broadcast arrays | 1,024 elements | 900.7 | 258.8 | 3.48× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,350.0 | 3.48× faster |
| nonzero | 1,024 elements | 2,267.6 | 650.9 | 3.48× faster |
| 2D vector addition | indexed row, tuple as right operand | 514.2 | 147.2 | 3.49× faster |
| Arguments: fromiter count | 512 Python integers | 6,921.8 | 1,979.1 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 512.2 | 146.2 | 3.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,825.0 | 520.0 | 3.51× faster |
| integer pow | 1,024 elements, int64 | 1,478.0 | 420.8 | 3.51× faster |
| matmul | 1,024 elements | 739.3 | 210.4 | 3.51× faster |
| 2D vector addition | indexed row, tuple as left operand | 517.9 | 147.2 | 3.52× faster |
| Arguments: std correction | 512 × 3, float64 | 14,122.1 | 4,012.9 | 3.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,414.7 | 1,820.0 | 3.52× faster |
| Array method: any | 1,024 elements | 745.9 | 211.6 | 3.53× faster |
| Arguments: searchsorted right | 8 elements | 666.3 | 189.0 | 3.53× faster |
| linspace: dtype=int64 | 512 samples | 3,390.1 | 960.0 | 3.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,550.0 | 4,400.0 | 3.53× faster |
| mod | 1,024 elements | 4,047.6 | 1,144.9 | 3.54× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,200.0 | 2,600.0 | 3.54× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,829.9 | 517.1 | 3.54× faster |
| integer operator.matmul | 3 elements, int64 | 419.4 | 118.4 | 3.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| squared distance | 1,024 elements | 1,141.0 | 319.7 | 3.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| radians | 1,024 elements | 981.4 | 274.5 | 3.58× faster |
| where | 3 elements | 452.8 | 126.5 | 3.58× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 507.0 | 141.6 | 3.58× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,103.9 | 308.3 | 3.58× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,917.9 | 1,372.4 | 3.58× faster |
| log10 | 1,024 elements | 4,925.3 | 1,372.4 | 3.59× faster |
| 3D vector addition | indexed row, tuple as right operand | 531.3 | 148.0 | 3.59× faster |
| flatnonzero | 3 elements | 741.9 | 206.5 | 3.59× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 716.0 | 198.9 | 3.60× faster |
| linspace: dtype=bool | 512 samples | 3,100.1 | 860.0 | 3.60× faster |
| deg2rad | 1,024 elements | 998.9 | 276.9 | 3.61× faster |
| linalg.norm | 1,024 elements | 1,025.9 | 284.1 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,614.5 | 4,037.8 | 3.62× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 395.1 | 108.9 | 3.63× faster |
| Output reuse: radians | 512 × 3, float64 | 1,461.9 | 402.8 | 3.63× faster |
| fliplr | 3 elements | 254.8 | 70.2 | 3.63× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,609.5 | 4,022.9 | 3.63× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,679.2 | 1,287.9 | 3.63× faster |
| ones like | 1,024 elements | 865.8 | 238.3 | 3.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,100.0 | 1,400.0 | 3.64× faster |
| integer true divide | 3 elements, int64 | 443.1 | 121.4 | 3.65× faster |
| 2D vector addition | existing row, tuple as left operand | 404.9 | 110.8 | 3.65× faster |
| identity | 32 × 32 | 1,199.7 | 327.4 | 3.66× faster |
| remainder | 1,024 elements | 4,275.1 | 1,166.1 | 3.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,540.0 | 420.0 | 3.67× faster |
| linspace: retstep=True | 512 samples | 2,640.0 | 720.0 | 3.67× faster |
| flatnonzero | 1,024 elements | 2,608.9 | 711.1 | 3.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 405.4 | 110.0 | 3.69× faster |
| 2D vector addition | existing row, tuple as right operand | 410.9 | 110.7 | 3.71× faster |
| rollaxis | 16 × 64 | 469.2 | 126.4 | 3.71× faster |
| fromiter | 1,024 elements | 12,862.0 | 3,461.0 | 3.72× faster |
| meshgrid | two 32-element vectors | 7,061.0 | 1,898.9 | 3.72× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,250.5 | 4,100.0 | 3.72× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,350.0 | 900.0 | 3.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| zeros like: dtype=bool | 8 elements | 710.0 | 190.0 | 3.74× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,452.0 | 387.9 | 3.74× faster |
| where | 1,024 elements | 1,008.2 | 269.2 | 3.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| moveaxis | 16 × 64 | 1,866.0 | 497.6 | 3.75× faster |
| take | 3 elements | 627.0 | 166.2 | 3.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 409.6 | 108.5 | 3.78× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,172.0 | 1,103.9 | 3.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,460.1 | 385.0 | 3.79× faster |
| ravel multi index | 3 elements | 528.5 | 139.3 | 3.79× faster |
| broadcast shapes | 1,024 elements | 893.7 | 235.4 | 3.80× faster |
| hstack | 1,024 elements | 1,257.4 | 329.8 | 3.81× faster |
| moveaxis | 1 × 3 | 1,863.0 | 488.6 | 3.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,250.5 | 3,200.0 | 3.83× faster |
| integer divide | 3 elements, int64 | 485.0 | 126.6 | 3.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| zeros like: dtype=float | 8 elements | 690.0 | 180.0 | 3.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 418.3 | 109.1 | 3.83× faster |
| 3D vector addition | existing row, tuple as left operand | 421.5 | 109.9 | 3.84× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 417.6 | 108.8 | 3.84× faster |
| 3D vector addition | existing row, tuple as right operand | 423.7 | 109.7 | 3.86× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,658.3 | 1,720.5 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,000.0 | 3,100.0 | 3.87× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,722.4 | 1,989.0 | 3.88× faster |
| Output reuse: mean | 512 × 3, float64 | 5,758.2 | 1,481.8 | 3.89× faster |
| zeros like: dtype=int | 8 elements | 700.0 | 180.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| broadcast shapes | 3 elements | 912.6 | 233.9 | 3.90× faster |
| 3D vector subtraction | existing row, tuple as left operand | 429.3 | 110.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,100.0 | 3,100.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,050.0 | 3.90× faster |
| expand dims | 1,024 elements | 1,048.0 | 268.2 | 3.91× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,330.0 | 340.0 | 3.91× faster |
| diff | 1,024 elements | 1,701.3 | 434.9 | 3.91× faster |
| diff | 3 elements | 1,373.9 | 350.3 | 3.92× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 432.9 | 110.3 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,600.0 | 2,700.0 | 3.93× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 190.0 | 3.95× faster |
| Arguments: searchsorted right | 512 elements | 825.4 | 208.9 | 3.95× faster |
| 3D vector subtraction | existing row, tuple as right operand | 428.0 | 107.8 | 3.97× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,955.0 | 490.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 999.9 | 4.00× faster |
| Arguments: var correction | 512 × 3, float64 | 13,629.9 | 3,396.2 | 4.01× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,350.6 | 1,332.6 | 4.02× faster |
| fliplr | 1,024 elements | 285.1 | 70.7 | 4.03× faster |
| rad2deg | 1,024 elements | 986.4 | 244.3 | 4.04× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,475.1 | 610.0 | 4.06× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,078.5 | 512.2 | 4.06× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,830.0 | 450.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| expand dims | 3 elements | 1,101.2 | 269.7 | 4.08× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,960.0 | 480.0 | 4.08× faster |
| integer divide | 1,024 elements, int64 | 2,578.8 | 630.0 | 4.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,431.1 | 835.4 | 4.11× faster |
| integer operator.true divide | 3 elements, int64 | 496.9 | 120.5 | 4.12× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,277.9 | 308.3 | 4.14× faster |
| identity | 2 × 2 | 948.9 | 228.4 | 4.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 403.4 | 96.8 | 4.17× faster |
| unique: return index | 512 elements | 7,390.1 | 1,765.1 | 4.19× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,957.7 | 1,183.5 | 4.19× faster |
| degrees | 1,024 elements | 997.7 | 238.0 | 4.19× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,466.0 | 825.5 | 4.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 404.4 | 96.3 | 4.20× faster |
| interp | 1,024 elements | 2,890.1 | 687.2 | 4.21× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,038.0 | 4,997.2 | 4.21× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,525.4 | 6,725.1 | 4.24× faster |
| isposinf | 1,024 elements | 1,271.4 | 299.6 | 4.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,745.3 | 6,770.1 | 4.25× faster |
| Output reuse: amax | 512 × 3, float64 | 7,374.4 | 1,730.5 | 4.26× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,402.2 | 328.2 | 4.27× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,402.3 | 328.2 | 4.27× faster |
| linspace: endpoint=False | 512 samples | 2,480.1 | 580.0 | 4.28× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,850.5 | 2,300.0 | 4.28× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,211.7 | 974.7 | 4.32× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,461.9 | 338.1 | 4.32× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| zeros like: dtype=int | 512 elements | 870.0 | 200.0 | 4.35× faster |
| rollaxis | 1 × 3 | 473.2 | 108.5 | 4.36× faster |
| Array protocol: iter | 1,024 int64 elements | 21,352.0 | 4,894.8 | 4.36× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,390.7 | 1,004.4 | 4.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| distance | 1,024 elements | 1,545.4 | 350.6 | 4.41× faster |
| inner | 3 elements | 401.6 | 91.1 | 4.41× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,057.7 | 915.0 | 4.43× faster |
| cumsum | 1,024 elements | 3,796.7 | 855.9 | 4.44× faster |
| Output reuse: var | 512 × 3, float64 | 13,833.8 | 3,112.9 | 4.44× faster |
| round | 1,024 elements | 785.3 | 176.7 | 4.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 422.7 | 95.1 | 4.44× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.4 | 99.0 | 4.45× faster |
| operator.matmul | 3 elements | 374.2 | 83.6 | 4.48× faster |
| clip | 1,024 elements | 1,523.3 | 340.0 | 4.48× faster |
| vecdot | 3 elements | 432.4 | 96.5 | 4.48× faster |
| full like | 3 elements | 516.0 | 114.9 | 4.49× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,900.0 | 2,200.5 | 4.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,115.3 | 6,000.1 | 4.52× faster |
| vecdot | 1,024 elements | 720.0 | 159.2 | 4.52× faster |
| full | 3 elements | 404.1 | 89.1 | 4.54× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 910.0 | 200.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| dot | 1,024 elements | 667.6 | 146.3 | 4.56× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,100.1 | 460.0 | 4.57× faster |
| dot | 3 elements | 334.1 | 72.8 | 4.59× faster |
| zeros like: dtype=float | 512 elements | 875.0 | 190.0 | 4.61× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,015.1 | 435.0 | 4.63× faster |
| ptp | 1,024 elements | 1,430.6 | 308.5 | 4.64× faster |
| around | 1,024 elements | 801.1 | 171.8 | 4.66× faster |
| 2D vector cross product | pre-existing rows | 324.6 | 69.4 | 4.68× faster |
| Array method: all | 3 elements | 602.9 | 128.9 | 4.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,550.0 | 1,400.0 | 4.68× faster |
| broadcast to | 1,024 elements | 1,523.2 | 324.9 | 4.69× faster |
| argwhere | 1,024 elements | 2,899.9 | 614.6 | 4.72× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,268.0 | 268.5 | 4.72× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,918.3 | 2,943.8 | 4.73× faster |
| Output reuse: stack | 512 × 3, float64 | 4,733.9 | 999.6 | 4.74× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,963.0 | 2,943.8 | 4.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 5,000.0 | 1,050.0 | 4.76× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,531.6 | 318.2 | 4.81× faster |
| interp | 3 elements | 476.7 | 99.0 | 4.82× faster |
| squared length | 1,024 elements | 693.8 | 144.0 | 4.82× faster |
| operator.matmul | 1,024 elements | 742.9 | 153.8 | 4.83× faster |
| prod | 1,024 elements | 1,853.6 | 383.2 | 4.84× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,526.0 | 522.1 | 4.84× faster |
| array split | 1,024 elements | 4,463.5 | 922.1 | 4.84× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,541.5 | 318.3 | 4.84× faster |
| meshgrid | two 3-element vectors | 6,500.2 | 1,342.0 | 4.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,641.0 | 338.1 | 4.85× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,690.7 | 348.1 | 4.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| array | 1,024 elements | 17,082.3 | 3,510.8 | 4.87× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,113.8 | 228.7 | 4.87× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,730.3 | 5,280.0 | 4.87× faster |
| interp.unordered | 3 elements | 481.7 | 98.5 | 4.89× faster |
| Output reuse: prod | 512 × 3, float64 | 4,147.2 | 845.3 | 4.91× faster |
| repeat | 3 elements | 639.9 | 130.4 | 4.91× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,202.9 | 447.5 | 4.92× faster |
| 3D vector dot product | pre-existing rows | 342.4 | 69.5 | 4.93× faster |
| Output reuse: take | 512 × 3, float64 | 1,989.0 | 402.8 | 4.94× faster |
| Output reuse: logical xor | 8 × 3, float64 | 885.1 | 179.0 | 4.94× faster |
| inner | 1,024 elements | 748.4 | 149.8 | 5.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 895.1 | 179.0 | 5.00× faster |
| bincount | 1,024 elements | 1,146.5 | 228.9 | 5.01× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,855.1 | 570.0 | 5.01× faster |
| array split | 3 elements | 3,850.5 | 767.8 | 5.01× faster |
| Output reuse: prod | 8 × 3, float64 | 1,099.0 | 218.8 | 5.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,160.0 | 430.0 | 5.02× faster |
| Array method: mean | 1,024 elements | 1,509.2 | 300.2 | 5.03× faster |
| split | 1,024 elements | 4,971.1 | 982.3 | 5.06× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,362.5 | 268.5 | 5.07× faster |
| broadcast to | 3 elements | 1,494.3 | 294.1 | 5.08× faster |
| 2D vector dot product | pre-existing rows | 344.1 | 67.5 | 5.10× faster |
| split | 3 elements | 4,441.6 | 867.8 | 5.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,320.0 | 450.0 | 5.16× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,032.3 | 974.6 | 5.16× faster |
| Output reuse: round | 8 × 3, float64 | 775.7 | 149.2 | 5.20× faster |
| amin | 1,024 elements | 961.6 | 184.9 | 5.20× faster |
| Output reuse: amax | 8 × 3, float64 | 1,193.4 | 228.8 | 5.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,000.0 | 1,150.0 | 5.22× faster |
| amax | 1,024 elements | 964.4 | 184.5 | 5.23× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,757.2 | 1,481.8 | 5.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,705.2 | 2,800.0 | 5.25× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 1,900.0 | 5.26× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 180.0 | 5.28× faster |
| Output reuse: logical or | 8 × 3, float64 | 905.0 | 169.1 | 5.35× faster |
| linalg.det | 32 × 32 | 5,461.9 | 1,016.5 | 5.37× faster |
| Output reuse: take | 8 × 3, float64 | 964.7 | 179.0 | 5.39× faster |
| Arguments: index memoryview | 8 × 3, float64 | 915.0 | 169.1 | 5.41× faster |
| Output reuse: all | 8 × 3, float64 | 1,133.8 | 208.8 | 5.43× faster |
| Output reuse: amin | 8 × 3, float64 | 1,193.5 | 218.8 | 5.45× faster |
| around | 3 elements | 634.8 | 116.0 | 5.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,400.0 | 5.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| Output reuse: sum | 8 × 3, float64 | 1,263.0 | 228.8 | 5.52× faster |
| Output reuse: any | 8 × 3, float64 | 1,153.7 | 208.8 | 5.53× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 1,900.0 | 5.53× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,435.0 | 440.0 | 5.53× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,655.9 | 298.4 | 5.55× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,110.0 | 200.0 | 5.55× faster |
| hstack | 3 elements | 847.2 | 152.5 | 5.56× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,399.7 | 1,148.7 | 5.57× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,574.8 | 815.5 | 5.61× faster |
| squared length | 3 elements | 362.6 | 64.6 | 5.61× faster |
| Arguments: unique options | 512 elements | 13,982.9 | 2,486.3 | 5.62× faster |
| 3D vector squared length | pre-existing rows | 377.8 | 67.1 | 5.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,150.0 | 5.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 1,200.0 | 5.71× faster |
| std | 1,024 elements | 5,396.0 | 944.5 | 5.71× faster |
| 2D vector squared length | pre-existing rows | 377.9 | 66.1 | 5.72× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,345.0 | 410.0 | 5.72× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,481.8 | 258.6 | 5.73× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,355.0 | 410.0 | 5.74× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,535.0 | 440.0 | 5.76× faster |
| ones | 3 elements | 503.6 | 87.4 | 5.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,885.1 | 1,520.0 | 5.85× faster |
| argmin | 1,024 elements | 920.6 | 156.7 | 5.87× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,670.1 | 1,470.0 | 5.90× faster |
| Output reuse: isneginf | 8 × 3, float64 | 885.1 | 149.2 | 5.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,750.1 | 1,470.0 | 5.95× faster |
| unique: return index | 8 elements | 2,455.1 | 410.0 | 5.99× faster |
| isclose | 1,024 elements | 8,893.7 | 1,482.4 | 6.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,150.0 | 6.00× faster |
| diagflat | 32 elements | 2,536.8 | 417.5 | 6.08× faster |
| Output reuse: amin | 512 × 3, float64 | 7,533.5 | 1,233.2 | 6.11× faster |
| zeros like | 1,024 elements | 775.0 | 126.6 | 6.12× faster |
| linspace: dtype=float64 | 8 samples | 2,450.1 | 400.0 | 6.13× faster |
| determinant | 32 × 32 | 6,186.5 | 1,009.2 | 6.13× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,460.2 | 1,860.0 | 6.16× faster |
| Array method: mean | 3 elements | 1,357.3 | 220.1 | 6.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,822.5 | 1,103.9 | 6.18× faster |
| Array protocol: contains | 1,024 int64 elements | 1,101.1 | 177.1 | 6.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,850.0 | 1,100.0 | 6.23× faster |
| linspace: dtype=int64 | 8 samples | 2,815.1 | 450.0 | 6.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,150.0 | 6.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,100.0 | 6.27× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.5 | 1,100.0 | 6.27× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,130.0 | 180.0 | 6.28× faster |
| sum | 1,024 elements | 1,044.0 | 165.1 | 6.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 900.0 | 6.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,800.0 | 1,700.0 | 6.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 950.0 | 6.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| ravel multi index | 1,024 elements | 3,540.5 | 539.4 | 6.56× faster |
| linspace: dtype=bool | 8 samples | 2,635.0 | 400.1 | 6.59× faster |
| linspace: endpoint=False | 8 samples | 2,110.0 | 320.0 | 6.59× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,193.4 | 179.0 | 6.67× faster |
| searchsorted | 3 elements | 541.9 | 81.1 | 6.68× faster |
| linspace: retstep=True | 8 samples | 2,280.1 | 340.0 | 6.71× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,541.5 | 228.7 | 6.74× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,551.5 | 228.8 | 6.78× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,850.0 | 1,600.0 | 6.78× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,860.1 | 420.0 | 6.81× faster |
| round | 3 elements | 618.2 | 90.6 | 6.82× faster |
| ones like | 3 elements | 658.8 | 96.5 | 6.83× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,228.2 | 179.0 | 6.86× faster |
| random.uniform | 3 elements | 961.5 | 139.9 | 6.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| argmin | 3 elements | 719.0 | 104.0 | 6.91× faster |
| Arguments: interp period | 8 elements | 4,962.7 | 716.0 | 6.93× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,440.1 | 1,490.0 | 7.01× faster |
| argmax | 3 elements | 733.5 | 104.5 | 7.02× faster |
| argsort | 3 elements, non-monotonic | 756.9 | 107.5 | 7.04× faster |
| linspace | 1,024 elements | 2,829.4 | 401.2 | 7.05× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,650.5 | 800.0 | 7.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,400.0 | 900.0 | 7.11× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 800.0 | 7.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,581.2 | 218.8 | 7.23× faster |
| ptp | 3 elements | 1,165.4 | 161.2 | 7.23× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,084.0 | 149.2 | 7.27× faster |
| tile | 1,024 elements | 2,263.6 | 311.0 | 7.28× faster |
| diagflat | 3 elements | 2,289.5 | 310.5 | 7.37× faster |
| allclose | 1,024 elements | 10,373.6 | 1,389.8 | 7.46× faster |
| isneginf | 3 elements | 752.9 | 100.5 | 7.49× faster |
| any | 1,024 elements | 1,159.4 | 154.3 | 7.51× faster |
| prod | 3 elements | 856.9 | 114.0 | 7.52× faster |
| integer greater equal | 1,024 elements, int64 | 1,735.7 | 227.7 | 7.62× faster |
| outer | 3 elements | 1,075.8 | 140.8 | 7.64× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,675.3 | 3,490.1 | 7.64× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,200.5 | 800.0 | 7.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,880.3 | 2,940.0 | 7.78× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,020.3 | 3,470.0 | 7.79× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,641.0 | 208.8 | 7.86× faster |
| cumprod | 3 elements | 866.5 | 108.5 | 7.99× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,591.2 | 198.9 | 8.00× faster |
| any | 3 elements | 1,077.8 | 133.4 | 8.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,500.0 | 800.0 | 8.12× faster |
| squared distance | 3 elements | 570.0 | 69.6 | 8.19× faster |
| cumsum | 3 elements | 945.4 | 114.0 | 8.29× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,000.1 | 240.0 | 8.33× faster |
| amin | 3 elements | 841.1 | 100.7 | 8.35× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,420.1 | 170.0 | 8.35× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,830.3 | 2,970.0 | 8.36× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,010.0 | 240.0 | 8.38× faster |
| 2D vector squared distance | pre-existing rows | 593.4 | 70.8 | 8.38× faster |
| nansum | 1,024 elements, finite/NaN | 3,929.6 | 468.2 | 8.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,120.3 | 2,990.1 | 8.40× faster |
| amax | 3 elements | 854.3 | 101.3 | 8.43× faster |
| 3D vector squared distance | pre-existing rows | 594.5 | 70.4 | 8.44× faster |
| sum | 3 elements | 882.5 | 104.1 | 8.48× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,165.4 | 2,950.1 | 8.53× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,645.4 | 308.3 | 8.58× faster |
| clip | 3 elements | 1,205.4 | 139.3 | 8.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,490.3 | 3,000.1 | 8.83× faster |
| interp.unordered | 1,024 elements | 39,775.6 | 4,441.6 | 8.96× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,850.3 | 2,975.0 | 9.03× faster |
| indices | 2 × 2 | 1,469.4 | 162.7 | 9.03× faster |
| Output reuse: mean | 8 × 3, float64 | 2,103.4 | 228.7 | 9.20× faster |
| mean | 1,024 elements | 1,699.3 | 184.1 | 9.23× faster |
| Output reuse: any | 512 × 3, float64 | 4,336.1 | 467.4 | 9.28× faster |
| fabs | 1,024 elements | 1,804.3 | 194.1 | 9.30× faster |
| isposinf | 3 elements | 956.4 | 102.0 | 9.38× faster |
| cross | 1,024 × 3 | 14,260.3 | 1,511.3 | 9.44× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,715.0 | 180.0 | 9.53× faster |
| linalg.norm | 3 elements | 697.5 | 73.2 | 9.53× faster |
| 2D vector distance | pre-existing rows | 1,004.3 | 104.3 | 9.63× faster |
| 3D vector distance | pre-existing rows | 997.7 | 102.4 | 9.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,210.1 | 740.0 | 9.74× faster |
| 2D vector length (norm) | pre-existing rows | 738.5 | 74.9 | 9.86× faster |
| all | 3 elements | 1,045.6 | 106.0 | 9.86× faster |
| distance | 3 elements | 966.3 | 97.8 | 9.88× faster |
| interp.periodic | 3 elements | 4,860.6 | 487.6 | 9.97× faster |
| 3D vector length (norm) | pre-existing rows | 756.7 | 75.2 | 10.06× faster |
| roll | 1,024 elements | 4,066.9 | 397.1 | 10.24× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,580.2 | 1,586.9 | 10.45× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,386.8 | 218.8 | 10.91× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,891.5 | 1,403.2 | 11.33× faster |
| Output reuse: all | 512 × 3, float64 | 5,007.4 | 437.6 | 11.44× faster |
| mean | 3 elements | 1,494.3 | 130.4 | 11.46× faster |
| determinant | 3 × 3 | 1,341.1 | 116.0 | 11.56× faster |
| linalg.det | 3 × 3 | 1,348.6 | 116.4 | 11.59× faster |
| nansum | 3 elements, finite/NaN | 2,093.9 | 177.1 | 11.82× faster |
| normalize | 3 elements | 1,053.6 | 88.6 | 11.89× faster |
| Arguments: unique equal nan | 8 elements | 4,266.5 | 358.0 | 11.92× faster |
| linspace | 3 elements | 2,211.8 | 183.6 | 12.05× faster |
| unique: return counts | 8 elements | 4,515.1 | 370.0 | 12.20× faster |
| 2D vector normalization | pre-existing rows | 1,086.6 | 88.8 | 12.24× faster |
| 3D vector normalization | pre-existing rows | 1,124.1 | 90.0 | 12.49× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,400.4 | 2,140.0 | 12.80× faster |
| argwhere | 3 elements | 1,426.3 | 111.1 | 12.84× faster |
| Output reuse: std | 8 × 3, float64 | 5,564.3 | 427.6 | 13.01× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,750.0 | 515.0 | 13.11× faster |
| random.randint | 3 elements | 2,274.0 | 172.3 | 13.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,261.0 | 397.8 | 13.23× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,823.4 | 358.0 | 13.47× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,599.7 | 338.2 | 13.60× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,660.1 | 560.1 | 13.68× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,435.3 | 2,200.0 | 13.83× faster |
| Arguments: var correction | 8 × 3, float64 | 4,549.9 | 328.2 | 13.86× faster |
| nanmin | 3 elements, finite/NaN | 1,538.6 | 110.5 | 13.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,050.3 | 2,060.1 | 14.10× faster |
| roll | 3 elements | 3,710.6 | 262.7 | 14.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,215.4 | 2,115.0 | 14.29× faster |
| Arguments: unique options | 8 elements | 7,598.1 | 527.1 | 14.41× faster |
| nanmax | 3 elements, finite/NaN | 1,499.8 | 103.5 | 14.49× faster |
| Arguments: std correction | 8 × 3, float64 | 4,793.6 | 328.2 | 14.61× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,803.5 | 328.2 | 14.64× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,825.3 | 1,820.1 | 14.74× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,835.4 | 1,820.0 | 14.74× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,140.3 | 1,800.1 | 15.08× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,265.4 | 1,800.0 | 15.15× faster |
| Array protocol: contains | 3 int64 elements | 929.7 | 61.3 | 15.17× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,550.0 | 298.3 | 15.25× faster |
| tile | 3 elements | 2,008.8 | 131.4 | 15.29× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,175.3 | 1,575.0 | 15.98× faster |
| sum function: out | 512 × 4 × 3, float64 | 22,560.3 | 1,370.0 | 16.47× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,585.3 | 1,600.0 | 16.62× faster |
| unique | 1,024 elements | 7,293.7 | 423.4 | 17.23× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,905.3 | 1,380.0 | 18.05× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,385.7 | 726.0 | 19.82× faster |
| unique | 3 elements | 4,140.5 | 205.3 | 20.17× faster |
| std | 3 elements | 4,701.4 | 205.5 | 22.88× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,001.2 | 606.6 | 28.03× faster |
| unique: axis=0, return index | 8 × 2 | 14,390.2 | 470.0 | 30.62× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,695.3 | 625.0 | 31.51× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 126,121.6 | 3,960.0 | 31.85× faster |
| unique: axis=0, return counts | 8 × 2 | 15,940.2 | 480.1 | 33.20× faster |
| isclose | 3 elements | 7,426.3 | 212.0 | 35.03× faster |
| unique: axis=0, return counts | 512 × 2 | 129,286.6 | 3,680.1 | 35.13× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 178,376.8 | 4,664.3 | 38.24× faster |
| unique: axis=0, return index | 512 × 2 | 135,886.7 | 3,355.0 | 40.50× faster |
| allclose | 3 elements | 8,214.0 | 123.4 | 66.56× faster |
| cross | 3 elements | 10,304.6 | 94.2 | 109.39× faster |
| 3D vector cross product | pre-existing rows | 10,459.1 | 92.4 | 113.19× faster |
| Array protocol: repr | 3 int64 elements | 12,033.1 | 100.6 | 119.61× faster |
| coplanar | 4 points | 11,943.3 | 44.8 | 266.59× faster |
| coplanar | 1,024 points | 625,015.2 | 833.4 | 749.96× faster |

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

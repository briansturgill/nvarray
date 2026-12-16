# nvarray full benchmark (aarch64, linux)

**2026-12-16 03:16 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1986/1997**
Median nvarray vs NumPy: **2.23× faster** · Average nvarray vs NumPy: **3.80× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 149.4 | 169.2 | 1.13× slower |
| mod **NumPy wins** | 1,024 elements | 4,271.4 | 4,770.3 | 1.12× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.8 | 62.3 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 57.8 | 59.8 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 59.3 | 60.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.8 | 61.3 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.5 | 52.6 | 1.00× slower |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 900.0 | same speed |
| Array protocol: len | 3 int64 elements | 52.5 | 52.5 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 159.3 | 159.3 | same speed |
| Arguments: astype copy | 8 × 3, float64 | 159.3 | 159.3 | same speed |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.5 | 800.0 | 1.00× faster |
| Array method: tolist | 3 elements | 123.9 | 121.1 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 82,771.9 | 80,012.3 | 1.03× faster |
| Array method: tolist | 1,024 elements | 15,827.4 | 14,993.5 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 202.4 | 191.5 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 70,181.1 | 66,288.6 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,033.5 | 966.8 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 149.3 | 139.4 | 1.07× faster |
| Array method: tobytes | 3 elements | 92.5 | 83.9 | 1.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 900.0 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 262.3 | 235.3 | 1.11× faster |
| Array method: reshape | 1,024 elements | 158.9 | 142.4 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,143.4 | 61,822.5 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 800.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,130.3 | 49,231.2 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.3 | 139.4 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,261.1 | 1,089.7 | 1.16× faster |
| Output reuse: logical not | 8 × 3, float64 | 278.8 | 239.0 | 1.17× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,200.0 | 1.17× faster |
| in-place power | 3 elements | 697.0 | 597.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 701.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 198.0 | 167.1 | 1.18× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 950.5 | 800.0 | 1.19× faster |
| Output reuse: divmod | 8 × 3, float64 | 716.7 | 597.3 | 1.20× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.5 | 1,700.0 | 1.21× faster |
| Array method: transpose | 1,024 elements | 193.0 | 159.1 | 1.21× faster |
| Arguments: asarray copy | 512 × 3, float64 | 169.3 | 139.4 | 1.21× faster |
| in-place mod | 1,024 elements | 2,190.0 | 1,792.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,700.0 | 1.24× faster |
| Arguments: empty like shape | 8 × 3, float64 | 308.6 | 248.9 | 1.24× faster |
| Output reuse: radians | 8 × 3, float64 | 298.6 | 239.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,000.0 | 800.0 | 1.25× faster |
| in-place floor divide | 3 elements | 995.0 | 796.0 | 1.25× faster |
| Array method: transpose | 3 elements | 197.0 | 157.6 | 1.25× faster |
| Output reuse: isfinite | 512 × 3, float64 | 398.2 | 318.5 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,000.5 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 750.5 | 600.0 | 1.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 950.5 | 1.26× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 806.3 | 637.1 | 1.27× faster |
| zeros | 1,024 elements | 186.0 | 146.4 | 1.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,050.5 | 2,400.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,401.0 | 1,100.0 | 1.27× faster |
| operator.divmod | 1,024 elements | 1,804.0 | 1,416.4 | 1.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,416.3 | 8,946.0 | 1.28× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,446.2 | 8,961.0 | 1.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,150.5 | 900.0 | 1.28× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.5 | 900.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 109.0 | 84.2 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.5 | 2,150.5 | 1.30× faster |
| Output reuse: arctan | 8 × 3, float64 | 338.5 | 258.8 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 716.8 | 547.5 | 1.31× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,696.3 | 8,931.0 | 1.31× faster |
| Array method: ravel | 3 elements | 110.2 | 84.0 | 1.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.5 | 800.0 | 1.31× faster |
| maximum | 1,024 elements | 407.3 | 309.9 | 1.31× faster |
| Array method: reshape | 3 elements | 159.5 | 121.3 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,319.7 | 1,001.8 | 1.32× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 901.1 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.5 | 1.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,401.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 799.9 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 899.9 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 899.9 | 1.33× faster |
| in-place bitwise xor | 1,024 elements | 1,195.0 | 896.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.5 | 900.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.5 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 800.5 | 600.0 | 1.33× faster |
| Output reuse: trunc | 512 × 3, float64 | 428.1 | 318.5 | 1.34× faster |
| divide | 1,024 elements | 433.8 | 322.4 | 1.35× faster |
| Output reuse: arcsin | 8 × 3, float64 | 348.4 | 258.8 | 1.35× faster |
| nvarray | 3 elements | 123.1 | 91.3 | 1.35× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 418.1 | 308.6 | 1.35× faster |
| true divide | 1,024 elements | 439.1 | 323.1 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 338.5 | 248.9 | 1.36× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 726.6 | 532.5 | 1.36× faster |
| Arguments: bincount weights | 512 elements | 836.2 | 612.2 | 1.37× faster |
| isnan | 1,024 elements | 309.9 | 226.7 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 950.5 | 1.37× faster |
| in-place mod | 3 elements | 1,095.0 | 796.5 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 800.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 800.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.6 | 103.7 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.5 | 800.0 | 1.38× faster |
| Arguments: bincount weights | 8 elements | 413.1 | 298.6 | 1.38× faster |
| Output reuse: ceil | 512 × 3, float64 | 428.0 | 308.6 | 1.39× faster |
| Output reuse: exp | 8 × 3, float64 | 338.5 | 243.9 | 1.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 900.0 | 1.39× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 899.9 | 1.39× faster |
| empty | 1,024 elements | 144.6 | 104.1 | 1.39× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,695.7 | 1,928.7 | 1.40× faster |
| Output reuse: isnan | 512 × 3, float64 | 487.8 | 348.5 | 1.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,401.0 | 1,000.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,301.0 | 5,901.0 | 1.41× faster |
| arange | 1,024 elements | 550.9 | 391.5 | 1.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.5 | 2,200.0 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 850.0 | 1.41× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,201.0 | 850.5 | 1.41× faster |
| minimum | 1,024 elements | 417.4 | 295.4 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,421.2 | 5,246.1 | 1.41× faster |
| zeros | 3 elements | 124.4 | 87.8 | 1.42× faster |
| Output reuse: log2 | 8 × 3, float64 | 338.5 | 238.9 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,401.0 | 5,901.0 | 1.42× faster |
| empty | 3 elements | 118.6 | 83.3 | 1.42× faster |
| atleast 1d | 3 elements | 203.8 | 143.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,150.5 | 800.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,150.5 | 800.0 | 1.44× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.5 | 800.0 | 1.44× faster |
| Arguments: astype dtype | 512 × 3, float64 | 587.3 | 408.1 | 1.44× faster |
| Output reuse: expm1 | 8 × 3, float64 | 358.4 | 248.9 | 1.44× faster |
| add | 1,024 elements | 428.1 | 297.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.5 | 1,700.0 | 1.44× faster |
| in-place power | 1,024 elements | 1,294.0 | 896.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,294.1 | 895.9 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 899.9 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 899.9 | 1.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 899.9 | 1.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.5 | 900.0 | 1.45× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,350.0 | 3,700.0 | 1.45× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 806.3 | 557.5 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,450.5 | 1.45× faster |
| where(condition): 1d | 8 elements | 290.0 | 200.0 | 1.45× faster |
| multiply | 1,024 elements | 405.8 | 278.8 | 1.46× faster |
| nvarray | 1,024 elements | 188.4 | 129.3 | 1.46× faster |
| Output reuse: multiply | 512 × 3, float64 | 567.4 | 388.2 | 1.46× faster |
| isinf | 1,024 elements | 350.8 | 239.6 | 1.46× faster |
| random.seed | seed value | 1,185.3 | 809.3 | 1.46× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,254.3 | 856.1 | 1.47× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 750.5 | 1.47× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 1,100.0 | 750.5 | 1.47× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 467.8 | 318.6 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 716.7 | 487.8 | 1.47× faster |
| integer equal | 1,024 elements, int64 | 375.0 | 255.1 | 1.47× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.5 | 850.5 | 1.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 950.5 | 1.47× faster |
| Output reuse: isfinite | 8 × 3, float64 | 278.7 | 189.2 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,900.0 | 1.47× faster |
| Output reuse: abs | 8 × 3, float64 | 278.7 | 189.1 | 1.47× faster |
| Output reuse: negative | 8 × 3, float64 | 278.7 | 189.1 | 1.47× faster |
| Output reuse: trunc | 8 × 3, float64 | 278.7 | 189.1 | 1.47× faster |
| Output reuse: signbit | 8 × 3, float64 | 278.7 | 189.1 | 1.47× faster |
| Output reuse: invert | 8 × 3, int64 | 278.8 | 189.1 | 1.47× faster |
| squeeze | 1 × 3 | 233.7 | 158.4 | 1.48× faster |
| atleast 1d | 1,024 elements | 206.8 | 140.0 | 1.48× faster |
| count nonzero | 1,024 elements | 455.9 | 308.4 | 1.48× faster |
| Output reuse: log1p | 8 × 3, float64 | 368.3 | 248.9 | 1.48× faster |
| flip | 3 elements | 345.3 | 233.2 | 1.48× faster |
| Output reuse: sinh | 8 × 3, float64 | 398.2 | 268.8 | 1.48× faster |
| Arguments: transpose axes | 512 × 3, float64 | 457.9 | 308.6 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,693.2 | 2,488.7 | 1.48× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 816.3 | 547.5 | 1.49× faster |
| ndim | 3 elements | 139.0 | 93.2 | 1.49× faster |
| unique | 1,024 elements | 7,505.7 | 5,029.0 | 1.49× faster |
| copysign | 3 elements | 221.2 | 148.0 | 1.49× faster |
| integer greater | 1,024 elements, int64 | 382.0 | 255.5 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 601.1 | 1.50× faster |
| flip | 1,024 elements | 343.3 | 229.2 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,401.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,801.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.5 | 1,801.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,400.5 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,500.0 | 1,000.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 328.5 | 219.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 799.9 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 799.9 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.5 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.5 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.5 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.5 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.5 | 800.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 896.0 | 597.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,201.0 | 800.0 | 1.50× faster |
| multiply | 3 elements | 209.9 | 139.7 | 1.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,112.4 | 738.7 | 1.51× faster |
| Output reuse: signbit | 512 × 3, float64 | 438.0 | 288.7 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,127.5 | 4,678.7 | 1.52× faster |
| remainder | 1,024 elements | 4,260.0 | 2,794.3 | 1.52× faster |
| float64 | scalar 3 | 124.6 | 81.7 | 1.53× faster |
| Output reuse: ceil | 8 × 3, float64 | 288.7 | 189.2 | 1.53× faster |
| Output reuse: positive | 8 × 3, float64 | 288.7 | 189.1 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,750.5 | 1,800.0 | 1.53× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 850.5 | 1.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 850.0 | 1.53× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 850.0 | 1.53× faster |
| iterable | 1,024 elements | 114.6 | 74.7 | 1.53× faster |
| Output reuse: abs | 512 × 3, float64 | 428.1 | 278.7 | 1.54× faster |
| sqrt | 1,024 elements | 527.7 | 343.1 | 1.54× faster |
| mod | 3 elements | 233.4 | 151.5 | 1.54× faster |
| Output reuse: equal | 512 × 3, float64 | 537.5 | 348.5 | 1.54× faster |
| Output reuse: square | 8 × 3, float64 | 338.5 | 219.0 | 1.55× faster |
| var | 1,024 elements | 5,206.5 | 3,367.5 | 1.55× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,224.9 | 1,433.5 | 1.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,950.5 | 1,900.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.5 | 1.55× faster |
| in-place bitwise and | 1,024 elements | 1,393.5 | 896.0 | 1.56× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 899.9 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 899.9 | 1.56× faster |
| radians | 3 elements | 209.9 | 134.8 | 1.56× faster |
| Arguments: take clip | 512 × 3, float64 | 1,627.6 | 1,045.2 | 1.56× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 403.2 | 258.8 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 375.6 | 241.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,900.5 | 2,500.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,250.0 | 800.0 | 1.56× faster |
| power | 3 elements | 246.9 | 158.0 | 1.56× faster |
| Output reuse: rint | 512 × 3, float64 | 497.8 | 318.5 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,250.5 | 800.0 | 1.56× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.7 | 294.7 | 1.56× faster |
| deg2rad | 3 elements | 211.2 | 135.0 | 1.56× faster |
| pow | 3 elements | 247.2 | 158.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 381.5 | 243.8 | 1.56× faster |
| Output reuse: tan | 8 × 3, float64 | 358.4 | 229.0 | 1.57× faster |
| take | 1,024 elements | 1,262.0 | 806.3 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,040.6 | 3,220.4 | 1.57× faster |
| Output reuse: floor divide | 8 × 3, float64 | 467.9 | 298.7 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,701.0 | 3,000.0 | 1.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,401.5 | 7,900.5 | 1.57× faster |
| Array method: astype | 1,024 elements | 427.7 | 272.4 | 1.57× faster |
| Array method: copy | 3 elements | 163.7 | 104.2 | 1.57× faster |
| in-place bitwise and | 3 elements | 1,095.0 | 697.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,401.0 | 2,800.0 | 1.57× faster |
| in-place bitwise or | 3 elements | 1,095.0 | 696.5 | 1.57× faster |
| in-place right shift | 3 elements | 1,095.0 | 696.5 | 1.57× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,101.0 | 700.0 | 1.57× faster |
| rad2deg | 3 elements | 211.9 | 134.7 | 1.57× faster |
| in-place left shift | 3 elements | 1,095.0 | 696.0 | 1.57× faster |
| less equal | 1,024 elements | 382.2 | 242.8 | 1.57× faster |
| operator.floordiv | 1,024 elements | 1,153.1 | 731.7 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,977.3 | 3,155.6 | 1.58× faster |
| add | 3 elements | 241.1 | 152.7 | 1.58× faster |
| Output reuse: fabs | 8 × 3, float64 | 298.6 | 189.1 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,802.0 | 8,101.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,801.0 | 6,201.0 | 1.58× faster |
| floor divide | 1,024 elements | 4,358.7 | 2,757.4 | 1.58× faster |
| array | 3 elements | 210.9 | 133.3 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| integer less | 1,024 elements, int64 | 379.7 | 239.8 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,701.0 | 1,700.0 | 1.59× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.5 | 850.0 | 1.59× faster |
| Array method: copy | 1,024 elements | 304.8 | 191.5 | 1.59× faster |
| subtract | 3 elements | 229.9 | 144.4 | 1.59× faster |
| equal | 1,024 elements | 380.1 | 238.6 | 1.59× faster |
| where(condition): 2d | 8 × 2 | 510.0 | 320.0 | 1.59× faster |
| degrees | 3 elements | 214.7 | 134.6 | 1.60× faster |
| greater equal | 1,024 elements | 382.0 | 239.3 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 447.4 | 280.0 | 1.60× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 750.5 | 1.60× faster |
| Output reuse: isinf | 512 × 3, float64 | 477.9 | 298.7 | 1.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,401.0 | 1,500.5 | 1.60× faster |
| Arguments: astype dtype | 8 × 3, float64 | 238.9 | 149.3 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,201.0 | 750.5 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,155.1 | 720.1 | 1.60× faster |
| greater | 1,024 elements | 382.6 | 238.1 | 1.61× faster |
| Array method: flatten | 3 elements | 167.3 | 104.0 | 1.61× faster |
| Output reuse: less equal | 512 × 3, float64 | 537.6 | 333.5 | 1.61× faster |
| less | 1,024 elements | 387.1 | 239.8 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 577.7 | 357.8 | 1.61× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,700.0 | 1,050.5 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 801.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.5 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.5 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.5 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.5 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.5 | 1.62× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,901.0 | 2,400.0 | 1.63× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,301.0 | 800.0 | 1.63× faster |
| Array method: flatten | 1,024 elements | 312.3 | 191.9 | 1.63× faster |
| integer operator.multiply | 1,024 elements, int64 | 588.3 | 361.1 | 1.63× faster |
| var | 3 elements | 4,534.4 | 2,783.1 | 1.63× faster |
| remainder | 3 elements | 239.6 | 147.0 | 1.63× faster |
| Output reuse: maximum | 512 × 3, float64 | 746.6 | 457.9 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,447.0 | 1,499.8 | 1.63× faster |
| random.rand | 1,024 elements | 3,840.7 | 2,353.2 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 2,450.5 | 1.63× faster |
| fmin | 1,024 elements | 441.4 | 270.0 | 1.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,200.5 | 5,001.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,201.0 | 5,001.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 457.9 | 278.7 | 1.64× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 457.9 | 278.7 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.5 | 1,400.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,301.0 | 1,400.0 | 1.64× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,888.6 | 4,190.9 | 1.64× faster |
| Output reuse: logical not | 512 × 3, float64 | 836.2 | 507.6 | 1.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 1,000.0 | 1.65× faster |
| bincount | 3 elements | 240.1 | 145.5 | 1.65× faster |
| left shift | 1,024 elements | 477.5 | 289.2 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 397.0 | 240.0 | 1.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 477.8 | 288.7 | 1.66× faster |
| logical xor | 1,024 elements | 833.0 | 503.3 | 1.66× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 527.6 | 318.5 | 1.66× faster |
| Output reuse: floor | 8 × 3, float64 | 313.6 | 189.1 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,650.0 | 2,200.0 | 1.66× faster |
| integer operator.less | 1,024 elements, int64 | 398.9 | 240.3 | 1.66× faster |
| arctan | 1,024 elements | 3,342.6 | 2,013.3 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.5 | 2,801.0 | 1.66× faster |
| integer operator.greater equal | 1,024 elements, int64 | 406.8 | 244.7 | 1.66× faster |
| bitwise or | 1,024 elements | 438.7 | 263.6 | 1.66× faster |
| arcsin | 3 elements | 227.2 | 136.5 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,200.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.5 | 2,401.0 | 1.67× faster |
| sin out | 8 elements | 300.1 | 180.1 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| rint | 3 elements | 199.5 | 119.7 | 1.67× faster |
| Output reuse: log | 8 × 3, float64 | 398.2 | 238.9 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 597.3 | 358.3 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,001.0 | 2,400.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 402.3 | 241.2 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,851.0 | 5,901.0 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 400.8 | 239.9 | 1.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 11,051.5 | 6,600.5 | 1.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 458.7 | 273.7 | 1.68× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,851.0 | 1,700.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,701.0 | 2,800.0 | 1.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,201.0 | 1.68× faster |
| Output reuse: negative | 512 × 3, float64 | 527.6 | 313.5 | 1.68× faster |
| Output reuse: sqrt | 8 × 3, float64 | 318.5 | 189.2 | 1.68× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 458.9 | 272.5 | 1.68× faster |
| Output reuse: rint | 8 × 3, float64 | 318.6 | 189.1 | 1.68× faster |
| right shift | 1,024 elements | 519.2 | 308.0 | 1.69× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 428.0 | 253.8 | 1.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.5 | 1,600.5 | 1.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 537.5 | 318.5 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.5 | 1,600.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,700.5 | 1,600.0 | 1.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,350.5 | 800.0 | 1.69× faster |
| sqrt out | 8 elements | 270.1 | 160.0 | 1.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,451.0 | 5,001.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| power | 1,024 elements | 6,485.1 | 3,827.0 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 405.7 | 239.4 | 1.69× faster |
| bitwise and | 1,024 elements | 458.4 | 269.9 | 1.70× faster |
| log | 3 elements | 202.3 | 119.1 | 1.70× faster |
| Output reuse: sign | 8 × 3, float64 | 338.4 | 199.1 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,701.0 | 1,000.5 | 1.70× faster |
| pow | 1,024 elements | 6,505.5 | 3,826.2 | 1.70× faster |
| Output reuse: square | 512 × 3, float64 | 507.7 | 298.6 | 1.70× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 627.1 | 368.4 | 1.70× faster |
| 3D vector subtraction | pre-existing rows | 248.7 | 146.1 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.5 | 2,400.0 | 1.71× faster |
| not equal | 1,024 elements | 407.1 | 238.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 700.5 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.5 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.5 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| round.decimals | 1,024 elements | 2,140.8 | 1,248.7 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,195.0 | 697.0 | 1.71× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 202.7 | 118.2 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.5 | 700.0 | 1.71× faster |
| bitwise xor | 1,024 elements | 464.1 | 270.5 | 1.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,201.0 | 700.0 | 1.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.5 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,101.0 | 1,800.0 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,101.0 | 4,701.0 | 1.72× faster |
| integer pow | 1,024 elements, int64 | 1,306.2 | 756.9 | 1.73× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,201.0 | 5,901.0 | 1.73× faster |
| operator.xor | 1,024 elements | 469.1 | 271.3 | 1.73× faster |
| floor divide | 3 elements | 239.7 | 138.6 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 542.5 | 313.6 | 1.73× faster |
| vecdot | 1,024 elements | 721.4 | 417.0 | 1.73× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,096.2 | 8,720.3 | 1.73× faster |
| rint | 1,024 elements | 360.0 | 207.9 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.5 | 1.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| log2 | 3 elements | 204.8 | 118.1 | 1.73× faster |
| operator.left shift | 1,024 elements | 516.7 | 297.9 | 1.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,950.5 | 1,700.0 | 1.74× faster |
| Output reuse: isinf | 8 × 3, float64 | 328.5 | 189.1 | 1.74× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,301.0 | 1.74× faster |
| in-place floor divide | 1,024 elements | 1,990.5 | 1,144.5 | 1.74× faster |
| ndim | 1,024 elements | 160.4 | 92.2 | 1.74× faster |
| 3D vector addition | pre-existing rows | 256.8 | 147.6 | 1.74× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,201.7 | 3,563.8 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,058.4 | 2,331.1 | 1.74× faster |
| logical or | 1,024 elements | 710.5 | 407.7 | 1.74× faster |
| signbit | 1,024 elements | 331.8 | 190.3 | 1.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,710.2 | 980.1 | 1.74× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 816.3 | 467.8 | 1.74× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,997.3 | 2,862.0 | 1.75× faster |
| logical xor | 3 elements | 228.1 | 130.6 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 801.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.5 | 1.75× faster |
| fmax | 3 elements | 253.6 | 145.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: greater equal | 512 × 3, float64 | 627.2 | 358.4 | 1.75× faster |
| 2D vector addition | pre-existing rows | 256.1 | 146.3 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,401.0 | 800.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 1,394.0 | 796.0 | 1.75× faster |
| frombuffer.writable | 3 elements | 183.5 | 104.7 | 1.75× faster |
| operator.right shift | 1,024 elements | 547.7 | 312.1 | 1.75× faster |
| 3D vector component-wise multiplication | pre-existing rows | 257.9 | 146.9 | 1.76× faster |
| Array method: all | 1,024 elements | 737.3 | 419.9 | 1.76× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 105.2 | 1.76× faster |
| integer add | 3 elements, int64 | 229.7 | 130.5 | 1.76× faster |
| 2D vector component-wise multiplication | pre-existing rows | 258.0 | 146.4 | 1.76× faster |
| integer minimum | 1,024 elements, int64 | 418.2 | 236.7 | 1.77× faster |
| float64 | scalar 1,024 | 124.1 | 70.2 | 1.77× faster |
| Output reuse: add | 512 × 3, float64 | 686.9 | 388.3 | 1.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: subtract | 512 × 3, float64 | 686.9 | 388.2 | 1.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.5 | 1,300.0 | 1.77× faster |
| Output reuse: subtract | 8 × 3, float64 | 388.2 | 219.0 | 1.77× faster |
| Output reuse: fmin | 8 × 3, float64 | 388.3 | 219.0 | 1.77× faster |
| Output reuse: less | 512 × 3, float64 | 547.5 | 308.6 | 1.77× faster |
| trunc | 3 elements | 241.6 | 136.0 | 1.78× faster |
| Output reuse: vecdot | 8 × 3, float64 | 512.7 | 288.6 | 1.78× faster |
| integer divmod | 1,024 elements, int64 | 1,884.9 | 1,060.6 | 1.78× faster |
| Output reuse: greater | 512 × 3, float64 | 637.1 | 358.4 | 1.78× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,101.0 | 2,300.0 | 1.78× faster |
| Output reuse: cos | 8 × 3, float64 | 408.2 | 228.9 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 497.8 | 278.8 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 428.0 | 239.7 | 1.79× faster |
| around.decimals | 1,024 elements | 2,206.6 | 1,235.7 | 1.79× faster |
| sqrt out | 512 elements | 500.1 | 280.0 | 1.79× faster |
| Output reuse: isnan | 8 × 3, float64 | 338.4 | 189.1 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,851.0 | 5,500.5 | 1.79× faster |
| fabs | 3 elements | 243.1 | 135.5 | 1.79× faster |
| integer maximum | 1,024 elements, int64 | 422.0 | 235.2 | 1.79× faster |
| arcsinh | 1,024 elements | 6,346.9 | 3,535.4 | 1.80× faster |
| Output reuse: multiply | 8 × 3, float64 | 393.3 | 219.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,451.0 | 4,701.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,401.0 | 3,000.0 | 1.80× faster |
| square | 1,024 elements | 388.6 | 215.7 | 1.80× faster |
| arcsin | 1,024 elements | 3,987.3 | 2,209.6 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,550.5 | 1.81× faster |
| isfinite | 1,024 elements | 331.3 | 183.4 | 1.81× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.6 | 3,225.4 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,501.0 | 4,701.0 | 1.81× faster |
| arctan2 | 3 elements | 251.7 | 139.0 | 1.81× faster |
| fmin.different | 1,024 elements | 429.0 | 236.7 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.5 | 800.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,901.0 | 1,600.0 | 1.81× faster |
| indices | 32 × 32 | 2,232.6 | 1,230.6 | 1.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,650.5 | 1.82× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 398.2 | 219.0 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 398.2 | 219.0 | 1.82× faster |
| Output reuse: add | 8 × 3, float64 | 398.2 | 219.0 | 1.82× faster |
| Output reuse: round | 512 × 3, float64 | 980.5 | 537.5 | 1.82× faster |
| true divide | 3 elements | 225.6 | 123.6 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 418.1 | 229.0 | 1.83× faster |
| iterable | 3 elements | 115.6 | 63.3 | 1.83× faster |
| trunc | 1,024 elements | 393.1 | 215.2 | 1.83× faster |
| 2D vector subtraction | pre-existing rows | 265.7 | 145.4 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,601.5 | 5,800.5 | 1.83× faster |
| divide | 3 elements | 223.7 | 122.2 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,100.0 | 600.5 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.5 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,101.0 | 600.0 | 1.83× faster |
| integer subtract | 3 elements, int64 | 228.3 | 124.3 | 1.84× faster |
| Output reuse: clip | 512 × 3, float64 | 1,866.5 | 1,015.4 | 1.84× faster |
| integer multiply | 3 elements, int64 | 230.2 | 125.1 | 1.84× faster |
| arange | 3 elements | 253.7 | 137.8 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,501.0 | 1,900.0 | 1.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,501.0 | 1,900.0 | 1.84× faster |
| operator.divmod | 3 elements | 538.4 | 291.7 | 1.85× faster |
| subtract | 1,024 elements | 420.9 | 228.0 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,601.0 | 1,950.5 | 1.85× faster |
| Output reuse: sign | 512 × 3, float64 | 846.2 | 457.9 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,701.0 | 2,000.5 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 866.1 | 467.9 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,500.0 | 1,350.5 | 1.85× faster |
| fmin | 3 elements | 268.5 | 145.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,451.0 | 5,101.0 | 1.85× faster |
| Output reuse: log10 | 8 × 3, float64 | 442.9 | 238.9 | 1.85× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.5 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,100.0 | 1.86× faster |
| Output reuse: copysign | 8 × 3, float64 | 388.2 | 209.0 | 1.86× faster |
| Array method: astype | 3 elements | 210.9 | 113.4 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,301.0 | 5,001.0 | 1.86× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.2 | 219.0 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,051.0 | 4,850.5 | 1.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.8 | 497.7 | 1.87× faster |
| integer divide | 1,024 elements, int64 | 1,163.2 | 621.9 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 876.1 | 467.9 | 1.87× faster |
| integer operator.power | 1,024 elements, int64 | 1,288.9 | 688.0 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,889.1 | 4,210.8 | 1.87× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 800.0 | 1.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,001.0 | 4,800.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,701.0 | 5,700.5 | 1.88× faster |
| arcsinh | 3 elements | 254.6 | 135.5 | 1.88× faster |
| Output reuse: minimum | 512 × 3, float64 | 861.1 | 457.9 | 1.88× faster |
| Output reuse: exp | 512 × 3, float64 | 4,618.9 | 2,448.8 | 1.89× faster |
| empty like | 3 elements | 175.9 | 93.2 | 1.89× faster |
| integer divmod | 3 elements, int64 | 540.0 | 286.0 | 1.89× faster |
| logical or | 3 elements | 234.4 | 124.1 | 1.89× faster |
| integer operator.add | 1,024 elements, int64 | 460.4 | 243.2 | 1.89× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 950.5 | 1.89× faster |
| integer power | 1,024 elements, int64 | 1,300.3 | 686.1 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,601.0 | 1,900.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,700.0 | 1,950.5 | 1.90× faster |
| Output reuse: divide | 512 × 3, float64 | 736.6 | 388.2 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,501.0 | 5,001.0 | 1.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 1,000.0 | 1.90× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 378.3 | 199.1 | 1.90× faster |
| integer negative | 1,024 elements, int64 | 345.9 | 181.9 | 1.90× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,680.8 | 5,086.8 | 1.90× faster |
| where(condition): 1d | 512 elements | 1,000.1 | 525.1 | 1.90× faster |
| integer add | 1,024 elements, int64 | 457.2 | 239.9 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.5 | 2,201.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 418.1 | 219.0 | 1.91× faster |
| atleast 2d | 3 elements | 376.7 | 197.3 | 1.91× faster |
| logical and | 1,024 elements | 718.8 | 376.1 | 1.91× faster |
| sinh | 3 elements | 257.1 | 134.5 | 1.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,090.1 | 570.1 | 1.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,202.0 | 6,901.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,951.0 | 5,201.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,502.0 | 6,000.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,601.0 | 5,001.0 | 1.92× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,601.0 | 5,001.0 | 1.92× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,101.0 | 6,301.0 | 1.92× faster |
| abs | 1,024 elements | 356.1 | 184.9 | 1.93× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,350.0 | 700.5 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| square | 3 elements | 234.7 | 121.6 | 1.93× faster |
| Output reuse: divide | 8 × 3, float64 | 423.1 | 219.0 | 1.93× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,401.0 | 5,900.0 | 1.93× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.5 | 800.5 | 1.94× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 351.6 | 181.5 | 1.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,101.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 308.6 | 159.2 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.5 | 1,650.5 | 1.94× faster |
| integer power | 3 elements, int64 | 229.1 | 118.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| exp | 1,024 elements | 3,119.4 | 1,602.8 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,700.5 | 1,901.0 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 229.9 | 118.1 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,101.0 | 5,701.0 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,701.0 | 1,900.0 | 1.95× faster |
| fromiter | 3 elements | 427.4 | 219.4 | 1.95× faster |
| diagonal | 1 × 3 | 491.3 | 252.1 | 1.95× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 582.3 | 298.6 | 1.95× faster |
| maximum | 3 elements | 227.0 | 116.4 | 1.95× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.5 | 1,000.0 | 1.95× faster |
| integer pow | 3 elements, int64 | 230.1 | 117.9 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 428.0 | 219.0 | 1.95× faster |
| Array protocol: pickle | 3 int64 elements | 3,763.1 | 1,920.2 | 1.96× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,550.5 | 1,300.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,401.0 | 5,300.5 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,201.0 | 5,701.0 | 1.96× faster |
| random.uniform | 1,024 elements | 4,791.2 | 2,438.0 | 1.97× faster |
| fmax | 1,024 elements | 458.4 | 233.2 | 1.97× faster |
| hypot | 3 elements | 235.9 | 119.9 | 1.97× faster |
| Output reuse: invert | 512 × 3, int64 | 607.2 | 308.6 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 686.8 | 348.4 | 1.97× faster |
| absolute | 1,024 elements | 364.6 | 184.7 | 1.97× faster |
| Array method: max | 1,024 elements | 439.2 | 222.3 | 1.98× faster |
| Array method: min | 1,024 elements | 445.0 | 224.1 | 1.99× faster |
| minimum | 3 elements | 231.5 | 116.4 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,002.0 | 9,051.0 | 1.99× faster |
| normalize | 1,024 elements | 1,701.7 | 854.3 | 1.99× faster |
| signbit | 3 elements | 233.7 | 117.1 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,393.0 | 697.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 950.5 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.5 | 1,701.0 | 2.00× faster |
| arctan | 3 elements | 239.1 | 119.6 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,500.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,001.0 | 1,501.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,001.0 | 1,501.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.5 | 900.5 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.5 | 1,500.5 | 2.00× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,601.0 | 4,801.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,701.0 | 1,350.5 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| right shift | 3 elements | 228.6 | 114.3 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 438.0 | 219.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,801.0 | 4,400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 699.9 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.5 | 1,300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,201.0 | 2,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,001.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,601.0 | 1,300.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,601.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,001.0 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,001.0 | 999.9 | 2.00× faster |
| log1p | 3 elements | 246.6 | 123.1 | 2.00× faster |
| integer less equal | 3 elements, int64 | 231.8 | 115.6 | 2.01× faster |
| log10 | 3 elements | 249.1 | 124.1 | 2.01× faster |
| linalg.norm | 1,024 elements | 1,070.1 | 532.7 | 2.01× faster |
| concatenate | 1,024 elements | 659.7 | 328.3 | 2.01× faster |
| negative | 1,024 elements | 372.2 | 185.1 | 2.01× faster |
| expm1 | 3 elements | 244.6 | 121.6 | 2.01× faster |
| logical and | 3 elements | 233.9 | 116.2 | 2.01× faster |
| bitwise xor | 3 elements | 229.3 | 113.8 | 2.01× faster |
| integer operator.add | 3 elements, int64 | 255.4 | 126.6 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,101.0 | 5,500.5 | 2.02× faster |
| size | 3 elements | 198.3 | 98.2 | 2.02× faster |
| 3D vector component-wise division | pre-existing rows | 251.8 | 124.5 | 2.02× faster |
| bitwise or | 3 elements | 233.9 | 115.5 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,050.5 | 2,000.0 | 2.03× faster |
| integer mod | 3 elements, int64 | 230.0 | 113.5 | 2.03× faster |
| bitwise and | 3 elements | 229.8 | 113.4 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,251.5 | 5,550.5 | 2.03× faster |
| isfinite | 3 elements | 241.6 | 119.1 | 2.03× faster |
| 2D vector component-wise division | pre-existing rows | 249.7 | 123.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.5 | 1,601.0 | 2.03× faster |
| exp | 3 elements | 239.1 | 117.6 | 2.03× faster |
| left shift | 3 elements | 227.8 | 111.9 | 2.04× faster |
| log1p | 1,024 elements | 4,726.2 | 2,319.8 | 2.04× faster |
| integer equal | 3 elements, int64 | 223.7 | 109.8 | 2.04× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,450.9 | 1,200.0 | 2.04× faster |
| integer true divide | 1,024 elements, int64 | 1,148.4 | 562.2 | 2.04× faster |
| diagonal | 32 × 32 | 516.2 | 252.6 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,401.0 | 4,600.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,401.0 | 4,600.0 | 2.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,534.8 | 2,707.7 | 2.04× faster |
| Output reuse: less | 8 × 3, float64 | 408.1 | 199.1 | 2.05× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.1 | 199.1 | 2.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,301.0 | 6,001.0 | 2.05× faster |
| size | 1,024 elements | 200.3 | 97.7 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,100.5 | 2,000.0 | 2.05× faster |
| integer remainder | 3 elements, int64 | 232.8 | 113.5 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,901.0 | 1,900.5 | 2.05× faster |
| tan | 3 elements | 215.6 | 104.9 | 2.06× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.5 | 900.0 | 2.06× faster |
| integer operator.subtract | 3 elements, int64 | 255.5 | 124.2 | 2.06× faster |
| isscalar | 1,024 elements | 501.2 | 243.6 | 2.06× faster |
| ceil | 1,024 elements | 364.5 | 177.1 | 2.06× faster |
| integer less | 3 elements, int64 | 231.9 | 112.6 | 2.06× faster |
| sin | 3 elements | 214.5 | 104.1 | 2.06× faster |
| concatenate | 3 elements | 389.1 | 188.8 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 657.0 | 318.5 | 2.06× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,501.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,500.5 | 2.07× faster |
| isscalar | 3 elements | 498.2 | 241.1 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,101.0 | 1,500.5 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,101.0 | 1,500.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,101.0 | 1,500.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,101.0 | 1,500.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,101.0 | 1,500.0 | 2.07× faster |
| cos | 3 elements | 215.6 | 104.2 | 2.07× faster |
| isinf | 3 elements | 246.6 | 119.1 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| logical not | 1,024 elements | 641.2 | 308.7 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.5 | 1,300.0 | 2.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.5 | 1,300.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,700.5 | 1,300.0 | 2.08× faster |
| unique: return counts | 512 elements | 6,835.8 | 3,290.4 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,701.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,701.0 | 1,300.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,951.0 | 4,301.0 | 2.08× faster |
| integer greater | 3 elements, int64 | 234.5 | 112.6 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,751.0 | 4,201.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| arccos | 3 elements | 216.8 | 104.0 | 2.08× faster |
| isnan | 3 elements | 210.8 | 101.1 | 2.09× faster |
| sign | 1,024 elements | 687.3 | 329.4 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,601.5 | 4,600.0 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.5 | 1,150.0 | 2.09× faster |
| integer greater equal | 3 elements, int64 | 227.5 | 108.9 | 2.09× faster |
| floor | 1,024 elements | 367.1 | 175.6 | 2.09× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 686.9 | 328.5 | 2.09× faster |
| integer positive | 3 elements, int64 | 206.5 | 98.6 | 2.09× faster |
| integer operator.negative | 1,024 elements, int64 | 379.0 | 180.8 | 2.10× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,150.5 | 1,500.5 | 2.10× faster |
| integer operator.power | 3 elements, int64 | 246.1 | 117.2 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,401.0 | 4,000.0 | 2.10× faster |
| equal | 3 elements | 232.6 | 110.7 | 2.10× faster |
| fmin.different | 3 elements | 239.1 | 113.6 | 2.10× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,001.0 | 1,900.0 | 2.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,601.5 | 5,500.5 | 2.11× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 900.5 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.5 | 900.5 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,901.0 | 900.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,051.5 | 5,701.0 | 2.11× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,309.5 | 1,090.0 | 2.12× faster |
| Output reuse: hypot | 8 × 3, float64 | 527.6 | 248.9 | 2.12× faster |
| less | 3 elements | 236.8 | 111.7 | 2.12× faster |
| operator.floordiv | 3 elements | 249.4 | 117.5 | 2.12× faster |
| not equal | 3 elements | 232.9 | 109.7 | 2.12× faster |
| less equal | 3 elements | 233.9 | 110.1 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,001.0 | 4,700.0 | 2.13× faster |
| expm1 | 1,024 elements | 3,674.9 | 1,725.9 | 2.13× faster |
| sign | 3 elements | 215.3 | 101.0 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,501.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,500.5 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,201.0 | 1,500.5 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| frombuffer | 3 elements | 221.4 | 103.7 | 2.14× faster |
| frombuffer | 1,024 elements | 221.4 | 103.7 | 2.14× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,751.5 | 5,501.0 | 2.14× faster |
| tan | 1,024 elements | 4,295.2 | 2,009.9 | 2.14× faster |
| greater | 3 elements | 234.9 | 109.9 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 258.1 | 120.6 | 2.14× faster |
| positive | 3 elements | 213.4 | 99.7 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.5 | 2.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.5 | 1,400.0 | 2.14× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,000.5 | 1,400.0 | 2.14× faster |
| integer operator.remainder | 3 elements, int64 | 248.5 | 115.7 | 2.15× faster |
| invert | 3 elements | 210.5 | 98.0 | 2.15× faster |
| Output reuse: fmin | 512 × 3, float64 | 856.1 | 398.2 | 2.15× faster |
| Arguments: full like shape | 512 × 3, float64 | 985.5 | 457.9 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,600.0 | 2.16× faster |
| bitwise invert | 3 elements | 210.1 | 97.4 | 2.16× faster |
| squeeze | 1 × 16 × 64 | 233.2 | 108.1 | 2.16× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,575.2 | 730.1 | 2.16× faster |
| integer negative | 3 elements, int64 | 208.3 | 96.4 | 2.16× faster |
| Output reuse: fmax | 512 × 3, float64 | 861.0 | 398.2 | 2.16× faster |
| logical not | 3 elements | 219.3 | 101.3 | 2.16× faster |
| Output reuse: tan | 512 × 3, float64 | 5,808.5 | 2,682.8 | 2.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.5 | 900.0 | 2.17× faster |
| integer maximum | 3 elements, int64 | 231.7 | 106.8 | 2.17× faster |
| Output reuse: power | 8 × 3, float64 | 627.1 | 288.7 | 2.17× faster |
| integer minimum | 3 elements, int64 | 231.8 | 106.7 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,001.0 | 4,601.0 | 2.17× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,751.5 | 5,400.5 | 2.18× faster |
| empty like | 1,024 elements | 201.8 | 92.7 | 2.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,302.0 | 8,401.0 | 2.18× faster |
| greater equal | 3 elements | 237.8 | 109.0 | 2.18× faster |
| bitwise not | 3 elements | 212.3 | 97.3 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.5 | 1,100.0 | 2.18× faster |
| copy | 3 elements | 311.4 | 142.5 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,401.5 | 4,300.0 | 2.19× faster |
| bool | scalar 1,024 | 163.4 | 74.7 | 2.19× faster |
| integer operator.bitwise or | 3 elements, int64 | 254.4 | 116.2 | 2.19× faster |
| Output reuse: maximum | 8 × 3, float64 | 457.9 | 209.0 | 2.19× faster |
| integer abs | 3 elements, int64 | 206.1 | 93.8 | 2.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,301.0 | 1,500.0 | 2.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,200.5 | 999.9 | 2.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,201.0 | 1,000.0 | 2.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,201.0 | 1,000.0 | 2.20× faster |
| integer absolute | 3 elements, int64 | 206.2 | 93.6 | 2.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 950.5 | 2.21× faster |
| column stack | 1,024 elements | 1,666.1 | 753.8 | 2.21× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 418.1 | 189.1 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,401.0 | 2.21× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,401.0 | 4,700.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,101.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,101.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,101.0 | 1,400.0 | 2.21× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,368.8 | 617.2 | 2.22× faster |
| integer operator.bitwise and | 3 elements, int64 | 256.7 | 115.6 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 900.5 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,205.8 | 542.6 | 2.22× faster |
| operator.xor | 3 elements | 257.8 | 116.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.5 | 900.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.5 | 900.0 | 2.22× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,316.7 | 3,290.0 | 2.22× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,065.1 | 477.8 | 2.23× faster |
| integer not equal | 3 elements, int64 | 240.0 | 107.5 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.5 | 1,500.0 | 2.23× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 850.5 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,951.5 | 4,900.0 | 2.23× faster |
| interp.periodic | 1,024 elements | 21,887.9 | 9,785.3 | 2.24× faster |
| Output reuse: minimum | 8 × 3, float64 | 467.9 | 209.1 | 2.24× faster |
| operator.left shift | 3 elements | 259.5 | 115.9 | 2.24× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,001.0 | 4,001.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,001.0 | 4,000.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,150.5 | 1,400.0 | 2.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,250.5 | 1,000.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,601.0 | 1,600.0 | 2.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,801.0 | 800.0 | 2.25× faster |
| sqrt | 3 elements | 208.1 | 92.3 | 2.25× faster |
| atleast 2d | 1,024 elements | 382.1 | 169.4 | 2.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,015.1 | 450.0 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.5 | 1,550.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,401.0 | 1,500.0 | 2.27× faster |
| copysign | 1,024 elements | 690.5 | 304.4 | 2.27× faster |
| integer operator.less | 3 elements, int64 | 254.2 | 111.9 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.5 | 1,100.0 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.5 | 1,100.0 | 2.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.5 | 900.0 | 2.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.5 | 900.0 | 2.28× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,090.0 | 477.9 | 2.28× faster |
| negative | 3 elements | 215.7 | 94.5 | 2.28× faster |
| integer operator.equal | 3 elements, int64 | 255.7 | 112.0 | 2.28× faster |
| integer operator.greater | 3 elements, int64 | 254.8 | 111.5 | 2.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,702.0 | 7,301.0 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 255.1 | 111.4 | 2.29× faster |
| 3D vector absolute value | pre-existing rows | 210.0 | 91.6 | 2.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.5 | 850.5 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,901.0 | 1,700.0 | 2.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,200.0 | 2,700.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 1,001.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,401.0 | 2,350.5 | 2.30× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,533.0 | 667.0 | 2.30× faster |
| integer operator.less equal | 3 elements, int64 | 256.8 | 111.7 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 258.5 | 112.4 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 413.3 | 179.7 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 999.9 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.5 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,301.0 | 1,000.0 | 2.30× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,557.9 | 676.9 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,051.5 | 4,800.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,751.0 | 3,800.0 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,300.0 | 2.31× faster |
| integer abs | 1,024 elements, int64 | 429.6 | 185.8 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,850.5 | 799.9 | 2.31× faster |
| operator.right shift | 3 elements | 269.8 | 116.6 | 2.31× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,200.5 | 950.5 | 2.32× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,550.0 | 1,100.5 | 2.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,801.0 | 2,500.0 | 2.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,801.0 | 2,500.0 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 716.7 | 308.6 | 2.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.2 | 460.1 | 2.33× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,201.0 | 3,950.5 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,101.0 | 900.0 | 2.33× faster |
| divmod | 1,024 elements | 4,745.2 | 2,032.6 | 2.33× faster |
| integer operator.positive | 3 elements, int64 | 228.4 | 97.7 | 2.34× faster |
| 2D vector unary plus | pre-existing rows | 229.9 | 98.2 | 2.34× faster |
| integer operator.negative | 3 elements, int64 | 221.9 | 94.7 | 2.34× faster |
| integer operator.positive | 1,024 elements, int64 | 435.0 | 185.5 | 2.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 1,300.0 | 2.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,101.0 | 2,600.0 | 2.35× faster |
| Output reuse: equal | 8 × 3, float64 | 467.9 | 199.1 | 2.35× faster |
| vstack | 1,024 elements | 1,557.5 | 662.6 | 2.35× faster |
| integer positive | 1,024 elements, int64 | 412.9 | 175.5 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,301.0 | 4,801.0 | 2.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D vector absolute value | pre-existing rows | 216.0 | 91.6 | 2.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,201.0 | 3,901.0 | 2.36× faster |
| abs | 3 elements | 217.5 | 92.2 | 2.36× faster |
| absolute | 3 elements | 217.4 | 92.1 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.5 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.5 | 1,100.5 | 2.36× faster |
| integer operator.invert | 3 elements, int64 | 226.4 | 95.8 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 970.1 | 410.0 | 2.37× faster |
| copy | 1,024 elements | 465.8 | 196.8 | 2.37× faster |
| result type | 1,024 elements | 157.4 | 66.4 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,851.0 | 4,150.5 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 800.5 | 2.37× faster |
| arccos | 1,024 elements | 4,295.0 | 1,809.5 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.5 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.5 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,901.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,901.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,901.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,901.0 | 800.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,701.5 | 4,500.0 | 2.38× faster |
| Arguments: reshape copy | 8 × 3, float64 | 686.9 | 288.7 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,951.0 | 4,600.0 | 2.38× faster |
| result type | 3 elements | 158.1 | 66.4 | 2.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,101.0 | 1,300.5 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 3D vector unary plus | pre-existing rows | 234.3 | 98.2 | 2.39× faster |
| bitwise invert | 1,024 elements | 429.6 | 179.5 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,701.0 | 4,050.5 | 2.40× faster |
| invert | 1,024 elements | 431.8 | 180.1 | 2.40× faster |
| floor | 3 elements | 214.4 | 89.4 | 2.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,552.0 | 6,901.0 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 3,001.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.5 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,001.0 | 1,250.5 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.5 | 1,000.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,601.0 | 1,500.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,601.0 | 1,500.0 | 2.40× faster |
| bitwise not | 1,024 elements | 431.9 | 179.9 | 2.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,850.0 | 1,600.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,851.5 | 4,501.0 | 2.41× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,585.5 | 3,145.6 | 2.41× faster |
| Output reuse: greater | 8 × 3, float64 | 408.2 | 169.2 | 2.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 408.2 | 169.2 | 2.41× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,551.5 | 5,201.0 | 2.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 436.4 | 180.5 | 2.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 950.5 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,060.2 | 438.0 | 2.42× faster |
| Array method: min | 3 elements | 342.1 | 141.2 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| ceil | 3 elements | 215.8 | 88.9 | 2.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,950.5 | 2,450.5 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,400.5 | 1,400.0 | 2.43× faster |
| integer operator.absolute | 3 elements, int64 | 230.1 | 94.5 | 2.43× faster |
| Output reuse: power | 512 × 3, float64 | 10,019.4 | 4,111.2 | 2.44× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.5 | 800.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.5 | 800.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,951.0 | 4,900.0 | 2.44× faster |
| count nonzero | 3 elements | 199.3 | 81.7 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.5 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,200.5 | 900.5 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.5 | 900.0 | 2.44× faster |
| Array method: max | 3 elements | 345.8 | 141.3 | 2.45× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,389.1 | 975.6 | 2.45× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,101.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.5 | 2,400.5 | 2.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,901.0 | 2,400.0 | 2.46× faster |
| integer operator.invert | 1,024 elements, int64 | 432.7 | 175.8 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,583.7 | 1,453.3 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,701.0 | 1,500.0 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,701.0 | 1,500.0 | 2.47× faster |
| Output reuse: not equal | 8 × 3, float64 | 467.9 | 189.2 | 2.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,250.5 | 2.48× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,301.0 | 4,950.5 | 2.48× faster |
| hypot | 1,024 elements | 3,757.0 | 1,503.9 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,501.0 | 1,401.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,200.5 | 2.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,001.0 | 4,801.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,100.1 | 440.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.5 | 1,300.0 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.5 | 1,100.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.5 | 800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,501.0 | 1,400.0 | 2.50× faster |
| shape | 3 elements | 183.3 | 73.2 | 2.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,301.5 | 4,900.0 | 2.51× faster |
| shape | 1,024 elements | 183.8 | 73.2 | 2.51× faster |
| bool | scalar 3 | 188.3 | 74.7 | 2.52× faster |
| unravel index | 3 elements | 491.7 | 195.0 | 2.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,801.0 | 2,300.0 | 2.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.2 | 740.1 | 2.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,931.6 | 1,159.7 | 2.53× faster |
| reshape | 1,024 elements | 511.7 | 202.3 | 2.53× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 750.5 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,500.5 | 2.53× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 750.0 | 2.53× faster |
| repeat | 1,024 elements | 1,791.1 | 706.5 | 2.54× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,301.0 | 1,300.0 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,301.0 | 1,300.0 | 2.54× faster |
| Array method: prod | 3 elements | 371.0 | 146.1 | 2.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.5 | 2,200.0 | 2.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.5 | 1,100.0 | 2.55× faster |
| Output reuse: left shift | 512 × 3, int64 | 811.4 | 318.5 | 2.55× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,580.1 | 620.1 | 2.55× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,045.1 | 410.0 | 2.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,951.0 | 3,901.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: left shift | 8 × 3, int64 | 458.0 | 179.2 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,300.5 | 900.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,301.0 | 900.0 | 2.56× faster |
| array equiv | 1,024 elements | 1,247.1 | 487.3 | 2.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.5 | 800.5 | 2.56× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.2 | 730.0 | 2.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,150.5 | 2,400.0 | 2.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.5 | 800.0 | 2.56× faster |
| 3D vector negation | pre-existing rows | 234.9 | 91.6 | 2.56× faster |
| Output reuse: log | 512 × 3, float64 | 5,285.9 | 2,060.6 | 2.57× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.9 | 2,060.6 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,301.0 | 3,600.5 | 2.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,301.0 | 3,600.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.5 | 1,200.0 | 2.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,101.0 | 1,200.0 | 2.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 850.5 | 2.59× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 850.5 | 2.59× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,673.2 | 1,418.5 | 2.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 826.2 | 318.5 | 2.59× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,512.1 | 4,051.6 | 2.59× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,610.2 | 620.0 | 2.60× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,164.7 | 448.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| unravel index | 1,024 elements | 1,756.3 | 674.7 | 2.60× faster |
| full like | 1,024 elements | 785.2 | 301.4 | 2.61× faster |
| 2D vector negation | pre-existing rows | 235.3 | 90.3 | 2.61× faster |
| log | 1,024 elements | 3,499.6 | 1,342.2 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,301.0 | 2,800.0 | 2.61× faster |
| Output reuse: cos | 512 × 3, float64 | 5,519.8 | 2,115.4 | 2.61× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,169.7 | 447.9 | 2.61× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,960.2 | 750.1 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| log2 | 1,024 elements | 3,558.8 | 1,360.2 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,100.5 | 2.62× faster |
| column stack | 3 elements | 1,117.5 | 426.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 800.5 | 2.62× faster |
| Arguments: index range | 512 × 3, float64 | 16,693.9 | 6,361.0 | 2.62× faster |
| around.decimals | 3 elements | 1,565.3 | 596.4 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.5 | 800.0 | 2.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,701.0 | 2,550.5 | 2.63× faster |
| cos | 1,024 elements | 4,152.2 | 1,577.5 | 2.63× faster |
| nonzero | 3 elements | 408.0 | 154.9 | 2.63× faster |
| round.decimals | 3 elements | 1,589.2 | 602.9 | 2.64× faster |
| diag | 32 elements | 938.2 | 355.7 | 2.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.5 | 700.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,701.0 | 1,400.0 | 2.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,701.0 | 1,400.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,350.5 | 2,400.0 | 2.65× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,250.5 | 850.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,451.0 | 4,700.0 | 2.65× faster |
| Output reuse: round | 8 × 3, float64 | 766.5 | 288.7 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,302.0 | 5,000.5 | 2.66× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 750.5 | 2.66× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,500.5 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,201.5 | 4,950.5 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,201.0 | 1,200.0 | 2.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,030.2 | 760.1 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,750.5 | 1,400.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,401.0 | 5,001.0 | 2.68× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,547.9 | 577.4 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,601.0 | 4,700.0 | 2.68× faster |
| arctan2 | 1,024 elements | 7,815.1 | 2,911.0 | 2.68× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,150.5 | 800.0 | 2.69× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,150.5 | 800.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 850.5 | 2.70× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| Output reuse: right shift | 8 × 3, int64 | 457.9 | 169.2 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,401.0 | 4,200.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,901.0 | 700.0 | 2.72× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 866.0 | 318.6 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,350.5 | 1,600.5 | 2.72× faster |
| divmod | 3 elements | 508.4 | 186.8 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.5 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,550.5 | 1,300.5 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,601.0 | 2,050.5 | 2.73× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 871.0 | 318.5 | 2.73× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,715.2 | 625.1 | 2.74× faster |
| searchsorted | 1,024 elements | 8,753.4 | 3,187.7 | 2.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.6 | 2,344.3 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.5 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 1,600.5 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,850.5 | 1,400.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,200.5 | 800.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,200.5 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,200.5 | 800.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,201.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,201.0 | 800.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,201.0 | 800.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,201.0 | 800.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,901.0 | 1,050.0 | 2.76× faster |
| vstack | 3 elements | 1,196.3 | 432.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| Arguments: take clip | 8 × 3, float64 | 716.8 | 258.8 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 1,100.0 | 2.77× faster |
| sin | 1,024 elements | 3,893.5 | 1,404.0 | 2.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,302.0 | 5,150.5 | 2.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,501.0 | 900.0 | 2.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,150.5 | 2.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| array equal | 1,024 elements | 1,034.3 | 371.2 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,901.0 | 1,400.0 | 2.79× faster |
| diag | 3 elements | 729.4 | 261.6 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,150.5 | 2,201.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,851.0 | 2,450.5 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,800.5 | 1,000.0 | 2.80× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,707.7 | 965.6 | 2.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,650.5 | 1,300.0 | 2.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.2 | 690.1 | 2.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,250.5 | 800.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,101.0 | 1,100.5 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| sinh | 1,024 elements | 6,106.3 | 2,164.3 | 2.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,401.0 | 850.5 | 2.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,501.0 | 2,301.0 | 2.83× faster |
| stack | 1,024 elements | 1,694.9 | 598.7 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,401.0 | 1,200.0 | 2.83× faster |
| Output reuse: sin | 512 × 3, float64 | 5,858.3 | 2,065.6 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,751.5 | 5,201.0 | 2.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 370.5 | 130.6 | 2.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,701.0 | 1,300.0 | 2.85× faster |
| full | 1,024 elements | 661.2 | 231.7 | 2.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.5 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,301.0 | 1,500.0 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,301.0 | 1,500.0 | 2.87× faster |
| Arguments: interp period | 512 elements | 9,282.6 | 3,235.2 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.5 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: positive | 512 × 3, float64 | 776.4 | 268.8 | 2.89× faster |
| Arguments: unique equal nan | 512 elements | 6,699.5 | 2,319.4 | 2.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,350.5 | 1,500.0 | 2.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.5 | 1,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,801.0 | 2,000.0 | 2.90× faster |
| transpose | 16 × 64 | 312.4 | 107.6 | 2.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 1,100.5 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,201.0 | 1,100.5 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,201.0 | 1,100.0 | 2.91× faster |
| transpose | 1 × 3 | 313.4 | 107.6 | 2.91× faster |
| Array method: any | 3 elements | 737.0 | 252.8 | 2.92× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,650.5 | 1,250.5 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,502.0 | 5,300.0 | 2.92× faster |
| array equiv | 3 elements | 1,033.3 | 352.3 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,101.0 | 4,800.5 | 2.94× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,395.2 | 815.1 | 2.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,001.0 | 1,700.0 | 2.94× faster |
| intp | scalar 1,024 | 215.7 | 73.2 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,601.0 | 1,900.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,801.5 | 4,000.5 | 2.95× faster |
| where(condition): 2d | 512 × 2 | 4,130.5 | 1,395.2 | 2.96× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,600.1 | 540.1 | 2.96× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,239.3 | 418.1 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,751.0 | 4,601.0 | 2.99× faster |
| int64 | scalar 3 | 219.2 | 73.2 | 2.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,550.5 | 850.5 | 3.00× faster |
| Arguments: full like shape | 8 × 3, float64 | 746.6 | 248.9 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.5 | 2,500.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,400.5 | 800.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,801.0 | 1,600.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,401.0 | 800.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,259.2 | 418.1 | 3.01× faster |
| Array protocol: iter | 3 int64 elements | 430.5 | 142.7 | 3.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,367.3 | 3,095.9 | 3.03× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.2 | 706.8 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,351.5 | 4,401.0 | 3.03× faster |
| ones | 1,024 elements | 721.7 | 237.7 | 3.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 1,300.0 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,950.5 | 1,300.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,301.0 | 2,400.5 | 3.04× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,350.5 | 1,100.0 | 3.05× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.2 | 580.0 | 3.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,901.0 | 950.5 | 3.05× faster |
| Output reuse: radians | 512 × 3, float64 | 1,463.3 | 477.8 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,301.0 | 1,400.0 | 3.07× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,479.0 | 4,708.5 | 3.08× faster |
| array equal | 3 elements | 810.1 | 263.1 | 3.08× faster |
| Arguments: take wrap | 8 × 3, float64 | 766.5 | 248.9 | 3.08× faster |
| positive | 1,024 elements | 580.9 | 188.5 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.5 | 1,200.0 | 3.08× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,080.1 | 350.1 | 3.09× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,075.1 | 348.4 | 3.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,801.0 | 2,201.0 | 3.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.5 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,401.0 | 1,100.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,401.0 | 1,100.0 | 3.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,401.0 | 1,100.0 | 3.09× faster |
| trace | 32 × 32 | 727.4 | 235.2 | 3.09× faster |
| Output reuse: std | 512 × 3, float64 | 14,563.6 | 4,703.6 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,101.0 | 1,001.0 | 3.10× faster |
| random.randint | 1,024 elements | 8,396.0 | 2,705.8 | 3.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.5 | 1,400.0 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| outer | 1,024 elements | 6,315.1 | 2,026.8 | 3.12× faster |
| Array method: sum | 1,024 elements | 510.2 | 163.5 | 3.12× faster |
| sin out | 512 elements | 2,265.2 | 725.1 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,501.0 | 800.0 | 3.13× faster |
| eye | 32 × 32 | 952.6 | 304.4 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.1 | 2,300.0 | 3.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,701.0 | 1,500.5 | 3.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,451.0 | 1,100.0 | 3.14× faster |
| matmul | 3 elements | 427.9 | 136.2 | 3.14× faster |
| stack | 3 elements | 1,244.0 | 395.7 | 3.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 950.5 | 3.16× faster |
| trace | 1 × 3 | 714.0 | 226.2 | 3.16× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,961.9 | 1,254.3 | 3.16× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.5 | 1,250.5 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,801.0 | 1,200.0 | 3.17× faster |
| eye | 2 × 2 | 693.5 | 218.7 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,875.2 | 590.1 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.5 | 1,100.5 | 3.18× faster |
| Output reuse: sum | 512 × 3, float64 | 4,728.4 | 1,483.3 | 3.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,550.5 | 800.0 | 3.19× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,570.1 | 490.0 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,851.0 | 1,200.0 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,901.0 | 900.0 | 3.22× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 706.7 | 219.0 | 3.23× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.5 | 1,100.0 | 3.23× faster |
| intp | scalar 3 | 222.2 | 68.8 | 3.23× faster |
| all | 1,024 elements | 1,219.9 | 377.6 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| Arguments: std correction | 512 × 3, float64 | 14,414.4 | 4,454.6 | 3.24× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,501.0 | 1,700.0 | 3.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,570.1 | 485.1 | 3.24× faster |
| Output reuse: clip | 8 × 3, float64 | 1,453.3 | 447.9 | 3.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,785.2 | 550.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,551.0 | 1,700.0 | 3.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,450.5 | 750.0 | 3.27× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,501.0 | 2,601.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 294.2 | 89.8 | 3.28× faster |
| reshape | 3 elements | 512.7 | 156.4 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,250.0 | 3.28× faster |
| ix  | 1,024 elements | 1,583.1 | 481.9 | 3.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: argmax | 8 × 3, float64 | 686.8 | 209.0 | 3.29× faster |
| Output reuse: stack | 8 × 3, float64 | 1,702.2 | 517.6 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 17,127.4 | 5,203.2 | 3.29× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 786.4 | 238.9 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,701.0 | 3.29× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 483.7 | 146.8 | 3.29× faster |
| fliplr | 3 elements | 274.5 | 83.2 | 3.30× faster |
| nanmax | 1,024 elements, finite/NaN | 1,724.4 | 520.7 | 3.31× faster |
| nanmin | 1,024 elements, finite/NaN | 1,723.9 | 520.2 | 3.31× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,575.5 | 2,284.6 | 3.32× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 627.2 | 189.1 | 3.32× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 494.1 | 148.4 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,501.0 | 1,050.5 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 696.8 | 209.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,351.5 | 3,100.0 | 3.34× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 492.6 | 147.2 | 3.35× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,713.0 | 4,395.0 | 3.35× faster |
| cumprod | 1,024 elements | 3,669.9 | 1,096.1 | 3.35× faster |
| 2D vector addition | indexed row, tuple as left operand | 496.0 | 147.6 | 3.36× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 498.5 | 148.0 | 3.37× faster |
| zeros like: dtype=bool | 8 elements | 745.1 | 220.1 | 3.39× faster |
| integer mod | 1,024 elements, int64 | 1,524.1 | 449.9 | 3.39× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 496.8 | 146.4 | 3.39× faster |
| Arguments: searchsorted right | 512 elements | 811.3 | 239.0 | 3.39× faster |
| integer remainder | 1,024 elements, int64 | 1,522.1 | 448.1 | 3.40× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,629.2 | 479.5 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,401.0 | 1,000.5 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.5 | 2,000.0 | 3.40× faster |
| Array method: prod | 1,024 elements | 1,429.2 | 419.4 | 3.41× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,105.3 | 617.2 | 3.41× faster |
| flatnonzero | 3 elements | 714.0 | 209.3 | 3.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.5 | 1,900.0 | 3.42× faster |
| ix  | 3 elements | 1,566.4 | 457.8 | 3.42× faster |
| Array method: sum | 3 elements | 343.5 | 100.3 | 3.42× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 500.0 | 145.9 | 3.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,510.2 | 440.0 | 3.43× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 514.0 | 149.7 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.5 | 1,600.0 | 3.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,102.0 | 4,101.0 | 3.44× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 514.4 | 149.1 | 3.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 488.1 | 140.8 | 3.47× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 511.4 | 147.5 | 3.47× faster |
| 2D vector addition | indexed row, tuple as right operand | 500.0 | 144.2 | 3.47× faster |
| int64 | scalar 1,024 | 218.2 | 62.8 | 3.47× faster |
| linspace: dtype=bool | 512 samples | 3,425.3 | 985.1 | 3.48× faster |
| 3D vector addition | indexed row, tuple as left operand | 516.9 | 148.3 | 3.49× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.2 | 530.0 | 3.49× faster |
| Arguments: fromiter count | 512 Python integers | 6,958.3 | 1,990.9 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,701.0 | 2,201.0 | 3.50× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 515.1 | 147.2 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,800.5 | 800.0 | 3.50× faster |
| 3D vector addition | indexed row, tuple as right operand | 511.5 | 146.0 | 3.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,851.5 | 527.6 | 3.51× faster |
| broadcast arrays | 3 elements | 885.4 | 252.1 | 3.51× faster |
| fliplr | 1,024 elements | 273.5 | 77.7 | 3.52× faster |
| broadcast arrays | 1,024 elements | 877.4 | 249.1 | 3.52× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,160.2 | 612.3 | 3.53× faster |
| Array method: any | 1,024 elements | 878.1 | 248.8 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,301.0 | 1,500.0 | 3.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,950.5 | 1,400.0 | 3.54× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,831.7 | 517.6 | 3.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,601.0 | 1,300.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,250.5 | 1,200.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,901.0 | 1,100.0 | 3.55× faster |
| squared distance | 1,024 elements | 1,150.8 | 323.7 | 3.56× faster |
| frombuffer.offset | 1,024 elements | 413.4 | 116.2 | 3.56× faster |
| argmax | 1,024 elements | 1,017.4 | 285.5 | 3.56× faster |
| matmul | 1,024 elements | 771.9 | 216.3 | 3.57× faster |
| isneginf | 1,024 elements | 1,069.2 | 299.4 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,501.0 | 2,100.0 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,501.0 | 2,100.0 | 3.57× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,085.0 | 303.6 | 3.57× faster |
| Arguments: searchsorted right | 8 elements | 676.9 | 189.2 | 3.58× faster |
| log10 | 1,024 elements | 5,163.2 | 1,442.4 | 3.58× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 510.7 | 142.5 | 3.58× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,639.4 | 1,572.8 | 3.59× faster |
| integer operator.matmul | 3 elements, int64 | 439.0 | 122.4 | 3.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 392.8 | 109.4 | 3.59× faster |
| ravel multi index | 3 elements | 578.9 | 160.6 | 3.60× faster |
| broadcast shapes | 3 elements | 839.0 | 232.2 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,300.0 | 3.62× faster |
| frombuffer.offset | 3 elements | 420.4 | 116.2 | 3.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,901.0 | 800.0 | 3.63× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,851.6 | 507.7 | 3.65× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,047.0 | 1,383.7 | 3.65× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,535.2 | 420.0 | 3.66× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,129.8 | 308.6 | 3.66× faster |
| sort | 3 elements, non-monotonic | 548.0 | 149.6 | 3.66× faster |
| radians | 1,024 elements | 1,090.0 | 297.4 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,400.5 | 1,200.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,401.0 | 1,200.0 | 3.67× faster |
| deg2rad | 1,024 elements | 1,080.3 | 294.3 | 3.67× faster |
| operator.matmul | 3 elements | 371.2 | 101.1 | 3.67× faster |
| moveaxis | 16 × 64 | 1,950.1 | 530.1 | 3.68× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,100.0 | 298.7 | 3.68× faster |
| where | 3 elements | 467.8 | 127.0 | 3.68× faster |
| linspace: retstep=True | 512 samples | 2,695.3 | 730.1 | 3.69× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 412.9 | 111.1 | 3.72× faster |
| meshgrid | two 32-element vectors | 7,448.0 | 2,003.4 | 3.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,350.5 | 900.0 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 415.2 | 111.3 | 3.73× faster |
| broadcast shapes | 1,024 elements | 877.9 | 234.7 | 3.74× faster |
| identity | 32 × 32 | 1,339.7 | 357.7 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,501.0 | 2,000.5 | 3.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.5 | 1,000.0 | 3.75× faster |
| linspace: dtype=float64 | 512 samples | 3,340.4 | 890.1 | 3.75× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,315.1 | 350.0 | 3.76× faster |
| 3D vector subtraction | existing row, tuple as left operand | 432.8 | 115.1 | 3.76× faster |
| fromiter | 1,024 elements | 13,285.9 | 3,532.0 | 3.76× faster |
| vecdot | 3 elements | 365.7 | 97.2 | 3.76× faster |
| where | 1,024 elements | 1,022.4 | 271.7 | 3.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 417.1 | 110.8 | 3.76× faster |
| random.rand | 3 elements | 413.4 | 109.7 | 3.77× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,801.0 | 2,600.5 | 3.77× faster |
| hstack | 1,024 elements | 1,270.4 | 336.8 | 3.77× faster |
| integer true divide | 3 elements, int64 | 499.7 | 132.2 | 3.78× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,067.8 | 1,866.5 | 3.79× faster |
| ones like | 1,024 elements | 902.3 | 238.1 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as right operand | 417.6 | 110.0 | 3.80× faster |
| 2D vector addition | existing row, tuple as right operand | 415.0 | 109.1 | 3.80× faster |
| isposinf | 1,024 elements | 1,310.3 | 344.3 | 3.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 413.5 | 108.5 | 3.81× faster |
| 2D vector addition | existing row, tuple as left operand | 424.2 | 111.2 | 3.81× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 3D vector addition | existing row, tuple as left operand | 429.1 | 112.3 | 3.82× faster |
| integer divide | 3 elements, int64 | 508.2 | 132.2 | 3.84× faster |
| diff | 3 elements | 1,347.7 | 350.3 | 3.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 430.3 | 111.8 | 3.85× faster |
| Arguments: ones like shape | 8 × 3, float64 | 900.9 | 234.0 | 3.85× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,001.0 | 3,100.5 | 3.87× faster |
| rollaxis | 16 × 64 | 488.3 | 126.0 | 3.88× faster |
| zeros like: dtype=int | 512 elements | 895.1 | 230.0 | 3.89× faster |
| nonzero | 1,024 elements | 2,125.5 | 546.1 | 3.89× faster |
| identity | 2 × 2 | 1,043.3 | 267.6 | 3.90× faster |
| rollaxis | 1 × 3 | 491.7 | 126.1 | 3.90× faster |
| Output reuse: var | 512 × 3, float64 | 13,936.5 | 3,573.7 | 3.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 411.5 | 105.5 | 3.90× faster |
| linspace: dtype=int64 | 512 samples | 3,745.5 | 960.1 | 3.90× faster |
| moveaxis | 1 × 3 | 1,975.5 | 506.2 | 3.90× faster |
| 3D vector addition | existing row, tuple as right operand | 431.3 | 110.2 | 3.91× faster |
| unique: return index | 512 elements | 7,855.9 | 1,995.2 | 3.94× faster |
| 3D vector subtraction | existing row, tuple as right operand | 437.4 | 111.0 | 3.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 443.9 | 112.3 | 3.95× faster |
| zeros like: dtype=float | 8 elements | 835.1 | 210.1 | 3.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,601.0 | 1,400.0 | 4.00× faster |
| Array method: all | 3 elements | 579.2 | 144.7 | 4.00× faster |
| Output reuse: mean | 512 × 3, float64 | 5,937.9 | 1,483.2 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 429.1 | 107.1 | 4.01× faster |
| integer operator.true divide | 3 elements, int64 | 514.3 | 127.3 | 4.04× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,016.7 | 985.5 | 4.08× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,090.5 | 512.7 | 4.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,783.2 | 7,010.8 | 4.11× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,380.0 | 1,065.2 | 4.11× faster |
| take | 3 elements | 672.1 | 163.4 | 4.11× faster |
| flatnonzero | 1,024 elements | 2,471.2 | 597.4 | 4.14× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,076.8 | 1,224.4 | 4.15× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,114.9 | 268.8 | 4.15× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,403.6 | 338.4 | 4.15× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,165.5 | 3,414.4 | 4.15× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,493.2 | 358.4 | 4.17× faster |
| Arguments: var correction | 512 × 3, float64 | 14,045.9 | 3,359.7 | 4.18× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,762.2 | 3,285.0 | 4.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| diff | 1,024 elements | 1,568.9 | 372.2 | 4.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,481.4 | 5,092.3 | 4.22× faster |
| ptp | 1,024 elements | 1,472.8 | 348.8 | 4.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,393.7 | 328.5 | 4.24× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,938.3 | 1,627.6 | 4.26× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,913.2 | 6,770.8 | 4.27× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,768.3 | 1,114.9 | 4.28× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,351.0 | 1,950.5 | 4.28× faster |
| full | 3 elements | 446.9 | 104.1 | 4.29× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,453.4 | 338.5 | 4.29× faster |
| bincount | 1,024 elements | 1,169.8 | 272.0 | 4.30× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,768.2 | 1,104.9 | 4.32× faster |
| distance | 1,024 elements | 1,551.2 | 357.2 | 4.34× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,350.5 | 1,001.0 | 4.35× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,660.1 | 380.0 | 4.37× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,697.2 | 388.3 | 4.37× faster |
| rad2deg | 1,024 elements | 1,080.6 | 247.2 | 4.37× faster |
| degrees | 1,024 elements | 1,081.9 | 247.2 | 4.38× faster |
| Output reuse: take | 8 × 3, float64 | 960.6 | 219.0 | 4.39× faster |
| cumsum | 1,024 elements | 3,770.6 | 859.4 | 4.39× faster |
| Array protocol: iter | 1,024 int64 elements | 21,693.9 | 4,931.9 | 4.40× faster |
| dot | 1,024 elements | 666.9 | 150.9 | 4.42× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,801.0 | 2,200.0 | 4.46× faster |
| around | 1,024 elements | 903.6 | 201.5 | 4.48× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,698.6 | 1,045.2 | 4.50× faster |
| argwhere | 1,024 elements | 3,220.6 | 715.8 | 4.50× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,800.2 | 400.1 | 4.50× faster |
| round | 1,024 elements | 826.1 | 183.4 | 4.50× faster |
| clip | 1,024 elements | 1,550.1 | 343.6 | 4.51× faster |
| meshgrid | two 3-element vectors | 6,828.7 | 1,512.6 | 4.51× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,201.5 | 2,700.0 | 4.52× faster |
| interp | 1,024 elements | 3,115.2 | 688.7 | 4.52× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,004.0 | 1,986.0 | 4.53× faster |
| broadcast to | 1,024 elements | 1,547.0 | 340.8 | 4.54× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 910.1 | 200.0 | 4.55× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,176.5 | 1,134.8 | 4.56× faster |
| 2D vector dot product | pre-existing rows | 337.6 | 73.7 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,401.0 | 2,700.0 | 4.59× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,267.9 | 5,695.6 | 4.61× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,902.2 | 846.1 | 4.61× faster |
| 2D vector cross product | pre-existing rows | 330.8 | 71.5 | 4.63× faster |
| zeros like: dtype=int | 8 elements | 840.1 | 180.0 | 4.67× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,055.2 | 440.1 | 4.67× faster |
| array split | 1,024 elements | 4,216.5 | 902.3 | 4.67× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,035.2 | 435.0 | 4.68× faster |
| Output reuse: logical xor | 8 × 3, float64 | 885.9 | 189.1 | 4.68× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,203.0 | 5,800.6 | 4.69× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,830.2 | 390.0 | 4.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,101.0 | 1,300.0 | 4.69× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,865.3 | 610.1 | 4.70× faster |
| expand dims | 3 elements | 1,144.9 | 243.1 | 4.71× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,453.5 | 308.6 | 4.71× faster |
| interp.unordered | 3 elements | 465.8 | 98.7 | 4.72× faster |
| repeat | 3 elements | 623.3 | 132.0 | 4.72× faster |
| Output reuse: logical and | 8 × 3, float64 | 895.9 | 189.1 | 4.74× faster |
| inner | 3 elements | 433.3 | 91.3 | 4.75× faster |
| expand dims | 1,024 elements | 1,154.9 | 243.1 | 4.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,201.0 | 1,300.0 | 4.77× faster |
| full like | 3 elements | 561.0 | 117.6 | 4.77× faster |
| operator.matmul | 1,024 elements | 746.8 | 156.4 | 4.77× faster |
| squared length | 1,024 elements | 708.5 | 148.3 | 4.78× faster |
| array | 1,024 elements | 17,394.9 | 3,633.4 | 4.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.3 | 480.0 | 4.79× faster |
| array split | 3 elements | 3,689.4 | 767.3 | 4.81× faster |
| zeros like: dtype=bool | 512 elements | 915.1 | 190.0 | 4.82× faster |
| split | 1,024 elements | 4,683.4 | 966.6 | 4.85× faster |
| Output reuse: amax | 512 × 3, float64 | 8,421.7 | 1,732.1 | 4.86× faster |
| broadcast to | 3 elements | 1,572.9 | 321.9 | 4.89× faster |
| linspace: endpoint=False | 512 samples | 2,905.3 | 590.1 | 4.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,250.0 | 4.96× faster |
| dot | 3 elements | 346.0 | 69.4 | 4.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,501.0 | 1,300.5 | 5.00× faster |
| Output reuse: stack | 512 × 3, float64 | 4,773.2 | 950.6 | 5.02× faster |
| Array method: mean | 1,024 elements | 1,359.9 | 270.3 | 5.03× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.4 | 846.2 | 5.07× faster |
| inner | 1,024 elements | 791.9 | 156.1 | 5.07× faster |
| 3D vector dot product | pre-existing rows | 346.1 | 68.0 | 5.09× faster |
| prod | 1,024 elements | 1,932.6 | 378.7 | 5.10× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,727.1 | 338.4 | 5.10× faster |
| Arguments: index memoryview | 8 × 3, float64 | 945.7 | 184.2 | 5.13× faster |
| zeros like: dtype=float | 512 elements | 1,030.1 | 200.0 | 5.15× faster |
| split | 3 elements | 4,163.2 | 807.6 | 5.16× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,856.6 | 358.4 | 5.18× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,090.1 | 210.1 | 5.19× faster |
| amin | 1,024 elements | 964.9 | 185.3 | 5.21× faster |
| std | 1,024 elements | 5,631.0 | 1,076.7 | 5.23× faster |
| amax | 1,024 elements | 970.0 | 184.1 | 5.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,801.0 | 1,100.0 | 5.27× faster |
| Output reuse: take | 512 × 3, float64 | 2,050.6 | 388.3 | 5.28× faster |
| Arguments: unique options | 512 elements | 15,026.5 | 2,837.1 | 5.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,851.0 | 1,100.0 | 5.32× faster |
| interp | 3 elements | 520.1 | 97.7 | 5.32× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,157.3 | 1,343.9 | 5.33× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,465.3 | 460.0 | 5.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,901.0 | 1,100.0 | 5.36× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,741.8 | 2,920.3 | 5.39× faster |
| hstack | 3 elements | 856.6 | 157.1 | 5.45× faster |
| squared length | 3 elements | 367.5 | 67.2 | 5.47× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,703.6 | 856.1 | 5.49× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,040.2 | 189.1 | 5.50× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,966.4 | 537.6 | 5.52× faster |
| 3D vector squared length | pre-existing rows | 375.9 | 68.1 | 5.52× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,791.9 | 323.5 | 5.54× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,781.9 | 318.6 | 5.59× faster |
| diagflat | 32 elements | 2,416.9 | 430.0 | 5.62× faster |
| Output reuse: isneginf | 8 × 3, float64 | 895.9 | 159.3 | 5.62× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,701.0 | 1,900.0 | 5.63× faster |
| Output reuse: any | 8 × 3, float64 | 1,179.7 | 209.0 | 5.64× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.4 | 580.1 | 5.65× faster |
| linalg.det | 32 × 32 | 5,794.7 | 1,022.0 | 5.67× faster |
| 2D vector squared length | pre-existing rows | 377.2 | 66.3 | 5.69× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,695.3 | 470.1 | 5.73× faster |
| Array method: mean | 3 elements | 1,419.2 | 246.3 | 5.76× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,130.1 | 195.0 | 5.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,801.0 | 1,000.0 | 5.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,801.0 | 1,000.0 | 5.80× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,946.0 | 1,540.2 | 5.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,400.5 | 1,100.0 | 5.82× faster |
| ones | 3 elements | 516.2 | 88.6 | 5.83× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,758.4 | 816.3 | 5.83× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,225.2 | 210.0 | 5.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,685.3 | 460.0 | 5.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,601.0 | 1,300.0 | 5.85× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,716.0 | 1,490.1 | 5.85× faster |
| Output reuse: sum | 8 × 3, float64 | 1,338.9 | 228.9 | 5.85× faster |
| linspace: endpoint=False | 8 samples | 2,165.2 | 370.1 | 5.85× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,405.3 | 410.1 | 5.87× faster |
| determinant | 32 × 32 | 5,900.5 | 1,005.9 | 5.87× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,573.3 | 438.0 | 5.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,846.0 | 1,500.2 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,501.0 | 1,100.0 | 5.91× faster |
| unique: return index | 8 elements | 2,425.3 | 410.1 | 5.91× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,859.6 | 1,483.2 | 5.97× faster |
| argmin | 3 elements | 721.9 | 119.6 | 6.04× faster |
| Output reuse: prod | 8 × 3, float64 | 1,264.2 | 209.1 | 6.05× faster |
| Array protocol: contains | 1,024 int64 elements | 1,139.4 | 186.5 | 6.11× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,302.0 | 2,000.0 | 6.15× faster |
| ravel multi index | 1,024 elements | 3,635.8 | 588.9 | 6.17× faster |
| Output reuse: amax | 8 × 3, float64 | 1,413.5 | 228.9 | 6.18× faster |
| linspace: dtype=float64 | 8 samples | 2,940.3 | 470.1 | 6.25× faster |
| argmax | 3 elements | 752.3 | 120.1 | 6.26× faster |
| Output reuse: all | 8 × 3, float64 | 1,314.0 | 209.0 | 6.29× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,908.5 | 1,095.0 | 6.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,701.0 | 900.0 | 6.33× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,141.4 | 2,060.3 | 6.38× faster |
| Output reuse: amin | 8 × 3, float64 | 1,408.5 | 219.0 | 6.43× faster |
| around | 3 elements | 742.0 | 115.2 | 6.44× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,835.4 | 440.0 | 6.44× faster |
| searchsorted | 3 elements | 603.9 | 93.7 | 6.45× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,697.2 | 258.8 | 6.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,250.5 | 1,100.0 | 6.59× faster |
| zeros like | 1,024 elements | 883.5 | 133.9 | 6.60× faster |
| argmin | 1,024 elements | 1,035.8 | 156.4 | 6.62× faster |
| ones like | 3 elements | 691.0 | 104.1 | 6.64× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,930.3 | 440.0 | 6.66× faster |
| isclose | 1,024 elements | 9,810.6 | 1,471.3 | 6.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.5 | 950.5 | 6.73× faster |
| linspace: dtype=int64 | 8 samples | 3,170.3 | 470.1 | 6.74× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,413.5 | 209.0 | 6.76× faster |
| tile | 1,024 elements | 2,153.3 | 317.9 | 6.77× faster |
| isneginf | 3 elements | 800.2 | 117.6 | 6.80× faster |
| Output reuse: amin | 512 × 3, float64 | 8,341.9 | 1,224.4 | 6.81× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,289.1 | 189.1 | 6.82× faster |
| linspace: retstep=True | 8 samples | 2,405.3 | 350.1 | 6.87× faster |
| diagflat | 3 elements | 2,176.8 | 314.4 | 6.92× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,104.9 | 159.3 | 6.94× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,251.0 | 900.5 | 6.94× faster |
| sum | 1,024 elements | 1,109.6 | 159.1 | 6.97× faster |
| linspace | 1,024 elements | 2,922.7 | 418.3 | 6.99× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,246.3 | 1,750.2 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,701.0 | 1,100.0 | 7.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,601.0 | 800.0 | 7.00× faster |
| zeros like | 3 elements | 651.1 | 92.3 | 7.05× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,101.0 | 1,000.0 | 7.10× faster |
| any | 3 elements | 1,112.5 | 156.4 | 7.11× faster |
| outer | 3 elements | 1,137.5 | 155.9 | 7.30× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,325.4 | 455.1 | 7.31× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 900.0 | 7.33× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,831.6 | 248.9 | 7.36× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,682.9 | 3,480.4 | 7.38× faster |
| round | 3 elements | 674.8 | 90.8 | 7.43× faster |
| ptp | 3 elements | 1,296.4 | 174.4 | 7.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.5 | 900.0 | 7.45× faster |
| prod | 3 elements | 936.7 | 125.6 | 7.46× faster |
| random.uniform | 3 elements | 1,076.1 | 143.6 | 7.49× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,722.1 | 229.0 | 7.52× faster |
| argsort | 3 elements, non-monotonic | 839.3 | 110.7 | 7.58× faster |
| linspace: dtype=bool | 8 samples | 3,115.4 | 410.0 | 7.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.5 | 900.5 | 7.61× faster |
| allclose | 1,024 elements | 10,908.7 | 1,433.4 | 7.61× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 950.5 | 7.68× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,791.9 | 228.9 | 7.83× faster |
| cumsum | 3 elements | 1,019.9 | 129.0 | 7.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,033.0 | 3,340.3 | 8.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,301.0 | 900.5 | 8.11× faster |
| any | 1,024 elements | 1,273.5 | 156.9 | 8.12× faster |
| Arguments: interp period | 8 elements | 5,704.0 | 701.8 | 8.13× faster |
| cumprod | 3 elements | 919.2 | 113.0 | 8.13× faster |
| nansum | 1,024 elements, finite/NaN | 4,097.9 | 503.7 | 8.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,317.8 | 3,110.4 | 8.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,680.2 | 205.0 | 8.20× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,020.2 | 245.1 | 8.24× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,628.1 | 318.6 | 8.25× faster |
| 2D vector squared distance | pre-existing rows | 598.9 | 72.6 | 8.25× faster |
| fabs | 1,024 elements | 1,853.9 | 224.7 | 8.25× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,312.7 | 2,945.3 | 8.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.3 | 280.1 | 8.32× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,657.4 | 199.1 | 8.32× faster |
| squared distance | 3 elements | 584.1 | 70.1 | 8.33× faster |
| 3D vector squared distance | pre-existing rows | 600.2 | 71.8 | 8.36× faster |
| Output reuse: mean | 8 × 3, float64 | 2,254.7 | 268.8 | 8.39× faster |
| amin | 3 elements | 861.8 | 102.3 | 8.42× faster |
| indices | 2 × 2 | 1,608.3 | 190.3 | 8.45× faster |
| interp.unordered | 1,024 elements | 37,719.5 | 4,443.6 | 8.49× faster |
| amax | 3 elements | 875.9 | 103.0 | 8.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,932.9 | 2,965.3 | 8.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,623.0 | 3,010.3 | 8.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,698.0 | 3,000.4 | 8.90× faster |
| sum | 3 elements | 912.0 | 102.4 | 8.91× faster |
| Output reuse: any | 512 × 3, float64 | 4,907.6 | 547.5 | 8.96× faster |
| clip | 3 elements | 1,244.7 | 138.7 | 8.97× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,243.0 | 3,010.3 | 9.05× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,921.2 | 209.1 | 9.19× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,707.8 | 1,790.7 | 9.33× faster |
| 2D vector length (norm) | pre-existing rows | 731.4 | 77.9 | 9.39× faster |
| roll | 1,024 elements | 4,255.4 | 452.9 | 9.40× faster |
| linalg.norm | 3 elements | 710.3 | 75.3 | 9.43× faster |
| cross | 1,024 × 3 | 15,328.3 | 1,613.3 | 9.50× faster |
| 3D vector length (norm) | pre-existing rows | 728.1 | 76.3 | 9.54× faster |
| interp.periodic | 3 elements | 5,199.6 | 541.6 | 9.60× faster |
| mean | 1,024 elements | 1,830.0 | 189.8 | 9.64× faster |
| 2D vector distance | pre-existing rows | 1,017.3 | 102.6 | 9.92× faster |
| 3D vector distance | pre-existing rows | 1,013.5 | 102.0 | 9.94× faster |
| distance | 3 elements | 996.6 | 99.7 | 10.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,456.0 | 840.1 | 10.07× faster |
| all | 3 elements | 1,061.4 | 105.4 | 10.07× faster |
| isposinf | 3 elements | 1,019.9 | 101.1 | 10.09× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,965.8 | 1,519.4 | 10.51× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,005.3 | 190.0 | 10.55× faster |
| mean | 3 elements | 1,632.2 | 150.5 | 10.85× faster |
| nansum | 3 elements, finite/NaN | 2,240.0 | 203.8 | 10.99× faster |
| determinant | 3 × 3 | 1,391.9 | 121.7 | 11.44× faster |
| linalg.det | 3 × 3 | 1,397.2 | 120.5 | 11.60× faster |
| Output reuse: all | 512 × 3, float64 | 5,002.2 | 428.1 | 11.68× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,375.8 | 620.0 | 11.90× faster |
| linspace | 3 elements | 2,277.9 | 188.8 | 12.07× faster |
| random.randint | 3 elements | 2,508.3 | 205.5 | 12.21× faster |
| Output reuse: var | 8 × 3, float64 | 4,982.2 | 398.2 | 12.51× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,752.5 | 219.0 | 12.57× faster |
| normalize | 3 elements | 1,110.2 | 87.9 | 12.63× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,998.1 | 2,200.2 | 12.73× faster |
| unique: return counts | 8 elements | 4,840.5 | 380.0 | 12.74× faster |
| Output reuse: std | 8 × 3, float64 | 5,360.5 | 418.1 | 12.82× faster |
| 2D vector normalization | pre-existing rows | 1,163.4 | 90.5 | 12.86× faster |
| argwhere | 3 elements | 1,453.8 | 113.0 | 12.87× faster |
| 3D vector normalization | pre-existing rows | 1,157.5 | 89.9 | 12.88× faster |
| Arguments: unique equal nan | 8 elements | 4,748.3 | 368.3 | 12.89× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,498.2 | 2,160.2 | 13.19× faster |
| Arguments: unique options | 8 elements | 8,332.0 | 612.1 | 13.61× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,098.0 | 1,990.2 | 13.62× faster |
| Arguments: var correction | 8 × 3, float64 | 5,061.9 | 368.3 | 13.74× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,303.4 | 2,190.3 | 13.84× faster |
| roll | 3 elements | 3,980.4 | 285.5 | 13.94× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,508.4 | 2,170.2 | 14.06× faster |
| tile | 3 elements | 1,897.3 | 132.5 | 14.32× faster |
| Arguments: std correction | 8 × 3, float64 | 5,629.4 | 388.3 | 14.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,388.0 | 1,840.2 | 14.88× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,042.0 | 338.5 | 14.90× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,401.0 | 560.1 | 15.00× faster |
| nanmin | 3 elements, finite/NaN | 1,629.7 | 108.1 | 15.08× faster |
| Array protocol: contains | 3 int64 elements | 965.9 | 63.7 | 15.16× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,569.6 | 358.3 | 15.54× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,098.0 | 1,710.1 | 15.85× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,928.1 | 1,735.2 | 16.10× faster |
| nanmax | 3 elements, finite/NaN | 1,611.8 | 96.2 | 16.75× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,465.1 | 318.6 | 17.15× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,295.8 | 298.6 | 17.74× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,763.2 | 836.2 | 18.85× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,427.9 | 1,290.1 | 19.71× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,547.8 | 1,270.2 | 20.11× faster |
| unique | 3 elements | 4,273.0 | 211.2 | 20.23× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,172.9 | 1,290.1 | 20.29× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,378.0 | 1,230.2 | 21.44× faster |
| std | 3 elements | 4,899.1 | 185.3 | 26.44× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,002.1 | 630.0 | 30.16× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,744.6 | 607.2 | 30.87× faster |
| unique: axis=0, return index | 8 × 2 | 15,276.7 | 470.1 | 32.50× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 145,706.3 | 4,325.4 | 33.69× faster |
| unique: axis=0, return counts | 8 × 2 | 16,901.9 | 490.1 | 34.49× faster |
| unique: axis=0, return counts | 512 × 2 | 132,834.8 | 3,680.4 | 36.09× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 183,503.6 | 5,007.1 | 36.65× faster |
| isclose | 3 elements | 8,056.9 | 218.7 | 36.84× faster |
| unique: axis=0, return index | 512 × 2 | 137,630.3 | 3,335.4 | 41.26× faster |
| allclose | 3 elements | 9,112.1 | 123.1 | 74.02× faster |
| 3D vector cross product | pre-existing rows | 10,401.7 | 93.3 | 111.49× faster |
| cross | 3 elements | 10,410.2 | 92.0 | 113.15× faster |
| Array protocol: repr | 3 int64 elements | 12,589.4 | 104.6 | 120.36× faster |
| coplanar | 4 points | 12,537.4 | 48.9 | 256.39× faster |
| coplanar | 1,024 points | 658,105.0 | 931.7 | 706.35× faster |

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

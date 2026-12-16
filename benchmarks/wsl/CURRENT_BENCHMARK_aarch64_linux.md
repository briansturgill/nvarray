# nvarray full benchmark (aarch64, linux)

**2026-12-16 02:38 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.17× faster** · Average nvarray vs NumPy: **3.71× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 149.0 | 158.9 | 1.07× slower |
| Array method: transpose **NumPy wins** | 3 elements | 191.8 | 200.7 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.6 | 61.1 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 58.6 | 60.6 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.1 | 60.6 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.5 | 51.3 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 59.6 | 60.1 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 51.0 | 50.7 | 1.01× faster |
| Array method: tolist | 3 elements | 120.1 | 117.2 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 197.9 | 189.1 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 68,741.8 | 65,429.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 81,830.1 | 77,743.8 | 1.05× faster |
| Array method: tolist | 1,024 elements | 15,460.5 | 14,558.3 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,600.0 | 8,050.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 148.9 | 139.0 | 1.07× faster |
| Output reuse: sqrt | 512 × 3, float64 | 699.9 | 650.3 | 1.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,600.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 90.1 | 82.7 | 1.09× faster |
| Arguments: asarray copy | 512 × 3, float64 | 178.7 | 163.8 | 1.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 900.0 | 1.11× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 253.5 | 226.3 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,797.5 | 48,793.5 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 900.0 | 800.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,694.6 | 60,052.1 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,036.9 | 915.3 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 187.3 | 164.5 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,195.9 | 1,047.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.9 | 139.0 | 1.14× faster |
| Output reuse: divmod | 8 × 3, float64 | 704.9 | 605.6 | 1.16× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 700.0 | 600.0 | 1.17× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 850.0 | 1.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,700.0 | 1.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,250.0 | 6,950.0 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 188.7 | 158.9 | 1.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: array copy | 512 × 3, float64 | 168.8 | 139.0 | 1.21× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 900.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 899.9 | 1.22× faster |
| in-place power | 1,024 elements | 1,092.0 | 893.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,200.0 | 1.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,600.0 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,700.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 177.4 | 142.6 | 1.24× faster |
| Array method: ravel | 1,024 elements | 107.1 | 85.8 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 154.9 | 123.9 | 1.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,700.0 | 1.26× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 2,700.0 | 1.26× faster |
| minimum | 1,024 elements | 381.8 | 303.1 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,900.0 | 1.26× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 332.6 | 263.1 | 1.26× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 804.2 | 635.5 | 1.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,625.1 | 9,180.0 | 1.27× faster |
| Output reuse: subtract | 512 × 3, float64 | 565.9 | 446.8 | 1.27× faster |
| isinf | 1,024 elements | 315.0 | 247.9 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,452.9 | 1,142.8 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| float64 | scalar 1,024 | 106.3 | 83.0 | 1.28× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,131.8 | 883.7 | 1.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 700.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 699.9 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 699.9 | 1.29× faster |
| in-place bitwise and | 3 elements | 894.0 | 695.0 | 1.29× faster |
| float64 | scalar 3 | 106.8 | 83.0 | 1.29× faster |
| Output reuse: multiply | 512 × 3, float64 | 575.8 | 446.8 | 1.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,600.0 | 1.29× faster |
| Output reuse: isfinite | 512 × 3, float64 | 397.1 | 307.8 | 1.29× faster |
| in-place mod | 1,024 elements | 2,184.0 | 1,688.0 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 850.0 | 1.29× faster |
| nvarray | 3 elements | 118.6 | 91.6 | 1.29× faster |
| Array method: ravel | 3 elements | 106.6 | 82.3 | 1.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| zeros | 1,024 elements | 181.4 | 139.3 | 1.30× faster |
| squeeze | 1 × 3 | 233.5 | 178.4 | 1.31× faster |
| Arguments: empty like shape | 512 × 3, float64 | 327.7 | 248.2 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,850.0 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,138.1 | 858.1 | 1.33× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 6,250.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 750.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 900.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 800.0 | 600.0 | 1.33× faster |
| Output reuse: ceil | 512 × 3, float64 | 436.8 | 327.6 | 1.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,950.0 | 8,960.0 | 1.33× faster |
| in-place power | 3 elements | 794.0 | 595.0 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,945.0 | 8,940.0 | 1.34× faster |
| maximum | 1,024 elements | 407.8 | 304.8 | 1.34× faster |
| concatenate | 3 elements | 381.1 | 284.7 | 1.34× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,600.0 | 7,900.0 | 1.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,850.0 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,700.0 | 1.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 282.9 | 208.5 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.7 | 104.4 | 1.36× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,900.0 | 9,500.0 | 1.36× faster |
| divide | 1,024 elements | 420.3 | 307.9 | 1.37× faster |
| Output reuse: isinf | 512 × 3, float64 | 407.1 | 297.9 | 1.37× faster |
| Output reuse: isnan | 512 × 3, float64 | 407.1 | 297.8 | 1.37× faster |
| arange | 1,024 elements | 524.1 | 382.5 | 1.37× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 640.4 | 466.6 | 1.37× faster |
| true divide | 1,024 elements | 425.9 | 310.0 | 1.37× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,650.0 | 1,200.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 799.9 | 1.38× faster |
| where(condition): 1d | 8 elements | 290.0 | 210.0 | 1.38× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,616.6 | 3,336.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 650.0 | 1.38× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 694.9 | 501.4 | 1.39× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,242.8 | 5,222.3 | 1.39× faster |
| atleast 1d | 3 elements | 202.7 | 146.1 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,300.0 | 1.39× faster |
| empty | 1,024 elements | 140.2 | 100.7 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,800.0 | 1.39× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 526.2 | 377.3 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 999.9 | 1.40× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 446.8 | 317.7 | 1.41× faster |
| flip | 1,024 elements | 345.3 | 245.5 | 1.41× faster |
| zeros | 3 elements | 120.8 | 85.8 | 1.41× faster |
| Arguments: bincount weights | 8 elements | 357.4 | 253.2 | 1.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| concatenate | 1,024 elements | 629.5 | 444.7 | 1.42× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 7,400.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,400.0 | 5,900.0 | 1.42× faster |
| empty | 3 elements | 115.1 | 80.8 | 1.42× faster |
| Output reuse: degrees | 8 × 3, float64 | 297.8 | 208.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 999.9 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| in-place floor divide | 3 elements | 993.0 | 695.0 | 1.43× faster |
| in-place mod | 3 elements | 993.0 | 695.0 | 1.43× faster |
| Output reuse: concatenate | 8 × 3, float64 | 511.3 | 357.4 | 1.43× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 5,800.0 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,631.2 | 1,838.1 | 1.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 456.7 | 317.7 | 1.44× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 456.7 | 317.7 | 1.44× faster |
| deg2rad | 3 elements | 214.8 | 149.3 | 1.44× faster |
| flip | 3 elements | 354.3 | 246.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 899.9 | 1.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 2,350.0 | 1.45× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,200.0 | 7,050.0 | 1.45× faster |
| unique | 1,024 elements | 7,295.9 | 5,042.4 | 1.45× faster |
| Output reuse: radians | 8 × 3, float64 | 287.9 | 198.6 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,450.0 | 1,000.0 | 1.45× faster |
| var | 3 elements | 4,431.1 | 3,050.3 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| Arguments: take wrap | 8 × 3, float64 | 714.8 | 491.4 | 1.45× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 809.2 | 556.0 | 1.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,250.0 | 1.47× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,825.8 | 4,651.4 | 1.47× faster |
| random.seed | seed value | 1,184.5 | 806.6 | 1.47× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,700.0 | 1.47× faster |
| sqrt | 1,024 elements | 478.8 | 325.3 | 1.47× faster |
| Output reuse: sqrt | 8 × 3, float64 | 278.0 | 188.7 | 1.47× faster |
| Output reuse: invert | 8 × 3, int64 | 278.0 | 188.7 | 1.47× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 950.0 | 1.47× faster |
| Output reuse: signbit | 8 × 3, float64 | 278.0 | 188.6 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| Output reuse: square | 512 × 3, float64 | 426.9 | 287.9 | 1.48× faster |
| Arguments: transpose axes | 512 × 3, float64 | 456.7 | 307.7 | 1.48× faster |
| var | 1,024 elements | 5,219.6 | 3,513.9 | 1.49× faster |
| Output reuse: add | 512 × 3, float64 | 575.8 | 387.2 | 1.49× faster |
| Arguments: astype dtype | 512 × 3, float64 | 605.6 | 407.1 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 695.0 | 466.6 | 1.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,082.2 | 724.8 | 1.49× faster |
| Arguments: empty like shape | 8 × 3, float64 | 312.7 | 208.5 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 402.1 | 268.1 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,100.0 | 5,400.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 900.0 | 600.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 799.9 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| in-place right shift | 3 elements | 894.0 | 595.0 | 1.50× faster |
| isnan | 1,024 elements | 319.5 | 212.2 | 1.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,150.0 | 5,400.0 | 1.51× faster |
| add | 1,024 elements | 403.9 | 267.6 | 1.51× faster |
| bincount | 3 elements | 245.5 | 162.5 | 1.51× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 2,050.0 | 1.51× faster |
| array | 3 elements | 200.4 | 132.2 | 1.52× faster |
| multiply | 1,024 elements | 410.2 | 270.2 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 377.2 | 248.2 | 1.52× faster |
| Output reuse: square | 8 × 3, float64 | 287.9 | 188.6 | 1.53× faster |
| Arguments: take clip | 512 × 3, float64 | 1,896.3 | 1,241.1 | 1.53× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,100.0 | 5,300.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,550.0 | 1.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 850.0 | 1.53× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 6,600.0 | 1.53× faster |
| frombuffer.writable | 3 elements | 158.5 | 103.4 | 1.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,150.0 | 750.0 | 1.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 750.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 426.9 | 278.0 | 1.54× faster |
| Output reuse: floor | 512 × 3, float64 | 427.0 | 278.0 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,450.0 | 5,500.0 | 1.54× faster |
| integer mod | 1,024 elements, int64 | 1,404.7 | 911.9 | 1.54× faster |
| integer floor divide | 1,024 elements, int64 | 1,097.2 | 710.4 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: negative | 512 × 3, float64 | 506.4 | 327.6 | 1.55× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 337.6 | 218.4 | 1.55× faster |
| Output reuse: arctan | 8 × 3, float64 | 337.6 | 218.4 | 1.55× faster |
| take | 1,024 elements | 1,267.0 | 818.8 | 1.55× faster |
| frombuffer.writable | 1,024 elements | 158.5 | 102.4 | 1.55× faster |
| Array method: reshape | 3 elements | 164.5 | 106.1 | 1.55× faster |
| radians | 3 elements | 197.3 | 127.1 | 1.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.0 | 1,900.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,100.5 | 6,500.0 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,120.0 | 720.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| in-place bitwise or | 1,024 elements | 1,390.0 | 893.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 3,300.0 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 511.3 | 327.6 | 1.56× faster |
| fmax | 3 elements | 236.5 | 151.5 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,250.0 | 800.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| remainder | 3 elements | 226.6 | 145.0 | 1.56× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,420.0 | 3,465.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,850.0 | 3,100.0 | 1.56× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 357.4 | 228.3 | 1.57× faster |
| rad2deg | 3 elements | 197.6 | 126.2 | 1.57× faster |
| Output reuse: floor divide | 8 × 3, float64 | 466.7 | 297.9 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,500.0 | 1.57× faster |
| mod | 3 elements | 226.7 | 144.6 | 1.57× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,800.0 | 6,250.0 | 1.57× faster |
| greater equal | 1,024 elements | 359.4 | 229.1 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| sqrt out | 512 elements | 440.0 | 280.0 | 1.57× faster |
| where(condition): 2d | 8 × 2 | 440.0 | 280.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.5 | 2,800.0 | 1.57× faster |
| floor divide | 1,024 elements | 4,173.5 | 2,655.4 | 1.57× faster |
| nvarray | 1,024 elements | 202.3 | 128.7 | 1.57× faster |
| operator.divmod | 1,024 elements | 1,684.4 | 1,070.3 | 1.57× faster |
| Output reuse: isnan | 8 × 3, float64 | 297.8 | 188.6 | 1.58× faster |
| Array method: copy | 3 elements | 158.9 | 100.6 | 1.58× faster |
| mod | 1,024 elements | 4,221.5 | 2,670.0 | 1.58× faster |
| in-place left shift | 3 elements | 943.0 | 596.0 | 1.58× faster |
| remainder | 1,024 elements | 4,223.3 | 2,664.6 | 1.58× faster |
| rint | 3 elements | 201.7 | 127.2 | 1.59× faster |
| iterable | 3 elements | 95.4 | 60.1 | 1.59× faster |
| iterable | 1,024 elements | 95.4 | 60.1 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,700.5 | 1,700.0 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 368.7 | 232.1 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 347.5 | 218.5 | 1.59× faster |
| operator.floordiv | 1,024 elements | 1,101.5 | 691.6 | 1.59× faster |
| integer less | 1,024 elements, int64 | 371.9 | 233.3 | 1.59× faster |
| isfinite | 1,024 elements | 299.6 | 187.8 | 1.60× faster |
| Output reuse: fmax | 512 × 3, float64 | 744.7 | 466.6 | 1.60× faster |
| Output reuse: fmin | 512 × 3, float64 | 744.7 | 466.6 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 372.5 | 233.3 | 1.60× faster |
| Array method: copy | 1,024 elements | 305.9 | 191.2 | 1.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,750.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,500.0 | 1.60× faster |
| logical xor | 1,024 elements | 800.0 | 499.2 | 1.60× faster |
| equal | 1,024 elements | 364.0 | 226.4 | 1.61× faster |
| degrees | 3 elements | 217.7 | 135.4 | 1.61× faster |
| integer remainder | 1,024 elements, int64 | 1,484.7 | 923.4 | 1.61× faster |
| integer greater | 1,024 elements, int64 | 374.6 | 232.9 | 1.61× faster |
| count nonzero | 1,024 elements | 497.4 | 309.1 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 375.8 | 233.5 | 1.61× faster |
| less | 1,024 elements | 365.7 | 227.1 | 1.61× faster |
| Output reuse: trunc | 512 × 3, float64 | 431.9 | 268.1 | 1.61× faster |
| less equal | 1,024 elements | 371.3 | 230.1 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: divide | 512 × 3, float64 | 625.5 | 387.2 | 1.62× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,499.4 | 927.8 | 1.62× faster |
| greater | 1,024 elements | 366.6 | 226.7 | 1.62× faster |
| Array method: flatten | 3 elements | 163.4 | 101.0 | 1.62× faster |
| subtract | 3 elements | 221.2 | 136.7 | 1.62× faster |
| fmax | 1,024 elements | 444.7 | 274.8 | 1.62× faster |
| Output reuse: remainder | 8 × 3, float64 | 466.6 | 288.0 | 1.62× faster |
| sin out | 8 elements | 300.0 | 185.0 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 426.9 | 263.2 | 1.62× faster |
| pow | 3 elements | 246.4 | 151.8 | 1.62× faster |
| random.rand | 1,024 elements | 3,777.7 | 2,326.7 | 1.62× faster |
| arctan | 3 elements | 201.7 | 124.2 | 1.62× faster |
| integer divmod | 1,024 elements, int64 | 1,771.7 | 1,090.4 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 799.9 | 1.63× faster |
| power | 3 elements | 246.9 | 151.8 | 1.63× faster |
| multiply | 3 elements | 219.1 | 134.7 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 442.2 | 271.5 | 1.63× faster |
| Array method: astype | 1,024 elements | 420.9 | 258.3 | 1.63× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 2,600.0 | 1.63× faster |
| integer multiply | 1,024 elements, int64 | 568.0 | 347.4 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,650.0 | 5,900.0 | 1.64× faster |
| Output reuse: expm1 | 8 × 3, float64 | 357.4 | 218.4 | 1.64× faster |
| add | 3 elements | 219.7 | 134.1 | 1.64× faster |
| integer operator.less equal | 1,024 elements, int64 | 397.2 | 242.4 | 1.64× faster |
| atleast 1d | 1,024 elements | 206.2 | 125.7 | 1.64× faster |
| fmin | 1,024 elements | 451.7 | 275.3 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 531.2 | 322.7 | 1.65× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 850.0 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 391.9 | 237.3 | 1.65× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 1,300.0 | 1.65× faster |
| trunc | 3 elements | 242.5 | 146.6 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,370.5 | 1,431.3 | 1.66× faster |
| Array method: flatten | 1,024 elements | 306.9 | 185.3 | 1.66× faster |
| integer operator.greater | 1,024 elements, int64 | 397.0 | 239.6 | 1.66× faster |
| atleast 2d | 1,024 elements | 352.8 | 212.7 | 1.66× faster |
| vecdot | 1,024 elements | 720.5 | 434.3 | 1.66× faster |
| Output reuse: logical not | 512 × 3, float64 | 824.0 | 496.5 | 1.66× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,855.5 | 4,130.2 | 1.66× faster |
| signbit | 3 elements | 204.7 | 123.2 | 1.66× faster |
| in-place bitwise xor | 3 elements | 992.5 | 596.0 | 1.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: log | 8 × 3, float64 | 347.5 | 208.5 | 1.67× faster |
| Output reuse: exp | 8 × 3, float64 | 347.5 | 208.5 | 1.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.2 | 148.9 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 395.5 | 236.3 | 1.67× faster |
| Output reuse: round | 512 × 3, float64 | 973.0 | 580.8 | 1.68× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,395.0 | 3,220.0 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 591.2 | 352.6 | 1.68× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 451.2 | 269.0 | 1.68× faster |
| bitwise and | 1,024 elements | 432.1 | 257.5 | 1.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,700.0 | 2,800.0 | 1.68× faster |
| left shift | 1,024 elements | 465.8 | 277.3 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 1,668.0 | 992.8 | 1.68× faster |
| Output reuse: vecdot | 8 × 3, float64 | 575.8 | 342.5 | 1.68× faster |
| Output reuse: log1p | 8 × 3, float64 | 367.3 | 218.4 | 1.68× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 367.4 | 218.4 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| integer operator.less | 1,024 elements, int64 | 396.3 | 235.3 | 1.68× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 268.1 | 158.8 | 1.69× faster |
| right shift | 1,024 elements | 501.2 | 296.5 | 1.69× faster |
| around.decimals | 1,024 elements | 2,019.8 | 1,193.0 | 1.69× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 460.1 | 271.6 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,000.0 | 4,700.0 | 1.70× faster |
| bitwise or | 1,024 elements | 441.7 | 259.2 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: sign | 8 × 3, float64 | 288.0 | 168.7 | 1.71× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,604.0 | 2,109.8 | 1.71× faster |
| round.decimals | 1,024 elements | 2,024.2 | 1,184.5 | 1.71× faster |
| Arguments: fromiter count | 8 Python integers | 526.2 | 307.8 | 1.71× faster |
| integer maximum | 1,024 elements, int64 | 411.0 | 240.3 | 1.71× faster |
| operator.xor | 1,024 elements | 448.8 | 262.1 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 468.9 | 273.7 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,191.0 | 695.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,191.0 | 695.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 700.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 700.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 2,450.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| prod | 1,024 elements | 1,887.1 | 1,100.1 | 1.72× faster |
| copysign | 3 elements | 258.4 | 150.6 | 1.72× faster |
| square | 3 elements | 235.5 | 137.1 | 1.72× faster |
| floor divide | 3 elements | 226.8 | 132.0 | 1.72× faster |
| Arguments: bincount weights | 512 elements | 973.0 | 566.0 | 1.72× faster |
| power | 1,024 elements | 6,292.8 | 3,651.7 | 1.72× faster |
| pow | 1,024 elements | 6,310.7 | 3,659.5 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,690.0 | 980.0 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,450.0 | 2,000.0 | 1.72× faster |
| bitwise xor | 1,024 elements | 446.1 | 258.3 | 1.73× faster |
| fmin.different | 1,024 elements | 421.8 | 244.0 | 1.73× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 750.0 | 1.73× faster |
| Output reuse: rint | 8 × 3, float64 | 327.6 | 188.7 | 1.74× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,233.8 | 1,285.7 | 1.74× faster |
| isfinite | 3 elements | 213.2 | 122.7 | 1.74× faster |
| Output reuse: sinh | 8 × 3, float64 | 397.2 | 228.4 | 1.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,550.0 | 1.74× faster |
| rint | 1,024 elements | 379.1 | 217.6 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 404.9 | 232.1 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,200.0 | 4,700.0 | 1.74× faster |
| not equal | 1,024 elements | 397.2 | 227.2 | 1.75× faster |
| in-place bitwise xor | 1,024 elements | 1,390.0 | 795.0 | 1.75× faster |
| Output reuse: negative | 8 × 3, float64 | 278.0 | 158.9 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 347.5 | 198.6 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 1,390.0 | 794.0 | 1.75× faster |
| Output reuse: abs | 8 × 3, float64 | 278.0 | 158.8 | 1.75× faster |
| Output reuse: trunc | 8 × 3, float64 | 278.0 | 158.8 | 1.75× faster |
| log2 | 3 elements | 218.1 | 124.2 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 2,050.0 | 1.76× faster |
| Array method: all | 1,024 elements | 715.6 | 407.3 | 1.76× faster |
| trunc | 1,024 elements | 392.0 | 223.1 | 1.76× faster |
| square | 1,024 elements | 361.7 | 205.7 | 1.76× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 506.3 | 287.9 | 1.76× faster |
| arctan | 1,024 elements | 3,335.0 | 1,893.1 | 1.76× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 734.7 | 417.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,300.0 | 4,700.0 | 1.77× faster |
| ndim | 3 elements | 161.5 | 91.4 | 1.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,026.6 | 8,478.9 | 1.77× faster |
| Output reuse: fmax | 8 × 3, float64 | 387.2 | 218.4 | 1.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,550.0 | 1.77× faster |
| fmin | 3 elements | 268.8 | 151.5 | 1.77× faster |
| operator.left shift | 1,024 elements | 498.2 | 280.7 | 1.77× faster |
| ndim | 1,024 elements | 160.5 | 90.4 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,600.0 | 5,400.0 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 249.8 | 140.5 | 1.78× faster |
| indices | 32 × 32 | 2,206.1 | 1,240.7 | 1.78× faster |
| fmin.different | 3 elements | 209.7 | 117.8 | 1.78× faster |
| Output reuse: floor | 8 × 3, float64 | 282.9 | 158.9 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 2,300.0 | 1.78× faster |
| ceil | 1,024 elements | 356.0 | 199.7 | 1.78× faster |
| Output reuse: equal | 512 × 3, float64 | 531.2 | 297.9 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,000.0 | 5,600.0 | 1.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,250.0 | 700.0 | 1.79× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 700.0 | 1.79× faster |
| 2D vector subtraction | pre-existing rows | 250.1 | 140.0 | 1.79× faster |
| floor | 1,024 elements | 355.4 | 198.9 | 1.79× faster |
| arcsin | 1,024 elements | 3,950.6 | 2,210.6 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,400.0 | 4,700.0 | 1.79× faster |
| fabs | 3 elements | 240.0 | 134.2 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 551.0 | 307.8 | 1.79× faster |
| operator.right shift | 1,024 elements | 533.6 | 297.8 | 1.79× faster |
| 3D vector component-wise multiplication | pre-existing rows | 250.6 | 139.8 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 1,127.8 | 627.8 | 1.80× faster |
| Output reuse: less equal | 512 × 3, float64 | 536.1 | 297.9 | 1.80× faster |
| operator.divmod | 3 elements | 520.5 | 289.2 | 1.80× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,350.0 | 750.0 | 1.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 357.4 | 198.5 | 1.80× faster |
| integer operator.not equal | 1,024 elements, int64 | 425.3 | 236.2 | 1.80× faster |
| 2D vector component-wise multiplication | pre-existing rows | 250.4 | 139.0 | 1.80× faster |
| 3D vector addition | pre-existing rows | 250.5 | 138.8 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,047.3 | 2,242.2 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,600.0 | 1.81× faster |
| subtract | 1,024 elements | 410.0 | 226.8 | 1.81× faster |
| 2D vector addition | pre-existing rows | 250.4 | 138.4 | 1.81× faster |
| log10 | 3 elements | 238.5 | 131.7 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,600.0 | 5,300.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,700.0 | 4,800.0 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,400.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: isfinite | 8 × 3, float64 | 287.9 | 158.8 | 1.81× faster |
| Output reuse: isinf | 8 × 3, float64 | 288.0 | 158.8 | 1.81× faster |
| diagonal | 32 × 32 | 505.3 | 278.2 | 1.82× faster |
| Output reuse: minimum | 8 × 3, float64 | 397.2 | 218.4 | 1.82× faster |
| Output reuse: fmin | 8 × 3, float64 | 397.2 | 218.4 | 1.82× faster |
| diagonal | 1 × 3 | 506.3 | 278.3 | 1.82× faster |
| arctan2 | 3 elements | 231.5 | 127.2 | 1.82× faster |
| empty like | 3 elements | 176.4 | 96.9 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| sinh | 3 elements | 251.9 | 138.1 | 1.82× faster |
| isinf | 3 elements | 203.2 | 111.3 | 1.83× faster |
| expm1 | 3 elements | 229.6 | 125.7 | 1.83× faster |
| Output reuse: sign | 512 × 3, float64 | 843.9 | 461.7 | 1.83× faster |
| arcsinh | 1,024 elements | 6,254.6 | 3,421.9 | 1.83× faster |
| Array method: astype | 3 elements | 202.2 | 110.5 | 1.83× faster |
| in-place bitwise or | 3 elements | 1,092.0 | 596.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,340.0 | 730.0 | 1.84× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,000.0 | 9,800.0 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,300.0 | 1.84× faster |
| Output reuse: fabs | 8 × 3, float64 | 347.5 | 188.6 | 1.84× faster |
| integer minimum | 1,024 elements, int64 | 414.6 | 224.6 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| exp | 3 elements | 227.6 | 123.2 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 5,798.2 | 3,137.4 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,800.0 | 5,300.0 | 1.85× faster |
| true divide | 3 elements | 218.2 | 118.0 | 1.85× faster |
| divide | 3 elements | 214.7 | 116.1 | 1.85× faster |
| frombuffer | 3 elements | 186.8 | 100.9 | 1.85× faster |
| Output reuse: copysign | 8 × 3, float64 | 387.2 | 208.5 | 1.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,400.0 | 5,600.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| integer multiply | 3 elements, int64 | 223.6 | 120.3 | 1.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,167.7 | 627.2 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,450.0 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,500.0 | 5,100.0 | 1.86× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 407.0 | 218.4 | 1.86× faster |
| integer add | 3 elements, int64 | 223.6 | 119.9 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,888.1 | 4,229.4 | 1.87× faster |
| integer add | 1,024 elements, int64 | 442.7 | 237.2 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,300.0 | 9,800.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 1,900.0 | 1.87× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 427.0 | 228.3 | 1.87× faster |
| logical xor | 3 elements | 221.6 | 118.4 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 800.0 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| frombuffer | 1,024 elements | 189.3 | 100.9 | 1.88× faster |
| Output reuse: hypot | 8 × 3, float64 | 466.6 | 248.2 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,400.0 | 5,000.0 | 1.88× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,047.4 | 556.0 | 1.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,450.0 | 8,200.0 | 1.88× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,209.0 | 1,171.6 | 1.89× faster |
| Arguments: take clip | 8 × 3, float64 | 824.0 | 436.8 | 1.89× faster |
| arange | 3 elements | 244.5 | 129.6 | 1.89× faster |
| integer divmod | 3 elements, int64 | 503.3 | 266.7 | 1.89× faster |
| integer subtract | 3 elements, int64 | 225.5 | 119.4 | 1.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,800.0 | 1.89× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,964.2 | 2,626.1 | 1.89× faster |
| unique: return counts | 512 elements | 6,220.0 | 3,290.0 | 1.89× faster |
| log1p | 3 elements | 241.5 | 127.7 | 1.89× faster |
| integer operator.power | 1,024 elements, int64 | 1,273.5 | 672.6 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 950.0 | 1.89× faster |
| logical or | 3 elements | 223.3 | 117.6 | 1.90× faster |
| exp | 1,024 elements | 3,095.0 | 1,629.2 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.5 | 1,000.0 | 1.90× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,065.0 | 560.0 | 1.90× faster |
| Output reuse: maximum | 512 × 3, float64 | 868.7 | 456.7 | 1.90× faster |
| Output reuse: log10 | 8 × 3, float64 | 387.2 | 203.5 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 1,252.9 | 657.7 | 1.90× faster |
| integer operator.add | 1,024 elements, int64 | 454.3 | 238.2 | 1.91× faster |
| fromiter | 3 elements | 415.2 | 217.3 | 1.91× faster |
| integer negative | 1,024 elements, int64 | 346.7 | 181.3 | 1.91× faster |
| Output reuse: round | 8 × 3, float64 | 665.2 | 347.5 | 1.91× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 893.6 | 466.6 | 1.92× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,950.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 232.0 | 120.7 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.5 | 1,300.0 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,700.0 | 6,600.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| Array method: max | 1,024 elements | 430.3 | 222.6 | 1.93× faster |
| Output reuse: minimum | 512 × 3, float64 | 883.6 | 456.7 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,550.0 | 1.94× faster |
| abs | 1,024 elements | 351.9 | 181.6 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,700.0 | 5,000.0 | 1.94× faster |
| copy | 1,024 elements | 404.0 | 208.2 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| signbit | 1,024 elements | 328.9 | 169.4 | 1.94× faster |
| logical or | 1,024 elements | 679.3 | 349.0 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,700.0 | 1,900.0 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 221.1 | 113.5 | 1.95× faster |
| negative | 1,024 elements | 355.3 | 182.2 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,050.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,550.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,000.0 | 510.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,600.0 | 5,400.0 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,400.0 | 1.96× faster |
| hypot | 3 elements | 221.0 | 112.5 | 1.96× faster |
| floor | 3 elements | 204.5 | 104.0 | 1.97× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,250.0 | 4,700.0 | 1.97× faster |
| logical and | 1,024 elements | 699.3 | 354.9 | 1.97× faster |
| maximum | 3 elements | 221.1 | 112.2 | 1.97× faster |
| minimum | 3 elements | 223.2 | 113.2 | 1.97× faster |
| ceil | 3 elements | 206.6 | 104.7 | 1.97× faster |
| linalg.norm | 1,024 elements | 1,010.0 | 510.9 | 1.98× faster |
| integer pow | 3 elements, int64 | 220.4 | 111.4 | 1.98× faster |
| Array method: min | 1,024 elements | 437.3 | 221.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,300.0 | 5,200.0 | 1.98× faster |
| absolute | 1,024 elements | 360.8 | 182.1 | 1.98× faster |
| arcsinh | 3 elements | 246.4 | 124.2 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 6,300.0 | 1.98× faster |
| right shift | 3 elements | 219.0 | 110.3 | 1.99× faster |
| left shift | 3 elements | 214.8 | 107.5 | 2.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 950.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,250.0 | 2.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 920.0 | 460.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,600.0 | 800.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 397.2 | 198.5 | 2.00× faster |
| isnan | 3 elements | 210.2 | 104.8 | 2.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,250.0 | 8,600.0 | 2.01× faster |
| random.uniform | 1,024 elements | 4,722.5 | 2,348.6 | 2.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.4 | 109.4 | 2.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,100.0 | 5,500.0 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,658.4 | 1,812.3 | 2.02× faster |
| empty like | 1,024 elements | 200.7 | 99.4 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,300.0 | 5,100.0 | 2.02× faster |
| bitwise and | 3 elements | 219.0 | 108.3 | 2.02× faster |
| bitwise or | 3 elements | 218.7 | 108.1 | 2.02× faster |
| Output reuse: log2 | 8 × 3, float64 | 402.1 | 198.6 | 2.02× faster |
| normalize | 1,024 elements | 1,633.1 | 806.0 | 2.03× faster |
| logical and | 3 elements | 224.3 | 110.5 | 2.03× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,330.4 | 655.3 | 2.03× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,350.0 | 1,650.0 | 2.03× faster |
| bitwise xor | 3 elements | 218.4 | 107.5 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 342.6 | 168.6 | 2.03× faster |
| Output reuse: less | 512 × 3, float64 | 615.5 | 302.8 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,100.0 | 5,450.0 | 2.04× faster |
| sin | 3 elements | 202.9 | 99.6 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,450.0 | 6,100.0 | 2.04× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,195.3 | 3,033.1 | 2.04× faster |
| atleast 2d | 3 elements | 402.0 | 196.8 | 2.04× faster |
| Output reuse: equal | 8 × 3, float64 | 407.0 | 198.6 | 2.05× faster |
| Output reuse: less | 8 × 3, float64 | 407.0 | 198.6 | 2.05× faster |
| Output reuse: greater | 8 × 3, float64 | 407.0 | 198.6 | 2.05× faster |
| Output reuse: greater equal | 8 × 3, float64 | 407.0 | 198.6 | 2.05× faster |
| Output reuse: less equal | 8 × 3, float64 | 407.1 | 198.6 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,050.0 | 1,000.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| integer remainder | 3 elements, int64 | 221.0 | 107.6 | 2.05× faster |
| 3D vector component-wise division | pre-existing rows | 242.2 | 117.9 | 2.05× faster |
| expm1 | 1,024 elements | 3,565.0 | 1,734.6 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 918.4 | 446.7 | 2.06× faster |
| cos | 3 elements | 209.3 | 101.8 | 2.06× faster |
| tan | 3 elements | 201.3 | 97.9 | 2.06× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,350.0 | 2,600.0 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| integer operator.multiply | 3 elements, int64 | 248.5 | 120.7 | 2.06× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,484.4 | 5,083.4 | 2.06× faster |
| copy | 3 elements | 264.8 | 128.2 | 2.07× faster |
| isscalar | 1,024 elements | 498.9 | 241.5 | 2.07× faster |
| sign | 1,024 elements | 640.1 | 309.7 | 2.07× faster |
| isscalar | 3 elements | 508.8 | 245.5 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| integer mod | 3 elements, int64 | 236.4 | 113.8 | 2.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,050.0 | 5,800.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 1,250.0 | 2.08× faster |
| arccos | 3 elements | 210.5 | 101.2 | 2.08× faster |
| Output reuse: power | 8 × 3, float64 | 516.3 | 248.2 | 2.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,550.0 | 4,100.0 | 2.09× faster |
| bitwise not | 3 elements | 206.4 | 98.9 | 2.09× faster |
| integer operator.negative | 1,024 elements, int64 | 375.3 | 179.8 | 2.09× faster |
| integer greater | 3 elements, int64 | 224.2 | 107.4 | 2.09× faster |
| integer operator.subtract | 3 elements, int64 | 250.5 | 119.9 | 2.09× faster |
| log1p | 1,024 elements | 4,665.1 | 2,231.4 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| copysign | 1,024 elements | 676.2 | 323.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,900.0 | 4,250.0 | 2.09× faster |
| integer operator.add | 3 elements, int64 | 248.3 | 118.4 | 2.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,270.8 | 605.7 | 2.10× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 8,100.0 | 2.10× faster |
| in-place floor divide | 1,024 elements | 2,085.0 | 993.0 | 2.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 625.5 | 297.9 | 2.10× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,250.0 | 4,400.0 | 2.10× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 925.0 | 440.0 | 2.10× faster |
| Output reuse: subtract | 8 × 3, float64 | 397.1 | 188.7 | 2.10× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 950.0 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 397.1 | 188.6 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,850.0 | 2,300.0 | 2.11× faster |
| equal | 3 elements | 222.2 | 105.3 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,450.0 | 5,900.0 | 2.11× faster |
| integer not equal | 3 elements, int64 | 227.3 | 107.7 | 2.11× faster |
| operator.floordiv | 3 elements | 229.9 | 108.9 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 899.9 | 2.11× faster |
| integer divide | 1,024 elements, int64 | 1,131.9 | 535.8 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| integer less | 3 elements, int64 | 226.6 | 107.1 | 2.12× faster |
| Output reuse: greater | 512 × 3, float64 | 630.5 | 297.9 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 850.0 | 2.12× faster |
| integer less equal | 3 elements, int64 | 227.7 | 107.5 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,600.0 | 5,000.0 | 2.12× faster |
| integer equal | 3 elements, int64 | 224.8 | 105.9 | 2.12× faster |
| Output reuse: positive | 8 × 3, float64 | 337.5 | 158.9 | 2.12× faster |
| Output reuse: ceil | 8 × 3, float64 | 337.5 | 158.9 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,600.0 | 2.12× faster |
| greater | 3 elements | 224.3 | 105.5 | 2.13× faster |
| integer positive | 3 elements, int64 | 203.7 | 95.7 | 2.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| logical not | 3 elements | 200.5 | 93.9 | 2.14× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 1,100.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 5,100.0 | 2.14× faster |
| size | 3 elements | 200.7 | 93.9 | 2.14× faster |
| sign | 3 elements | 202.6 | 94.7 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 243.4 | 113.7 | 2.14× faster |
| integer greater equal | 3 elements, int64 | 229.5 | 107.2 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,300.0 | 4,800.0 | 2.15× faster |
| less | 3 elements | 223.6 | 104.2 | 2.15× faster |
| logical not | 1,024 elements | 634.9 | 295.8 | 2.15× faster |
| positive | 3 elements | 204.8 | 95.4 | 2.15× faster |
| integer maximum | 3 elements, int64 | 220.9 | 102.8 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 1,000.0 | 2.15× faster |
| integer minimum | 3 elements, int64 | 226.0 | 105.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,400.0 | 3,900.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: sin | 8 × 3, float64 | 407.1 | 188.7 | 2.16× faster |
| Output reuse: add | 8 × 3, float64 | 407.0 | 188.6 | 2.16× faster |
| Output reuse: exp | 512 × 3, float64 | 4,611.7 | 2,134.6 | 2.16× faster |
| not equal | 3 elements | 224.9 | 104.0 | 2.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 5,500.0 | 2.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| less equal | 3 elements | 226.2 | 104.3 | 2.17× faster |
| bitwise invert | 3 elements | 205.9 | 94.9 | 2.17× faster |
| operator.xor | 3 elements | 239.2 | 110.2 | 2.17× faster |
| sum method: out | 8 × 4 × 3, float64 | 890.0 | 410.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.5 | 1,700.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,500.0 | 3,900.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,650.0 | 2.18× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,062.4 | 486.5 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,600.0 | 2.19× faster |
| tan | 1,024 elements | 4,046.2 | 1,843.5 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,000.0 | 4,100.0 | 2.20× faster |
| invert | 3 elements | 217.6 | 99.1 | 2.20× faster |
| column stack | 1,024 elements | 1,607.9 | 731.4 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 999.9 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,750.0 | 1,700.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,200.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 20,985.8 | 9,497.7 | 2.21× faster |
| Output reuse: cos | 8 × 3, float64 | 417.0 | 188.7 | 2.21× faster |
| integer absolute | 3 elements, int64 | 204.2 | 92.4 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| integer positive | 1,024 elements, int64 | 403.6 | 182.5 | 2.21× faster |
| Output reuse: positive | 512 × 3, float64 | 724.8 | 327.7 | 2.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 250.1 | 112.7 | 2.22× faster |
| 2D vector component-wise division | pre-existing rows | 258.6 | 116.5 | 2.22× faster |
| operator.right shift | 3 elements | 247.0 | 111.2 | 2.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 397.1 | 178.7 | 2.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 899.9 | 2.22× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 883.6 | 397.1 | 2.23× faster |
| integer abs | 3 elements, int64 | 205.6 | 92.3 | 2.23× faster |
| integer absolute | 1,024 elements, int64 | 402.6 | 180.7 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 251.2 | 112.7 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: not equal | 512 × 3, float64 | 665.2 | 297.9 | 2.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 850.0 | 2.24× faster |
| greater equal | 3 elements | 241.3 | 107.7 | 2.24× faster |
| integer abs | 1,024 elements, int64 | 404.6 | 180.4 | 2.24× faster |
| operator.left shift | 3 elements | 247.2 | 110.1 | 2.25× faster |
| arcsin | 3 elements | 249.9 | 111.3 | 2.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,600.0 | 2.25× faster |
| result type | 3 elements | 149.0 | 66.2 | 2.25× faster |
| integer negative | 3 elements, int64 | 211.9 | 94.1 | 2.25× faster |
| Output reuse: invert | 512 × 3, int64 | 605.6 | 268.1 | 2.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| absolute | 3 elements | 208.1 | 91.5 | 2.27× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.2 | 2,422.5 | 2.27× faster |
| integer power | 1,024 elements, int64 | 1,477.0 | 648.9 | 2.28× faster |
| negative | 3 elements | 208.1 | 91.4 | 2.28× faster |
| result type | 1,024 elements | 151.9 | 66.7 | 2.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 900.0 | 2.28× faster |
| log | 3 elements | 240.0 | 105.3 | 2.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 250.2 | 109.1 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 248.9 | 108.5 | 2.29× faster |
| Output reuse: left shift | 8 × 3, int64 | 456.7 | 198.6 | 2.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 999.9 | 2.30× faster |
| count nonzero | 3 elements | 189.8 | 82.5 | 2.30× faster |
| integer power | 3 elements, int64 | 220.4 | 95.8 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,750.0 | 3,800.0 | 2.30× faster |
| integer operator.less equal | 3 elements, int64 | 251.6 | 109.2 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| abs | 3 elements | 206.6 | 89.5 | 2.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| integer operator.greater equal | 3 elements, int64 | 251.8 | 108.8 | 2.31× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 436.9 | 188.6 | 2.32× faster |
| Output reuse: power | 512 × 3, float64 | 9,481.6 | 4,090.5 | 2.32× faster |
| vstack | 1,024 elements | 1,492.6 | 643.9 | 2.32× faster |
| integer operator.greater | 3 elements, int64 | 250.3 | 107.9 | 2.32× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,550.0 | 2.32× faster |
| integer operator.negative | 3 elements, int64 | 220.3 | 94.8 | 2.32× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,317.2 | 3,147.3 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,500.0 | 5,800.0 | 2.33× faster |
| integer operator.equal | 3 elements, int64 | 251.2 | 107.9 | 2.33× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,529.0 | 655.3 | 2.33× faster |
| 2D vector absolute value | pre-existing rows | 208.6 | 89.4 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,500.0 | 2.33× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 417.0 | 178.7 | 2.33× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,750.0 | 4,600.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,100.0 | 5,600.0 | 2.34× faster |
| integer operator.positive | 1,024 elements, int64 | 423.7 | 181.1 | 2.34× faster |
| integer operator.positive | 3 elements, int64 | 223.3 | 95.2 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,050.0 | 1,300.0 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 211.1 | 89.9 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 850.0 | 2.35× faster |
| 2D vector unary plus | pre-existing rows | 224.2 | 95.2 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,750.0 | 5,400.0 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,428.7 | 2,720.4 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 970.0 | 410.0 | 2.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,450.0 | 2.37× faster |
| arccos | 1,024 elements | 4,065.5 | 1,717.1 | 2.37× faster |
| bitwise not | 1,024 elements | 409.7 | 173.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,900.0 | 4,600.0 | 2.37× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,900.0 | 4,600.0 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,700.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,700.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| Array method: max | 3 elements | 333.5 | 140.4 | 2.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer operator.invert | 3 elements, int64 | 224.7 | 94.2 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,500.0 | 4,400.0 | 2.39× faster |
| 3D vector unary plus | pre-existing rows | 226.1 | 94.7 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 999.9 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,600.0 | 4,400.0 | 2.41× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 526.2 | 218.4 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,150.0 | 5,450.0 | 2.41× faster |
| Array method: min | 3 elements | 335.1 | 138.8 | 2.41× faster |
| eye | 2 × 2 | 656.4 | 271.8 | 2.42× faster |
| divmod | 1,024 elements | 4,520.3 | 1,871.3 | 2.42× faster |
| round.decimals | 3 elements | 1,437.0 | 594.8 | 2.42× faster |
| bitwise invert | 1,024 elements | 423.9 | 175.3 | 2.42× faster |
| integer operator.absolute | 3 elements, int64 | 223.8 | 92.5 | 2.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,400.0 | 2.43× faster |
| invert | 1,024 elements | 447.9 | 184.4 | 2.43× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,809.8 | 1,156.6 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 435.8 | 179.3 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 800.0 | 2.44× faster |
| sinh | 1,024 elements | 6,016.6 | 2,464.5 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.5 | 900.5 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| sqrt | 3 elements | 204.5 | 83.6 | 2.45× faster |
| column stack | 3 elements | 1,080.2 | 441.2 | 2.45× faster |
| Output reuse: stack | 8 × 3, float64 | 1,459.4 | 595.7 | 2.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 1,000.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,200.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,080.0 | 440.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,150.0 | 2,500.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 685.0 | 278.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,067.2 | 431.9 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 466.6 | 188.6 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,950.5 | 2,000.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,200.0 | 2,500.0 | 2.48× faster |
| bool | scalar 1,024 | 184.8 | 74.0 | 2.50× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,828.0 | 2,333.2 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,200.0 | 2.50× faster |
| Output reuse: right shift | 512 × 3, int64 | 695.0 | 278.0 | 2.50× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 968.0 | 387.2 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 799.9 | 2.50× faster |
| integer operator.remainder | 3 elements, int64 | 257.4 | 102.7 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,559.4 | 1,419.8 | 2.51× faster |
| Arguments: full like shape | 512 × 3, float64 | 973.0 | 387.2 | 2.51× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,885.0 | 750.0 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| Arguments: reshape copy | 8 × 3, float64 | 824.0 | 327.6 | 2.52× faster |
| int64 | scalar 3 | 183.8 | 73.0 | 2.52× faster |
| integer operator.invert | 1,024 elements, int64 | 437.6 | 173.6 | 2.52× faster |
| around.decimals | 3 elements | 1,470.2 | 582.3 | 2.52× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 950.0 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,300.0 | 1,700.0 | 2.53× faster |
| log | 1,024 elements | 3,419.0 | 1,349.0 | 2.53× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,574.2 | 1,409.8 | 2.54× faster |
| shape | 3 elements | 182.8 | 72.1 | 2.54× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,196.5 | 4,021.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,200.0 | 5,200.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,928.9 | 1,151.7 | 2.54× faster |
| 3D vector negation | pre-existing rows | 229.0 | 90.0 | 2.54× faster |
| shape | 1,024 elements | 183.3 | 72.0 | 2.55× faster |
| intp | scalar 1,024 | 186.3 | 73.0 | 2.55× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,450.5 | 3,700.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 899.9 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 899.9 | 2.56× faster |
| sort | 3 elements, non-monotonic | 487.4 | 190.3 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,050.0 | 800.0 | 2.56× faster |
| size | 1,024 elements | 204.7 | 79.5 | 2.57× faster |
| repeat | 1,024 elements | 1,662.0 | 645.4 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 1,300.0 | 2.58× faster |
| reshape | 1,024 elements | 433.3 | 167.9 | 2.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,885.0 | 730.0 | 2.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,615.0 | 625.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,800.0 | 4,950.0 | 2.59× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| 2D vector negation | pre-existing rows | 230.3 | 88.9 | 2.59× faster |
| log2 | 1,024 elements | 3,494.5 | 1,348.5 | 2.59× faster |
| Output reuse: left shift | 512 × 3, int64 | 695.0 | 268.1 | 2.59× faster |
| reshape | 3 elements | 435.8 | 167.9 | 2.60× faster |
| array equiv | 1,024 elements | 1,229.8 | 473.5 | 2.60× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,057.3 | 407.0 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 4,500.0 | 2.60× faster |
| arctan2 | 1,024 elements | 7,216.0 | 2,769.0 | 2.61× faster |
| unravel index | 1,024 elements | 1,749.5 | 669.8 | 2.61× faster |
| Arguments: tobytes order | 512 × 3, float64 | 819.0 | 312.8 | 2.62× faster |
| Arguments: unique equal nan | 512 elements | 5,927.2 | 2,263.6 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| Arguments: index range | 512 × 3, float64 | 16,456.3 | 6,259.8 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,050.0 | 4,200.0 | 2.63× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 950.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,900.0 | 1,100.0 | 2.64× faster |
| nonzero | 3 elements | 406.4 | 154.0 | 2.64× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| unravel index | 3 elements | 475.5 | 179.9 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,050.0 | 3,800.0 | 2.64× faster |
| bool | scalar 3 | 185.8 | 70.1 | 2.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,990.0 | 750.0 | 2.65× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,396.7 | 2,785.0 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,650.0 | 4,000.0 | 2.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| sin out | 512 elements | 1,950.0 | 730.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,085.0 | 780.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,150.5 | 2,300.0 | 2.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| searchsorted | 1,024 elements | 8,570.0 | 3,193.4 | 2.68× faster |
| diag | 3 elements | 770.6 | 286.7 | 2.69× faster |
| transpose | 16 × 64 | 308.6 | 114.8 | 2.69× faster |
| Array method: prod | 3 elements | 448.2 | 166.5 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| int64 | scalar 1,024 | 192.8 | 71.6 | 2.69× faster |
| Array method: any | 3 elements | 691.1 | 256.4 | 2.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,150.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,755.0 | 650.0 | 2.70× faster |
| Output reuse: right shift | 8 × 3, int64 | 536.2 | 198.5 | 2.70× faster |
| cos | 1,024 elements | 4,172.3 | 1,543.3 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,270.3 | 3,058.0 | 2.70× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,650.0 | 610.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 5,800.0 | 2.71× faster |
| sin | 1,024 elements | 3,715.0 | 1,372.0 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,250.0 | 1,200.0 | 2.71× faster |
| Output reuse: sin | 512 × 3, float64 | 5,837.9 | 2,154.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| array equal | 1,024 elements | 999.7 | 367.7 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,350.0 | 2,700.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| divmod | 3 elements | 487.6 | 178.4 | 2.73× faster |
| vstack | 3 elements | 1,194.0 | 436.3 | 2.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 950.0 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| transpose | 1 × 3 | 313.5 | 114.3 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 252.6 | 92.0 | 2.75× faster |
| diag | 32 elements | 907.8 | 330.4 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| Output reuse: argmax | 8 × 3, float64 | 685.1 | 248.2 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,000.0 | 4,700.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 6,100.0 | 2.77× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,047.4 | 377.3 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 3,600.0 | 2.78× faster |
| eye | 32 × 32 | 904.8 | 325.5 | 2.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 1,200.0 | 2.79× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.6 | 963.0 | 2.79× faster |
| Output reuse: clip | 8 × 3, float64 | 1,444.6 | 516.3 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,002.8 | 357.4 | 2.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| Arguments: index range | 8 × 3, float64 | 1,270.9 | 451.7 | 2.81× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| trace | 1 × 3 | 689.7 | 243.0 | 2.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| hypot | 1,024 elements | 4,095.8 | 1,437.2 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,700.0 | 2.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| full | 1,024 elements | 684.7 | 239.5 | 2.86× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,618.4 | 565.9 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,150.0 | 2,500.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,150.0 | 1,100.0 | 2.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,750.0 | 2,700.0 | 2.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,950.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| array equiv | 3 elements | 1,006.7 | 347.8 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,050.0 | 2.93× faster |
| trace | 32 × 32 | 746.3 | 254.9 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,100.0 | 1,400.0 | 2.93× faster |
| ones | 1,024 elements | 696.7 | 237.8 | 2.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,350.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,600.0 | 2.94× faster |
| full like | 1,024 elements | 782.6 | 266.3 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,900.0 | 5,400.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 350.1 | 118.7 | 2.95× faster |
| intp | scalar 3 | 211.2 | 71.6 | 2.95× faster |
| Output reuse: argmin | 8 × 3, float64 | 705.0 | 238.3 | 2.96× faster |
| flatnonzero | 3 elements | 683.7 | 230.1 | 2.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,950.0 | 2,000.0 | 2.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,250.0 | 2,100.0 | 2.98× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,390.0 | 2.98× faster |
| stack | 1,024 elements | 1,673.3 | 560.7 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,150.0 | 4,400.0 | 2.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,800.0 | 1,600.0 | 3.00× faster |
| Arguments: interp period | 512 elements | 9,521.4 | 3,172.0 | 3.00× faster |
| Output reuse: log | 512 × 3, float64 | 5,281.9 | 1,757.3 | 3.01× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,281.9 | 1,757.3 | 3.01× faster |
| Array method: any | 1,024 elements | 786.5 | 261.4 | 3.01× faster |
| frombuffer.offset | 3 elements | 391.5 | 129.7 | 3.02× faster |
| random.randint | 1,024 elements | 8,265.5 | 2,722.5 | 3.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,650.0 | 1,200.0 | 3.04× faster |
| Array protocol: iter | 3 int64 elements | 414.1 | 136.1 | 3.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.0 | 1,100.0 | 3.05× faster |
| vecdot | 3 elements | 342.3 | 112.3 | 3.05× faster |
| fliplr | 1,024 elements | 275.8 | 90.4 | 3.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,450.0 | 800.0 | 3.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 750.0 | 3.07× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,840.0 | 600.0 | 3.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,300.0 | 1,400.0 | 3.07× faster |
| matmul | 3 elements | 413.3 | 134.5 | 3.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,660.0 | 540.0 | 3.07× faster |
| positive | 1,024 elements | 538.3 | 175.0 | 3.08× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,836.7 | 595.7 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,550.0 | 1,800.0 | 3.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,200.0 | 3.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 580.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| Array method: sum | 1,024 elements | 487.6 | 157.6 | 3.09× faster |
| argmax | 1,024 elements | 987.3 | 319.0 | 3.09× faster |
| Arguments: index tuple | 8 × 3, float64 | 923.3 | 297.9 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,200.5 | 2,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| fliplr | 3 elements | 278.7 | 89.4 | 3.12× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,936.6 | 1,260.9 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,400.0 | 1,400.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,700.0 | 540.0 | 3.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 784.4 | 248.2 | 3.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 3,950.0 | 3.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,200.0 | 3.17× faster |
| linspace: dtype=float64 | 512 samples | 2,840.0 | 895.0 | 3.17× faster |
| array equal | 3 elements | 795.0 | 249.9 | 3.18× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,201.3 | 377.3 | 3.18× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,960.8 | 615.6 | 3.19× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 550.0 | 3.20× faster |
| nanmax | 1,024 elements, finite/NaN | 1,661.5 | 519.2 | 3.20× faster |
| Output reuse: sum | 512 × 3, float64 | 4,706.0 | 1,469.4 | 3.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 764.5 | 238.3 | 3.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 700.0 | 3.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,150.0 | 3.22× faster |
| all | 1,024 elements | 1,196.8 | 371.9 | 3.22× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,022.6 | 317.7 | 3.22× faster |
| nanmin | 1,024 elements, finite/NaN | 1,685.4 | 522.2 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,550.0 | 4,500.0 | 3.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,700.0 | 1,450.0 | 3.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| outer | 1,024 elements | 6,277.5 | 1,931.3 | 3.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 873.7 | 268.1 | 3.26× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,350.0 | 3.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,300.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 16,362.0 | 4,997.8 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,250.0 | 1,600.0 | 3.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 469.7 | 142.3 | 3.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,610.0 | 485.0 | 3.32× faster |
| Arguments: ones like shape | 8 × 3, float64 | 774.5 | 233.3 | 3.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,150.0 | 1,250.0 | 3.32× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,411.0 | 4,333.7 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 481.4 | 144.4 | 3.33× faster |
| broadcast arrays | 3 elements | 779.1 | 233.0 | 3.34× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 479.6 | 143.3 | 3.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 4,900.0 | 3.35× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 485.4 | 144.6 | 3.36× faster |
| cumprod | 1,024 elements | 4,328.3 | 1,289.3 | 3.36× faster |
| diff | 1,024 elements | 1,522.9 | 453.1 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,687.9 | 501.4 | 3.37× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 478.6 | 142.0 | 3.37× faster |
| squared distance | 1,024 elements | 1,048.9 | 311.2 | 3.37× faster |
| stack | 3 elements | 1,245.2 | 369.2 | 3.37× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 485.8 | 144.0 | 3.37× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 495.8 | 146.9 | 3.38× faster |
| 2D vector addition | indexed row, tuple as left operand | 482.1 | 142.8 | 3.38× faster |
| Output reuse: std | 512 × 3, float64 | 14,152.9 | 4,184.9 | 3.38× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 500.3 | 147.9 | 3.38× faster |
| 2D vector addition | indexed row, tuple as right operand | 477.3 | 141.1 | 3.38× faster |
| Array method: sum | 3 elements | 333.7 | 97.8 | 3.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 488.7 | 142.8 | 3.42× faster |
| broadcast arrays | 1,024 elements | 797.5 | 233.0 | 3.42× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,907.4 | 4,353.6 | 3.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 497.5 | 144.9 | 3.43× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 500.2 | 145.3 | 3.44× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,655.0 | 480.0 | 3.45× faster |
| moveaxis | 16 × 64 | 2,029.2 | 587.8 | 3.45× faster |
| Arguments: std correction | 512 × 3, float64 | 14,361.4 | 4,160.0 | 3.45× faster |
| integer operator.matmul | 3 elements, int64 | 421.7 | 121.9 | 3.46× faster |
| where | 3 elements | 447.9 | 129.4 | 3.46× faster |
| 3D vector addition | indexed row, tuple as right operand | 498.1 | 143.5 | 3.47× faster |
| log10 | 1,024 elements | 5,069.1 | 1,459.8 | 3.47× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 724.8 | 208.5 | 3.48× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,845.0 | 530.0 | 3.48× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,500.0 | 430.0 | 3.49× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 497.8 | 142.6 | 3.49× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,856.6 | 531.2 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| Arguments: fromiter count | 512 Python integers | 6,949.8 | 1,985.6 | 3.50× faster |
| 3D vector addition | indexed row, tuple as left operand | 506.2 | 144.6 | 3.50× faster |
| nonzero | 1,024 elements | 2,041.6 | 581.8 | 3.51× faster |
| isneginf | 1,024 elements | 1,077.7 | 306.6 | 3.52× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,164.4 | 615.6 | 3.52× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,851.7 | 526.2 | 3.52× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,270.0 | 360.0 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,250.0 | 1,200.0 | 3.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| diff | 3 elements | 1,305.8 | 368.2 | 3.55× faster |
| ix  | 1,024 elements | 1,543.6 | 435.1 | 3.55× faster |
| radians | 1,024 elements | 977.6 | 274.1 | 3.57× faster |
| deg2rad | 1,024 elements | 1,019.2 | 285.5 | 3.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,000.0 | 1,400.0 | 3.57× faster |
| Arguments: searchsorted right | 8 elements | 675.1 | 188.7 | 3.58× faster |
| frombuffer.offset | 1,024 elements | 396.5 | 110.8 | 3.58× faster |
| Output reuse: radians | 512 × 3, float64 | 1,459.5 | 407.1 | 3.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,552.8 | 1,826.8 | 3.59× faster |
| ones like | 1,024 elements | 877.5 | 244.0 | 3.60× faster |
| meshgrid | two 32-element vectors | 7,249.8 | 2,014.8 | 3.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| linspace: dtype=bool | 512 samples | 3,105.0 | 860.0 | 3.61× faster |
| matmul | 1,024 elements | 734.8 | 203.5 | 3.61× faster |
| moveaxis | 1 × 3 | 2,117.7 | 585.8 | 3.62× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,619.4 | 1,553.7 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,530.0 | 420.0 | 3.64× faster |
| linspace: retstep=True | 512 samples | 2,665.0 | 730.0 | 3.65× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 377.3 | 3.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,500.0 | 3.67× faster |
| linspace: dtype=int64 | 512 samples | 3,620.0 | 985.0 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,050.0 | 1,100.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 393.1 | 106.2 | 3.70× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,000.0 | 2,700.0 | 3.70× faster |
| 2D vector subtraction | existing row, tuple as left operand | 398.9 | 107.5 | 3.71× faster |
| 2D vector addition | existing row, tuple as left operand | 384.6 | 103.5 | 3.72× faster |
| where | 1,024 elements | 1,008.7 | 271.3 | 3.72× faster |
| fromiter | 1,024 elements | 13,187.4 | 3,540.5 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 398.3 | 106.8 | 3.73× faster |
| zeros like: dtype=bool | 8 elements | 710.0 | 190.0 | 3.74× faster |
| ix  | 3 elements | 1,537.8 | 411.5 | 3.74× faster |
| rollaxis | 16 × 64 | 502.3 | 134.2 | 3.74× faster |
| rollaxis | 1 × 3 | 501.3 | 133.7 | 3.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 819.1 | 218.4 | 3.75× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,121.9 | 297.9 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 900.0 | 3.78× faster |
| 2D vector subtraction | existing row, tuple as right operand | 401.2 | 106.1 | 3.78× faster |
| take | 3 elements | 650.4 | 171.9 | 3.78× faster |
| integer true divide | 3 elements, int64 | 487.0 | 128.6 | 3.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 401.6 | 105.5 | 3.81× faster |
| integer divide | 3 elements, int64 | 485.2 | 126.8 | 3.83× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 413.2 | 107.8 | 3.83× faster |
| 3D vector subtraction | existing row, tuple as left operand | 417.5 | 108.9 | 3.83× faster |
| 2D vector addition | existing row, tuple as right operand | 403.2 | 104.8 | 3.85× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,400.0 | 2,700.0 | 3.85× faster |
| hstack | 1,024 elements | 1,254.0 | 325.5 | 3.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 415.7 | 107.8 | 3.86× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,315.0 | 340.0 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,000.0 | 3,100.0 | 3.87× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,555.5 | 1,945.9 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 395.9 | 101.9 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| zeros like: dtype=int | 8 elements | 700.0 | 180.0 | 3.89× faster |
| zeros like: dtype=float | 8 elements | 700.0 | 180.0 | 3.89× faster |
| 3D vector addition | existing row, tuple as left operand | 416.9 | 107.1 | 3.89× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,480.0 | 380.0 | 3.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 417.6 | 107.1 | 3.90× faster |
| broadcast shapes | 3 elements | 784.6 | 201.2 | 3.90× faster |
| identity | 2 × 2 | 1,084.2 | 277.8 | 3.90× faster |
| Arguments: searchsorted right | 512 elements | 814.1 | 208.5 | 3.90× faster |
| flatnonzero | 1,024 elements | 2,371.6 | 607.2 | 3.91× faster |
| Output reuse: var | 512 × 3, float64 | 13,587.0 | 3,455.1 | 3.93× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 190.0 | 3.95× faster |
| identity | 32 × 32 | 1,329.1 | 335.4 | 3.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 424.9 | 107.1 | 3.97× faster |
| unique: return index | 512 elements | 7,320.0 | 1,845.0 | 3.97× faster |
| 3D vector addition | existing row, tuple as right operand | 421.4 | 106.2 | 3.97× faster |
| Array method: all | 3 elements | 563.4 | 141.9 | 3.97× faster |
| broadcast shapes | 1,024 elements | 807.9 | 202.2 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| broadcast to | 3 elements | 1,370.9 | 342.3 | 4.00× faster |
| Output reuse: mean | 512 × 3, float64 | 5,887.5 | 1,469.4 | 4.01× faster |
| ravel multi index | 3 elements | 579.8 | 144.6 | 4.01× faster |
| random.rand | 3 elements | 455.5 | 113.4 | 4.02× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 419.7 | 104.3 | 4.02× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,580.0 | 390.0 | 4.05× faster |
| expand dims | 1,024 elements | 1,170.6 | 288.7 | 4.05× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,094.9 | 516.3 | 4.06× faster |
| expand dims | 3 elements | 1,172.1 | 288.7 | 4.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,970.0 | 485.0 | 4.06× faster |
| isposinf | 1,024 elements | 1,316.7 | 324.0 | 4.06× faster |
| integer operator.true divide | 3 elements, int64 | 503.9 | 123.9 | 4.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,490.0 | 610.0 | 4.08× faster |
| around | 1,024 elements | 848.6 | 206.7 | 4.11× faster |
| full like | 3 elements | 529.7 | 128.7 | 4.12× faster |
| broadcast to | 1,024 elements | 1,349.0 | 327.4 | 4.12× faster |
| rad2deg | 1,024 elements | 971.9 | 234.5 | 4.14× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,745.8 | 3,301.2 | 4.16× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,715.0 | 410.0 | 4.18× faster |
| degrees | 1,024 elements | 1,004.3 | 238.5 | 4.21× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,663.6 | 868.7 | 4.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,852.5 | 4,940.2 | 4.22× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,300.6 | 307.7 | 4.23× faster |
| bincount | 1,024 elements | 1,132.4 | 267.8 | 4.23× faster |
| ptp | 1,024 elements | 1,476.2 | 348.8 | 4.23× faster |
| zeros like: dtype=int | 512 elements | 850.0 | 200.0 | 4.25× faster |
| zeros like: dtype=float | 512 elements | 850.0 | 200.0 | 4.25× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,984.1 | 1,171.5 | 4.25× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,651.5 | 1,092.1 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,500.0 | 2,700.0 | 4.26× faster |
| full | 3 elements | 419.4 | 98.4 | 4.26× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,994.0 | 1,171.6 | 4.26× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,424.2 | 1,975.8 | 4.26× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,653.0 | 387.2 | 4.27× faster |
| Arguments: var correction | 512 × 3, float64 | 13,884.8 | 3,251.5 | 4.27× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,371.4 | 3,355.8 | 4.28× faster |
| cumsum | 1,024 elements | 3,876.6 | 904.3 | 4.29× faster |
| operator.matmul | 3 elements | 364.7 | 85.0 | 4.29× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,686.2 | 1,092.1 | 4.29× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,449.6 | 337.6 | 4.29× faster |
| inner | 3 elements | 392.5 | 91.4 | 4.29× faster |
| linspace: endpoint=False | 512 samples | 2,470.0 | 570.0 | 4.33× faster |
| array split | 1,024 elements | 4,057.4 | 932.6 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 21,161.5 | 4,860.8 | 4.35× faster |
| distance | 1,024 elements | 1,521.9 | 349.0 | 4.36× faster |
| Output reuse: logical and | 8 × 3, float64 | 953.1 | 218.4 | 4.36× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,925.0 | 1,578.6 | 4.39× faster |
| Output reuse: stack | 512 × 3, float64 | 4,755.7 | 1,082.2 | 4.39× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,900.0 | 2,250.0 | 4.40× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,115.0 | 480.0 | 4.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.0 | 1,400.0 | 4.43× faster |
| round | 1,024 elements | 775.3 | 174.7 | 4.44× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,000.0 | 2,700.0 | 4.44× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,638.2 | 367.4 | 4.46× faster |
| dot | 1,024 elements | 659.6 | 146.8 | 4.49× faster |
| inner | 1,024 elements | 751.3 | 167.0 | 4.50× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,430.1 | 6,310.0 | 4.51× faster |
| 2D vector cross product | pre-existing rows | 316.3 | 70.0 | 4.52× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,333.2 | 516.3 | 4.52× faster |
| split | 3 elements | 3,958.6 | 875.5 | 4.52× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,990.0 | 440.0 | 4.52× faster |
| clip | 1,024 elements | 1,531.0 | 338.0 | 4.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,750.0 | 6,345.0 | 4.53× faster |
| meshgrid | two 3-element vectors | 6,637.2 | 1,462.8 | 4.54× faster |
| Output reuse: amax | 512 × 3, float64 | 7,868.2 | 1,727.5 | 4.55× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,202.5 | 1,141.7 | 4.56× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,030.0 | 440.0 | 4.61× faster |
| Output reuse: take | 8 × 3, float64 | 963.1 | 208.5 | 4.62× faster |
| interp.unordered | 3 elements | 468.5 | 101.4 | 4.62× faster |
| operator.matmul | 1,024 elements | 736.9 | 158.5 | 4.65× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,021.0 | 863.8 | 4.66× faster |
| Output reuse: isneginf | 8 × 3, float64 | 878.6 | 188.6 | 4.66× faster |
| array split | 3 elements | 3,553.6 | 758.2 | 4.69× faster |
| Output reuse: amin | 8 × 3, float64 | 1,211.2 | 258.1 | 4.69× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 940.0 | 200.0 | 4.70× faster |
| 2D vector dot product | pre-existing rows | 321.9 | 68.3 | 4.71× faster |
| interp | 3 elements | 551.0 | 116.8 | 4.72× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,368.4 | 923.3 | 4.73× faster |
| squared length | 1,024 elements | 687.2 | 144.8 | 4.75× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,697.8 | 357.4 | 4.75× faster |
| 3D vector dot product | pre-existing rows | 325.9 | 68.6 | 4.75× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,022.6 | 213.5 | 4.79× faster |
| dot | 3 elements | 325.2 | 67.3 | 4.83× faster |
| split | 1,024 elements | 4,557.8 | 933.6 | 4.88× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,514.1 | 307.8 | 4.92× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 575.0 | 4.92× faster |
| Output reuse: isposinf | 8 × 3, float64 | 928.3 | 188.6 | 4.92× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,875.0 | 5,240.0 | 4.94× faster |
| Output reuse: sum | 8 × 3, float64 | 1,325.4 | 268.0 | 4.95× faster |
| array | 1,024 elements | 17,092.5 | 3,453.4 | 4.95× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,131.9 | 228.4 | 4.96× faster |
| Output reuse: amax | 8 × 3, float64 | 1,330.5 | 268.0 | 4.96× faster |
| argwhere | 1,024 elements | 3,065.3 | 617.1 | 4.97× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,638.2 | 327.7 | 5.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.9 | 248.2 | 5.08× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,514.1 | 297.9 | 5.08× faster |
| Array method: mean | 1,024 elements | 1,541.8 | 301.1 | 5.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 450.0 | 5.13× faster |
| repeat | 3 elements | 620.6 | 120.7 | 5.14× faster |
| Output reuse: prod | 512 × 3, float64 | 4,289.1 | 834.0 | 5.14× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,655.0 | 5,170.0 | 5.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,643.1 | 317.7 | 5.17× faster |
| amax | 1,024 elements | 944.6 | 180.9 | 5.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,750.0 | 1,100.0 | 5.23× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,686.2 | 893.6 | 5.24× faster |
| amin | 1,024 elements | 950.1 | 180.7 | 5.26× faster |
| Output reuse: take | 512 × 3, float64 | 2,040.2 | 387.2 | 5.27× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 180.0 | 5.28× faster |
| diagflat | 32 elements | 2,358.6 | 445.2 | 5.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,844.6 | 536.2 | 5.31× faster |
| Output reuse: all | 8 × 3, float64 | 1,320.4 | 248.2 | 5.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,181.5 | 218.4 | 5.41× faster |
| squared length | 3 elements | 355.5 | 65.7 | 5.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 3D vector squared length | pre-existing rows | 363.7 | 67.1 | 5.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,400.0 | 5.43× faster |
| 2D vector squared length | pre-existing rows | 364.2 | 66.4 | 5.48× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,430.0 | 2,630.0 | 5.49× faster |
| std | 1,024 elements | 5,571.9 | 1,010.6 | 5.51× faster |
| interp | 1,024 elements | 3,266.9 | 591.8 | 5.52× faster |
| Arguments: index memoryview | 8 × 3, float64 | 933.3 | 168.8 | 5.53× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,725.9 | 853.8 | 5.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,300.0 | 5.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 1,000.0 | 5.55× faster |
| determinant | 32 × 32 | 5,490.4 | 985.2 | 5.57× faster |
| linalg.det | 32 × 32 | 5,577.2 | 994.0 | 5.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,300.5 | 1,300.0 | 5.62× faster |
| Output reuse: any | 8 × 3, float64 | 1,345.3 | 238.3 | 5.65× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,315.0 | 410.0 | 5.65× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,435.0 | 430.0 | 5.66× faster |
| Array method: mean | 3 elements | 1,365.9 | 241.0 | 5.67× faster |
| hstack | 3 elements | 860.7 | 151.6 | 5.68× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,340.0 | 410.0 | 5.71× faster |
| argmin | 3 elements | 710.0 | 124.2 | 5.72× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,600.0 | 1,850.0 | 5.73× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,525.0 | 440.0 | 5.74× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,120.1 | 195.0 | 5.74× faster |
| argmax | 3 elements | 736.4 | 127.2 | 5.79× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,686.2 | 809.2 | 5.79× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,598.0 | 1,469.4 | 5.85× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,720.0 | 1,490.0 | 5.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,000.0 | 5.90× faster |
| ones | 3 elements | 509.7 | 86.3 | 5.91× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,746.4 | 1,141.8 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,300.0 | 5.92× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,835.0 | 1,490.0 | 5.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,950.0 | 1,000.0 | 5.95× faster |
| unique: return index | 8 elements | 2,440.0 | 410.0 | 5.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,100.0 | 6.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,265.0 | 1,540.0 | 6.02× faster |
| linspace: dtype=int64 | 8 samples | 2,880.0 | 475.0 | 6.06× faster |
| ravel multi index | 1,024 elements | 3,655.0 | 599.2 | 6.10× faster |
| Array protocol: contains | 1,024 int64 elements | 1,080.6 | 175.6 | 6.15× faster |
| argmin | 1,024 elements | 994.7 | 161.0 | 6.18× faster |
| zeros like | 1,024 elements | 780.7 | 126.0 | 6.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,771.1 | 1,092.2 | 6.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,000.0 | 6.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 1,000.0 | 6.20× faster |
| sum | 1,024 elements | 1,038.3 | 167.0 | 6.22× faster |
| isclose | 1,024 elements | 9,599.0 | 1,539.8 | 6.23× faster |
| Arguments: unique options | 512 elements | 16,560.6 | 2,636.0 | 6.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,000.0 | 6.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,000.0 | 6.30× faster |
| searchsorted | 3 elements | 588.8 | 92.4 | 6.37× faster |
| diagflat | 3 elements | 2,102.8 | 328.4 | 6.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,800.5 | 900.0 | 6.45× faster |
| outer | 3 elements | 1,093.1 | 169.4 | 6.45× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,712.7 | 263.1 | 6.51× faster |
| ones like | 3 elements | 658.9 | 100.9 | 6.53× faster |
| round | 3 elements | 615.8 | 94.0 | 6.55× faster |
| isneginf | 3 elements | 766.7 | 116.3 | 6.59× faster |
| Arguments: interp period | 8 elements | 5,415.9 | 819.1 | 6.61× faster |
| around | 3 elements | 673.3 | 101.4 | 6.64× faster |
| argsort | 3 elements, non-monotonic | 891.4 | 134.2 | 6.64× faster |
| Output reuse: amin | 512 × 3, float64 | 8,121.4 | 1,221.2 | 6.65× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,700.0 | 1,600.0 | 6.69× faster |
| any | 3 elements | 1,126.4 | 168.4 | 6.69× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,826.8 | 273.1 | 6.69× faster |
| zeros like | 3 elements | 632.9 | 94.5 | 6.70× faster |
| linspace: dtype=float64 | 8 samples | 2,680.0 | 400.0 | 6.70× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,732.5 | 258.2 | 6.71× faster |
| linspace: retstep=True | 8 samples | 2,285.0 | 340.0 | 6.72× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,730.0 | 1,880.0 | 6.77× faster |
| linspace: endpoint=False | 8 samples | 2,100.0 | 310.0 | 6.77× faster |
| random.uniform | 3 elements | 1,021.4 | 150.7 | 6.78× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,220.0 | 180.0 | 6.78× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,682.9 | 248.2 | 6.78× faster |
| ptp | 3 elements | 1,180.1 | 173.4 | 6.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| linspace: dtype=bool | 8 samples | 2,765.0 | 400.0 | 6.91× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,860.0 | 410.0 | 6.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,650.0 | 800.0 | 7.06× faster |
| linspace | 1,024 elements | 2,826.7 | 398.9 | 7.09× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 800.0 | 7.12× faster |
| cumsum | 3 elements | 985.3 | 135.6 | 7.27× faster |
| tile | 1,024 elements | 2,039.6 | 279.2 | 7.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 800.0 | 7.44× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,155.0 | 1,490.0 | 7.49× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,000.0 | 800.0 | 7.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,345.3 | 178.7 | 7.53× faster |
| indices | 2 × 2 | 1,551.2 | 205.7 | 7.54× faster |
| cumprod | 3 elements | 875.3 | 115.2 | 7.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,670.0 | 3,490.0 | 7.64× faster |
| mean | 1,024 elements | 1,697.8 | 220.1 | 7.71× faster |
| allclose | 1,024 elements | 10,796.5 | 1,397.7 | 7.72× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 800.0 | 7.81× faster |
| squared distance | 3 elements | 565.0 | 71.3 | 7.92× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,445.0 | 180.0 | 8.03× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 23,610.0 | 2,940.0 | 8.03× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,450.0 | 800.0 | 8.06× faster |
| isposinf | 3 elements | 985.8 | 121.7 | 8.10× faster |
| interp.unordered | 1,024 elements | 35,561.0 | 4,377.9 | 8.12× faster |
| 3D vector squared distance | pre-existing rows | 573.3 | 70.2 | 8.17× faster |
| amax | 3 elements | 840.7 | 101.7 | 8.27× faster |
| prod | 3 elements | 908.8 | 109.8 | 8.28× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,767.3 | 213.4 | 8.28× faster |
| 2D vector squared distance | pre-existing rows | 579.9 | 70.0 | 8.28× faster |
| nansum | 1,024 elements, finite/NaN | 3,975.0 | 477.0 | 8.33× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,865.0 | 2,970.0 | 8.37× faster |
| Output reuse: mean | 8 × 3, float64 | 2,204.1 | 263.1 | 8.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,015.0 | 240.0 | 8.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,175.0 | 2,990.0 | 8.42× faster |
| amin | 3 elements | 844.1 | 100.0 | 8.44× faster |
| any | 1,024 elements | 1,281.4 | 151.5 | 8.46× faster |
| interp.periodic | 3 elements | 4,838.5 | 568.9 | 8.51× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,055.1 | 240.0 | 8.56× faster |
| sum | 3 elements | 888.1 | 102.6 | 8.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,575.1 | 2,950.0 | 8.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,490.0 | 3,025.0 | 8.76× faster |
| clip | 3 elements | 1,210.5 | 137.4 | 8.81× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,590.1 | 3,000.0 | 8.86× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,060.1 | 2,960.0 | 9.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,836.7 | 198.6 | 9.25× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,851.6 | 1,707.2 | 9.29× faster |
| fabs | 1,024 elements | 1,801.2 | 193.8 | 9.29× faster |
| 3D vector length (norm) | pre-existing rows | 706.4 | 75.3 | 9.38× faster |
| Output reuse: std | 8 × 3, float64 | 4,686.2 | 496.4 | 9.44× faster |
| linalg.norm | 3 elements | 696.0 | 73.4 | 9.48× faster |
| 2D vector distance | pre-existing rows | 979.4 | 103.0 | 9.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,250.0 | 760.0 | 9.54× faster |
| 2D vector length (norm) | pre-existing rows | 710.8 | 74.4 | 9.55× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,720.0 | 180.0 | 9.56× faster |
| cross | 1,024 × 3 | 14,932.8 | 1,556.1 | 9.60× faster |
| roll | 1,024 elements | 4,150.8 | 432.3 | 9.60× faster |
| distance | 3 elements | 942.5 | 98.0 | 9.62× faster |
| all | 3 elements | 1,034.9 | 106.3 | 9.74× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,631.0 | 268.1 | 9.81× faster |
| nansum | 3 elements, finite/NaN | 2,172.8 | 221.1 | 9.83× faster |
| Output reuse: var | 8 × 3, float64 | 4,438.0 | 446.8 | 9.93× faster |
| Output reuse: any | 512 × 3, float64 | 4,601.8 | 456.7 | 10.08× faster |
| 3D vector distance | pre-existing rows | 1,024.7 | 98.8 | 10.37× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,760.1 | 258.1 | 10.69× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,597.5 | 1,806.6 | 10.85× faster |
| Arguments: unique equal nan | 8 elements | 4,581.9 | 417.0 | 10.99× faster |
| random.randint | 3 elements | 2,533.1 | 227.7 | 11.12× faster |
| determinant | 3 × 3 | 1,339.2 | 118.9 | 11.26× faster |
| linalg.det | 3 × 3 | 1,368.4 | 119.0 | 11.50× faster |
| mean | 3 elements | 1,592.5 | 137.6 | 11.57× faster |
| unique: return counts | 8 elements | 4,405.0 | 380.0 | 11.59× faster |
| Output reuse: all | 512 × 3, float64 | 5,023.7 | 426.9 | 11.77× faster |
| normalize | 3 elements | 1,038.6 | 87.5 | 11.87× faster |
| linspace | 3 elements | 2,187.4 | 182.3 | 12.00× faster |
| roll | 3 elements | 3,890.5 | 318.5 | 12.22× faster |
| 3D vector normalization | pre-existing rows | 1,104.3 | 89.3 | 12.37× faster |
| 2D vector normalization | pre-existing rows | 1,109.7 | 88.1 | 12.60× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,600.1 | 2,190.0 | 12.60× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,820.0 | 515.0 | 13.24× faster |
| argwhere | 3 elements | 1,417.1 | 107.0 | 13.24× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,805.0 | 2,200.0 | 13.55× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,640.0 | 560.0 | 13.64× faster |
| nanmin | 3 elements, finite/NaN | 1,549.2 | 111.3 | 13.92× faster |
| nanmax | 3 elements, finite/NaN | 1,544.8 | 110.8 | 13.94× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,260.0 | 2,170.0 | 13.94× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,053.6 | 347.5 | 14.54× faster |
| tile | 3 elements | 1,772.8 | 121.2 | 14.63× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,252.1 | 357.4 | 14.70× faster |
| Array protocol: contains | 3 int64 elements | 918.7 | 61.1 | 15.04× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,555.1 | 1,720.0 | 15.44× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,585.0 | 1,850.0 | 15.45× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,450.0 | 1,775.0 | 15.46× faster |
| Arguments: unique options | 8 elements | 8,280.2 | 531.2 | 15.59× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,695.0 | 1,705.0 | 15.66× faster |
| Arguments: var correction | 8 × 3, float64 | 5,033.7 | 317.7 | 15.84× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,078.4 | 317.7 | 15.98× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,025.1 | 1,680.0 | 16.09× faster |
| Arguments: std correction | 8 × 3, float64 | 5,574.7 | 327.7 | 17.01× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,128.0 | 297.9 | 17.21× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,980.0 | 1,260.0 | 19.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,205.0 | 1,260.0 | 20.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,795.0 | 1,240.0 | 20.80× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,605.0 | 1,230.0 | 20.82× faster |
| unique | 3 elements | 4,270.0 | 204.1 | 20.92× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,160.7 | 714.8 | 21.21× faster |
| std | 3 elements | 4,798.3 | 220.6 | 21.75× faster |
| unique: axis=0, return index | 8 × 2 | 13,570.0 | 470.0 | 28.87× faster |
| isclose | 3 elements | 7,887.8 | 267.3 | 29.51× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,342.7 | 605.6 | 30.29× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,390.0 | 630.0 | 30.78× faster |
| unique: axis=0, return counts | 8 × 2 | 16,150.1 | 480.0 | 33.65× faster |
| unique: axis=0, return counts | 512 × 2 | 129,610.2 | 3,700.0 | 35.03× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 143,250.3 | 3,890.0 | 36.83× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,559.7 | 5,028.7 | 37.50× faster |
| unique: axis=0, return index | 512 × 2 | 136,065.2 | 3,335.0 | 40.80× faster |
| allclose | 3 elements | 9,027.6 | 130.7 | 69.07× faster |
| 3D vector cross product | pre-existing rows | 10,322.0 | 91.9 | 112.32× faster |
| cross | 3 elements | 10,101.4 | 89.7 | 112.61× faster |
| Array protocol: repr | 3 int64 elements | 12,073.0 | 100.2 | 120.49× faster |
| coplanar | 4 points | 12,406.7 | 53.2 | 233.21× faster |
| coplanar | 1,024 points | 645,139.0 | 902.2 | 715.07× faster |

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

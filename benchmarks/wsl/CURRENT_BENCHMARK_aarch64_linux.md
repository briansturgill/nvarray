# nvarray full benchmark (aarch64, linux)

**2026-12-16 04:07 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.36× faster** · Average nvarray vs NumPy: **3.94× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| empty **NumPy wins** | 3 elements | 114.6 | 403.0 | 3.52× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,252.7 | 1,552.4 | 1.24× slower |
| bitwise xor **NumPy wins** | 3 elements | 215.7 | 230.6 | 1.07× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 48.3 | 50.8 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 56.8 | 58.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.8 | 59.8 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 57.8 | 59.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.8 | 59.3 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.8 | 50.9 | 1.00× slower |
| Array method: tolist | 3 elements | 116.3 | 112.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 77,348.0 | 73,863.8 | 1.05× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,585.5 | 62,540.5 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 65,927.0 | 62,406.4 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 168.7 | 158.8 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 148.8 | 139.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 148.8 | 138.9 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 148.8 | 138.9 | 1.07× faster |
| Array method: tobytes | 3 elements | 87.8 | 81.8 | 1.07× faster |
| Array method: tolist | 1,024 elements | 14,888.7 | 13,860.8 | 1.07× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,200.0 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 193.6 | 177.3 | 1.09× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 999.9 | 1.10× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,174.4 | 1,039.3 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 187.9 | 165.5 | 1.14× faster |
| Array method: reshape | 1,024 elements | 140.1 | 123.2 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,039.2 | 910.7 | 1.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.8 | 138.9 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 193.5 | 168.7 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 53,186.1 | 46,318.3 | 1.15× faster |
| Array method: transpose | 1,024 elements | 155.0 | 134.6 | 1.15× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 700.0 | 600.0 | 1.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,199.5 | 1.17× faster |
| Array method: transpose | 3 elements | 159.0 | 135.6 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 255.4 | 216.8 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 123.1 | 103.7 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 999.9 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,049.5 | 1,700.0 | 1.21× faster |
| Output reuse: square | 512 × 3, float64 | 433.3 | 358.6 | 1.21× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 899.9 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 899.9 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 999.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 749.5 | 600.0 | 1.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,249.5 | 1,000.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 950.0 | 1.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,149.5 | 900.0 | 1.28× faster |
| bincount | 3 elements | 208.4 | 162.5 | 1.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 700.0 | 1.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,350.0 | 1,050.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 699.9 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 707.2 | 547.8 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 999.5 | 1.30× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,090.8 | 4,671.5 | 1.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,300.0 | 1.31× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,300.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 103.3 | 78.5 | 1.32× faster |
| Array method: ravel | 3 elements | 103.4 | 78.5 | 1.32× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,131.4 | 858.5 | 1.32× faster |
| zeros | 1,024 elements | 176.7 | 133.9 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,499.0 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,130.5 | 853.2 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 799.5 | 600.0 | 1.33× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,942.5 | 5,209.4 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 799.9 | 600.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 899.9 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 899.9 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 899.5 | 1.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 899.5 | 1.33× faster |
| in-place power | 3 elements | 794.0 | 595.0 | 1.33× faster |
| floor | 1,024 elements | 359.1 | 267.7 | 1.34× faster |
| divide | 1,024 elements | 418.0 | 311.1 | 1.34× faster |
| maximum | 1,024 elements | 385.3 | 284.6 | 1.35× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Array method: reshape | 3 elements | 139.6 | 102.3 | 1.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.0 | 949.5 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,399.0 | 3,199.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,299.0 | 2,399.0 | 1.38× faster |
| Output reuse: isfinite | 512 × 3, float64 | 398.4 | 288.8 | 1.38× faster |
| minimum | 1,024 elements | 398.2 | 287.4 | 1.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| count nonzero | 1,024 elements | 432.2 | 309.5 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,099.5 | 1,500.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 999.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,700.0 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,244.3 | 7,939.5 | 1.42× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 850.0 | 600.0 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,699.5 | 1,199.0 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 438.2 | 308.7 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,800.0 | 6,900.0 | 1.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,294.3 | 7,914.5 | 1.43× faster |
| true divide | 1,024 elements | 421.9 | 295.6 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 999.5 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| fmin | 1,024 elements | 382.8 | 267.7 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,404.2 | 7,949.4 | 1.43× faster |
| signbit | 1,024 elements | 286.1 | 199.4 | 1.43× faster |
| square | 1,024 elements | 356.9 | 248.7 | 1.44× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,199.0 | 5,699.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 900.0 | 1.44× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 899.9 | 1.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,399.5 | 2,349.0 | 1.45× faster |
| random.seed | seed value | 1,172.7 | 810.1 | 1.45× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 2,900.0 | 1,999.5 | 1.45× faster |
| where(condition): 1d | 8 elements | 290.0 | 199.9 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,199.0 | 2,199.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,199.0 | 2,199.0 | 1.45× faster |
| Arguments: bincount weights | 8 elements | 347.3 | 238.2 | 1.46× faster |
| atleast 1d | 3 elements | 175.8 | 120.5 | 1.46× faster |
| trunc | 3 elements | 207.4 | 141.6 | 1.46× faster |
| Output reuse: ceil | 512 × 3, float64 | 438.2 | 298.8 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 749.5 | 1.47× faster |
| nvarray | 3 elements | 116.7 | 79.5 | 1.47× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 687.3 | 468.1 | 1.47× faster |
| sqrt | 1,024 elements | 494.4 | 336.7 | 1.47× faster |
| atleast 1d | 1,024 elements | 180.8 | 123.0 | 1.47× faster |
| zeros | 3 elements | 117.2 | 79.6 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 2,800.0 | 1,900.0 | 1.47× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 615.3 | 416.8 | 1.48× faster |
| logical xor | 1,024 elements | 715.4 | 484.6 | 1.48× faster |
| bitwise xor | 1,024 elements | 413.2 | 279.4 | 1.48× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 692.3 | 468.1 | 1.48× faster |
| Array method: all | 1,024 elements | 704.0 | 475.8 | 1.48× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 605.4 | 406.9 | 1.49× faster |
| isnan | 1,024 elements | 314.5 | 211.3 | 1.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 697.2 | 468.1 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,594.2 | 1,732.3 | 1.50× faster |
| isinf | 1,024 elements | 315.0 | 210.3 | 1.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,199.0 | 800.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,499.0 | 1,000.0 | 1.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,399.0 | 1,600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,349.5 | 900.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,349.5 | 900.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,099.5 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,249.5 | 1,500.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,190.0 | 793.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 800.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,350.0 | 900.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 900.0 | 600.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 567.8 | 378.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 799.9 | 1.50× faster |
| empty like | 3 elements | 179.3 | 119.5 | 1.50× faster |
| in-place bitwise and | 3 elements | 893.0 | 595.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 893.0 | 595.0 | 1.50× faster |
| in-place right shift | 3 elements | 893.0 | 595.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,263.1 | 2,838.8 | 1.50× faster |
| var | 3 elements | 4,259.3 | 2,827.7 | 1.51× faster |
| take | 1,024 elements | 1,214.7 | 805.5 | 1.51× faster |
| float64 | scalar 3 | 107.7 | 71.3 | 1.51× faster |
| var | 1,024 elements | 4,961.6 | 3,281.8 | 1.51× faster |
| iterable | 1,024 elements | 107.2 | 70.8 | 1.51× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,242.1 | 4,118.4 | 1.52× faster |
| Output reuse: divmod | 8 × 3, float64 | 725.1 | 478.1 | 1.52× faster |
| fmax | 3 elements | 229.8 | 151.5 | 1.52× faster |
| Output reuse: isnan | 512 × 3, float64 | 408.4 | 268.9 | 1.52× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 444.5 | 292.6 | 1.52× faster |
| bitwise or | 1,024 elements | 420.2 | 276.1 | 1.52× faster |
| concatenate | 1,024 elements | 585.2 | 384.5 | 1.52× faster |
| frombuffer.writable | 3 elements | 182.9 | 120.1 | 1.52× faster |
| random.rand | 1,024 elements | 3,565.6 | 2,333.5 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 850.0 | 1.53× faster |
| frombuffer.writable | 1,024 elements | 183.9 | 120.1 | 1.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,500.0 | 1.53× faster |
| atleast 2d | 1,024 elements | 325.2 | 211.7 | 1.54× faster |
| copysign | 3 elements | 226.8 | 147.5 | 1.54× faster |
| integer floor divide | 1,024 elements, int64 | 1,058.2 | 687.4 | 1.54× faster |
| flip | 1,024 elements | 327.0 | 212.3 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 368.6 | 239.0 | 1.54× faster |
| add | 1,024 elements | 404.1 | 261.5 | 1.55× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,910.4 | 1,235.6 | 1.55× faster |
| nvarray | 1,024 elements | 178.2 | 115.2 | 1.55× faster |
| Output reuse: isinf | 512 × 3, float64 | 408.4 | 263.9 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 392.0 | 253.1 | 1.55× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,004.7 | 3,229.8 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 307.7 | 198.5 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,249.5 | 800.0 | 1.56× faster |
| atleast 2d | 3 elements | 350.1 | 224.1 | 1.56× faster |
| arcsinh | 3 elements | 215.8 | 138.1 | 1.56× faster |
| in-place power | 1,024 elements | 1,092.0 | 695.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| sqrt out | 512 elements | 440.0 | 280.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 327.5 | 208.4 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,243.2 | 2,699.3 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 699.5 | 1.57× faster |
| Array method: copy | 1,024 elements | 300.2 | 190.8 | 1.57× faster |
| Output reuse: multiply | 512 × 3, float64 | 587.7 | 373.5 | 1.57× faster |
| floor divide | 1,024 elements | 4,106.3 | 2,605.8 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,999.0 | 1,899.5 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,899.0 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 582.7 | 368.6 | 1.58× faster |
| around.decimals | 1,024 elements | 1,792.9 | 1,134.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,399.0 | 2,149.5 | 1.58× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,799.0 | 2,399.0 | 1.58× faster |
| operator.floordiv | 1,024 elements | 1,082.9 | 683.8 | 1.58× faster |
| operator.divmod | 1,024 elements | 1,746.0 | 1,102.3 | 1.58× faster |
| in-place bitwise or | 3 elements | 943.0 | 595.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,699.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,699.0 | 1,700.0 | 1.59× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 803.8 | 506.2 | 1.59× faster |
| add | 3 elements | 216.2 | 136.0 | 1.59× faster |
| pow | 3 elements | 219.6 | 138.1 | 1.59× faster |
| multiply | 1,024 elements | 406.9 | 255.8 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,349.5 | 2,099.0 | 1.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,699.0 | 6,699.0 | 1.60× faster |
| multiply | 3 elements | 207.2 | 129.7 | 1.60× faster |
| flip | 3 elements | 337.9 | 211.3 | 1.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 750.0 | 1.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 749.5 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 749.5 | 1.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,499.0 | 5,899.5 | 1.61× faster |
| array | 3 elements | 197.3 | 122.0 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,164.9 | 720.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,399.0 | 2,100.0 | 1.62× faster |
| Output reuse: round | 512 × 3, float64 | 846.6 | 522.9 | 1.62× faster |
| not equal | 1,024 elements | 400.1 | 247.0 | 1.62× faster |
| square | 3 elements | 201.9 | 124.6 | 1.62× faster |
| round.decimals | 1,024 elements | 1,825.8 | 1,125.5 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.0 | 800.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 799.9 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 419.5 | 257.9 | 1.63× faster |
| integer divmod | 1,024 elements, int64 | 1,693.1 | 1,038.8 | 1.63× faster |
| ndim | 1,024 elements | 143.5 | 87.7 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| fromiter | 3 elements | 366.6 | 224.0 | 1.64× faster |
| Array method: copy | 3 elements | 155.5 | 95.0 | 1.64× faster |
| Output reuse: abs | 512 × 3, float64 | 432.1 | 263.9 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 5,000.0 | 1.64× faster |
| power | 3 elements | 235.0 | 143.2 | 1.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,149.5 | 700.0 | 1.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,149.5 | 700.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,149.5 | 700.0 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| indices | 32 × 32 | 2,112.9 | 1,286.0 | 1.64× faster |
| integer equal | 1,024 elements, int64 | 358.7 | 218.3 | 1.64× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 5,900.0 | 1.64× faster |
| less | 1,024 elements | 364.4 | 221.5 | 1.65× faster |
| integer greater equal | 1,024 elements, int64 | 361.8 | 219.8 | 1.65× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,537.8 | 2,148.5 | 1.65× faster |
| sinh | 3 elements | 225.8 | 137.1 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 850.0 | 1.65× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,799.0 | 1,699.0 | 1.65× faster |
| integer less | 1,024 elements, int64 | 360.5 | 218.7 | 1.65× faster |
| integer greater | 1,024 elements, int64 | 361.3 | 219.0 | 1.65× faster |
| Array method: astype | 1,024 elements | 412.8 | 250.1 | 1.65× faster |
| integer multiply | 1,024 elements, int64 | 555.3 | 336.4 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,350.8 | 1,424.1 | 1.65× faster |
| subtract | 3 elements | 220.6 | 133.5 | 1.65× faster |
| Output reuse: rint | 512 × 3, float64 | 428.3 | 259.0 | 1.65× faster |
| empty | 1,024 elements | 145.5 | 87.9 | 1.66× faster |
| equal | 1,024 elements | 361.7 | 218.4 | 1.66× faster |
| Array method: flatten | 1,024 elements | 295.4 | 178.3 | 1.66× faster |
| isfinite | 1,024 elements | 301.6 | 181.9 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,299.0 | 5,000.0 | 1.66× faster |
| Output reuse: arcsin | 8 × 3, float64 | 347.3 | 209.2 | 1.66× faster |
| Output reuse: concatenate | 8 × 3, float64 | 496.7 | 298.8 | 1.66× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 447.0 | 268.9 | 1.66× faster |
| log2 | 3 elements | 203.9 | 122.6 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,149.5 | 7,300.0 | 1.66× faster |
| operator.xor | 1,024 elements | 438.8 | 263.6 | 1.66× faster |
| rad2deg | 3 elements | 205.8 | 123.6 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,499.0 | 1,500.0 | 1.67× faster |
| less equal | 1,024 elements | 368.9 | 221.4 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 347.3 | 208.4 | 1.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,999.0 | 1,799.5 | 1.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| sin out | 8 elements | 300.0 | 180.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 747.1 | 448.2 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,499.5 | 899.5 | 1.67× faster |
| in-place floor divide | 3 elements | 992.0 | 595.0 | 1.67× faster |
| in-place mod | 3 elements | 992.0 | 595.0 | 1.67× faster |
| in-place left shift | 3 elements | 992.0 | 595.0 | 1.67× faster |
| greater | 1,024 elements | 366.3 | 219.7 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,199.5 | 1.67× faster |
| deg2rad | 3 elements | 206.9 | 123.9 | 1.67× faster |
| signbit | 3 elements | 203.9 | 122.1 | 1.67× faster |
| degrees | 3 elements | 207.8 | 124.3 | 1.67× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,199.5 | 6,099.0 | 1.67× faster |
| integer less equal | 1,024 elements, int64 | 366.8 | 219.2 | 1.67× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,404.7 | 3,229.8 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,549.5 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 353.6 | 210.3 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 637.5 | 378.5 | 1.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,349.5 | 800.0 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| expm1 | 3 elements | 210.3 | 124.6 | 1.69× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,349.5 | 799.5 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 268.0 | 158.7 | 1.69× faster |
| log10 | 3 elements | 219.8 | 130.1 | 1.69× faster |
| arctan | 1,024 elements | 3,164.2 | 1,870.7 | 1.69× faster |
| Output reuse: floor | 512 × 3, float64 | 438.2 | 258.9 | 1.69× faster |
| diagonal | 32 × 32 | 478.5 | 282.6 | 1.69× faster |
| Output reuse: arctan | 8 × 3, float64 | 337.4 | 199.2 | 1.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,099.0 | 3,599.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,999.0 | 5,899.0 | 1.70× faster |
| fabs | 3 elements | 200.4 | 118.1 | 1.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 456.9 | 268.9 | 1.70× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 457.0 | 268.9 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,399.5 | 2,000.0 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 506.1 | 297.7 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 762.0 | 448.2 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,697.0 | 5,699.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,299.0 | 1,349.5 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 442.1 | 259.0 | 1.71× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 416.8 | 244.1 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,099.0 | 2,399.0 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,500.0 | 1.71× faster |
| fmax | 1,024 elements | 409.7 | 239.3 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,190.0 | 695.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.0 | 700.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,199.5 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.5 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.5 | 700.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,191.0 | 695.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 1,050.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,998.5 | 10,499.0 | 1.71× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 357.3 | 208.4 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,190.0 | 694.0 | 1.71× faster |
| fmin.different | 3 elements | 206.9 | 120.6 | 1.72× faster |
| greater equal | 1,024 elements | 368.7 | 214.9 | 1.72× faster |
| in-place left shift | 1,024 elements | 1,191.0 | 694.0 | 1.72× faster |
| 3D vector addition | pre-existing rows | 238.0 | 138.6 | 1.72× faster |
| Array method: flatten | 3 elements | 159.4 | 92.7 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 429.9 | 250.0 | 1.72× faster |
| pow | 1,024 elements | 6,114.0 | 3,552.0 | 1.72× faster |
| integer operator.greater | 1,024 elements, int64 | 375.2 | 217.9 | 1.72× faster |
| bitwise and | 1,024 elements | 440.3 | 255.4 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 378.7 | 219.5 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,499.0 | 5,500.0 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 381.0 | 220.5 | 1.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 6,400.0 | 3,700.0 | 1.73× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 635.2 | 367.2 | 1.73× faster |
| Output reuse: exp | 8 × 3, float64 | 327.5 | 189.3 | 1.73× faster |
| Output reuse: log1p | 8 × 3, float64 | 362.2 | 209.1 | 1.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 750.0 | 1.73× faster |
| mod | 3 elements | 219.8 | 126.8 | 1.73× faster |
| remainder | 3 elements | 226.7 | 130.6 | 1.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,899.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,350.0 | 1.74× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,550.0 | 1.74× faster |
| Output reuse: expm1 | 8 × 3, float64 | 347.4 | 199.2 | 1.74× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,399.5 | 800.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,099.5 | 1,200.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,099.0 | 1,199.0 | 1.75× faster |
| power | 1,024 elements | 6,273.9 | 3,580.9 | 1.75× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,309.0 | 3,028.0 | 1.75× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,378.4 | 4,207.8 | 1.75× faster |
| integer operator.multiply | 1,024 elements, int64 | 585.4 | 333.3 | 1.76× faster |
| integer operator.subtract | 1,024 elements, int64 | 457.2 | 260.1 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 396.6 | 225.6 | 1.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 442.4 | 251.6 | 1.76× faster |
| arcsinh | 1,024 elements | 5,968.9 | 3,392.9 | 1.76× faster |
| Arguments: astype dtype | 512 × 3, float64 | 595.4 | 337.4 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: less equal | 512 × 3, float64 | 528.0 | 298.8 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,964.6 | 5,069.9 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: transpose axes | 512 × 3, float64 | 456.5 | 258.0 | 1.77× faster |
| integer operator.not equal | 1,024 elements, int64 | 378.1 | 213.6 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 397.2 | 224.3 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,549.0 | 2,000.0 | 1.77× faster |
| copy | 1,024 elements | 431.2 | 242.7 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,599.5 | 899.0 | 1.78× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,600.0 | 1.78× faster |
| Output reuse: log2 | 8 × 3, float64 | 337.5 | 189.2 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,249.5 | 700.0 | 1.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,499.5 | 1,400.0 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.1 | 138.9 | 1.79× faster |
| radians | 3 elements | 210.5 | 117.8 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,899.8 | 2,180.4 | 1.79× faster |
| float64 | scalar 1,024 | 125.1 | 69.8 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 516.0 | 287.8 | 1.79× faster |
| integer operator.less | 1,024 elements, int64 | 380.9 | 212.1 | 1.80× faster |
| Output reuse: sqrt | 8 × 3, float64 | 277.9 | 154.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,599.0 | 2,000.0 | 1.80× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,399.0 | 8,000.0 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| Output reuse: greater | 512 × 3, float64 | 537.9 | 298.8 | 1.80× faster |
| Arguments: take clip | 512 × 3, float64 | 1,617.6 | 898.1 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,699.9 | 940.0 | 1.81× faster |
| copy | 3 elements | 272.2 | 150.5 | 1.81× faster |
| squeeze | 1 × 16 × 64 | 217.3 | 120.1 | 1.81× faster |
| Arguments: bincount weights | 512 elements | 952.7 | 526.0 | 1.81× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,999.0 | 8,249.5 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,549.5 | 4,699.0 | 1.82× faster |
| arcsin | 1,024 elements | 3,780.2 | 2,077.5 | 1.82× faster |
| diagonal | 1 × 3 | 458.1 | 251.7 | 1.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,549.0 | 1,400.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,099.0 | 2,800.0 | 1.82× faster |
| integer add | 3 elements, int64 | 214.3 | 117.6 | 1.82× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D vector component-wise multiplication | pre-existing rows | 248.2 | 136.0 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,400.0 | 4,600.0 | 1.83× faster |
| 2D vector addition | pre-existing rows | 257.8 | 141.1 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 527.9 | 288.9 | 1.83× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,249.5 | 6,699.0 | 1.83× faster |
| arcsin | 3 elements | 236.3 | 129.1 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: cos | 8 × 3, float64 | 347.4 | 189.3 | 1.84× faster |
| Output reuse: log | 8 × 3, float64 | 347.3 | 189.2 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,449.5 | 4,600.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,849.5 | 1.84× faster |
| Array method: astype | 3 elements | 188.8 | 102.6 | 1.84× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 3D vector subtraction | pre-existing rows | 251.7 | 136.5 | 1.84× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,800.0 | 5,300.0 | 1.85× faster |
| Output reuse: vecdot | 8 × 3, float64 | 516.5 | 278.9 | 1.85× faster |
| 3D vector component-wise multiplication | pre-existing rows | 252.7 | 136.3 | 1.85× faster |
| 2D vector subtraction | pre-existing rows | 250.5 | 135.1 | 1.85× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 6,400.0 | 3,449.5 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,299.5 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,299.5 | 700.0 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 903.1 | 486.3 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| floor divide | 3 elements | 226.2 | 121.7 | 1.86× faster |
| Output reuse: negative | 8 × 3, float64 | 277.9 | 149.4 | 1.86× faster |
| Output reuse: trunc | 8 × 3, float64 | 277.9 | 149.4 | 1.86× faster |
| Array method: min | 1,024 elements | 407.6 | 219.0 | 1.86× faster |
| Output reuse: invert | 8 × 3, int64 | 278.1 | 149.4 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 537.9 | 288.9 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 537.9 | 288.9 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,359.9 | 729.9 | 1.86× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,295.1 | 694.7 | 1.86× faster |
| frombuffer | 3 elements | 220.3 | 118.1 | 1.87× faster |
| fmin.different | 1,024 elements | 392.3 | 210.3 | 1.87× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,799.5 | 1,500.0 | 1.87× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 314.5 | 168.5 | 1.87× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 749.5 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,599.0 | 4,600.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,850.0 | 5,799.0 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,499.0 | 800.0 | 1.87× faster |
| random.uniform | 1,024 elements | 4,510.3 | 2,405.8 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 747.0 | 398.4 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 747.1 | 398.4 | 1.88× faster |
| right shift | 3 elements | 219.3 | 116.7 | 1.88× faster |
| divide | 3 elements | 211.7 | 112.6 | 1.88× faster |
| size | 1,024 elements | 173.5 | 92.2 | 1.88× faster |
| true divide | 3 elements | 215.5 | 114.5 | 1.88× faster |
| iterable | 3 elements | 113.6 | 60.3 | 1.88× faster |
| frombuffer | 1,024 elements | 221.8 | 117.6 | 1.89× faster |
| Output reuse: tan | 8 × 3, float64 | 357.2 | 189.3 | 1.89× faster |
| rint | 1,024 elements | 351.9 | 186.4 | 1.89× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 506.1 | 268.0 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 357.3 | 189.2 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,800.0 | 1.89× faster |
| Output reuse: sign | 512 × 3, float64 | 846.7 | 448.2 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,397.0 | 5,498.0 | 1.89× faster |
| integer add | 1,024 elements, int64 | 432.1 | 228.4 | 1.89× faster |
| Output reuse: abs | 8 × 3, float64 | 282.8 | 149.4 | 1.89× faster |
| Output reuse: sinh | 8 × 3, float64 | 397.0 | 209.2 | 1.90× faster |
| unique: return counts | 512 elements | 6,224.6 | 3,279.8 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,499.0 | 5,000.0 | 1.90× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,449.5 | 5,500.0 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,899.0 | 999.5 | 1.90× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 1,000.0 | 1.90× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,558.4 | 7,641.4 | 1.91× faster |
| rint | 3 elements | 204.4 | 107.2 | 1.91× faster |
| fmin | 3 elements | 251.2 | 131.6 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,497.0 | 5,499.0 | 1.91× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,499.5 | 5,499.5 | 1.91× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 883.2 | 461.4 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,299.0 | 1,200.0 | 1.92× faster |
| arctan2 | 3 elements | 232.1 | 121.1 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,299.0 | 1,199.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,299.0 | 1,199.0 | 1.92× faster |
| Output reuse: clip | 512 × 3, float64 | 1,568.7 | 816.8 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,698.0 | 5,048.5 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,699.0 | 6,599.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 287.8 | 149.4 | 1.93× faster |
| Output reuse: exp | 512 × 3, float64 | 3,944.4 | 2,046.9 | 1.93× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,349.5 | 700.0 | 1.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,450.0 | 750.0 | 1.93× faster |
| arctan | 3 elements | 205.4 | 106.2 | 1.93× faster |
| concatenate | 3 elements | 342.1 | 176.8 | 1.93× faster |
| exp | 3 elements | 235.3 | 121.6 | 1.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| integer multiply | 3 elements, int64 | 218.6 | 112.8 | 1.94× faster |
| integer power | 1,024 elements, int64 | 1,246.5 | 642.7 | 1.94× faster |
| integer subtract | 3 elements, int64 | 218.7 | 112.7 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,298.0 | 5,299.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,499.0 | 1,800.0 | 1.94× faster |
| Arguments: reshape copy | 512 × 3, float64 | 908.1 | 466.5 | 1.95× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 367.2 | 188.5 | 1.95× faster |
| subtract | 1,024 elements | 412.9 | 211.9 | 1.95× faster |
| logical not | 1,024 elements | 673.5 | 345.3 | 1.95× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,949.5 | 999.0 | 1.95× faster |
| abs | 1,024 elements | 353.9 | 181.2 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,349.5 | 1,200.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,698.0 | 4,949.0 | 1.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,799.5 | 5,000.0 | 1.96× faster |
| operator.divmod | 3 elements | 516.9 | 263.5 | 1.96× faster |
| isnan | 3 elements | 206.4 | 105.2 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,749.5 | 1,400.0 | 1.96× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,749.5 | 1,399.0 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 577.7 | 293.8 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,949.0 | 1,499.5 | 1.97× faster |
| integer operator.power | 1,024 elements, int64 | 1,269.9 | 645.6 | 1.97× faster |
| log | 3 elements | 208.4 | 105.7 | 1.97× faster |
| logical and | 1,024 elements | 692.6 | 350.6 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,998.0 | 4,549.0 | 1.98× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,260.3 | 635.1 | 1.98× faster |
| exp | 1,024 elements | 3,081.4 | 1,552.7 | 1.98× faster |
| isinf | 3 elements | 206.9 | 104.2 | 1.99× faster |
| logical or | 3 elements | 223.5 | 112.5 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,255.3 | 3,147.5 | 1.99× faster |
| Output reuse: log10 | 8 × 3, float64 | 377.2 | 189.3 | 1.99× faster |
| Output reuse: power | 512 × 3, float64 | 8,615.9 | 4,322.9 | 1.99× faster |
| negative | 1,024 elements | 355.3 | 178.2 | 1.99× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 377.4 | 189.2 | 1.99× faster |
| isfinite | 3 elements | 206.9 | 103.7 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,199.0 | 1,100.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,599.0 | 1,300.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 396.9 | 198.5 | 2.00× faster |
| where(condition): 1d | 512 elements | 999.9 | 500.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 900.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 900.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 416.8 | 208.4 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,698.0 | 4,848.5 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 517.9 | 258.9 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,999.5 | 999.5 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 1,199.5 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,999.5 | 999.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 999.0 | 2.00× faster |
| maximum | 3 elements | 204.4 | 101.3 | 2.02× faster |
| logical or | 1,024 elements | 681.7 | 337.8 | 2.02× faster |
| Output reuse: sin | 8 × 3, float64 | 362.2 | 179.3 | 2.02× faster |
| integer operator.add | 1,024 elements, int64 | 450.0 | 222.5 | 2.02× faster |
| left shift | 3 elements | 219.4 | 108.4 | 2.02× faster |
| empty like | 1,024 elements | 199.7 | 98.6 | 2.03× faster |
| minimum | 3 elements | 212.1 | 104.5 | 2.03× faster |
| absolute | 1,024 elements | 367.6 | 180.7 | 2.03× faster |
| integer floor divide | 3 elements, int64 | 218.8 | 107.5 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,536.2 | 1,734.9 | 2.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,449.5 | 6,099.0 | 2.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,449.5 | 1,199.5 | 2.04× faster |
| hypot | 3 elements | 221.7 | 108.4 | 2.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,049.5 | 5,399.0 | 2.05× faster |
| integer negative | 1,024 elements, int64 | 352.2 | 172.0 | 2.05× faster |
| expm1 | 1,024 elements | 3,456.3 | 1,687.8 | 2.05× faster |
| integer pow | 3 elements, int64 | 217.5 | 106.2 | 2.05× faster |
| isscalar | 3 elements | 455.6 | 222.3 | 2.05× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,049.5 | 1,000.0 | 2.05× faster |
| integer not equal | 1,024 elements, int64 | 427.3 | 208.3 | 2.05× faster |
| integer divide | 1,024 elements, int64 | 1,087.5 | 529.8 | 2.05× faster |
| trunc | 1,024 elements | 400.3 | 194.9 | 2.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,449.5 | 4,599.5 | 2.05× faster |
| bitwise or | 3 elements | 218.2 | 106.2 | 2.05× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,850.0 | 900.0 | 2.06× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,069.9 | 520.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,149.0 | 2,500.0 | 2.06× faster |
| log1p | 1,024 elements | 4,441.7 | 2,151.3 | 2.06× faster |
| integer power | 3 elements, int64 | 219.5 | 106.3 | 2.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,099.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| integer not equal | 3 elements, int64 | 221.0 | 106.9 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,969.9 | 952.7 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,499.0 | 2.07× faster |
| right shift | 1,024 elements | 481.7 | 232.7 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,449.5 | 700.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,899.0 | 1,400.0 | 2.07× faster |
| integer true divide | 1,024 elements, int64 | 1,099.2 | 530.2 | 2.07× faster |
| bitwise and | 3 elements | 219.9 | 106.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,699.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| logical and | 3 elements | 222.8 | 107.1 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,499.0 | 1,200.0 | 2.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,199.0 | 2.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.1 | 105.0 | 2.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 920.0 | 439.9 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,099.0 | 4,349.5 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,799.0 | 4,199.0 | 2.10× faster |
| sign | 1,024 elements | 657.3 | 313.3 | 2.10× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,999.0 | 8,099.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,199.0 | 2,000.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,199.0 | 1,999.5 | 2.10× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 949.5 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,899.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,899.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,899.0 | 900.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,899.5 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,899.5 | 900.0 | 2.11× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.7 | 298.8 | 2.11× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,599.0 | 1,699.5 | 2.12× faster |
| integer operator.negative | 1,024 elements, int64 | 361.8 | 170.8 | 2.12× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,120.9 | 527.9 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| ceil | 1,024 elements | 362.0 | 170.1 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| integer mod | 3 elements, int64 | 220.7 | 103.2 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,999.0 | 1,400.0 | 2.14× faster |
| integer remainder | 3 elements, int64 | 220.7 | 103.0 | 2.14× faster |
| left shift | 1,024 elements | 464.9 | 216.9 | 2.14× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,512.1 | 2,101.6 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,349.5 | 4,350.0 | 2.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,149.5 | 1,000.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,249.5 | 4,300.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,249.0 | 4,299.0 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,098.0 | 3,299.0 | 2.15× faster |
| logical xor | 3 elements | 220.3 | 102.3 | 2.15× faster |
| isscalar | 1,024 elements | 462.6 | 214.8 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 650.0 | 2.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,799.0 | 1,299.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,299.5 | 2.15× faster |
| sin | 3 elements | 211.6 | 98.2 | 2.15× faster |
| integer operator.multiply | 3 elements, int64 | 240.8 | 111.7 | 2.16× faster |
| 3D vector component-wise division | pre-existing rows | 248.6 | 115.2 | 2.16× faster |
| cos | 3 elements | 212.1 | 98.2 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,599.0 | 4,900.0 | 2.16× faster |
| integer less | 3 elements, int64 | 217.5 | 100.5 | 2.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,599.0 | 1,200.0 | 2.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,985.2 | 2,300.9 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| ndim | 3 elements | 161.0 | 74.3 | 2.17× faster |
| integer operator.add | 3 elements, int64 | 247.3 | 114.1 | 2.17× faster |
| tan | 3 elements | 211.6 | 97.3 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,700.0 | 1,699.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,399.5 | 1,100.0 | 2.18× faster |
| 2D vector component-wise division | pre-existing rows | 247.2 | 113.3 | 2.18× faster |
| integer equal | 3 elements, int64 | 217.1 | 99.4 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,499.0 | 1,600.0 | 2.19× faster |
| integer operator.subtract | 3 elements, int64 | 240.8 | 110.1 | 2.19× faster |
| arccos | 3 elements | 212.0 | 96.8 | 2.19× faster |
| log1p | 3 elements | 239.3 | 109.2 | 2.19× faster |
| integer less equal | 3 elements, int64 | 220.3 | 100.5 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,998.0 | 4,099.0 | 2.20× faster |
| logical not | 3 elements | 220.9 | 100.6 | 2.20× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,329.8 | 605.4 | 2.20× faster |
| less | 3 elements | 223.4 | 101.7 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,199.0 | 1,000.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,499.0 | 2,500.0 | 2.20× faster |
| bitwise invert | 3 elements | 203.7 | 92.6 | 2.20× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,199.5 | 999.5 | 2.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 999.5 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,199.0 | 999.0 | 2.20× faster |
| integer negative | 3 elements, int64 | 199.3 | 90.4 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,299.0 | 8,299.5 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,199.0 | 1,450.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,649.5 | 1,199.5 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,199.0 | 1,899.5 | 2.21× faster |
| operator.right shift | 1,024 elements | 516.9 | 233.8 | 2.21× faster |
| integer operator.greater | 3 elements, int64 | 237.9 | 107.6 | 2.21× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 416.8 | 188.5 | 2.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 949.5 | 2.21× faster |
| bitwise not | 3 elements | 206.5 | 93.3 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,099.0 | 1,400.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,099.5 | 1,400.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,100.0 | 1,400.0 | 2.21× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 406.9 | 183.6 | 2.22× faster |
| integer minimum | 3 elements, int64 | 220.1 | 99.3 | 2.22× faster |
| interp.periodic | 1,024 elements | 24,577.1 | 11,084.5 | 2.22× faster |
| operator.right shift | 3 elements | 243.9 | 110.0 | 2.22× faster |
| integer positive | 3 elements, int64 | 199.5 | 89.9 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 224.7 | 101.2 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,999.0 | 900.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,999.0 | 900.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,999.0 | 1,349.5 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 899.5 | 2.22× faster |
| not equal | 3 elements | 223.8 | 100.6 | 2.22× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 883.3 | 396.9 | 2.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,449.5 | 1,100.0 | 2.23× faster |
| invert | 3 elements | 215.8 | 96.9 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 237.2 | 106.5 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,599.0 | 4,749.5 | 2.23× faster |
| operator.floordiv | 3 elements | 234.1 | 104.9 | 2.23× faster |
| operator.left shift | 3 elements | 244.2 | 109.3 | 2.23× faster |
| less equal | 3 elements | 225.6 | 100.9 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 940.0 | 420.0 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,298.0 | 4,599.0 | 2.24× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 7,400.0 | 3,300.0 | 2.24× faster |
| column stack | 1,024 elements | 1,614.6 | 719.7 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,549.5 | 4,700.0 | 2.24× faster |
| bool | scalar 1,024 | 163.5 | 72.8 | 2.25× faster |
| Array method: max | 1,024 elements | 439.6 | 195.7 | 2.25× faster |
| integer operator.power | 3 elements, int64 | 237.7 | 105.8 | 2.25× faster |
| integer greater | 3 elements, int64 | 223.0 | 99.2 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,799.0 | 800.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,699.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,599.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,599.0 | 1,600.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,699.5 | 1,200.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,249.5 | 999.5 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,787.0 | 794.0 | 2.25× faster |
| operator.xor | 3 elements | 240.6 | 106.9 | 2.25× faster |
| integer maximum | 3 elements, int64 | 219.9 | 97.7 | 2.25× faster |
| sign | 3 elements | 208.7 | 92.7 | 2.25× faster |
| equal | 3 elements | 216.8 | 96.1 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,299.0 | 1,900.0 | 2.26× faster |
| greater | 3 elements | 222.9 | 98.5 | 2.26× faster |
| integer divmod | 3 elements, int64 | 529.6 | 233.9 | 2.26× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,399.0 | 1,500.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,399.0 | 1,500.0 | 2.27× faster |
| integer operator.bitwise or | 3 elements, int64 | 240.1 | 105.8 | 2.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,499.5 | 5,049.5 | 2.28× faster |
| operator.left shift | 1,024 elements | 489.7 | 214.4 | 2.28× faster |
| integer positive | 1,024 elements, int64 | 393.1 | 171.6 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,499.0 | 2,400.0 | 2.29× faster |
| sum method: out | 8 × 4 × 3, float64 | 894.9 | 389.9 | 2.30× faster |
| bool | scalar 3 | 165.0 | 71.8 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 999.9 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,299.0 | 999.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,299.5 | 999.0 | 2.30× faster |
| integer absolute | 3 elements, int64 | 200.3 | 87.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 999.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,049.5 | 4,799.0 | 2.30× faster |
| integer abs | 3 elements, int64 | 200.2 | 86.9 | 2.30× faster |
| negative | 3 elements | 195.3 | 84.7 | 2.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,598.5 | 8,499.5 | 2.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,999.0 | 1,300.0 | 2.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,999.5 | 1,300.0 | 2.31× faster |
| sqrt | 3 elements | 202.2 | 87.6 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,850.0 | 4,700.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,699.0 | 1,600.0 | 2.31× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,199.5 | 949.5 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 394.9 | 170.4 | 2.32× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,549.5 | 1,100.0 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 395.7 | 170.5 | 2.32× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,449.5 | 4,499.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,249.0 | 4,399.5 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,377.8 | 4,024.1 | 2.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,099.5 | 900.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,386.7 | 1,022.1 | 2.34× faster |
| integer operator.remainder | 3 elements, int64 | 237.9 | 101.6 | 2.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,699.0 | 1,149.5 | 2.35× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,799.0 | 4,599.0 | 2.35× faster |
| tan | 1,024 elements | 4,200.4 | 1,788.8 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,299.0 | 1,400.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,399.5 | 2.36× faster |
| arccos | 1,024 elements | 4,063.7 | 1,721.2 | 2.36× faster |
| hypot | 1,024 elements | 3,543.0 | 1,499.2 | 2.36× faster |
| transpose | 1 × 3 | 269.7 | 114.1 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,599.0 | 1,099.0 | 2.36× faster |
| reshape | 1,024 elements | 470.5 | 198.9 | 2.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,549.5 | 1,500.0 | 2.37× faster |
| 2D vector absolute value | pre-existing rows | 210.9 | 89.1 | 2.37× faster |
| result type | 1,024 elements | 152.3 | 64.3 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,398.0 | 2,700.0 | 2.37× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| integer operator.less | 3 elements, int64 | 239.5 | 100.9 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,899.0 | 800.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,899.5 | 800.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,899.5 | 800.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 799.9 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,697.0 | 4,499.0 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,499.0 | 1,049.5 | 2.38× faster |
| integer operator.greater equal | 3 elements, int64 | 242.1 | 101.6 | 2.38× faster |
| result type | 3 elements | 152.8 | 64.1 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,299.5 | 2.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,099.0 | 1,299.0 | 2.39× faster |
| Output reuse: round | 8 × 3, float64 | 665.5 | 278.9 | 2.39× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,149.5 | 900.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,799.0 | 4,100.0 | 2.39× faster |
| abs | 3 elements | 210.0 | 87.8 | 2.39× faster |
| invert | 1,024 elements | 395.5 | 165.3 | 2.39× faster |
| integer operator.less equal | 3 elements, int64 | 240.1 | 100.3 | 2.39× faster |
| integer operator.equal | 3 elements, int64 | 241.2 | 100.7 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 211.9 | 88.4 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,250.0 | 2.40× faster |
| integer operator.not equal | 3 elements, int64 | 223.5 | 93.1 | 2.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,399.0 | 999.0 | 2.40× faster |
| unravel index | 3 elements | 478.0 | 198.9 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,099.0 | 1,700.0 | 2.41× faster |
| absolute | 3 elements | 210.5 | 87.3 | 2.41× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.negative | 3 elements, int64 | 211.5 | 87.5 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 916.4 | 378.5 | 2.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,299.0 | 949.5 | 2.42× faster |
| Output reuse: remainder | 8 × 3, float64 | 555.7 | 229.1 | 2.43× faster |
| copysign | 1,024 elements | 680.9 | 280.6 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,399.0 | 1,400.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,497.5 | 3,499.0 | 2.43× faster |
| divmod | 1,024 elements | 4,282.3 | 1,761.1 | 2.43× faster |
| size | 3 elements | 189.4 | 77.8 | 2.43× faster |
| vstack | 1,024 elements | 1,492.1 | 612.6 | 2.44× faster |
| bitwise invert | 1,024 elements | 416.8 | 171.1 | 2.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,320.8 | 951.2 | 2.44× faster |
| bitwise not | 1,024 elements | 418.3 | 171.4 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,547.5 | 3,499.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,199.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,199.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,199.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,199.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,199.5 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| positive | 3 elements | 219.8 | 89.9 | 2.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,299.5 | 1,349.5 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,199.5 | 899.5 | 2.45× faster |
| log | 1,024 elements | 3,264.8 | 1,334.3 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 410.8 | 167.6 | 2.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,699.0 | 1,100.0 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,099.5 | 2.46× faster |
| 2D vector unary plus | pre-existing rows | 228.1 | 92.8 | 2.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 412.8 | 167.8 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,199.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,199.5 | 1,299.5 | 2.46× faster |
| 3D vector unary plus | pre-existing rows | 220.7 | 89.6 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 216.9 | 88.0 | 2.46× faster |
| greater equal | 3 elements | 239.0 | 96.9 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,199.0 | 1,700.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,398.0 | 3,399.0 | 2.47× faster |
| Output reuse: power | 8 × 3, float64 | 615.3 | 249.0 | 2.47× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,349.5 | 949.5 | 2.47× faster |
| arange | 3 elements | 239.6 | 96.7 | 2.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,500.0 | 2.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,200.0 | 2,500.0 | 2.48× faster |
| integer operator.invert | 3 elements, int64 | 217.3 | 87.4 | 2.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,949.0 | 4,800.0 | 2.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,999.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,999.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,999.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,999.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,999.0 | 1,200.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,999.5 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,999.5 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,999.5 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,999.5 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,249.5 | 900.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,499.5 | 1,400.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,498.0 | 3,799.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 8,998.0 | 3,599.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,999.0 | 799.5 | 2.50× faster |
| shape | 1,024 elements | 179.9 | 71.8 | 2.51× faster |
| Arguments: reshape copy | 8 × 3, float64 | 684.7 | 272.9 | 2.51× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,400.0 | 2,150.0 | 2.51× faster |
| ceil | 3 elements | 209.0 | 83.2 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,298.0 | 3,699.0 | 2.51× faster |
| integer operator.invert | 1,024 elements, int64 | 409.3 | 162.6 | 2.52× faster |
| floor | 3 elements | 209.1 | 83.0 | 2.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,299.0 | 2,499.5 | 2.52× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,947.5 | 3,549.5 | 2.52× faster |
| Array method: min | 3 elements | 322.3 | 127.8 | 2.52× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,585.8 | 1,419.4 | 2.53× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,329.8 | 526.0 | 2.53× faster |
| Array method: prod | 3 elements | 381.8 | 151.0 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 749.5 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,498.0 | 3,349.5 | 2.54× faster |
| Array method: max | 3 elements | 349.9 | 137.9 | 2.54× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,299.5 | 1,300.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,849.0 | 2,300.0 | 2.54× faster |
| round.decimals | 3 elements | 1,393.2 | 547.3 | 2.55× faster |
| integer operator.absolute | 3 elements, int64 | 215.9 | 84.8 | 2.55× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,448.0 | 3,699.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,299.0 | 900.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,299.0 | 900.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,299.0 | 900.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,299.0 | 900.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,299.0 | 900.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,299.0 | 900.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,299.0 | 900.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,299.5 | 900.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,299.5 | 899.0 | 2.56× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,699.0 | 5,349.5 | 2.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,999.0 | 3,900.0 | 2.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,562.7 | 1,389.4 | 2.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,599.0 | 1,400.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,599.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 2,100.0 | 2.57× faster |
| log2 | 1,024 elements | 3,393.4 | 1,319.4 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,399.0 | 2,099.0 | 2.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,048.5 | 2,349.5 | 2.57× faster |
| unravel index | 1,024 elements | 1,715.2 | 665.9 | 2.58× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 664.9 | 258.0 | 2.58× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 980.0 | 379.9 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| array equal | 1,024 elements | 914.7 | 353.9 | 2.58× faster |
| around.decimals | 3 elements | 1,370.7 | 529.4 | 2.59× faster |
| Array method: any | 3 elements | 602.1 | 232.3 | 2.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 999.9 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,599.0 | 999.5 | 2.60× faster |
| searchsorted | 1,024 elements | 8,307.2 | 3,194.6 | 2.60× faster |
| diag | 32 elements | 885.7 | 340.4 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 3,539.8 | 1,360.0 | 2.60× faster |
| shape | 3 elements | 157.0 | 60.3 | 2.60× faster |
| Output reuse: fmax | 8 × 3, float64 | 466.9 | 179.3 | 2.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 466.9 | 179.3 | 2.60× faster |
| diag | 3 elements | 669.9 | 257.2 | 2.60× faster |
| column stack | 3 elements | 1,067.8 | 409.9 | 2.61× faster |
| eye | 32 × 32 | 847.1 | 324.7 | 2.61× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,589.5 | 2,525.6 | 2.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,349.0 | 900.0 | 2.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,349.5 | 900.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,399.0 | 1,300.0 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,399.5 | 1,300.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,599.0 | 5,199.5 | 2.62× faster |
| full | 1,024 elements | 626.5 | 239.1 | 2.62× faster |
| int64 | scalar 3 | 186.9 | 71.3 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 962.6 | 367.2 | 2.62× faster |
| Arguments: ones like shape | 512 × 3, float64 | 962.6 | 367.2 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,099.0 | 800.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,099.0 | 800.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,150.0 | 1,200.0 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 471.8 | 179.3 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,000.0 | 3,799.5 | 2.63× faster |
| vstack | 3 elements | 1,109.6 | 421.3 | 2.63× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,359.6 | 516.0 | 2.63× faster |
| Arguments: tobytes order | 512 × 3, float64 | 823.7 | 312.6 | 2.63× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,902.7 | 1,101.5 | 2.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,899.0 | 1,099.0 | 2.64× faster |
| 3D vector negation | pre-existing rows | 231.2 | 87.6 | 2.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,599.0 | 2,500.0 | 2.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,299.5 | 1,249.5 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,699.0 | 1,400.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,699.0 | 1,400.0 | 2.64× faster |
| arctan2 | 1,024 elements | 7,264.3 | 2,745.6 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,649.5 | 1,000.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,399.0 | 5,049.5 | 2.65× faster |
| repeat | 1,024 elements | 1,711.7 | 645.0 | 2.65× faster |
| Arguments: unique equal nan | 512 elements | 5,904.7 | 2,223.0 | 2.66× faster |
| sin out | 512 elements | 1,939.8 | 729.9 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,899.0 | 4,099.5 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,297.0 | 4,999.0 | 2.66× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 246.7 | 92.7 | 2.66× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,729.9 | 650.0 | 2.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,399.0 | 900.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,399.5 | 900.0 | 2.67× faster |
| cos | 1,024 elements | 4,099.0 | 1,537.4 | 2.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,400.0 | 900.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,084.9 | 779.9 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,749.0 | 1,400.0 | 2.68× faster |
| 2D vector negation | pre-existing rows | 232.2 | 86.7 | 2.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,898.0 | 2,200.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,899.0 | 2,200.0 | 2.68× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,549.5 | 949.5 | 2.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,149.5 | 800.0 | 2.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,499.0 | 1,300.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,499.0 | 1,300.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,499.0 | 1,300.0 | 2.69× faster |
| Output reuse: left shift | 512 × 3, int64 | 697.2 | 259.0 | 2.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,589.9 | 590.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,699.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,699.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| eye | 2 × 2 | 624.0 | 231.1 | 2.70× faster |
| squeeze | 1 × 3 | 208.9 | 77.3 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,249.5 | 1,200.0 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,249.5 | 1,200.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,997.0 | 4,799.0 | 2.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,854.9 | 684.9 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,799.0 | 1,400.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,099.9 | 405.0 | 2.72× faster |
| Output reuse: hypot | 8 × 3, float64 | 541.4 | 199.2 | 2.72× faster |
| Output reuse: logical not | 512 × 3, float64 | 826.7 | 303.8 | 2.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,449.5 | 900.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,999.5 | 1,100.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,497.5 | 3,849.5 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 5,000.3 | 1,832.7 | 2.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,609.9 | 589.9 | 2.73× faster |
| nonzero | 3 elements | 385.3 | 141.1 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,297.2 | 3,037.9 | 2.73× faster |
| transpose | 16 × 64 | 313.5 | 114.6 | 2.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,062.8 | 388.4 | 2.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,889.9 | 690.0 | 2.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,199.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,199.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,199.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,199.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,199.5 | 800.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,199.5 | 800.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,499.0 | 2,000.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,199.5 | 799.5 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,199.0 | 799.0 | 2.75× faster |
| Output reuse: sum | 512 × 3, float64 | 4,059.0 | 1,474.2 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 799.0 | 2.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,799.0 | 6,099.5 | 2.75× faster |
| Output reuse: positive | 512 × 3, float64 | 715.2 | 259.0 | 2.76× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,899.0 | 1,049.5 | 2.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,964.9 | 710.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,599.0 | 1,300.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,599.0 | 1,300.0 | 2.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| fliplr | 1,024 elements | 245.7 | 88.7 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,599.0 | 1,299.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,599.0 | 1,299.0 | 2.77× faster |
| sin | 1,024 elements | 3,850.2 | 1,387.7 | 2.77× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,499.0 | 900.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,875.6 | 674.8 | 2.78× faster |
| Output reuse: minimum | 8 × 3, float64 | 471.8 | 169.3 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,799.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,799.0 | 1,000.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,598.0 | 1,999.0 | 2.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,249.5 | 800.0 | 2.81× faster |
| reshape | 3 elements | 505.9 | 179.9 | 2.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,099.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,099.0 | 1,100.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,099.0 | 1,100.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,099.5 | 1,100.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,099.5 | 1,100.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,099.5 | 1,100.0 | 2.82× faster |
| array equiv | 1,024 elements | 1,226.2 | 435.1 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,397.0 | 4,398.5 | 2.82× faster |
| full like | 1,024 elements | 733.1 | 260.0 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 536.4 | 189.2 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,399.5 | 1,199.0 | 2.84× faster |
| Arguments: take clip | 8 × 3, float64 | 704.6 | 248.1 | 2.84× faster |
| Output reuse: not equal | 8 × 3, float64 | 466.9 | 164.3 | 2.84× faster |
| random.randint | 1,024 elements | 7,837.9 | 2,757.5 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,699.0 | 1,300.0 | 2.85× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 456.9 | 159.4 | 2.87× faster |
| Output reuse: right shift | 8 × 3, int64 | 456.9 | 159.4 | 2.87× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,459.4 | 2,251.1 | 2.87× faster |
| sinh | 1,024 elements | 5,851.3 | 2,038.2 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,299.0 | 800.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,299.0 | 800.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,299.0 | 800.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,299.0 | 800.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,299.0 | 800.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,299.0 | 800.0 | 2.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,299.0 | 800.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,299.0 | 800.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,299.5 | 800.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,299.5 | 800.0 | 2.87× faster |
| Output reuse: maximum | 8 × 3, float64 | 486.7 | 169.3 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 799.5 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,299.0 | 799.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,299.0 | 799.0 | 2.88× faster |
| Arguments: take wrap | 8 × 3, float64 | 714.5 | 248.1 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 7,500.0 | 2,600.0 | 2.88× faster |
| sort | 3 elements, non-monotonic | 494.5 | 171.0 | 2.89× faster |
| normalize | 1,024 elements | 1,588.0 | 548.4 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,297.5 | 3,899.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,950.0 | 2,049.5 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,199.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,199.0 | 1,100.0 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,199.5 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,499.0 | 1,200.0 | 2.92× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,575.8 | 1,225.2 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,299.0 | 2,499.0 | 2.92× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,714.8 | 4,684.1 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 466.9 | 159.3 | 2.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,499.0 | 849.5 | 2.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,347.0 | 3,849.0 | 2.95× faster |
| Output reuse: stack | 8 × 3, float64 | 1,440.4 | 488.0 | 2.95× faster |
| Array method: sum | 1,024 elements | 462.5 | 156.3 | 2.96× faster |
| Output reuse: equal | 8 × 3, float64 | 471.8 | 159.4 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,699.0 | 1,249.5 | 2.96× faster |
| ones | 1,024 elements | 687.7 | 231.1 | 2.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,964.8 | 659.9 | 2.98× faster |
| count nonzero | 3 elements | 201.9 | 67.8 | 2.98× faster |
| trace | 1 × 3 | 633.0 | 211.8 | 2.99× faster |
| Output reuse: less | 8 × 3, float64 | 476.8 | 159.4 | 2.99× faster |
| Output reuse: less equal | 8 × 3, float64 | 476.8 | 159.4 | 2.99× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,999.0 | 1,000.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,999.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,299.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,599.0 | 1,200.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,599.0 | 1,200.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,999.5 | 1,000.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,299.5 | 1,100.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,299.5 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,399.0 | 799.0 | 3.00× faster |
| Output reuse: clip | 8 × 3, float64 | 1,231.8 | 408.4 | 3.02× faster |
| Output reuse: greater | 8 × 3, float64 | 481.8 | 159.4 | 3.02× faster |
| outer | 1,024 elements | 6,041.2 | 1,992.8 | 3.03× faster |
| Arguments: index range | 512 × 3, float64 | 16,374.4 | 5,398.6 | 3.03× faster |
| Arguments: interp period | 512 elements | 8,048.3 | 2,649.7 | 3.04× faster |
| int64 | scalar 1,024 | 183.4 | 60.3 | 3.04× faster |
| stack | 1,024 elements | 1,590.3 | 522.8 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,349.5 | 1,100.0 | 3.04× faster |
| arange | 1,024 elements | 527.2 | 173.1 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,499.0 | 1,800.0 | 3.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 326.9 | 106.8 | 3.06× faster |
| array equal | 3 elements | 721.3 | 235.3 | 3.07× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,126.4 | 367.2 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,299.0 | 1,400.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,299.0 | 1,399.5 | 3.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,611.0 | 523.4 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,699.0 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,699.0 | 1,200.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,699.5 | 1,200.0 | 3.08× faster |
| array equiv | 3 elements | 965.0 | 313.0 | 3.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,399.0 | 1,100.0 | 3.09× faster |
| fliplr | 3 elements | 274.1 | 88.7 | 3.09× faster |
| positive | 1,024 elements | 547.6 | 177.2 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,599.0 | 4,400.0 | 3.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,399.0 | 1,099.0 | 3.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,899.0 | 1,900.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,899.0 | 1,900.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,899.0 | 1,900.0 | 3.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,799.5 | 900.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,799.5 | 899.0 | 3.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,799.5 | 2,500.0 | 3.12× faster |
| divmod | 3 elements | 530.2 | 169.8 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,499.0 | 800.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,499.0 | 800.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,499.0 | 800.0 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,499.5 | 800.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,499.0 | 799.5 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,297.0 | 4,249.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,449.0 | 1,100.0 | 3.14× faster |
| in-place mod | 1,024 elements | 2,183.0 | 695.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 699.5 | 3.15× faster |
| all | 1,024 elements | 1,167.9 | 370.6 | 3.15× faster |
| nanmin | 1,024 elements, finite/NaN | 1,648.4 | 521.4 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,648.5 | 2,100.0 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,200.0 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,109.9 | 350.0 | 3.17× faster |
| Output reuse: right shift | 512 × 3, int64 | 821.8 | 259.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,699.0 | 4,000.0 | 3.17× faster |
| random.rand | 3 elements | 358.1 | 112.7 | 3.18× faster |
| frombuffer.offset | 3 elements | 416.7 | 131.1 | 3.18× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,045.9 | 328.7 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,097.0 | 4,099.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,199.0 | 1,000.0 | 3.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,599.0 | 1,749.5 | 3.20× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,845.8 | 575.6 | 3.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,549.5 | 1,100.0 | 3.23× faster |
| Output reuse: std | 512 × 3, float64 | 13,402.0 | 4,143.6 | 3.23× faster |
| broadcast shapes | 1,024 elements | 772.6 | 238.8 | 3.24× faster |
| Array method: any | 1,024 elements | 732.2 | 226.3 | 3.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,899.0 | 1,200.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,899.0 | 1,200.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,899.5 | 1,200.0 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 16,138.0 | 4,963.5 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,899.0 | 1,199.0 | 3.25× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,083.9 | 1,255.1 | 3.25× faster |
| isneginf | 1,024 elements | 998.4 | 306.6 | 3.26× faster |
| Arguments: index range | 8 × 3, float64 | 1,260.4 | 387.0 | 3.26× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,599.0 | 1,100.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,599.0 | 1,100.0 | 3.27× faster |
| matmul | 3 elements | 408.5 | 124.8 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,099.5 | 3.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,769.9 | 540.0 | 3.28× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,299.0 | 700.0 | 3.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,299.5 | 700.0 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 426.4 | 129.5 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,598.5 | 1,700.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,599.0 | 1,700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,299.0 | 1,000.0 | 3.30× faster |
| Arguments: searchsorted right | 512 elements | 803.8 | 243.2 | 3.31× faster |
| trace | 32 × 32 | 729.7 | 220.3 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,299.0 | 1,900.0 | 3.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,649.5 | 1,100.0 | 3.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,649.5 | 1,100.0 | 3.32× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,659.8 | 500.0 | 3.32× faster |
| argmax | 1,024 elements | 995.4 | 299.6 | 3.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,999.0 | 900.0 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,999.0 | 1,200.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,999.0 | 1,199.5 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,999.0 | 1,199.0 | 3.34× faster |
| linspace: dtype=float64 | 512 samples | 3,369.7 | 1,009.9 | 3.34× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,051.1 | 1,812.8 | 3.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,348.5 | 1,900.0 | 3.34× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,704.9 | 510.0 | 3.34× faster |
| identity | 32 × 32 | 1,177.3 | 352.1 | 3.34× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 863.4 | 258.1 | 3.35× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 863.4 | 258.0 | 3.35× faster |
| Arguments: index tuple | 8 × 3, float64 | 932.8 | 277.9 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,699.0 | 1,100.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,699.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,398.0 | 2,200.0 | 3.36× faster |
| rollaxis | 1 × 3 | 447.6 | 133.1 | 3.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,749.9 | 519.9 | 3.37× faster |
| Array method: prod | 1,024 elements | 1,413.6 | 419.2 | 3.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,049.0 | 1,200.0 | 3.37× faster |
| Array method: sum | 3 elements | 319.1 | 94.5 | 3.38× faster |
| Arguments: ones like shape | 8 × 3, float64 | 754.3 | 223.3 | 3.38× faster |
| cumprod | 1,024 elements | 3,700.5 | 1,092.6 | 3.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,399.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,399.0 | 1,000.0 | 3.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,869.9 | 550.0 | 3.40× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 744.3 | 218.4 | 3.41× faster |
| Arguments: full like shape | 8 × 3, float64 | 744.3 | 218.3 | 3.41× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 469.6 | 137.0 | 3.43× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 478.1 | 139.3 | 3.43× faster |
| squared distance | 1,024 elements | 1,062.8 | 309.5 | 3.43× faster |
| integer remainder | 1,024 elements, int64 | 1,444.2 | 420.5 | 3.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,099.0 | 900.0 | 3.44× faster |
| 2D vector subtraction | existing row, tuple as right operand | 355.4 | 103.2 | 3.44× faster |
| stack | 3 elements | 1,140.6 | 331.2 | 3.44× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,465.2 | 425.0 | 3.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,449.0 | 1,000.0 | 3.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,598.0 | 4,800.0 | 3.46× faster |
| radians | 1,024 elements | 1,013.9 | 293.1 | 3.46× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,150.5 | 1,488.6 | 3.46× faster |
| intp | scalar 3 | 212.3 | 61.3 | 3.46× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 478.9 | 138.1 | 3.47× faster |
| integer mod | 1,024 elements, int64 | 1,447.7 | 416.8 | 3.47× faster |
| Arguments: searchsorted right | 8 elements | 654.9 | 188.5 | 3.47× faster |
| flatnonzero | 3 elements | 679.9 | 195.4 | 3.48× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 485.3 | 139.1 | 3.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,949.5 | 1,700.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,899.0 | 1,399.0 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,579.9 | 450.0 | 3.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,579.9 | 450.0 | 3.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,449.0 | 4,399.5 | 3.51× faster |
| Output reuse: mean | 512 × 3, float64 | 5,179.6 | 1,474.2 | 3.51× faster |
| intp | scalar 1,024 | 213.8 | 60.8 | 3.52× faster |
| Arguments: fromiter count | 512 Python integers | 6,892.2 | 1,955.0 | 3.53× faster |
| 2D vector addition | indexed row, tuple as left operand | 488.9 | 138.6 | 3.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,999.5 | 1,700.0 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 478.1 | 135.3 | 3.53× faster |
| Arguments: std correction | 512 × 3, float64 | 14,087.0 | 3,979.5 | 3.54× faster |
| diff | 3 elements | 1,206.3 | 340.4 | 3.54× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,548.1 | 436.7 | 3.54× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 704.6 | 198.5 | 3.55× faster |
| moveaxis | 1 × 3 | 1,864.2 | 524.4 | 3.55× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,798.2 | 1,349.6 | 3.56× faster |
| nonzero | 1,024 elements | 1,971.4 | 554.3 | 3.56× faster |
| mod | 1,024 elements | 4,029.6 | 1,132.8 | 3.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,836.0 | 516.1 | 3.56× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,275.6 | 4,009.3 | 3.56× faster |
| ix  | 1,024 elements | 1,532.6 | 430.0 | 3.56× faster |
| log10 | 1,024 elements | 4,920.2 | 1,378.7 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,999.0 | 1,399.0 | 3.57× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 494.3 | 138.1 | 3.58× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,822.8 | 508.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,999.0 | 1,949.5 | 3.59× faster |
| remainder | 1,024 elements | 4,047.7 | 1,127.3 | 3.59× faster |
| broadcast arrays | 1,024 elements | 856.8 | 238.3 | 3.60× faster |
| matmul | 1,024 elements | 738.2 | 205.2 | 3.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,399.0 | 1,499.5 | 3.60× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,827.9 | 1,339.7 | 3.60× faster |
| ones like | 1,024 elements | 875.0 | 242.5 | 3.61× faster |
| 3D vector addition | indexed row, tuple as left operand | 501.1 | 138.7 | 3.61× faster |
| linalg.norm | 1,024 elements | 1,009.7 | 279.1 | 3.62× faster |
| broadcast arrays | 3 elements | 885.7 | 244.7 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,799.0 | 1,049.5 | 3.62× faster |
| meshgrid | two 32-element vectors | 7,121.4 | 1,962.9 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 504.1 | 138.7 | 3.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,999.0 | 1,100.0 | 3.64× faster |
| frombuffer.offset | 1,024 elements | 407.7 | 112.1 | 3.64× faster |
| 2D vector addition | indexed row, tuple as right operand | 492.3 | 135.3 | 3.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,099.0 | 1,400.0 | 3.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,499.9 | 410.0 | 3.66× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 484.1 | 132.2 | 3.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,498.0 | 1,500.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,200.0 | 3.67× faster |
| integer operator.matmul | 3 elements, int64 | 410.8 | 111.9 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,048.5 | 1,100.0 | 3.68× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,289.9 | 349.9 | 3.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,699.0 | 1,000.0 | 3.70× faster |
| fromiter | 1,024 elements | 12,792.7 | 3,456.8 | 3.70× faster |
| linspace: dtype=int64 | 512 samples | 4,039.7 | 1,090.0 | 3.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,819.9 | 490.0 | 3.71× faster |
| vecdot | 3 elements | 349.9 | 94.2 | 3.71× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 495.5 | 133.3 | 3.72× faster |
| ix  | 3 elements | 1,521.4 | 407.7 | 3.73× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,303.0 | 3,557.7 | 3.74× faster |
| deg2rad | 1,024 elements | 1,025.9 | 274.3 | 3.74× faster |
| 3D vector addition | indexed row, tuple as right operand | 509.5 | 136.2 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 508.4 | 135.9 | 3.74× faster |
| 3D vector addition | existing row, tuple as right operand | 393.6 | 105.1 | 3.75× faster |
| ravel multi index | 3 elements | 547.3 | 146.0 | 3.75× faster |
| moveaxis | 16 × 64 | 1,912.1 | 509.9 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 800.0 | 3.75× faster |
| linspace: dtype=bool | 512 samples | 3,659.7 | 974.9 | 3.75× faster |
| where | 3 elements | 442.0 | 117.6 | 3.76× faster |
| identity | 2 × 2 | 951.2 | 253.0 | 3.76× faster |
| diff | 1,024 elements | 1,537.2 | 408.7 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,237.1 | 1,657.3 | 3.76× faster |
| linspace: retstep=True | 512 samples | 3,124.8 | 830.0 | 3.76× faster |
| Output reuse: radians | 512 × 3, float64 | 1,464.2 | 388.5 | 3.77× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,443.6 | 913.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,149.0 | 1,100.0 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,399.0 | 900.0 | 3.78× faster |
| broadcast shapes | 3 elements | 766.6 | 202.9 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,099.0 | 3,199.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,599.0 | 949.5 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 516.6 | 136.2 | 3.79× faster |
| Output reuse: argmax | 8 × 3, float64 | 794.7 | 209.2 | 3.80× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,048.9 | 1,065.8 | 3.80× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 395.4 | 103.7 | 3.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,199.0 | 1,100.0 | 3.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 403.6 | 105.6 | 3.82× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,949.0 | 2,600.0 | 3.83× faster |
| flatnonzero | 1,024 elements | 2,305.3 | 602.1 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,800.0 | 3.83× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 518.1 | 135.1 | 3.83× faster |
| zeros like: dtype=bool | 8 elements | 710.0 | 185.0 | 3.84× faster |
| 2D vector subtraction | existing row, tuple as left operand | 405.7 | 105.1 | 3.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,664.7 | 1,982.1 | 3.87× faster |
| where | 1,024 elements | 995.3 | 256.4 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,398.0 | 1,900.0 | 3.89× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,121.4 | 287.8 | 3.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,549.5 | 2,700.0 | 3.91× faster |
| rollaxis | 16 × 64 | 444.6 | 113.6 | 3.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 405.9 | 103.5 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,529.9 | 390.0 | 3.92× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,192.0 | 303.8 | 3.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 411.9 | 104.9 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| hstack | 1,024 elements | 1,195.9 | 303.8 | 3.94× faster |
| 2D vector addition | existing row, tuple as left operand | 407.1 | 103.0 | 3.95× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,061.8 | 268.0 | 3.96× faster |
| expand dims | 1,024 elements | 1,071.2 | 270.2 | 3.96× faster |
| 3D vector subtraction | existing row, tuple as left operand | 421.7 | 105.6 | 3.99× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,198.5 | 1,300.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,599.0 | 900.0 | 4.00× faster |
| 3D vector addition | existing row, tuple as left operand | 419.2 | 104.6 | 4.01× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 403.1 | 100.5 | 4.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 423.6 | 105.6 | 4.01× faster |
| 3D vector subtraction | existing row, tuple as right operand | 417.0 | 103.9 | 4.01× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,849.0 | 2,700.0 | 4.02× faster |
| take | 3 elements | 627.5 | 155.5 | 4.04× faster |
| repeat | 3 elements | 562.8 | 139.1 | 4.05× faster |
| ptp | 1,024 elements | 1,363.1 | 336.2 | 4.05× faster |
| Array method: all | 3 elements | 554.1 | 136.6 | 4.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 424.7 | 104.0 | 4.08× faster |
| Output reuse: argmin | 8 × 3, float64 | 814.5 | 199.3 | 4.09× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,076.8 | 508.0 | 4.09× faster |
| isposinf | 1,024 elements | 1,256.1 | 306.5 | 4.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,099.0 | 1,000.0 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,099.0 | 1,000.0 | 4.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,099.0 | 1,000.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,099.0 | 999.5 | 4.10× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,479.9 | 360.0 | 4.11× faster |
| zeros like: dtype=float | 8 elements | 700.0 | 170.0 | 4.12× faster |
| 2D vector addition | existing row, tuple as right operand | 439.0 | 106.5 | 4.12× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,231.7 | 298.8 | 4.12× faster |
| Output reuse: var | 512 × 3, float64 | 12,998.6 | 3,147.6 | 4.13× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 417.2 | 101.0 | 4.13× faster |
| interp | 1,024 elements | 2,858.1 | 691.3 | 4.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,899.0 | 700.0 | 4.14× faster |
| unique: return index | 512 elements | 7,339.5 | 1,769.9 | 4.15× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,149.5 | 2,200.0 | 4.16× faster |
| zeros like: dtype=bool | 512 elements | 749.9 | 180.0 | 4.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,867.2 | 5,008.4 | 4.17× faster |
| Output reuse: square | 8 × 3, float64 | 664.9 | 159.3 | 4.17× faster |
| zeros like: dtype=int | 8 elements | 709.9 | 170.0 | 4.18× faster |
| integer divide | 3 elements, int64 | 480.0 | 114.6 | 4.19× faster |
| Output reuse: amax | 512 × 3, float64 | 7,241.3 | 1,723.2 | 4.20× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,697.0 | 2,300.0 | 4.22× faster |
| integer true divide | 3 elements, int64 | 480.7 | 113.9 | 4.22× faster |
| operator.matmul | 3 elements | 368.4 | 86.2 | 4.27× faster |
| around | 1,024 elements | 764.6 | 178.4 | 4.29× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,450.9 | 1,037.1 | 4.29× faster |
| Output reuse: logical not | 8 × 3, float64 | 684.7 | 159.4 | 4.30× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,298.2 | 6,579.6 | 4.30× faster |
| rad2deg | 1,024 elements | 1,007.2 | 233.8 | 4.31× faster |
| Array protocol: iter | 1,024 int64 elements | 21,078.2 | 4,873.5 | 4.33× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,699.5 | 2,700.0 | 4.33× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,125.6 | 259.0 | 4.35× faster |
| bincount | 1,024 elements | 1,070.2 | 245.2 | 4.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,499.0 | 800.0 | 4.37× faster |
| full like | 3 elements | 538.4 | 123.0 | 4.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,969.9 | 450.0 | 4.38× faster |
| Arguments: var correction | 512 × 3, float64 | 13,367.5 | 3,051.6 | 4.38× faster |
| Output reuse: prod | 512 × 3, float64 | 3,675.4 | 836.7 | 4.39× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,669.9 | 380.0 | 4.39× faster |
| cumsum | 1,024 elements | 3,783.7 | 860.8 | 4.40× faster |
| array split | 1,024 elements | 4,070.8 | 921.1 | 4.42× faster |
| Output reuse: sign | 8 × 3, float64 | 704.6 | 159.4 | 4.42× faster |
| full | 3 elements | 427.3 | 96.6 | 4.42× faster |
| degrees | 1,024 elements | 1,017.0 | 229.7 | 4.43× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,549.9 | 350.0 | 4.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,649.0 | 1,049.5 | 4.43× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,433.7 | 774.0 | 4.44× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,280.2 | 287.8 | 4.45× faster |
| expand dims | 3 elements | 1,106.6 | 248.7 | 4.45× faster |
| Output reuse: rint | 8 × 3, float64 | 664.9 | 149.4 | 4.45× faster |
| Output reuse: signbit | 8 × 3, float64 | 664.9 | 149.4 | 4.45× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,464.2 | 328.7 | 4.45× faster |
| interp.unordered | 3 elements | 464.6 | 104.2 | 4.46× faster |
| Output reuse: stack | 512 × 3, float64 | 4,666.6 | 1,045.8 | 4.46× faster |
| linspace: endpoint=False | 512 samples | 2,454.9 | 550.0 | 4.46× faster |
| zeros like: dtype=float | 512 elements | 849.9 | 190.0 | 4.47× faster |
| distance | 1,024 elements | 1,503.5 | 335.3 | 4.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 674.8 | 149.4 | 4.52× faster |
| Output reuse: isfinite | 8 × 3, float64 | 674.8 | 149.4 | 4.52× faster |
| Output reuse: isinf | 8 × 3, float64 | 674.9 | 149.4 | 4.52× faster |
| dot | 1,024 elements | 656.4 | 145.1 | 4.52× faster |
| 2D vector cross product | pre-existing rows | 321.3 | 70.8 | 4.54× faster |
| clip | 1,024 elements | 1,485.9 | 326.9 | 4.55× faster |
| integer operator.true divide | 3 elements, int64 | 506.5 | 111.2 | 4.55× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,504.8 | 549.9 | 4.56× faster |
| dot | 3 elements | 302.1 | 66.3 | 4.56× faster |
| split | 3 elements | 3,949.7 | 866.3 | 4.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,454.3 | 318.7 | 4.56× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,773.1 | 6,304.6 | 4.56× faster |
| zeros like: dtype=int | 512 elements | 870.0 | 190.0 | 4.58× faster |
| round | 1,024 elements | 815.7 | 177.7 | 4.59× faster |
| split | 1,024 elements | 4,477.6 | 973.5 | 4.60× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 919.9 | 200.0 | 4.60× faster |
| interp | 3 elements | 464.1 | 100.7 | 4.61× faster |
| meshgrid | two 3-element vectors | 6,394.6 | 1,384.2 | 4.62× faster |
| broadcast to | 3 elements | 1,530.7 | 331.0 | 4.62× faster |
| broadcast to | 1,024 elements | 1,524.8 | 328.5 | 4.64× faster |
| vecdot | 1,024 elements | 724.2 | 156.0 | 4.64× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,573.8 | 338.7 | 4.65× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,842.9 | 1,042.0 | 4.65× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,714.9 | 2,947.4 | 4.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,198.5 | 900.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,199.0 | 900.0 | 4.67× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,477.2 | 951.2 | 4.71× faster |
| 3D vector dot product | pre-existing rows | 333.4 | 70.7 | 4.72× faster |
| Output reuse: fabs | 8 × 3, float64 | 704.6 | 149.4 | 4.72× faster |
| array split | 3 elements | 3,471.2 | 735.2 | 4.72× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,131.3 | 239.0 | 4.73× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,356.6 | 918.0 | 4.75× faster |
| Output reuse: take | 512 × 3, float64 | 1,852.7 | 388.5 | 4.77× faster |
| operator.matmul | 1,024 elements | 739.7 | 155.0 | 4.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,299.0 | 899.9 | 4.78× faster |
| 2D vector dot product | pre-existing rows | 336.5 | 69.8 | 4.82× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,633.5 | 338.6 | 4.82× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,989.8 | 409.9 | 4.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,399.5 | 699.9 | 4.86× faster |
| prod | 1,024 elements | 1,876.6 | 385.0 | 4.87× faster |
| array | 1,024 elements | 16,818.4 | 3,443.7 | 4.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,150.0 | 1,250.0 | 4.92× faster |
| argwhere | 1,024 elements | 3,006.1 | 610.8 | 4.92× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,024.8 | 409.9 | 4.94× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,958.3 | 5,224.7 | 4.97× faster |
| Output reuse: isneginf | 8 × 3, float64 | 745.0 | 149.4 | 4.99× faster |
| Output reuse: take | 8 × 3, float64 | 943.7 | 189.2 | 4.99× faster |
| inner | 1,024 elements | 751.7 | 150.0 | 5.01× faster |
| Array method: mean | 1,024 elements | 1,354.8 | 270.2 | 5.01× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,257.4 | 843.5 | 5.05× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,147.0 | 2,200.0 | 5.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,149.0 | 2,199.0 | 5.07× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,369.6 | 268.9 | 5.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,242.1 | 1,220.7 | 5.11× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,116.5 | 218.3 | 5.11× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,528.3 | 297.7 | 5.13× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 25,288.3 | 4,924.7 | 5.13× faster |
| amin | 1,024 elements | 919.9 | 178.2 | 5.16× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,590.2 | 496.2 | 5.22× faster |
| vector norm: ord=1, axis=0 | 8 elements | 940.0 | 180.0 | 5.22× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,709.5 | 1,474.2 | 5.23× faster |
| inner | 3 elements | 415.7 | 78.8 | 5.28× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,809.8 | 530.0 | 5.30× faster |
| squared length | 1,024 elements | 801.8 | 151.0 | 5.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 1,300.0 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,324.8 | 430.0 | 5.41× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,956.5 | 1,095.6 | 5.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,899.0 | 900.0 | 5.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,998.5 | 1,099.0 | 5.46× faster |
| amax | 1,024 elements | 999.5 | 183.0 | 5.46× faster |
| squared length | 3 elements | 348.7 | 63.8 | 5.47× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,627.5 | 297.7 | 5.47× faster |
| linalg.det | 32 × 32 | 5,387.7 | 982.8 | 5.48× faster |
| 3D vector squared length | pre-existing rows | 364.9 | 66.5 | 5.49× faster |
| Array method: mean | 3 elements | 1,198.8 | 218.3 | 5.49× faster |
| 2D vector squared length | pre-existing rows | 362.1 | 65.6 | 5.52× faster |
| std | 1,024 elements | 5,323.4 | 961.0 | 5.54× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,699.0 | 2,100.0 | 5.57× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,203.1 | 392.0 | 5.62× faster |
| Output reuse: divide | 8 × 3, float64 | 952.7 | 169.4 | 5.62× faster |
| Output reuse: multiply | 8 × 3, float64 | 952.7 | 169.3 | 5.63× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,424.8 | 430.0 | 5.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,198.5 | 1,099.0 | 5.64× faster |
| Array protocol: contains | 1,024 int64 elements | 1,087.7 | 190.8 | 5.70× faster |
| argmin | 1,024 elements | 904.2 | 158.5 | 5.70× faster |
| Output reuse: subtract | 8 × 3, float64 | 967.6 | 169.3 | 5.72× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,003.3 | 174.3 | 5.76× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,648.0 | 1,849.5 | 5.76× faster |
| diagflat | 32 elements | 2,318.3 | 400.3 | 5.79× faster |
| Output reuse: add | 8 × 3, float64 | 982.5 | 169.4 | 5.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,398.5 | 1,100.0 | 5.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,849.5 | 1,000.0 | 5.85× faster |
| argmax | 3 elements | 721.3 | 123.1 | 5.86× faster |
| isneginf | 3 elements | 716.3 | 122.1 | 5.87× faster |
| Arguments: index memoryview | 8 × 3, float64 | 932.8 | 158.8 | 5.87× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,439.8 | 415.0 | 5.88× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,119.9 | 190.0 | 5.89× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,463.8 | 248.1 | 5.90× faster |
| Output reuse: amin | 512 × 3, float64 | 7,231.4 | 1,225.1 | 5.90× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,117.5 | 189.3 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| Arguments: unique options | 512 elements | 14,211.0 | 2,391.7 | 5.94× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,604.5 | 1,439.9 | 5.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,599.5 | 1,100.0 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,079.0 | 2,499.9 | 6.03× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,706.9 | 282.8 | 6.04× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,354.8 | 389.9 | 6.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,789.5 | 1,449.9 | 6.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,309.9 | 380.0 | 6.08× faster |
| hstack | 3 elements | 795.8 | 130.8 | 6.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,019.4 | 1,479.9 | 6.09× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,033.1 | 169.4 | 6.10× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,033.0 | 169.3 | 6.10× faster |
| ones | 3 elements | 501.0 | 82.0 | 6.11× faster |
| Output reuse: sum | 8 × 3, float64 | 1,341.0 | 219.2 | 6.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,750.0 | 1,100.0 | 6.14× faster |
| isclose | 1,024 elements | 9,240.8 | 1,501.3 | 6.16× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,497.0 | 1,700.0 | 6.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,799.5 | 1,100.0 | 6.18× faster |
| Output reuse: log | 512 × 3, float64 | 12,580.2 | 2,032.0 | 6.19× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,599.0 | 900.0 | 6.22× faster |
| diagflat | 3 elements | 2,090.0 | 333.0 | 6.28× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,129.9 | 180.0 | 6.28× faster |
| argmin | 3 elements | 660.4 | 104.7 | 6.31× faster |
| outer | 3 elements | 1,082.1 | 171.5 | 6.31× faster |
| Output reuse: isposinf | 8 × 3, float64 | 943.7 | 149.4 | 6.32× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,529.9 | 400.0 | 6.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,999.0 | 1,100.0 | 6.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,514.3 | 1,799.9 | 6.40× faster |
| ravel multi index | 1,024 elements | 3,516.6 | 547.8 | 6.42× faster |
| Output reuse: amax | 8 × 3, float64 | 1,410.5 | 219.1 | 6.44× faster |
| sum | 1,024 elements | 1,016.5 | 156.4 | 6.50× faster |
| Output reuse: all | 8 × 3, float64 | 1,331.1 | 204.2 | 6.52× faster |
| Output reuse: prod | 8 × 3, float64 | 1,301.3 | 199.3 | 6.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| zeros like | 1,024 elements | 813.8 | 124.2 | 6.55× faster |
| Output reuse: any | 8 × 3, float64 | 1,370.8 | 209.2 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,899.0 | 900.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,898.5 | 899.0 | 6.56× faster |
| unique: return index | 8 elements | 2,434.8 | 370.0 | 6.58× faster |
| Output reuse: arccos | 512 × 3, float64 | 15,309.4 | 2,320.8 | 6.60× faster |
| random.uniform | 3 elements | 983.7 | 149.1 | 6.60× faster |
| around | 3 elements | 689.4 | 104.2 | 6.62× faster |
| ones like | 3 elements | 671.8 | 100.6 | 6.68× faster |
| ptp | 3 elements | 1,173.9 | 173.8 | 6.75× faster |
| argsort | 3 elements, non-monotonic | 779.1 | 115.1 | 6.77× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,099.0 | 900.0 | 6.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,799.5 | 999.5 | 6.80× faster |
| tile | 1,024 elements | 2,026.2 | 297.6 | 6.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,499.0 | 800.0 | 6.87× faster |
| linspace: dtype=int64 | 8 samples | 3,379.8 | 490.0 | 6.90× faster |
| Output reuse: amin | 8 × 3, float64 | 1,514.8 | 219.1 | 6.91× faster |
| linspace: dtype=float64 | 8 samples | 2,984.8 | 430.0 | 6.94× faster |
| round | 3 elements | 618.7 | 88.5 | 6.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,298.0 | 900.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,599.0 | 799.0 | 7.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,399.0 | 900.0 | 7.11× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,699.0 | 800.0 | 7.12× faster |
| linspace: dtype=bool | 8 samples | 3,139.8 | 440.0 | 7.14× faster |
| linspace: retstep=True | 8 samples | 2,719.8 | 380.0 | 7.16× faster |
| 3D vector length (norm) | pre-existing rows | 651.8 | 90.9 | 7.17× faster |
| linspace | 1,024 elements | 2,768.9 | 385.6 | 7.18× faster |
| zeros like | 3 elements | 613.6 | 85.0 | 7.22× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.7 | 168.7 | 7.24× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,534.3 | 1,454.9 | 7.24× faster |
| searchsorted | 3 elements | 604.6 | 83.2 | 7.27× faster |
| linspace: endpoint=False | 8 samples | 2,129.9 | 290.0 | 7.34× faster |
| allclose | 1,024 elements | 10,361.8 | 1,402.1 | 7.39× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,869.8 | 385.0 | 7.45× faster |
| any | 3 elements | 1,071.3 | 143.4 | 7.47× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,788.0 | 239.0 | 7.48× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,577.9 | 208.4 | 7.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,898.5 | 900.0 | 7.67× faster |
| Arguments: interp period | 8 elements | 4,877.6 | 635.1 | 7.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,698.0 | 999.0 | 7.71× faster |
| amin | 3 elements | 785.0 | 101.6 | 7.73× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,299.0 | 800.0 | 7.87× faster |
| nansum | 1,024 elements, finite/NaN | 3,799.0 | 480.1 | 7.91× faster |
| cumsum | 3 elements | 918.1 | 115.6 | 7.94× faster |
| prod | 3 elements | 859.1 | 107.6 | 7.98× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 1,999.9 | 250.0 | 8.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,999.9 | 250.0 | 8.00× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 23,748.4 | 2,919.8 | 8.13× faster |
| squared distance | 3 elements | 550.2 | 67.0 | 8.21× faster |
| Output reuse: degrees | 8 × 3, float64 | 1,637.4 | 199.2 | 8.22× faster |
| interp.periodic | 3 elements | 4,821.0 | 584.7 | 8.25× faster |
| 3D vector squared distance | pre-existing rows | 572.5 | 69.4 | 8.25× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,807.9 | 219.1 | 8.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,978.2 | 3,264.8 | 8.26× faster |
| indices | 2 × 2 | 1,508.3 | 182.4 | 8.27× faster |
| 2D vector squared distance | pre-existing rows | 577.2 | 69.0 | 8.37× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,583.7 | 189.3 | 8.37× faster |
| any | 1,024 elements | 1,195.8 | 142.4 | 8.40× faster |
| cumprod | 3 elements | 858.6 | 102.2 | 8.40× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,429.9 | 170.0 | 8.41× faster |
| amax | 3 elements | 825.8 | 97.5 | 8.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,218.3 | 2,959.9 | 8.52× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,118.4 | 2,939.8 | 8.54× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,639.5 | 308.8 | 8.55× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,163.3 | 2,939.8 | 8.56× faster |
| Output reuse: radians | 8 × 3, float64 | 1,627.6 | 189.2 | 8.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,473.2 | 2,979.8 | 8.88× faster |
| clip | 3 elements | 1,173.1 | 131.5 | 8.92× faster |
| sum | 3 elements | 862.8 | 96.4 | 8.95× faster |
| isposinf | 3 elements | 924.6 | 103.2 | 8.96× faster |
| fabs | 1,024 elements | 1,803.9 | 200.9 | 8.98× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,693.3 | 2,964.8 | 9.00× faster |
| interp.unordered | 1,024 elements | 39,961.2 | 4,431.7 | 9.02× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,738.2 | 2,939.8 | 9.10× faster |
| Output reuse: any | 512 × 3, float64 | 4,173.5 | 458.2 | 9.11× faster |
| mean | 1,024 elements | 1,708.7 | 186.8 | 9.15× faster |
| roll | 1,024 elements | 3,977.6 | 431.2 | 9.22× faster |
| determinant | 32 × 32 | 9,201.4 | 977.3 | 9.42× faster |
| linalg.norm | 3 elements | 681.6 | 71.8 | 9.49× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,719.9 | 180.0 | 9.55× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,917.2 | 199.3 | 9.62× faster |
| cross | 1,024 × 3 | 14,848.1 | 1,530.9 | 9.70× faster |
| 2D vector length (norm) | pre-existing rows | 736.7 | 75.7 | 9.73× faster |
| distance | 3 elements | 936.5 | 95.8 | 9.78× faster |
| 3D vector distance | pre-existing rows | 972.4 | 99.4 | 9.78× faster |
| all | 3 elements | 1,002.2 | 102.4 | 9.79× faster |
| 2D vector distance | pre-existing rows | 975.7 | 98.8 | 9.88× faster |
| Output reuse: all | 512 × 3, float64 | 4,293.0 | 428.3 | 10.02× faster |
| nansum | 3 elements, finite/NaN | 2,040.4 | 195.2 | 10.45× faster |
| Output reuse: tan | 512 × 3, float64 | 28,014.2 | 2,669.5 | 10.49× faster |
| Output reuse: floor | 8 × 3, float64 | 1,573.0 | 149.4 | 10.53× faster |
| Output reuse: ceil | 8 × 3, float64 | 1,577.9 | 149.4 | 10.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,254.6 | 680.0 | 10.67× faster |
| mean | 3 elements | 1,543.9 | 144.4 | 10.69× faster |
| Output reuse: mean | 8 × 3, float64 | 2,344.3 | 219.2 | 10.69× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,758.4 | 1,566.1 | 10.70× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,973.8 | 1,426.6 | 11.20× faster |
| random.randint | 3 elements | 2,322.5 | 189.6 | 12.25× faster |
| normalize | 3 elements | 1,043.5 | 84.8 | 12.31× faster |
| Arguments: unique equal nan | 8 elements | 4,267.3 | 337.4 | 12.65× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,796.4 | 219.1 | 12.76× faster |
| linalg.det | 3 × 3 | 1,337.9 | 104.7 | 12.78× faster |
| determinant | 3 × 3 | 1,338.1 | 104.7 | 12.78× faster |
| linspace | 3 elements | 2,187.3 | 170.6 | 12.82× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,693.2 | 2,159.9 | 12.82× faster |
| unique: return counts | 8 elements | 4,359.7 | 340.0 | 12.82× faster |
| nanmax | 3 elements, finite/NaN | 1,498.8 | 116.1 | 12.91× faster |
| Output reuse: cos | 512 × 3, float64 | 26,649.5 | 2,051.9 | 12.99× faster |
| 3D vector normalization | pre-existing rows | 1,113.3 | 82.8 | 13.45× faster |
| Output reuse: std | 8 × 3, float64 | 5,533.0 | 408.4 | 13.55× faster |
| roll | 3 elements | 3,694.5 | 272.6 | 13.55× faster |
| 2D vector normalization | pre-existing rows | 1,090.3 | 79.7 | 13.68× faster |
| tile | 3 elements | 1,765.0 | 128.6 | 13.72× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,968.1 | 2,164.8 | 13.84× faster |
| argwhere | 3 elements | 1,391.6 | 99.4 | 14.00× faster |
| Output reuse: var | 8 × 3, float64 | 5,254.8 | 368.6 | 14.26× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,673.0 | 2,139.9 | 14.33× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,922.2 | 337.4 | 14.59× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,654.4 | 317.6 | 14.65× faster |
| Arguments: var correction | 8 × 3, float64 | 4,579.9 | 307.6 | 14.89× faster |
| Array protocol: contains | 3 int64 elements | 920.1 | 61.3 | 15.01× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,808.2 | 317.5 | 15.14× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,599.5 | 500.0 | 15.20× faster |
| Arguments: unique options | 8 elements | 7,408.2 | 486.2 | 15.24× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,123.1 | 1,839.9 | 15.29× faster |
| Arguments: std correction | 8 × 3, float64 | 4,823.0 | 307.6 | 15.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,525.3 | 287.8 | 15.72× faster |
| nanmin | 3 elements, finite/NaN | 1,532.2 | 96.2 | 15.93× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,664.5 | 480.0 | 15.97× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,843.3 | 1,679.9 | 15.98× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,018.2 | 1,669.9 | 16.18× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,128.2 | 1,649.9 | 16.44× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,118.3 | 1,639.9 | 16.54× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,293.4 | 1,414.9 | 17.88× faster |
| unique | 1,024 elements | 7,239.8 | 392.8 | 18.43× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,800.3 | 717.2 | 19.24× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,093.3 | 1,240.0 | 20.24× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,118.4 | 1,240.0 | 20.26× faster |
| std | 3 elements | 4,586.7 | 222.3 | 20.63× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,763.3 | 1,219.9 | 21.12× faster |
| unique | 3 elements | 4,275.5 | 187.4 | 22.81× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,337.0 | 555.7 | 31.20× faster |
| isclose | 3 elements | 7,541.0 | 241.7 | 31.20× faster |
| unique: axis=0, return index | 8 × 2 | 14,334.0 | 430.0 | 33.33× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,553.7 | 560.0 | 34.92× faster |
| unique: axis=0, return counts | 512 × 2 | 128,666.5 | 3,649.8 | 35.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,045.7 | 3,909.7 | 36.33× faster |
| unique: axis=0, return counts | 8 × 2 | 16,429.0 | 440.0 | 37.34× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 176,288.0 | 4,540.2 | 38.83× faster |
| unique: axis=0, return index | 512 × 2 | 135,391.1 | 3,299.8 | 41.03× faster |
| allclose | 3 elements | 8,521.5 | 128.6 | 66.26× faster |
| 3D vector cross product | pre-existing rows | 10,408.3 | 90.2 | 115.39× faster |
| cross | 3 elements | 10,132.2 | 87.0 | 116.46× faster |
| Array protocol: repr | 3 int64 elements | 11,516.3 | 95.6 | 120.46× faster |
| coplanar | 4 points | 11,929.7 | 46.4 | 257.11× faster |
| coplanar | 1,024 points | 616,523.0 | 834.0 | 739.24× faster |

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

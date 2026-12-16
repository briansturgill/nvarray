# nvarray full benchmark (aarch64, linux)

**2026-12-16 01:49 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **2.20× faster** · Average nvarray vs NumPy: **3.81× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D mean reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,000.0 | 9,850.0 | 1.97× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 148.5 | 158.5 | 1.07× slower |
| Array method: transpose **NumPy wins** | 1,024 elements | 161.1 | 166.6 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.0 | 59.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 60.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 57.5 | 58.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.3 | 51.4 | 1.00× slower |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 1,100.0 | same speed |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 1,100.0 | same speed |
| asarray | 1,024 elements | 58.0 | 58.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.9 | 51.2 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 82,683.6 | 80,326.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 197.7 | 190.2 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,367.0 | 65,913.5 | 1.05× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 950.0 | 900.0 | 1.06× faster |
| Array method: tolist | 3 elements | 125.4 | 118.1 | 1.06× faster |
| Arguments: astype copy | 512 × 3, float64 | 168.3 | 158.4 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,622.9 | 14,604.7 | 1.07× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 750.0 | 700.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 148.6 | 138.6 | 1.07× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 1,200.0 | 1.08× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 1,100.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 92.4 | 84.6 | 1.09× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 999.9 | 900.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,267.3 | 61,203.4 | 1.12× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,400.5 | 7,500.0 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 800.0 | 1.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,700.0 | 2,400.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 1,100.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,622.8 | 48,757.3 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,045.7 | 915.8 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.5 | 138.6 | 1.14× faster |
| Array method: transpose | 3 elements | 187.9 | 163.6 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 189.9 | 164.6 | 1.15× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 700.0 | 600.0 | 1.17× faster |
| in-place power | 3 elements | 694.0 | 594.0 | 1.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,300.0 | 7,100.0 | 1.17× faster |
| Arguments: fromiter count | 512 Python integers | 6,387.1 | 5,451.4 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,243.6 | 1,045.6 | 1.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,039.7 | 861.5 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 128.5 | 105.7 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,397.5 | 1,143.7 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| in-place power | 1,024 elements | 1,089.0 | 891.0 | 1.22× faster |
| Output reuse: isfinite | 512 × 3, float64 | 401.1 | 326.7 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,700.0 | 1.24× faster |
| Array protocol: reversed | 3 int64 elements | 277.0 | 224.2 | 1.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,600.0 | 6,950.0 | 1.24× faster |
| subtract | 1,024 elements | 432.1 | 345.9 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 1,000.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| where(condition): 1d | 8 elements | 300.0 | 240.0 | 1.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 950.5 | 1.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 950.5 | 1.26× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 1,100.0 | 1.27× faster |
| Output reuse: sqrt | 512 × 3, float64 | 708.0 | 554.5 | 1.28× faster |
| Array method: ravel | 1,024 elements | 107.3 | 83.7 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 899.9 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 700.0 | 1.29× faster |
| Arguments: array copy | 512 × 3, float64 | 178.2 | 138.6 | 1.29× faster |
| Arguments: asarray copy | 512 × 3, float64 | 178.2 | 138.6 | 1.29× faster |
| Array method: ravel | 3 elements | 107.6 | 83.5 | 1.29× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,148.7 | 891.2 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 850.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 850.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 850.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,178.0 | 1,683.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,400.1 | 9,490.1 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| concatenate | 1,024 elements | 604.3 | 462.0 | 1.31× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,230.1 | 9,350.1 | 1.31× faster |
| squeeze | 1 × 3 | 201.3 | 153.7 | 1.31× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 950.0 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,900.0 | 1.32× faster |
| Arguments: transpose axes | 512 × 3, float64 | 406.0 | 307.0 | 1.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,580.1 | 9,500.0 | 1.32× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 722.9 | 544.7 | 1.33× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 722.9 | 544.6 | 1.33× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 722.9 | 544.6 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,000.0 | 750.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,350.0 | 2,500.0 | 1.34× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,350.0 | 1,000.0 | 1.35× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,350.0 | 1,000.0 | 1.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,700.0 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,163.9 | 854.5 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.5 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 799.9 | 1.38× faster |
| concatenate | 3 elements | 365.4 | 265.7 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,400.0 | 6,100.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 643.7 | 465.4 | 1.38× faster |
| true divide | 1,024 elements | 457.9 | 330.8 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,300.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 2,300.0 | 1.39× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,800.0 | 1.39× faster |
| random.seed | seed value | 1,122.6 | 805.5 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| Arguments: take clip | 8 × 3, float64 | 722.9 | 514.9 | 1.40× faster |
| minimum | 1,024 elements | 443.5 | 315.7 | 1.40× faster |
| divide | 1,024 elements | 466.2 | 331.0 | 1.41× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,650.5 | 3,300.0 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 307.0 | 217.8 | 1.41× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.5 | 1,700.0 | 1.41× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 336.7 | 237.7 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 2,400.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,900.0 | 1.42× faster |
| flip | 3 elements | 321.7 | 226.1 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,200.5 | 6,450.0 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,461.5 | 5,228.5 | 1.43× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 999.9 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,750.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| in-place floor divide | 3 elements | 990.0 | 693.0 | 1.43× faster |
| in-place mod | 3 elements | 990.0 | 693.0 | 1.43× faster |
| in-place bitwise xor | 3 elements | 990.0 | 693.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 699.9 | 1.43× faster |
| multiply | 1,024 elements | 425.8 | 298.0 | 1.43× faster |
| fmax | 1,024 elements | 384.7 | 269.2 | 1.43× faster |
| arange | 1,024 elements | 544.4 | 380.6 | 1.43× faster |
| add | 1,024 elements | 444.8 | 310.6 | 1.43× faster |
| maximum | 1,024 elements | 434.6 | 302.7 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,150.0 | 800.0 | 1.44× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,150.5 | 800.0 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,200.0 | 5,700.0 | 1.44× faster |
| fromiter | 1,024 elements | 13,401.4 | 9,310.6 | 1.44× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,750.0 | 9,550.0 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| unique | 1,024 elements | 7,298.8 | 5,037.4 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,450.0 | 1,000.0 | 1.45× faster |
| nvarray | 3 elements | 129.4 | 88.9 | 1.46× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,500.0 | 5,800.0 | 1.47× faster |
| Array method: reshape | 1,024 elements | 174.2 | 118.8 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 727.8 | 495.1 | 1.47× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,475.6 | 1,678.4 | 1.47× faster |
| flip | 1,024 elements | 337.6 | 228.5 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,716.3 | 1,838.3 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,550.0 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,550.0 | 1.48× faster |
| Arguments: bincount weights | 8 elements | 376.3 | 252.5 | 1.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,035.7 | 4,698.7 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 297.0 | 198.1 | 1.50× faster |
| zeros | 1,024 elements | 210.8 | 140.6 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 1,188.0 | 792.0 | 1.50× faster |
| in-place bitwise xor | 1,024 elements | 1,188.0 | 792.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 799.9 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,713.5 | 2,460.8 | 1.51× faster |
| empty | 1,024 elements | 153.8 | 101.6 | 1.51× faster |
| atleast 1d | 1,024 elements | 203.8 | 134.3 | 1.52× faster |
| isnan | 1,024 elements | 313.3 | 206.2 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 2,500.0 | 1.52× faster |
| Output reuse: arcsin | 8 × 3, float64 | 346.6 | 227.7 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| count nonzero | 1,024 elements | 468.0 | 306.9 | 1.52× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 850.0 | 1.53× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 850.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.9 | 80.8 | 1.53× faster |
| Array method: reshape | 3 elements | 166.5 | 108.5 | 1.53× faster |
| integer floor divide | 1,024 elements, int64 | 1,115.7 | 726.8 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,600.0 | 1.54× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: multiply | 512 × 3, float64 | 594.2 | 386.2 | 1.54× faster |
| Arguments: fromiter count | 8 Python integers | 549.6 | 356.5 | 1.54× faster |
| var | 3 elements | 4,384.8 | 2,842.6 | 1.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,550.0 | 2,300.0 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,300.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,550.0 | 1,000.0 | 1.55× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,650.0 | 3,000.0 | 1.55× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 831.8 | 534.8 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| remainder | 1,024 elements | 4,017.7 | 2,582.8 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 899.9 | 1.56× faster |
| empty | 3 elements | 126.1 | 81.0 | 1.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,500.0 | 6,100.0 | 1.56× faster |
| vecdot | 1,024 elements | 712.9 | 457.6 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 386.2 | 247.5 | 1.56× faster |
| zeros | 3 elements | 131.1 | 84.0 | 1.56× faster |
| mod | 1,024 elements | 4,139.2 | 2,650.8 | 1.56× faster |
| var | 1,024 elements | 5,185.9 | 3,320.0 | 1.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| floor divide | 1,024 elements | 4,445.2 | 2,844.4 | 1.56× faster |
| nvarray | 1,024 elements | 195.6 | 125.0 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,723.2 | 1,737.9 | 1.57× faster |
| sqrt | 1,024 elements | 528.9 | 337.5 | 1.57× faster |
| iterable | 3 elements | 112.0 | 71.4 | 1.57× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,990.4 | 1,267.6 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,050.5 | 6,400.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 700.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 366.4 | 232.8 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,800.5 | 6,200.0 | 1.58× faster |
| operator.floordiv | 1,024 elements | 1,086.9 | 687.4 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,500.0 | 7,900.0 | 1.58× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,490.3 | 941.7 | 1.58× faster |
| Output reuse: greater equal | 512 × 3, float64 | 564.5 | 356.5 | 1.58× faster |
| Array method: all | 1,024 elements | 750.3 | 473.8 | 1.58× faster |
| Output reuse: log1p | 8 × 3, float64 | 376.3 | 237.6 | 1.58× faster |
| Arguments: take clip | 512 × 3, float64 | 1,698.2 | 1,069.5 | 1.59× faster |
| iterable | 1,024 elements | 111.0 | 69.9 | 1.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.5 | 1,700.0 | 1.59× faster |
| Arguments: bincount weights | 512 elements | 975.4 | 614.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,700.5 | 6,100.0 | 1.59× faster |
| Output reuse: log | 8 × 3, float64 | 346.6 | 217.9 | 1.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| array | 3 elements | 210.9 | 132.5 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,450.0 | 1.59× faster |
| Output reuse: trunc | 512 × 3, float64 | 425.8 | 267.4 | 1.59× faster |
| Output reuse: exp | 8 × 3, float64 | 331.7 | 207.9 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,200.0 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.5 | 5,200.0 | 1.60× faster |
| integer mod | 1,024 elements, int64 | 1,514.5 | 946.8 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,500.0 | 1.60× faster |
| signbit | 1,024 elements | 306.9 | 191.4 | 1.60× faster |
| integer remainder | 1,024 elements, int64 | 1,522.5 | 944.0 | 1.61× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 415.9 | 257.4 | 1.62× faster |
| power | 3 elements | 249.8 | 154.6 | 1.62× faster |
| Output reuse: isinf | 512 × 3, float64 | 480.3 | 297.1 | 1.62× faster |
| mod | 3 elements | 237.7 | 146.9 | 1.62× faster |
| operator.divmod | 1,024 elements | 1,828.2 | 1,126.9 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 2,000.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 800.0 | 1.62× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 800.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.5 | 3,200.0 | 1.63× faster |
| integer operator.less | 1,024 elements, int64 | 382.9 | 235.2 | 1.63× faster |
| take | 1,024 elements | 1,307.3 | 802.1 | 1.63× faster |
| fmin | 1,024 elements | 436.7 | 267.7 | 1.63× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,845.0 | 1,130.0 | 1.63× faster |
| Output reuse: isnan | 512 × 3, float64 | 485.2 | 297.1 | 1.63× faster |
| Output reuse: round | 512 × 3, float64 | 1,019.9 | 623.9 | 1.63× faster |
| logical xor | 1,024 elements | 826.3 | 505.4 | 1.63× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 356.5 | 217.9 | 1.64× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 356.5 | 217.9 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.5 | 1,650.0 | 1.64× faster |
| Array method: copy | 3 elements | 169.4 | 103.4 | 1.64× faster |
| square | 3 elements | 214.7 | 130.9 | 1.64× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,150.0 | 700.0 | 1.64× faster |
| Array method: astype | 1,024 elements | 437.8 | 265.9 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| Output reuse: invert | 8 × 3, int64 | 277.3 | 168.3 | 1.65× faster |
| fmax | 3 elements | 240.9 | 146.2 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,394.5 | 1,452.1 | 1.65× faster |
| integer divmod | 1,024 elements, int64 | 1,837.7 | 1,113.9 | 1.65× faster |
| arcsinh | 3 elements | 225.1 | 136.3 | 1.65× faster |
| integer equal | 1,024 elements, int64 | 391.7 | 236.9 | 1.65× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,277.5 | 772.4 | 1.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,400.5 | 8,100.0 | 1.65× faster |
| integer greater | 1,024 elements, int64 | 395.4 | 238.9 | 1.66× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,450.0 | 5,700.5 | 1.66× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 772.4 | 465.4 | 1.66× faster |
| Output reuse: fmin | 512 × 3, float64 | 772.4 | 465.4 | 1.66× faster |
| radians | 3 elements | 218.2 | 131.4 | 1.66× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,300.5 | 5,600.0 | 1.66× faster |
| integer less | 1,024 elements, int64 | 394.4 | 237.4 | 1.66× faster |
| Array method: copy | 1,024 elements | 314.1 | 188.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 270.0 | 1.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 990.0 | 594.0 | 1.67× faster |
| in-place bitwise or | 3 elements | 990.0 | 594.0 | 1.67× faster |
| in-place left shift | 3 elements | 990.0 | 594.0 | 1.67× faster |
| in-place right shift | 3 elements | 990.0 | 594.0 | 1.67× faster |
| integer greater equal | 1,024 elements, int64 | 398.2 | 238.9 | 1.67× faster |
| integer less equal | 1,024 elements, int64 | 396.7 | 237.9 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,926.8 | 4,149.1 | 1.67× faster |
| Array method: flatten | 1,024 elements | 315.9 | 189.2 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 762.5 | 455.5 | 1.67× faster |
| integer multiply | 1,024 elements, int64 | 591.0 | 352.7 | 1.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,900.5 | 6,500.0 | 1.68× faster |
| Output reuse: invert | 512 × 3, int64 | 514.9 | 307.0 | 1.68× faster |
| add | 3 elements | 244.8 | 145.9 | 1.68× faster |
| Array method: flatten | 3 elements | 173.5 | 103.4 | 1.68× faster |
| deg2rad | 3 elements | 222.6 | 132.6 | 1.68× faster |
| less equal | 1,024 elements | 390.5 | 232.5 | 1.68× faster |
| multiply | 3 elements | 235.4 | 140.1 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| less | 1,024 elements | 404.7 | 240.5 | 1.68× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 5,700.0 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| left shift | 1,024 elements | 506.3 | 300.6 | 1.68× faster |
| Output reuse: divmod | 8 × 3, float64 | 851.6 | 505.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| equal | 1,024 elements | 407.4 | 241.1 | 1.69× faster |
| greater equal | 1,024 elements | 409.8 | 242.4 | 1.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,300.0 | 1.69× faster |
| degrees | 3 elements | 224.4 | 132.6 | 1.69× faster |
| pow | 3 elements | 254.0 | 149.8 | 1.70× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,288.3 | 4,297.7 | 1.70× faster |
| around.decimals | 1,024 elements | 1,977.5 | 1,166.0 | 1.70× faster |
| greater | 1,024 elements | 409.4 | 241.3 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| rad2deg | 3 elements | 224.4 | 132.2 | 1.70× faster |
| round.decimals | 1,024 elements | 2,002.8 | 1,178.4 | 1.70× faster |
| Output reuse: logical not | 8 × 3, float64 | 336.7 | 198.1 | 1.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,550.0 | 1,500.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: sign | 8 × 3, float64 | 287.2 | 168.4 | 1.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: abs | 8 × 3, float64 | 287.1 | 168.3 | 1.71× faster |
| Output reuse: ceil | 8 × 3, float64 | 287.2 | 168.3 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 524.8 | 307.0 | 1.71× faster |
| pow | 1,024 elements | 6,318.2 | 3,694.9 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,188.0 | 694.0 | 1.71× faster |
| subtract | 3 elements | 238.8 | 139.4 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.5 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 700.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| where(condition): 1d | 512 elements | 1,020.0 | 595.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| signbit | 3 elements | 205.2 | 119.5 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,600.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,000.0 | 6,400.0 | 1.72× faster |
| Arguments: empty like shape | 512 × 3, float64 | 425.8 | 247.6 | 1.72× faster |
| Output reuse: expm1 | 8 × 3, float64 | 366.4 | 212.9 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 416.1 | 241.5 | 1.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,650.0 | 5,600.0 | 1.72× faster |
| prod | 1,024 elements | 1,888.3 | 1,095.6 | 1.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 2,000.0 | 1.72× faster |
| log1p | 3 elements | 214.7 | 124.4 | 1.73× faster |
| isinf | 3 elements | 209.2 | 121.0 | 1.73× faster |
| fabs | 3 elements | 230.0 | 132.9 | 1.73× faster |
| isinf | 1,024 elements | 370.8 | 214.2 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,850.0 | 2,800.0 | 1.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 257.4 | 148.5 | 1.73× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.5 | 1,500.0 | 1.73× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 549.6 | 316.9 | 1.73× faster |
| rint | 1,024 elements | 379.2 | 218.6 | 1.73× faster |
| integer operator.equal | 1,024 elements, int64 | 416.4 | 239.8 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| Output reuse: square | 8 × 3, float64 | 326.8 | 188.1 | 1.74× faster |
| Output reuse: right shift | 512 × 3, int64 | 722.9 | 415.9 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 409.0 | 235.0 | 1.74× faster |
| Arguments: transpose axes | 8 × 3, float64 | 465.5 | 267.3 | 1.74× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 802.1 | 460.5 | 1.74× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,550.0 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 447.4 | 256.6 | 1.74× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,268.1 | 3,020.3 | 1.74× faster |
| integer subtract | 1,024 elements, int64 | 461.8 | 264.5 | 1.75× faster |
| arctan | 1,024 elements | 3,284.8 | 1,879.3 | 1.75× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,005.7 | 2,861.8 | 1.75× faster |
| isfinite | 1,024 elements | 317.3 | 181.4 | 1.75× faster |
| log10 | 3 elements | 217.6 | 124.4 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 277.2 | 158.4 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,850.0 | 2,200.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 799.9 | 1.75× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,420.0 | 810.0 | 1.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,700.0 | 1.75× faster |
| isfinite | 3 elements | 215.1 | 122.5 | 1.76× faster |
| Output reuse: tan | 8 × 3, float64 | 356.5 | 203.0 | 1.76× faster |
| fmin.different | 3 elements | 203.8 | 116.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,650.0 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 287.2 | 163.4 | 1.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 287.2 | 163.4 | 1.76× faster |
| Output reuse: floor | 512 × 3, float64 | 505.0 | 287.2 | 1.76× faster |
| Output reuse: square | 512 × 3, float64 | 505.0 | 287.2 | 1.76× faster |
| log2 | 1,024 elements | 3,500.4 | 1,989.9 | 1.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 472.4 | 268.5 | 1.76× faster |
| integer operator.greater | 1,024 elements, int64 | 420.4 | 238.4 | 1.76× faster |
| Output reuse: take | 512 × 3, float64 | 1,782.5 | 1,010.1 | 1.76× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 850.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,113.9 | 2,329.9 | 1.77× faster |
| atleast 1d | 3 elements | 201.3 | 114.0 | 1.77× faster |
| float64 | scalar 3 | 124.4 | 70.4 | 1.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 5,600.0 | 1.77× faster |
| log | 1,024 elements | 3,485.5 | 1,970.1 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,800.0 | 6,100.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,250.0 | 2,400.0 | 1.77× faster |
| Arguments: astype dtype | 512 × 3, float64 | 614.0 | 346.6 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,800.0 | 1.78× faster |
| right shift | 1,024 elements | 534.1 | 300.3 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.6 | 247.6 | 1.78× faster |
| integer not equal | 1,024 elements, int64 | 423.7 | 237.8 | 1.78× faster |
| bitwise and | 1,024 elements | 487.5 | 273.6 | 1.78× faster |
| not equal | 1,024 elements | 421.0 | 236.2 | 1.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,100.0 | 2,300.0 | 1.78× faster |
| trunc | 3 elements | 240.4 | 134.8 | 1.78× faster |
| Arguments: take wrap | 8 × 3, float64 | 742.6 | 415.9 | 1.79× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,250.0 | 700.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 742.7 | 415.9 | 1.79× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 478.8 | 268.1 | 1.79× faster |
| operator.left shift | 1,024 elements | 515.1 | 288.3 | 1.79× faster |
| power | 1,024 elements | 6,545.2 | 3,661.2 | 1.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,900.0 | 1.79× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,965.0 | 3,330.0 | 1.79× faster |
| sqrt out | 512 elements | 520.0 | 290.0 | 1.79× faster |
| Output reuse: log | 512 × 3, float64 | 5,258.3 | 2,931.1 | 1.79× faster |
| square | 1,024 elements | 389.2 | 216.6 | 1.80× faster |
| operator.right shift | 1,024 elements | 531.9 | 296.0 | 1.80× faster |
| bitwise or | 1,024 elements | 490.9 | 272.8 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,500.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 277.3 | 1.80× faster |
| Output reuse: equal | 512 × 3, float64 | 643.7 | 356.5 | 1.81× faster |
| integer operator.multiply | 1,024 elements, int64 | 614.7 | 340.3 | 1.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,550.0 | 1.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,550.0 | 1.81× faster |
| Output reuse: add | 512 × 3, float64 | 698.1 | 386.2 | 1.81× faster |
| remainder | 3 elements | 262.2 | 145.0 | 1.81× faster |
| random.rand | 1,024 elements | 3,729.5 | 2,061.5 | 1.81× faster |
| arcsin | 1,024 elements | 3,894.0 | 2,152.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: less equal | 512 × 3, float64 | 663.5 | 366.4 | 1.81× faster |
| Output reuse: trunc | 8 × 3, float64 | 287.1 | 158.5 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 287.1 | 158.5 | 1.81× faster |
| Output reuse: isfinite | 8 × 3, float64 | 287.2 | 158.5 | 1.81× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,450.0 | 800.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.5 | 1,600.0 | 1.81× faster |
| bitwise xor | 1,024 elements | 496.8 | 273.8 | 1.81× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 485.2 | 267.4 | 1.81× faster |
| bincount | 3 elements | 247.4 | 136.3 | 1.82× faster |
| indices | 32 × 32 | 2,225.4 | 1,226.0 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 485.2 | 267.3 | 1.82× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 485.2 | 267.3 | 1.82× faster |
| random.uniform | 1,024 elements | 4,076.4 | 2,245.1 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,650.0 | 1.82× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.5 | 5,500.0 | 1.82× faster |
| arcsinh | 1,024 elements | 6,217.0 | 3,417.6 | 1.82× faster |
| Output reuse: subtract | 512 × 3, float64 | 703.0 | 386.2 | 1.82× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,713.1 | 940.7 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,200.0 | 5,050.0 | 1.82× faster |
| arctan | 3 elements | 209.7 | 115.0 | 1.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,700.0 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 431.5 | 236.4 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 1,150.0 | 1.83× faster |
| fmin | 3 elements | 265.2 | 145.2 | 1.83× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,044.9 | 1,119.0 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 6,450.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,600.0 | 4,700.0 | 1.83× faster |
| Output reuse: sign | 512 × 3, float64 | 851.6 | 465.4 | 1.83× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,035.0 | 3,295.1 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 653.5 | 356.5 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 653.6 | 356.5 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,100.0 | 5,500.5 | 1.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,250.0 | 1.84× faster |
| floor divide | 3 elements | 256.2 | 139.2 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| trunc | 1,024 elements | 386.7 | 209.7 | 1.84× faster |
| Output reuse: floor | 8 × 3, float64 | 292.1 | 158.4 | 1.84× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 529.8 | 287.2 | 1.84× faster |
| integer maximum | 1,024 elements, int64 | 433.2 | 234.8 | 1.84× faster |
| fmin.different | 1,024 elements | 426.8 | 231.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,800.5 | 5,300.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,650.5 | 6,300.0 | 1.85× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 1,000.0 | 1.85× faster |
| ndim | 1,024 elements | 160.6 | 86.8 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,750.0 | 5,800.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,050.0 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 226.2 | 122.0 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 445.8 | 240.4 | 1.85× faster |
| ndim | 3 elements | 161.1 | 86.8 | 1.86× faster |
| Output reuse: ceil | 512 × 3, float64 | 514.9 | 277.3 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D vector addition | pre-existing rows | 270.8 | 145.4 | 1.86× faster |
| Output reuse: log2 | 8 × 3, float64 | 406.0 | 217.9 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 406.0 | 217.9 | 1.86× faster |
| sinh | 3 elements | 250.3 | 134.3 | 1.86× faster |
| atleast 2d | 3 elements | 367.3 | 196.8 | 1.87× faster |
| log | 3 elements | 213.7 | 114.5 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 750.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: positive | 8 × 3, float64 | 297.1 | 158.5 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 800.0 | 1.88× faster |
| floor | 1,024 elements | 382.9 | 204.2 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 297.1 | 158.4 | 1.88× faster |
| empty like | 3 elements | 173.5 | 92.2 | 1.88× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,116.2 | 8,031.0 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| operator.xor | 1,024 elements | 469.0 | 249.1 | 1.88× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,300.0 | 9,700.0 | 1.89× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,555.9 | 5,060.2 | 1.89× faster |
| Output reuse: rint | 512 × 3, float64 | 505.0 | 267.4 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| ceil | 1,024 elements | 384.3 | 203.3 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,750.5 | 1.89× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,400.0 | 1.89× faster |
| divide | 3 elements | 240.2 | 127.0 | 1.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 524.8 | 277.3 | 1.89× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 950.5 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 1,896.3 | 1,000.2 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 1,274.1 | 671.9 | 1.90× faster |
| copy | 3 elements | 265.2 | 139.8 | 1.90× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,946.3 | 2,604.4 | 1.90× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 1,000.0 | 1.90× faster |
| in-place floor divide | 1,024 elements | 1,881.0 | 990.0 | 1.90× faster |
| 3D vector component-wise multiplication | pre-existing rows | 272.9 | 143.5 | 1.90× faster |
| 3D vector addition | pre-existing rows | 272.3 | 143.0 | 1.90× faster |
| Output reuse: fabs | 8 × 3, float64 | 302.0 | 158.4 | 1.91× faster |
| integer power | 1,024 elements, int64 | 1,271.6 | 666.6 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 1,650.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 415.9 | 217.8 | 1.91× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 2,300.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 891.3 | 465.4 | 1.92× faster |
| 3D vector subtraction | pre-existing rows | 272.9 | 142.3 | 1.92× faster |
| Output reuse: logical not | 512 × 3, float64 | 970.4 | 505.0 | 1.92× faster |
| integer operator.power | 1,024 elements, int64 | 1,286.5 | 669.4 | 1.92× faster |
| arctan2 | 3 elements | 263.3 | 137.0 | 1.92× faster |
| Output reuse: divide | 512 × 3, float64 | 742.7 | 386.2 | 1.92× faster |
| diagonal | 1 × 3 | 487.3 | 253.3 | 1.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.2 | 143.0 | 1.92× faster |
| arcsin | 3 elements | 239.9 | 124.4 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,100.0 | 570.0 | 1.93× faster |
| operator.divmod | 3 elements | 551.1 | 285.5 | 1.93× faster |
| Output reuse: minimum | 512 × 3, float64 | 881.4 | 455.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,550.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 5,500.0 | 1.94× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,650.5 | 5,500.0 | 1.94× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,395.0 | 720.0 | 1.94× faster |
| true divide | 3 elements | 233.7 | 120.6 | 1.94× faster |
| copy | 1,024 elements | 457.6 | 236.0 | 1.94× faster |
| logical xor | 3 elements | 236.6 | 121.9 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,700.0 | 8,600.0 | 1.94× faster |
| Output reuse: stack | 512 × 3, float64 | 4,099.6 | 2,109.2 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 693.2 | 356.5 | 1.94× faster |
| Output reuse: sin | 8 × 3, float64 | 366.4 | 188.2 | 1.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.4 | 188.2 | 1.95× faster |
| rint | 3 elements | 233.0 | 119.5 | 1.95× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.5 | 1,000.0 | 1.95× faster |
| fromiter | 3 elements | 430.8 | 220.8 | 1.95× faster |
| expm1 | 3 elements | 240.9 | 123.4 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,300.0 | 2,200.0 | 1.95× faster |
| frombuffer.writable | 3 elements | 172.5 | 88.2 | 1.96× faster |
| diagonal | 32 × 32 | 492.3 | 251.3 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 485.2 | 247.6 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 485.3 | 247.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 613.9 | 311.9 | 1.97× faster |
| unique: return counts | 512 elements | 6,540.1 | 3,310.0 | 1.98× faster |
| Array method: astype | 3 elements | 216.5 | 109.5 | 1.98× faster |
| logical and | 1,024 elements | 726.4 | 367.3 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,900.0 | 5,000.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,900.0 | 5,500.5 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 5,800.0 | 1.98× faster |
| integer divmod | 3 elements, int64 | 537.0 | 270.8 | 1.98× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,900.0 | 6,000.0 | 1.98× faster |
| abs | 1,024 elements | 358.7 | 180.8 | 1.98× faster |
| exp | 1,024 elements | 3,121.7 | 1,571.5 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,697.5 | 1,859.1 | 1.99× faster |
| isnan | 3 elements | 206.2 | 103.6 | 1.99× faster |
| log2 | 3 elements | 239.9 | 120.5 | 1.99× faster |
| integer negative | 1,024 elements, int64 | 364.4 | 183.0 | 1.99× faster |
| exp | 3 elements | 235.0 | 118.0 | 1.99× faster |
| Output reuse: negative | 512 × 3, float64 | 534.7 | 267.4 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,100.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 900.0 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 950.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 713.0 | 356.5 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,386.5 | 693.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,386.5 | 693.0 | 2.00× faster |
| logical or | 3 elements | 240.2 | 119.7 | 2.01× faster |
| 2D vector subtraction | pre-existing rows | 272.0 | 135.4 | 2.01× faster |
| log1p | 1,024 elements | 4,637.6 | 2,297.7 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,450.0 | 2,200.0 | 2.02× faster |
| Output reuse: take | 8 × 3, float64 | 1,163.6 | 574.3 | 2.03× faster |
| integer add | 1,024 elements, int64 | 461.3 | 227.4 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,550.5 | 5,200.0 | 2.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.5 | 1,700.0 | 2.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,200.5 | 6,000.0 | 2.03× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,850.5 | 1,400.0 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,300.0 | 2.04× faster |
| linalg.norm | 1,024 elements | 1,051.6 | 516.0 | 2.04× faster |
| Output reuse: log10 | 8 × 3, float64 | 445.6 | 217.9 | 2.04× faster |
| logical or | 1,024 elements | 705.3 | 344.8 | 2.05× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,184.1 | 3,020.3 | 2.05× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 8,100.0 | 2.05× faster |
| absolute | 1,024 elements | 380.2 | 185.5 | 2.05× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,850.0 | 4,800.0 | 2.05× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.5 | 1,900.0 | 2.05× faster |
| normalize | 1,024 elements | 1,686.6 | 819.3 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: sqrt | 8 × 3, float64 | 326.8 | 158.5 | 2.06× faster |
| sqrt out | 8 elements | 330.0 | 160.0 | 2.06× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,650.0 | 800.0 | 2.06× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,650.0 | 800.0 | 2.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,900.5 | 4,800.0 | 2.06× faster |
| Output reuse: signbit | 8 × 3, float64 | 326.8 | 158.4 | 2.06× faster |
| negative | 1,024 elements | 382.1 | 185.2 | 2.06× faster |
| expm1 | 1,024 elements | 3,557.4 | 1,722.2 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,201.0 | 5,400.0 | 2.07× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,800.0 | 9,050.5 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,250.0 | 5,400.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| minimum | 3 elements | 239.7 | 115.0 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 240.9 | 115.5 | 2.09× faster |
| Array method: max | 1,024 elements | 465.7 | 223.2 | 2.09× faster |
| Output reuse: sinh | 8 × 3, float64 | 475.3 | 227.8 | 2.09× faster |
| maximum | 3 elements | 239.5 | 114.7 | 2.09× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 6,800.0 | 2.09× faster |
| arange | 3 elements | 275.7 | 131.9 | 2.09× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,594.3 | 762.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,100.0 | 5,300.0 | 2.09× faster |
| integer power | 3 elements, int64 | 238.1 | 113.6 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,450.5 | 2,600.0 | 2.10× faster |
| atleast 2d | 1,024 elements | 384.7 | 183.4 | 2.10× faster |
| sign | 1,024 elements | 685.3 | 326.7 | 2.10× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| ceil | 3 elements | 226.0 | 107.6 | 2.10× faster |
| Output reuse: cos | 8 × 3, float64 | 415.9 | 198.0 | 2.10× faster |
| floor | 3 elements | 226.1 | 107.4 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 950.0 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,700.0 | 2.11× faster |
| right shift | 3 elements | 232.7 | 110.5 | 2.11× faster |
| bitwise xor | 3 elements | 243.3 | 115.5 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,400.0 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,950.0 | 1,400.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 900.0 | 2.11× faster |
| frombuffer.writable | 1,024 elements | 185.4 | 87.7 | 2.11× faster |
| left shift | 3 elements | 239.8 | 113.3 | 2.12× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,059.9 | 1,445.7 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,700.5 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,800.0 | 5,100.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,900.0 | 4,200.0 | 2.12× faster |
| integer operator.add | 1,024 elements, int64 | 483.4 | 228.1 | 2.12× faster |
| Array method: min | 1,024 elements | 471.5 | 222.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,600.0 | 2.12× faster |
| bitwise and | 3 elements | 245.8 | 115.6 | 2.13× faster |
| copysign | 3 elements | 260.3 | 122.4 | 2.13× faster |
| hypot | 3 elements | 252.6 | 118.6 | 2.13× faster |
| logical and | 3 elements | 243.0 | 114.0 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| size | 1,024 elements | 196.8 | 92.2 | 2.13× faster |
| isscalar | 3 elements | 507.1 | 237.5 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,450.0 | 2.14× faster |
| integer true divide | 1,024 elements, int64 | 1,175.9 | 549.4 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,981.0 | 2,327.1 | 2.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| integer divide | 1,024 elements, int64 | 1,172.8 | 546.3 | 2.15× faster |
| isscalar | 1,024 elements | 512.1 | 238.5 | 2.15× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 574.3 | 267.4 | 2.15× faster |
| empty like | 1,024 elements | 199.3 | 92.7 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,300.0 | 2,000.0 | 2.15× faster |
| Output reuse: arccos | 8 × 3, float64 | 425.8 | 198.0 | 2.15× faster |
| column stack | 1,024 elements | 1,610.2 | 748.6 | 2.15× faster |
| bitwise or | 3 elements | 247.6 | 115.1 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| integer operator.negative | 1,024 elements, int64 | 388.8 | 180.3 | 2.16× faster |
| Output reuse: fmax | 8 × 3, float64 | 406.0 | 188.2 | 2.16× faster |
| squeeze | 1 × 16 × 64 | 236.5 | 109.6 | 2.16× faster |
| Output reuse: multiply | 8 × 3, float64 | 406.0 | 188.1 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 4,900.0 | 2.16× faster |
| integer pow | 3 elements, int64 | 246.1 | 113.7 | 2.16× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 900.0 | 2.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 900.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 900.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| integer equal | 3 elements, int64 | 241.3 | 111.3 | 2.17× faster |
| size | 3 elements | 196.8 | 90.7 | 2.17× faster |
| Output reuse: tan | 512 × 3, float64 | 5,792.9 | 2,663.8 | 2.17× faster |
| operator.left shift | 3 elements | 253.4 | 116.5 | 2.18× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,750.5 | 5,400.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,700.0 | 1,700.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,600.0 | 3,950.0 | 2.18× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 340.9 | 156.3 | 2.18× faster |
| integer remainder | 3 elements, int64 | 239.3 | 109.7 | 2.18× faster |
| integer not equal | 3 elements, int64 | 243.3 | 111.0 | 2.19× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 965.0 | 440.0 | 2.19× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 391.1 | 178.3 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,400.5 | 6,100.0 | 2.20× faster |
| integer add | 3 elements, int64 | 235.4 | 107.1 | 2.20× faster |
| Output reuse: exp | 512 × 3, float64 | 4,604.7 | 2,094.4 | 2.20× faster |
| integer less | 3 elements, int64 | 244.3 | 111.1 | 2.20× faster |
| interp.periodic | 1,024 elements | 21,338.0 | 9,703.6 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| integer mod | 3 elements, int64 | 241.0 | 109.5 | 2.20× faster |
| logical not | 1,024 elements | 671.5 | 305.0 | 2.20× faster |
| integer greater equal | 3 elements, int64 | 245.2 | 111.2 | 2.21× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,921.9 | 3,139.1 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,450.0 | 2.21× faster |
| tan | 3 elements | 229.9 | 104.1 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| cos | 3 elements | 229.8 | 103.9 | 2.21× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,208.3 | 546.0 | 2.21× faster |
| less | 3 elements | 246.6 | 111.4 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| integer less equal | 3 elements, int64 | 243.4 | 109.9 | 2.21× faster |
| operator.floordiv | 3 elements | 235.9 | 106.5 | 2.22× faster |
| bool | scalar 3 | 160.6 | 72.4 | 2.22× faster |
| integer multiply | 3 elements, int64 | 240.2 | 108.1 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 899.9 | 2.22× faster |
| integer subtract | 3 elements, int64 | 241.1 | 108.3 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,900.0 | 2,200.0 | 2.23× faster |
| bool | scalar 1,024 | 160.6 | 71.9 | 2.23× faster |
| arccos | 3 elements | 230.1 | 103.0 | 2.23× faster |
| integer greater | 3 elements, int64 | 244.9 | 109.6 | 2.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 850.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 11,650.0 | 5,200.0 | 2.24× faster |
| 2D vector component-wise division | pre-existing rows | 264.0 | 117.7 | 2.24× faster |
| Output reuse: maximum | 8 × 3, float64 | 411.0 | 183.2 | 2.24× faster |
| equal | 3 elements | 250.2 | 111.4 | 2.25× faster |
| not equal | 3 elements | 242.1 | 107.7 | 2.25× faster |
| Arguments: tobytes order | 512 × 3, float64 | 713.0 | 316.9 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.5 | 800.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,350.5 | 600.0 | 2.25× faster |
| greater | 3 elements | 248.5 | 110.3 | 2.25× faster |
| sum method: out | 8 × 4 × 3, float64 | 925.0 | 410.0 | 2.26× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,050.0 | 2.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,150.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 425.8 | 188.1 | 2.26× faster |
| integer positive | 3 elements, int64 | 220.1 | 97.2 | 2.26× faster |
| copysign | 1,024 elements | 698.5 | 308.4 | 2.26× faster |
| invert | 3 elements | 222.4 | 98.0 | 2.27× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 415.9 | 183.2 | 2.27× faster |
| bitwise not | 3 elements | 222.8 | 98.1 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 901.1 | 396.1 | 2.27× faster |
| sign | 3 elements | 229.1 | 100.7 | 2.28× faster |
| logical not | 3 elements | 226.2 | 99.4 | 2.28× faster |
| 3D vector component-wise division | pre-existing rows | 270.3 | 118.7 | 2.28× faster |
| Output reuse: hypot | 8 × 3, float64 | 485.2 | 212.9 | 2.28× faster |
| bitwise invert | 3 elements | 223.5 | 98.0 | 2.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.5 | 2.28× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| less equal | 3 elements | 253.8 | 110.7 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 266.5 | 116.2 | 2.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 850.0 | 2.29× faster |
| integer operator.power | 3 elements, int64 | 259.5 | 113.1 | 2.29× faster |
| integer minimum | 3 elements, int64 | 244.7 | 106.6 | 2.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| integer negative | 3 elements, int64 | 221.7 | 96.3 | 2.30× faster |
| integer maximum | 3 elements, int64 | 244.4 | 106.1 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,650.0 | 1,150.0 | 2.30× faster |
| positive | 3 elements | 226.1 | 98.1 | 2.30× faster |
| Output reuse: minimum | 8 × 3, float64 | 411.0 | 178.2 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,150.0 | 4,400.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,406.3 | 1,039.7 | 2.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 574.3 | 247.6 | 2.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 415.9 | 178.2 | 2.33× faster |
| operator.right shift | 3 elements | 268.4 | 114.6 | 2.34× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,044.7 | 445.6 | 2.34× faster |
| operator.xor | 3 elements | 256.7 | 109.3 | 2.35× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| tan | 1,024 elements | 4,411.0 | 1,876.9 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.5 | 1,000.0 | 2.35× faster |
| greater equal | 3 elements | 262.4 | 111.6 | 2.35× faster |
| integer positive | 1,024 elements, int64 | 425.9 | 181.1 | 2.35× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.5 | 114.5 | 2.35× faster |
| integer abs | 3 elements, int64 | 220.1 | 93.5 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,085.0 | 460.0 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.5 | 4,400.0 | 2.36× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.4 | 113.9 | 2.37× faster |
| integer operator.remainder | 3 elements, int64 | 260.4 | 110.0 | 2.37× faster |
| integer absolute | 1,024 elements, int64 | 425.1 | 179.2 | 2.37× faster |
| arccos | 1,024 elements | 4,141.9 | 1,745.8 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,450.0 | 4,400.0 | 2.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 426.7 | 179.6 | 2.38× faster |
| integer absolute | 3 elements, int64 | 221.5 | 93.2 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,000.0 | 2,100.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,000.0 | 1,250.5 | 2.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| Output reuse: power | 512 × 3, float64 | 9,818.3 | 4,089.8 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,200.0 | 2.40× faster |
| integer operator.not equal | 3 elements, int64 | 267.0 | 111.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,700.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,650.5 | 1,100.5 | 2.41× faster |
| integer operator.greater equal | 3 elements, int64 | 266.2 | 110.4 | 2.41× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,000.0 | 5,800.0 | 2.41× faster |
| Output reuse: round | 8 × 3, float64 | 693.2 | 287.1 | 2.41× faster |
| integer operator.subtract | 3 elements, int64 | 269.3 | 111.5 | 2.42× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D vector absolute value | pre-existing rows | 224.1 | 92.6 | 2.42× faster |
| divmod | 1,024 elements | 4,843.6 | 1,999.0 | 2.42× faster |
| hypot | 1,024 elements | 4,244.5 | 1,751.7 | 2.42× faster |
| sin | 3 elements | 241.5 | 99.6 | 2.42× faster |
| sqrt | 3 elements | 222.3 | 91.6 | 2.43× faster |
| abs | 3 elements | 217.3 | 89.5 | 2.43× faster |
| integer operator.equal | 3 elements, int64 | 266.4 | 109.6 | 2.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,505.2 | 618.9 | 2.43× faster |
| result type | 3 elements | 160.6 | 66.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,950.0 | 4,500.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,950.0 | 4,500.0 | 2.43× faster |
| vstack | 1,024 elements | 1,513.5 | 621.2 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.5 | 800.0 | 2.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,000.0 | 410.0 | 2.44× faster |
| integer operator.greater | 3 elements, int64 | 265.7 | 108.9 | 2.44× faster |
| result type | 1,024 elements | 160.8 | 65.9 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,089.3 | 445.6 | 2.44× faster |
| negative | 3 elements | 228.2 | 93.3 | 2.45× faster |
| array equiv | 1,024 elements | 1,184.8 | 483.3 | 2.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,550.0 | 2.45× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,350.0 | 3,800.0 | 2.46× faster |
| bitwise invert | 1,024 elements | 441.0 | 179.2 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,600.0 | 2.46× faster |
| diag | 32 elements | 908.2 | 368.8 | 2.46× faster |
| invert | 1,024 elements | 441.3 | 179.1 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,350.5 | 2.47× faster |
| bitwise not | 1,024 elements | 442.4 | 179.2 | 2.47× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,950.5 | 1,600.0 | 2.47× faster |
| Output reuse: equal | 8 × 3, float64 | 415.9 | 168.4 | 2.47× faster |
| Output reuse: less equal | 8 × 3, float64 | 415.9 | 168.3 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,150.0 | 4,500.0 | 2.48× faster |
| absolute | 3 elements | 225.4 | 90.9 | 2.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 2,700.0 | 2.48× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,376.5 | 554.6 | 2.48× faster |
| integer operator.absolute | 1,024 elements, int64 | 443.7 | 178.6 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 266.1 | 107.0 | 2.49× faster |
| 3D vector unary plus | pre-existing rows | 244.1 | 98.1 | 2.49× faster |
| log10 | 1,024 elements | 5,110.1 | 2,053.3 | 2.49× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 999.9 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 447.8 | 179.1 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,250.5 | 900.0 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 237.1 | 94.8 | 2.50× faster |
| integer operator.add | 3 elements, int64 | 268.9 | 107.2 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,800.0 | 4,300.0 | 2.51× faster |
| 3D vector absolute value | pre-existing rows | 228.2 | 90.8 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| integer operator.positive | 3 elements, int64 | 240.3 | 95.3 | 2.52× faster |
| 2D vector unary plus | pre-existing rows | 244.5 | 96.9 | 2.52× faster |
| Output reuse: add | 8 × 3, float64 | 475.3 | 188.2 | 2.53× faster |
| repeat | 1,024 elements | 1,713.3 | 678.2 | 2.53× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 950.0 | 2.53× faster |
| Output reuse: fmin | 8 × 3, float64 | 475.3 | 188.1 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,650.0 | 5,400.0 | 2.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 2,650.0 | 2.53× faster |
| Output reuse: less | 8 × 3, float64 | 425.8 | 168.4 | 2.53× faster |
| Array method: prod | 3 elements | 427.8 | 169.0 | 2.53× faster |
| frombuffer | 3 elements | 217.6 | 85.8 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 4,100.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| frombuffer | 1,024 elements | 219.1 | 86.3 | 2.54× faster |
| integer operator.invert | 3 elements, int64 | 240.8 | 94.7 | 2.54× faster |
| around.decimals | 3 elements | 1,506.1 | 591.4 | 2.55× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,860.0 | 730.0 | 2.55× faster |
| Output reuse: divide | 8 × 3, float64 | 480.2 | 188.2 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| unravel index | 3 elements | 501.2 | 195.8 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| Output reuse: power | 8 × 3, float64 | 633.8 | 247.5 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,303.6 | 4,020.4 | 2.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| column stack | 3 elements | 1,097.1 | 425.8 | 2.58× faster |
| integer operator.absolute | 3 elements, int64 | 240.2 | 93.2 | 2.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,135.0 | 440.0 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| squared distance | 1,024 elements | 1,137.2 | 438.9 | 2.59× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,205.0 | 850.0 | 2.59× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,079.4 | 415.9 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 2,800.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,300.5 | 5,100.0 | 2.61× faster |
| reshape | 1,024 elements | 479.9 | 183.9 | 2.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 2,450.5 | 2.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,200.0 | 3,900.0 | 2.62× faster |
| array equal | 1,024 elements | 1,005.4 | 384.2 | 2.62× faster |
| round.decimals | 3 elements | 1,477.3 | 564.1 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.5 | 2,100.0 | 2.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,550.5 | 2,500.0 | 2.62× faster |
| Array method: max | 3 elements | 370.2 | 141.1 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| unravel index | 1,024 elements | 1,761.4 | 670.2 | 2.63× faster |
| shape | 3 elements | 182.4 | 69.4 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,900.0 | 4,900.0 | 2.63× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 386.2 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,300.0 | 2.65× faster |
| Arguments: index range | 512 × 3, float64 | 16,760.0 | 6,317.8 | 2.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,800.5 | 6,300.0 | 2.67× faster |
| Output reuse: cos | 512 × 3, float64 | 5,500.8 | 2,059.7 | 2.67× faster |
| integer operator.less equal | 3 elements, int64 | 281.5 | 105.1 | 2.68× faster |
| cos | 1,024 elements | 4,196.7 | 1,566.3 | 2.68× faster |
| sin out | 512 elements | 1,960.1 | 730.0 | 2.69× faster |
| integer operator.invert | 1,024 elements, int64 | 450.5 | 167.7 | 2.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,015.0 | 750.0 | 2.69× faster |
| count nonzero | 3 elements | 209.2 | 77.8 | 2.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,980.8 | 1,480.4 | 2.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,039.8 | 386.2 | 2.69× faster |
| arctan2 | 1,024 elements | 7,796.5 | 2,894.4 | 2.69× faster |
| eye | 32 × 32 | 908.2 | 337.1 | 2.69× faster |
| Array method: min | 3 elements | 374.0 | 138.8 | 2.69× faster |
| Arguments: unique equal nan | 512 elements | 6,065.3 | 2,247.9 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,650.0 | 2.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,060.1 | 760.0 | 2.71× faster |
| 3D vector negation | pre-existing rows | 247.2 | 91.1 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| Arguments: index range | 8 × 3, float64 | 1,322.0 | 485.2 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,540.8 | 2,762.8 | 2.73× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 1,300.0 | 2.73× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,496.3 | 2,743.0 | 2.73× faster |
| full | 1,024 elements | 626.1 | 229.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,401.0 | 4,900.0 | 2.73× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,584.4 | 579.3 | 2.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,670.0 | 610.1 | 2.74× faster |
| Output reuse: sum | 512 × 3, float64 | 4,733.4 | 1,723.1 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| searchsorted | 1,024 elements | 8,626.3 | 3,126.1 | 2.76× faster |
| diff | 1,024 elements | 1,545.2 | 559.7 | 2.76× faster |
| diag | 3 elements | 714.9 | 258.8 | 2.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 465.4 | 168.4 | 2.76× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 283.9 | 102.7 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,406.9 | 2,307.3 | 2.78× faster |
| Arguments: reshape copy | 8 × 3, float64 | 742.7 | 267.4 | 2.78× faster |
| Output reuse: positive | 512 × 3, float64 | 742.7 | 267.4 | 2.78× faster |
| 2D vector negation | pre-existing rows | 249.6 | 89.7 | 2.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.5 | 2,300.0 | 2.78× faster |
| sin | 1,024 elements | 3,894.1 | 1,399.2 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.5 | 1,400.0 | 2.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.5 | 1,400.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 3,600.0 | 2.81× faster |
| vstack | 3 elements | 1,218.5 | 434.3 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,750.0 | 4,900.0 | 2.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 800.0 | 2.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,300.0 | 4,000.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,300.0 | 4,700.0 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,094.2 | 386.2 | 2.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,100.0 | 1,800.0 | 2.83× faster |
| transpose | 16 × 64 | 306.4 | 108.1 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,250.0 | 2.84× faster |
| array equiv | 3 elements | 1,011.3 | 355.4 | 2.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.5 | 1,300.0 | 2.85× faster |
| sinh | 1,024 elements | 6,062.4 | 2,124.2 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,400.0 | 2.86× faster |
| Output reuse: stack | 8 × 3, float64 | 1,505.2 | 524.9 | 2.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,010.1 | 700.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.5 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,300.0 | 800.0 | 2.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,750.0 | 1,300.0 | 2.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,750.0 | 1,300.0 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| Output reuse: clip | 8 × 3, float64 | 1,267.6 | 435.7 | 2.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.5 | 2,300.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,500.0 | 4,600.0 | 2.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,450.0 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 495.1 | 168.3 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 495.1 | 168.3 | 2.94× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 554.5 | 188.2 | 2.95× faster |
| divmod | 3 elements | 552.0 | 187.3 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| Output reuse: mean | 512 × 3, float64 | 5,094.8 | 1,723.1 | 2.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,000.0 | 2,700.0 | 2.96× faster |
| Arguments: full like shape | 8 × 3, float64 | 821.9 | 277.3 | 2.96× faster |
| stack | 1,024 elements | 1,679.5 | 565.1 | 2.97× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,155.0 | 725.0 | 2.97× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,668.9 | 1,227.9 | 2.99× faster |
| where(condition): 2d | 512 × 2 | 4,160.1 | 1,390.0 | 2.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,164.8 | 3,050.0 | 3.00× faster |
| nonzero | 3 elements | 396.6 | 131.9 | 3.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,950.0 | 2,300.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,900.0 | 4,600.0 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,250.0 | 3.02× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,812.2 | 599.1 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 812.1 | 267.4 | 3.04× faster |
| full like | 1,024 elements | 773.9 | 254.3 | 3.04× faster |
| sort | 3 elements, non-monotonic | 535.9 | 176.0 | 3.04× faster |
| random.randint | 1,024 elements | 8,119.5 | 2,665.5 | 3.05× faster |
| intp | scalar 3 | 216.1 | 70.9 | 3.05× faster |
| shape | 1,024 elements | 182.9 | 60.0 | 3.05× faster |
| random.rand | 3 elements | 389.1 | 127.5 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 389.2 | 127.4 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,450.0 | 4,400.0 | 3.06× faster |
| Output reuse: std | 512 × 3, float64 | 14,898.3 | 4,872.0 | 3.06× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,950.5 | 4,200.0 | 3.08× faster |
| Array method: any | 3 elements | 684.1 | 221.6 | 3.09× faster |
| intp | scalar 1,024 | 219.1 | 70.9 | 3.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,670.0 | 540.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,876.6 | 604.1 | 3.11× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 985.3 | 316.9 | 3.11× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,604.2 | 514.9 | 3.12× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,300.5 | 3,300.0 | 3.12× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,886.4 | 604.1 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| Array protocol: iter | 3 int64 elements | 437.5 | 139.0 | 3.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 610.0 | 3.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,875.0 | 595.0 | 3.15× faster |
| outer | 1,024 elements | 6,252.2 | 1,983.9 | 3.15× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,935.9 | 614.0 | 3.15× faster |
| reshape | 3 elements | 512.1 | 162.1 | 3.16× faster |
| positive | 1,024 elements | 585.1 | 185.0 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,119.0 | 351.5 | 3.18× faster |
| ones | 1,024 elements | 754.8 | 236.7 | 3.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,200.0 | 2,250.0 | 3.20× faster |
| Output reuse: sin | 512 × 3, float64 | 5,842.5 | 1,822.1 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,600.0 | 3,300.0 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,100.0 | 2,200.0 | 3.23× faster |
| Array method: sum | 1,024 elements | 520.4 | 161.2 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,745.0 | 540.0 | 3.23× faster |
| argmax | 1,024 elements | 1,019.7 | 315.3 | 3.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| all | 1,024 elements | 1,189.9 | 365.5 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,150.0 | 3.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 580.0 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 950.0 | 3.26× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,145.0 | 350.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 17,050.0 | 5,200.0 | 3.28× faster |
| nanmax | 1,024 elements, finite/NaN | 1,695.4 | 516.1 | 3.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| nanmin | 1,024 elements, finite/NaN | 1,697.4 | 516.6 | 3.29× faster |
| fliplr | 3 elements | 272.7 | 82.8 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,700.0 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 16,752.1 | 5,078.6 | 3.30× faster |
| Arguments: searchsorted right | 512 elements | 703.1 | 212.9 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,950.0 | 2,100.0 | 3.31× faster |
| stack | 3 elements | 1,248.0 | 376.4 | 3.32× faster |
| Arguments: index tuple | 8 × 3, float64 | 990.3 | 297.1 | 3.33× faster |
| cumprod | 1,024 elements | 3,723.9 | 1,116.6 | 3.34× faster |
| nonzero | 1,024 elements | 2,067.2 | 618.7 | 3.34× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 1,300.0 | 3.35× faster |
| eye | 2 × 2 | 738.6 | 220.6 | 3.35× faster |
| Arguments: interp period | 512 elements | 9,699.5 | 2,891.6 | 3.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,550.0 | 2,250.5 | 3.35× faster |
| array equal | 3 elements | 816.0 | 242.4 | 3.37× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,809.2 | 4,386.8 | 3.38× faster |
| transpose | 1 × 3 | 308.4 | 91.2 | 3.38× faster |
| linspace: dtype=float64 | 512 samples | 3,000.1 | 885.0 | 3.39× faster |
| matmul | 3 elements | 454.7 | 134.1 | 3.39× faster |
| Arguments: std correction | 512 × 3, float64 | 14,764.6 | 4,352.2 | 3.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 1,650.0 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| Array method: any | 1,024 elements | 831.9 | 244.4 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,150.0 | 2,100.0 | 3.40× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 742.7 | 217.8 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,700.0 | 3.41× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,640.1 | 480.0 | 3.42× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,986.5 | 2,614.3 | 3.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,452.8 | 4,203.6 | 3.44× faster |
| Output reuse: argmin | 8 × 3, float64 | 698.1 | 203.0 | 3.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| isneginf | 1,024 elements | 1,039.1 | 301.4 | 3.45× faster |
| trace | 32 × 32 | 723.3 | 209.2 | 3.46× faster |
| ravel multi index | 3 elements | 556.7 | 160.6 | 3.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,069.6 | 594.2 | 3.48× faster |
| int64 | scalar 1,024 | 212.7 | 61.0 | 3.49× faster |
| flatnonzero | 3 elements | 720.8 | 206.7 | 3.49× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 485.4 | 139.1 | 3.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,900.0 | 1,400.0 | 3.50× faster |
| broadcast arrays | 1,024 elements | 866.0 | 245.4 | 3.53× faster |
| int64 | scalar 3 | 213.7 | 60.5 | 3.53× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,085.0 | 590.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| trace | 1 × 3 | 722.3 | 203.7 | 3.55× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 509.7 | 143.6 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,350.0 | 1,500.0 | 3.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,535.0 | 430.0 | 3.57× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.4 | 144.9 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D vector addition | indexed row, tuple as left operand | 519.5 | 145.3 | 3.58× faster |
| broadcast arrays | 3 elements | 890.8 | 248.9 | 3.58× faster |
| Output reuse: radians | 512 × 3, float64 | 1,455.7 | 406.0 | 3.59× faster |
| matmul | 1,024 elements | 769.0 | 214.0 | 3.59× faster |
| 3D vector addition | indexed row, tuple as left operand | 535.4 | 148.5 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 516.8 | 143.3 | 3.61× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,735.0 | 480.0 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.6 | 145.0 | 3.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,900.0 | 800.0 | 3.62× faster |
| identity | 32 × 32 | 1,306.8 | 359.4 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,550.5 | 2,900.0 | 3.64× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 526.9 | 144.7 | 3.64× faster |
| ix  | 1,024 elements | 1,583.0 | 434.5 | 3.64× faster |
| Array method: sum | 3 elements | 352.8 | 96.5 | 3.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,654.3 | 1,544.8 | 3.66× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,945.0 | 530.0 | 3.67× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,683.7 | 1,000.1 | 3.68× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.5 | 950.0 | 3.68× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,782.9 | 1,297.2 | 3.69× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.7 | 139.2 | 3.69× faster |
| deg2rad | 1,024 elements | 1,056.2 | 285.7 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 541.1 | 146.3 | 3.70× faster |
| radians | 1,024 elements | 1,055.3 | 285.3 | 3.70× faster |
| zeros like: dtype=bool | 8 elements | 815.0 | 220.0 | 3.70× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,668.9 | 990.2 | 3.71× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,104.1 | 297.1 | 3.72× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,787.9 | 1,287.3 | 3.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,800.0 | 2,900.0 | 3.72× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,089.9 | 1,366.5 | 3.72× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,783.3 | 1,817.1 | 3.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 546.1 | 146.2 | 3.74× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.2 | 267.4 | 3.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,750.5 | 1,000.0 | 3.75× faster |
| ones like | 1,024 elements | 889.4 | 237.0 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 541.3 | 144.2 | 3.75× faster |
| distance | 1,024 elements | 1,591.7 | 423.7 | 3.76× faster |
| ix  | 3 elements | 1,571.1 | 418.2 | 3.76× faster |
| Output reuse: prod | 512 × 3, float64 | 3,688.7 | 980.4 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.8 | 140.8 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 540.0 | 143.5 | 3.76× faster |
| where | 3 elements | 481.2 | 127.7 | 3.77× faster |
| diff | 3 elements | 1,284.5 | 340.6 | 3.77× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,680.0 | 445.0 | 3.78× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,550.0 | 410.0 | 3.78× faster |
| moveaxis | 1 × 3 | 1,954.7 | 515.6 | 3.79× faster |
| meshgrid | two 32-element vectors | 7,382.0 | 1,946.8 | 3.79× faster |
| moveaxis | 16 × 64 | 1,934.9 | 506.1 | 3.82× faster |
| integer operator.matmul | 3 elements, int64 | 463.3 | 120.7 | 3.84× faster |
| fliplr | 1,024 elements | 278.6 | 72.4 | 3.85× faster |
| vecdot | 3 elements | 359.9 | 93.2 | 3.86× faster |
| integer divide | 3 elements, int64 | 513.6 | 132.9 | 3.86× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 921.0 | 237.6 | 3.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: var | 512 × 3, float64 | 14,403.2 | 3,703.6 | 3.89× faster |
| flatnonzero | 1,024 elements | 2,364.2 | 607.3 | 3.89× faster |
| 2D vector addition | indexed row, tuple as right operand | 559.9 | 143.8 | 3.89× faster |
| where | 1,024 elements | 1,054.1 | 269.6 | 3.91× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,396.2 | 356.5 | 3.92× faster |
| hstack | 1,024 elements | 1,289.4 | 327.8 | 3.93× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,500.0 | 380.0 | 3.95× faster |
| linspace: dtype=int64 | 512 samples | 3,910.0 | 990.0 | 3.95× faster |
| Output reuse: argmax | 8 × 3, float64 | 821.9 | 207.9 | 3.95× faster |
| linspace: dtype=bool | 512 samples | 3,325.1 | 840.0 | 3.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,150.0 | 1,300.0 | 3.96× faster |
| rollaxis | 1 × 3 | 500.2 | 125.9 | 3.97× faster |
| full | 3 elements | 415.4 | 104.1 | 3.99× faster |
| 3D vector addition | indexed row, tuple as right operand | 578.6 | 144.8 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| rollaxis | 16 × 64 | 505.2 | 125.9 | 4.01× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 435.1 | 108.4 | 4.01× faster |
| linspace: retstep=True | 512 samples | 2,945.0 | 730.0 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.4 | 111.1 | 4.05× faster |
| zeros like: dtype=float | 8 elements | 850.0 | 210.0 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 444.7 | 109.6 | 4.06× faster |
| integer true divide | 3 elements, int64 | 525.4 | 129.2 | 4.07× faster |
| 2D vector addition | existing row, tuple as left operand | 445.9 | 109.6 | 4.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,850.0 | 700.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as left operand | 443.4 | 108.9 | 4.07× faster |
| Output reuse: amax | 512 × 3, float64 | 8,283.4 | 2,030.0 | 4.08× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,390.0 | 340.0 | 4.09× faster |
| inner | 1,024 elements | 739.1 | 179.5 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 850.0 | 4.12× faster |
| Arguments: ones like shape | 8 × 3, float64 | 940.8 | 227.8 | 4.13× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,012.0 | 3,381.7 | 4.14× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,254.7 | 3,431.2 | 4.15× faster |
| broadcast shapes | 1,024 elements | 843.2 | 202.8 | 4.16× faster |
| bincount | 1,024 elements | 1,133.3 | 272.2 | 4.16× faster |
| Array method: all | 3 elements | 600.9 | 143.8 | 4.18× faster |
| frombuffer.offset | 1,024 elements | 409.0 | 97.7 | 4.19× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 456.6 | 108.9 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 460.9 | 109.8 | 4.20× faster |
| 2D vector addition | existing row, tuple as right operand | 451.4 | 107.4 | 4.20× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 190.0 | 4.21× faster |
| ptp | 1,024 elements | 1,405.9 | 333.6 | 4.21× faster |
| frombuffer.offset | 3 elements | 409.5 | 96.7 | 4.23× faster |
| Arguments: searchsorted right | 8 elements | 797.1 | 188.2 | 4.24× faster |
| 3D vector addition | existing row, tuple as left operand | 465.2 | 109.8 | 4.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,450.0 | 1,050.0 | 4.24× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,574.5 | 371.3 | 4.24× faster |
| 3D vector subtraction | existing row, tuple as left operand | 464.0 | 109.4 | 4.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,590.0 | 610.0 | 4.25× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,307.2 | 307.0 | 4.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 464.3 | 109.0 | 4.26× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,099.7 | 960.5 | 4.27× faster |
| unique: return index | 512 elements | 7,540.0 | 1,765.0 | 4.27× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,396.3 | 326.8 | 4.27× faster |
| expand dims | 1,024 elements | 1,135.7 | 265.2 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 455.5 | 106.2 | 4.29× faster |
| take | 3 elements | 662.3 | 154.2 | 4.30× faster |
| 3D vector addition | existing row, tuple as right operand | 467.5 | 108.7 | 4.30× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,035.4 | 1,168.5 | 4.31× faster |
| degrees | 1,024 elements | 1,059.5 | 245.6 | 4.31× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,455.7 | 336.7 | 4.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 461.8 | 106.5 | 4.34× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| Arguments: var correction | 512 × 3, float64 | 14,200.2 | 3,262.9 | 4.35× faster |
| isposinf | 1,024 elements | 1,314.7 | 301.4 | 4.36× faster |
| cumsum | 1,024 elements | 3,743.3 | 854.6 | 4.38× faster |
| integer operator.true divide | 3 elements, int64 | 545.6 | 124.4 | 4.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 1,000.0 | 4.40× faster |
| Output reuse: logical and | 8 × 3, float64 | 871.4 | 198.0 | 4.40× faster |
| interp | 1,024 elements | 3,031.9 | 688.1 | 4.41× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,703.2 | 386.2 | 4.41× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,421.0 | 321.8 | 4.42× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,317.0 | 297.1 | 4.43× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,325.3 | 6,385.1 | 4.44× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 180.0 | 4.44× faster |
| operator.matmul | 3 elements | 368.8 | 82.8 | 4.45× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,120.3 | 6,535.1 | 4.46× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,396.7 | 985.4 | 4.46× faster |
| round | 1,024 elements | 830.3 | 185.2 | 4.48× faster |
| linspace: endpoint=False | 512 samples | 2,610.0 | 580.0 | 4.50× faster |
| dot | 1,024 elements | 669.1 | 148.5 | 4.51× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 469.9 | 103.9 | 4.52× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,950.5 | 2,200.0 | 4.52× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,777.7 | 614.0 | 4.52× faster |
| broadcast shapes | 3 elements | 864.1 | 190.4 | 4.54× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,030.8 | 1,544.8 | 4.55× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,431.4 | 970.4 | 4.57× faster |
| interp.unordered | 3 elements | 460.5 | 100.6 | 4.58× faster |
| clip | 1,024 elements | 1,557.7 | 340.1 | 4.58× faster |
| expand dims | 3 elements | 1,136.7 | 247.4 | 4.59× faster |
| repeat | 3 elements | 604.3 | 130.9 | 4.62× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,931.6 | 1,277.4 | 4.64× faster |
| array split | 1,024 elements | 4,194.9 | 899.8 | 4.66× faster |
| broadcast to | 1,024 elements | 1,571.0 | 336.1 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 447.7 | 95.5 | 4.69× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,210.0 | 470.0 | 4.70× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,715.2 | 5,680.0 | 4.70× faster |
| Output reuse: isneginf | 8 × 3, float64 | 792.2 | 168.3 | 4.71× faster |
| inner | 3 elements | 435.3 | 92.2 | 4.72× faster |
| array | 1,024 elements | 17,014.7 | 3,555.6 | 4.79× faster |
| identity | 2 × 2 | 1,093.1 | 228.0 | 4.79× faster |
| Array protocol: reversed | 1,024 int64 elements | 24,421.2 | 5,084.6 | 4.80× faster |
| full like | 3 elements | 543.3 | 113.0 | 4.81× faster |
| zeros like: dtype=float | 512 elements | 915.0 | 190.0 | 4.82× faster |
| squared length | 1,024 elements | 702.7 | 145.3 | 4.84× faster |
| array split | 3 elements | 3,640.2 | 752.5 | 4.84× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,980.2 | 5,370.0 | 4.84× faster |
| Output reuse: logical or | 8 × 3, float64 | 911.1 | 188.1 | 4.84× faster |
| operator.matmul | 1,024 elements | 740.1 | 152.7 | 4.85× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,688.8 | 965.4 | 4.86× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 975.1 | 200.0 | 4.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,466.7 | 1,728.0 | 4.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,110.0 | 430.0 | 4.91× faster |
| interp | 3 elements | 516.6 | 105.1 | 4.92× faster |
| meshgrid | two 3-element vectors | 6,720.2 | 1,365.3 | 4.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| split | 1,024 elements | 4,695.6 | 952.8 | 4.93× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,975.0 | 400.0 | 4.94× faster |
| split | 3 elements | 4,086.9 | 823.9 | 4.96× faster |
| around | 1,024 elements | 858.6 | 172.5 | 4.98× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,395.0 | 480.0 | 4.99× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,895.1 | 580.0 | 4.99× faster |
| Array protocol: iter | 1,024 int64 elements | 24,729.2 | 4,899.5 | 5.05× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,950.8 | 386.2 | 5.05× faster |
| rad2deg | 1,024 elements | 1,203.4 | 237.1 | 5.08× faster |
| broadcast to | 3 elements | 1,579.9 | 310.8 | 5.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 1,400.0 | 5.11× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.1 | 430.0 | 5.19× faster |
| 3D vector dot product | pre-existing rows | 361.7 | 69.6 | 5.20× faster |
| dot | 3 elements | 353.7 | 68.0 | 5.20× faster |
| 2D vector dot product | pre-existing rows | 360.0 | 68.9 | 5.22× faster |
| argwhere | 1,024 elements | 3,189.8 | 608.2 | 5.24× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,663.6 | 316.9 | 5.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,390.0 | 455.1 | 5.25× faster |
| 2D vector cross product | pre-existing rows | 363.0 | 68.9 | 5.27× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,272.6 | 430.8 | 5.28× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,203.1 | 227.8 | 5.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| amin | 1,024 elements | 968.7 | 181.9 | 5.33× faster |
| Array method: mean | 1,024 elements | 1,483.2 | 278.1 | 5.33× faster |
| amax | 1,024 elements | 974.8 | 180.8 | 5.39× faster |
| Output reuse: prod | 8 × 3, float64 | 1,123.9 | 208.0 | 5.40× faster |
| std | 1,024 elements | 5,454.1 | 1,006.8 | 5.42× faster |
| Output reuse: all | 8 × 3, float64 | 1,148.7 | 208.0 | 5.52× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,039.8 | 188.2 | 5.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,500.0 | 1,350.5 | 5.55× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,773.0 | 851.6 | 5.60× faster |
| Output reuse: amin | 512 × 3, float64 | 8,080.4 | 1,435.8 | 5.63× faster |
| zeros like: dtype=int | 512 elements | 1,075.0 | 190.0 | 5.66× faster |
| argmin | 1,024 elements | 1,025.2 | 179.9 | 5.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| Arguments: index memoryview | 8 × 3, float64 | 960.6 | 168.4 | 5.70× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,520.0 | 440.1 | 5.73× faster |
| Array method: mean | 3 elements | 1,382.6 | 240.9 | 5.74× faster |
| hstack | 3 elements | 876.8 | 152.6 | 5.75× faster |
| linalg.det | 32 × 32 | 5,708.6 | 986.8 | 5.78× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,430.0 | 420.0 | 5.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 1,050.0 | 5.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 410.0 | 5.83× faster |
| squared length | 3 elements | 382.1 | 65.3 | 5.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,450.0 | 1,100.0 | 5.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,350.0 | 1,250.0 | 5.88× faster |
| 3D vector squared length | pre-existing rows | 390.5 | 66.2 | 5.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 230.0 | 5.91× faster |
| diagflat | 32 elements | 2,472.2 | 417.9 | 5.92× faster |
| 2D vector squared length | pre-existing rows | 391.3 | 65.8 | 5.95× faster |
| Output reuse: sum | 8 × 3, float64 | 1,366.5 | 227.8 | 6.00× faster |
| determinant | 32 × 32 | 5,951.9 | 982.1 | 6.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,350.1 | 2,515.0 | 6.10× faster |
| around | 3 elements | 709.4 | 115.5 | 6.14× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,540.1 | 1,540.0 | 6.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,011.0 | 1,128.9 | 6.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,320.1 | 1,500.0 | 6.21× faster |
| Output reuse: isposinf | 8 × 3, float64 | 985.3 | 158.5 | 6.22× faster |
| Output reuse: amax | 8 × 3, float64 | 1,425.9 | 227.8 | 6.26× faster |
| unique: return index | 8 elements | 2,570.0 | 410.0 | 6.27× faster |
| argmax | 3 elements | 743.1 | 118.5 | 6.27× faster |
| argsort | 3 elements, non-monotonic | 790.7 | 125.4 | 6.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,405.1 | 1,490.0 | 6.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 950.0 | 6.32× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,638.9 | 257.5 | 6.36× faster |
| linspace: dtype=int64 | 8 samples | 3,000.0 | 470.1 | 6.38× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,150.0 | 180.0 | 6.39× faster |
| Array protocol: contains | 1,024 int64 elements | 1,126.9 | 176.3 | 6.39× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,619.0 | 252.5 | 6.41× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,950.5 | 1,700.0 | 6.44× faster |
| ones | 3 elements | 553.0 | 85.6 | 6.46× faster |
| isneginf | 3 elements | 805.1 | 123.9 | 6.50× faster |
| Output reuse: amin | 8 × 3, float64 | 1,421.0 | 217.9 | 6.52× faster |
| Output reuse: any | 8 × 3, float64 | 1,356.6 | 208.0 | 6.52× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,175.0 | 180.0 | 6.53× faster |
| random.uniform | 3 elements | 901.7 | 138.0 | 6.53× faster |
| tile | 1,024 elements | 2,069.7 | 316.3 | 6.54× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,950.8 | 297.0 | 6.57× faster |
| sum | 1,024 elements | 1,082.9 | 164.4 | 6.59× faster |
| isclose | 1,024 elements | 9,717.4 | 1,468.4 | 6.62× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,855.1 | 430.0 | 6.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 900.0 | 6.67× faster |
| ravel multi index | 1,024 elements | 3,615.9 | 535.4 | 6.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 900.0 | 6.78× faster |
| searchsorted | 3 elements | 615.2 | 90.7 | 6.78× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,900.0 | 1,600.0 | 6.81× faster |
| ones like | 3 elements | 666.3 | 96.7 | 6.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,100.1 | 1,900.0 | 6.89× faster |
| linspace: dtype=bool | 8 samples | 2,830.0 | 410.0 | 6.90× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,648.7 | 237.7 | 6.94× faster |
| zeros like | 1,024 elements | 885.7 | 127.4 | 6.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,650.0 | 1,100.0 | 6.95× faster |
| diagflat | 3 elements | 2,139.1 | 307.4 | 6.96× faster |
| any | 3 elements | 1,074.3 | 154.2 | 6.97× faster |
| argmin | 3 elements | 704.4 | 100.1 | 7.04× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,257.6 | 178.3 | 7.05× faster |
| round | 3 elements | 667.7 | 94.4 | 7.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.5 | 800.0 | 7.13× faster |
| linspace: retstep=True | 8 samples | 2,440.0 | 340.0 | 7.18× faster |
| linspace: dtype=float64 | 8 samples | 2,875.0 | 400.0 | 7.19× faster |
| cumsum | 3 elements | 938.4 | 129.9 | 7.22× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,160.2 | 3,480.0 | 7.23× faster |
| linspace: endpoint=False | 8 samples | 2,250.0 | 310.0 | 7.26× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,850.0 | 800.0 | 7.31× faster |
| zeros like | 3 elements | 655.5 | 89.6 | 7.32× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,594.3 | 217.9 | 7.32× faster |
| ptp | 3 elements | 1,165.0 | 159.1 | 7.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 900.0 | 7.33× faster |
| Arguments: interp period | 8 elements | 5,159.3 | 703.0 | 7.34× faster |
| linspace | 1,024 elements | 2,971.6 | 404.6 | 7.34× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,900.0 | 800.0 | 7.38× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,750.2 | 3,460.0 | 7.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,750.0 | 900.0 | 7.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 999.9 | 7.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,366.5 | 178.2 | 7.67× faster |
| prod | 3 elements | 925.1 | 120.5 | 7.68× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,080.1 | 400.0 | 7.70× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,175.0 | 280.1 | 7.77× faster |
| allclose | 1,024 elements | 10,893.3 | 1,389.6 | 7.84× faster |
| any | 1,024 elements | 1,229.9 | 154.2 | 7.98× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,400.0 | 800.0 | 8.00× faster |
| outer | 3 elements | 1,146.6 | 143.3 | 8.00× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,975.1 | 1,490.0 | 8.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,145.2 | 3,115.0 | 8.07× faster |
| interp.unordered | 1,024 elements | 36,135.3 | 4,469.6 | 8.08× faster |
| nansum | 1,024 elements, finite/NaN | 4,026.4 | 493.3 | 8.16× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,906.2 | 232.7 | 8.19× faster |
| mean | 1,024 elements | 1,750.0 | 212.7 | 8.23× faster |
| indices | 2 × 2 | 1,554.6 | 188.4 | 8.25× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,510.2 | 2,940.0 | 8.34× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,700.0 | 800.0 | 8.38× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,520.1 | 180.0 | 8.45× faster |
| amax | 3 elements | 842.9 | 98.7 | 8.54× faster |
| amin | 3 elements | 868.0 | 100.4 | 8.65× faster |
| Output reuse: any | 512 × 3, float64 | 4,733.4 | 539.7 | 8.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,575.2 | 3,010.0 | 8.83× faster |
| sum | 3 elements | 912.0 | 103.1 | 8.85× faster |
| 2D vector squared distance | pre-existing rows | 622.4 | 70.2 | 8.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,670.2 | 2,990.0 | 8.92× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,145.0 | 240.0 | 8.94× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,995.2 | 2,975.1 | 9.07× faster |
| 3D vector squared distance | pre-existing rows | 635.4 | 69.7 | 9.12× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,175.3 | 2,970.0 | 9.15× faster |
| clip | 3 elements | 1,248.2 | 136.3 | 9.16× faster |
| fabs | 1,024 elements | 1,789.6 | 194.3 | 9.21× faster |
| interp.periodic | 3 elements | 4,915.7 | 531.9 | 9.24× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,526.4 | 1,772.3 | 9.32× faster |
| 2D vector length (norm) | pre-existing rows | 748.7 | 79.1 | 9.47× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,970.6 | 207.9 | 9.48× faster |
| roll | 1,024 elements | 4,229.1 | 441.7 | 9.57× faster |
| Output reuse: all | 512 × 3, float64 | 4,862.1 | 505.0 | 9.63× faster |
| cross | 1,024 × 3 | 15,124.8 | 1,568.3 | 9.64× faster |
| squared distance | 3 elements | 644.6 | 66.0 | 9.77× faster |
| linalg.norm | 3 elements | 724.9 | 74.0 | 9.80× faster |
| isposinf | 3 elements | 1,019.7 | 103.6 | 9.84× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,634.1 | 267.4 | 9.85× faster |
| all | 3 elements | 997.5 | 101.2 | 9.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,585.1 | 760.0 | 9.98× faster |
| distance | 3 elements | 998.8 | 98.9 | 10.10× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,830.0 | 180.0 | 10.17× faster |
| 3D vector distance | pre-existing rows | 1,030.9 | 101.0 | 10.21× faster |
| 2D vector distance | pre-existing rows | 1,033.6 | 100.6 | 10.27× faster |
| nansum | 3 elements, finite/NaN | 2,146.1 | 207.2 | 10.36× faster |
| 3D vector length (norm) | pre-existing rows | 744.6 | 71.7 | 10.38× faster |
| Output reuse: mean | 8 × 3, float64 | 2,317.2 | 222.8 | 10.40× faster |
| cumprod | 3 elements | 972.5 | 93.1 | 10.45× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,882.9 | 1,454.0 | 10.92× faster |
| linalg.det | 3 × 3 | 1,416.6 | 119.2 | 11.88× faster |
| determinant | 3 × 3 | 1,409.8 | 117.9 | 11.96× faster |
| mean | 3 elements | 1,542.7 | 127.4 | 12.11× faster |
| unique: return counts | 8 elements | 4,555.0 | 370.0 | 12.31× faster |
| Output reuse: std | 8 × 3, float64 | 5,367.2 | 435.7 | 12.32× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,708.4 | 217.9 | 12.43× faster |
| normalize | 3 elements | 1,109.9 | 88.2 | 12.58× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,740.3 | 2,190.0 | 12.67× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,926.5 | 386.2 | 12.76× faster |
| linspace | 3 elements | 2,345.5 | 183.7 | 12.77× faster |
| argwhere | 3 elements | 1,468.5 | 114.1 | 12.87× faster |
| Arguments: unique equal nan | 8 elements | 4,510.6 | 346.6 | 13.01× faster |
| 3D vector normalization | pre-existing rows | 1,173.8 | 89.2 | 13.16× faster |
| random.randint | 3 elements | 2,283.8 | 172.2 | 13.26× faster |
| 2D vector normalization | pre-existing rows | 1,174.7 | 88.0 | 13.35× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,040.1 | 520.0 | 13.54× faster |
| roll | 3 elements | 3,888.6 | 287.0 | 13.55× faster |
| Output reuse: var | 8 × 3, float64 | 5,238.5 | 386.2 | 13.56× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,195.3 | 2,190.0 | 13.79× faster |
| nanmin | 3 elements, finite/NaN | 1,525.4 | 110.5 | 13.80× faster |
| tile | 3 elements | 1,818.4 | 131.4 | 13.84× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,655.3 | 2,180.0 | 14.06× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,905.0 | 550.0 | 14.37× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,950.2 | 1,845.0 | 14.61× faster |
| nanmax | 3 elements, finite/NaN | 1,608.7 | 105.6 | 15.23× faster |
| Arguments: var correction | 8 × 3, float64 | 4,847.2 | 316.9 | 15.30× faster |
| Arguments: unique options | 8 elements | 7,936.9 | 515.0 | 15.41× faster |
| Array protocol: contains | 3 int64 elements | 999.9 | 64.3 | 15.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,665.3 | 1,840.0 | 15.58× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,895.2 | 1,720.0 | 15.64× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,387.0 | 341.6 | 15.77× faster |
| Arguments: std correction | 8 × 3, float64 | 5,010.7 | 316.9 | 15.81× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,782.9 | 297.1 | 16.10× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,555.2 | 1,695.1 | 16.26× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,525.2 | 1,670.0 | 16.48× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,486.0 | 326.8 | 16.79× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,125.2 | 1,365.0 | 18.41× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,502.4 | 831.9 | 18.63× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,270.2 | 1,270.0 | 19.90× faster |
| unique | 3 elements | 4,387.5 | 215.2 | 20.39× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,020.2 | 1,240.0 | 20.98× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,945.2 | 1,230.1 | 21.09× faster |
| std | 3 elements | 4,796.3 | 206.7 | 23.20× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,210.7 | 604.0 | 30.15× faster |
| unique: axis=0, return counts | 512 × 2 | 133,121.1 | 4,340.1 | 30.67× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,300.2 | 620.0 | 31.13× faster |
| unique: axis=0, return counts | 8 × 2 | 17,000.1 | 545.0 | 31.19× faster |
| unique: axis=0, return index | 8 × 2 | 14,710.1 | 460.0 | 31.98× faster |
| Arguments: unique options | 512 elements | 80,309.4 | 2,500.4 | 32.12× faster |
| isclose | 3 elements | 7,866.9 | 243.9 | 32.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 145,041.2 | 3,955.0 | 36.67× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 181,121.8 | 4,886.9 | 37.06× faster |
| unique: axis=0, return index | 512 × 2 | 136,561.1 | 3,350.1 | 40.76× faster |
| allclose | 3 elements | 8,978.3 | 138.8 | 64.69× faster |
| Array protocol: repr | 3 int64 elements | 12,299.1 | 108.5 | 113.36× faster |
| 3D vector cross product | pre-existing rows | 10,699.1 | 92.1 | 116.17× faster |
| cross | 3 elements | 10,415.5 | 88.9 | 117.16× faster |
| coplanar | 4 points | 12,228.7 | 45.7 | 267.59× faster |
| coplanar | 1,024 points | 640,034.2 | 860.4 | 743.88× faster |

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

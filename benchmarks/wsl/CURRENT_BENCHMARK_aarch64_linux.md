# nvarray full benchmark (aarch64, linux)

**2026-12-16 05:03 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.36× faster** · Average nvarray vs NumPy: **3.80× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| sqrt **NumPy wins** | 1,024 elements | 494.4 | 841.3 | 1.70× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 352.3 | 575.9 | 1.63× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 185.2 | 198.9 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.1 | 60.6 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 57.1 | 60.1 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.1 | 60.1 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 58.1 | 59.1 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.8 | 48.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 48.0 | 48.1 | 1.00× slower |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,815.1 | 8,595.2 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 76,697.0 | 72,947.8 | 1.05× faster |
| Array method: tolist | 1,024 elements | 13,892.8 | 13,061.1 | 1.06× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 51,491.4 | 48,176.4 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 148.9 | 139.1 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 148.9 | 139.1 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 148.9 | 139.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 149.0 | 139.0 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 65,577.2 | 61,155.3 | 1.07× faster |
| Array method: tobytes | 3 elements | 84.7 | 77.3 | 1.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 899.9 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 63,104.4 | 56,566.7 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,170.4 | 1,046.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,033.8 | 914.4 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 192.4 | 170.1 | 1.13× faster |
| Array method: reshape | 1,024 elements | 140.9 | 123.7 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.9 | 139.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 154.6 | 134.8 | 1.15× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 700.0 | 600.0 | 1.17× faster |
| Array method: transpose | 3 elements | 162.6 | 139.2 | 1.17× faster |
| Array method: reshape | 3 elements | 146.3 | 124.6 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 127.3 | 108.4 | 1.17× faster |
| Array method: tolist | 3 elements | 125.6 | 106.8 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| Output reuse: square | 512 × 3, float64 | 427.3 | 357.8 | 1.19× faster |
| zeros | 1,024 elements | 168.8 | 139.3 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 168.8 | 139.1 | 1.21× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: ravel | 3 elements | 96.4 | 78.2 | 1.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,200.0 | 1.25× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,121.9 | 894.3 | 1.25× faster |
| Array method: ravel | 1,024 elements | 99.3 | 78.1 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 899.9 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 699.9 | 1.29× faster |
| in-place mod | 3 elements | 894.0 | 695.0 | 1.29× faster |
| Array protocol: reversed | 3 int64 elements | 265.3 | 205.4 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 850.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 999.9 | 1.30× faster |
| empty | 1,024 elements | 126.9 | 97.1 | 1.31× faster |
| square | 1,024 elements | 325.7 | 249.1 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 705.5 | 536.6 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,129.5 | 857.7 | 1.32× faster |
| in-place power | 3 elements | 794.0 | 596.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 899.9 | 1.33× faster |
| take | 1,024 elements | 1,181.0 | 874.7 | 1.35× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| nvarray | 3 elements | 111.3 | 81.5 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.5 | 1,500.0 | 1.37× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 625.5 | 456.7 | 1.37× faster |
| maximum | 1,024 elements | 391.2 | 284.8 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 799.9 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.5 | 800.0 | 1.38× faster |
| multiply | 1,024 elements | 404.3 | 293.9 | 1.38× faster |
| where(condition): 1d | 8 elements | 290.0 | 210.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,050.2 | 7,990.1 | 1.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 715.4 | 516.7 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 650.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,200.1 | 8,080.1 | 1.39× faster |
| divide | 1,024 elements | 404.8 | 292.0 | 1.39× faster |
| count nonzero | 1,024 elements | 430.6 | 310.3 | 1.39× faster |
| flip | 3 elements | 294.9 | 211.8 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,500.0 | 1.40× faster |
| nvarray | 1,024 elements | 172.2 | 123.0 | 1.40× faster |
| true divide | 1,024 elements | 413.5 | 294.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,300.0 | 5,900.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,344.8 | 4,491.5 | 1.41× faster |
| empty | 3 elements | 109.4 | 77.4 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,295.2 | 9,390.2 | 1.42× faster |
| zeros | 3 elements | 113.7 | 80.3 | 1.42× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 850.0 | 600.0 | 1.42× faster |
| atleast 1d | 1,024 elements | 175.5 | 123.8 | 1.42× faster |
| flip | 1,024 elements | 301.3 | 212.3 | 1.42× faster |
| minimum | 1,024 elements | 405.0 | 285.3 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,400.0 | 5,900.0 | 1.42× faster |
| Output reuse: degrees | 8 × 3, float64 | 298.1 | 208.7 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 799.9 | 1.44× faster |
| Arguments: bincount weights | 8 elements | 357.4 | 248.2 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| random.seed | seed value | 1,167.3 | 808.1 | 1.44× faster |
| Arguments: transpose axes | 512 × 3, float64 | 387.2 | 268.0 | 1.44× faster |
| isinf | 1,024 elements | 310.3 | 213.8 | 1.45× faster |
| fabs | 3 elements | 201.4 | 138.7 | 1.45× faster |
| Arguments: sort descending | 512 × 3, float64 | 5,882.3 | 4,049.3 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,441.1 | 1,680.0 | 1.45× faster |
| Arguments: empty like shape | 8 × 3, float64 | 317.7 | 218.4 | 1.45× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,077.6 | 2,104.7 | 1.46× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,019.1 | 694.1 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 804.2 | 546.1 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 2,100.0 | 1.48× faster |
| isnan | 1,024 elements | 316.7 | 213.8 | 1.48× faster |
| Arguments: transpose axes | 8 × 3, float64 | 397.1 | 268.0 | 1.48× faster |
| integer operator.power | 1,024 elements, int64 | 1,275.9 | 860.7 | 1.48× faster |
| add | 1,024 elements | 389.9 | 262.8 | 1.48× faster |
| atleast 1d | 3 elements | 184.0 | 123.8 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 156.1 | 104.9 | 1.49× faster |
| frombuffer.writable | 3 elements | 155.6 | 104.4 | 1.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,935.9 | 1,296.8 | 1.49× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,350.0 | 900.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.5 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 625.4 | 417.0 | 1.50× faster |
| Output reuse: isfinite | 512 × 3, float64 | 402.4 | 268.3 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 521.2 | 347.5 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 800.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 900.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 327.6 | 218.4 | 1.50× faster |
| float64 | scalar 1,024 | 105.9 | 70.6 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 298.1 | 198.7 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.5 | 800.0 | 1.50× faster |
| in-place left shift | 3 elements | 894.0 | 595.5 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,267.9 | 2,832.0 | 1.51× faster |
| bincount | 3 elements | 207.3 | 137.2 | 1.51× faster |
| rint | 1,024 elements | 326.7 | 215.8 | 1.51× faster |
| array | 3 elements | 189.0 | 124.8 | 1.51× faster |
| var | 3 elements | 4,080.4 | 2,693.1 | 1.52× faster |
| less | 1,024 elements | 346.0 | 227.2 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,050.0 | 1.52× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 850.5 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,076.5 | 3,974.7 | 1.53× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 850.0 | 1.53× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 750.0 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 391.8 | 255.1 | 1.54× faster |
| Arguments: bincount weights | 512 elements | 824.0 | 536.5 | 1.54× faster |
| var | 1,024 elements | 4,862.0 | 3,163.0 | 1.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.5 | 650.0 | 1.54× faster |
| float64 | scalar 3 | 106.4 | 69.1 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 367.7 | 238.5 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 334.1 | 216.5 | 1.54× faster |
| Arguments: empty like shape | 512 × 3, float64 | 337.5 | 218.6 | 1.54× faster |
| deg2rad | 3 elements | 188.8 | 122.2 | 1.55× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 337.6 | 218.5 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 576.4 | 372.7 | 1.55× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 4,980.1 | 3,215.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| logical xor | 1,024 elements | 771.9 | 497.6 | 1.55× faster |
| Output reuse: subtract | 512 × 3, float64 | 586.3 | 377.6 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 586.3 | 377.6 | 1.55× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,296.4 | 3,408.3 | 1.55× faster |
| integer multiply | 1,024 elements, int64 | 509.0 | 327.4 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,000.0 | 3,215.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: isnan | 512 × 3, float64 | 417.4 | 268.3 | 1.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 899.9 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 340.7 | 218.4 | 1.56× faster |
| radians | 3 elements | 192.8 | 123.4 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| less equal | 1,024 elements | 334.7 | 214.2 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 341.1 | 218.2 | 1.56× faster |
| rad2deg | 3 elements | 194.7 | 124.1 | 1.57× faster |
| integer subtract | 1,024 elements, int64 | 405.5 | 258.3 | 1.57× faster |
| Array method: copy | 3 elements | 148.6 | 94.6 | 1.57× faster |
| degrees | 3 elements | 194.0 | 123.5 | 1.57× faster |
| in-place power | 1,024 elements | 1,092.0 | 695.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 700.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| sqrt out | 512 elements | 440.0 | 280.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| iterable | 1,024 elements | 95.5 | 60.7 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,238.1 | 2,692.9 | 1.57× faster |
| arctan | 1,024 elements | 2,957.1 | 1,876.6 | 1.58× faster |
| indices | 32 × 32 | 2,042.2 | 1,295.8 | 1.58× faster |
| Output reuse: isinf | 512 × 3, float64 | 407.5 | 258.4 | 1.58× faster |
| sin out | 8 elements | 300.0 | 190.0 | 1.58× faster |
| greater equal | 1,024 elements | 349.1 | 221.0 | 1.58× faster |
| remainder | 3 elements | 216.6 | 137.0 | 1.58× faster |
| equal | 1,024 elements | 344.4 | 217.7 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,600.0 | 6,700.0 | 1.58× faster |
| greater | 1,024 elements | 346.4 | 218.5 | 1.59× faster |
| around.decimals | 1,024 elements | 1,788.6 | 1,126.3 | 1.59× faster |
| mod | 3 elements | 220.8 | 138.6 | 1.59× faster |
| Output reuse: concatenate | 8 × 3, float64 | 506.8 | 318.0 | 1.59× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 506.4 | 317.7 | 1.59× faster |
| integer operator.less equal | 1,024 elements, int64 | 351.2 | 220.3 | 1.59× faster |
| iterable | 3 elements | 96.0 | 60.2 | 1.59× faster |
| integer add | 1,024 elements, int64 | 410.5 | 257.4 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,350.0 | 2,100.0 | 1.60× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,900.0 | 6,200.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.5 | 1.60× faster |
| in-place bitwise or | 1,024 elements | 1,191.0 | 744.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 750.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 750.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 750.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 750.0 | 1.60× faster |
| integer multiply | 3 elements, int64 | 209.9 | 130.8 | 1.60× faster |
| arcsin | 1,024 elements | 3,695.5 | 2,297.3 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,300.5 | 9,501.0 | 1.61× faster |
| Array method: copy | 1,024 elements | 282.6 | 175.2 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 2,256.9 | 1,398.1 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,100.5 | 5,000.0 | 1.62× faster |
| Array method: all | 1,024 elements | 657.9 | 405.9 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| random.rand | 1,024 elements | 3,433.4 | 2,107.8 | 1.63× faster |
| trunc | 3 elements | 203.9 | 124.8 | 1.63× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,300.0 | 6,300.0 | 1.63× faster |
| Array method: flatten | 1,024 elements | 285.0 | 174.3 | 1.64× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 357.5 | 218.4 | 1.64× faster |
| in-place right shift | 3 elements | 894.0 | 546.0 | 1.64× faster |
| integer operator.multiply | 1,024 elements, int64 | 545.0 | 332.7 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 5,000.0 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 280.0 | 1.64× faster |
| in-place right shift | 1,024 elements | 1,142.0 | 695.0 | 1.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.5 | 700.0 | 1.64× faster |
| round.decimals | 1,024 elements | 1,854.2 | 1,127.7 | 1.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 442.2 | 268.3 | 1.65× faster |
| fmax | 1,024 elements | 393.8 | 238.7 | 1.65× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 377.2 | 228.5 | 1.65× faster |
| Output reuse: ceil | 512 × 3, float64 | 427.3 | 258.3 | 1.65× faster |
| Output reuse: rint | 512 × 3, float64 | 427.3 | 258.3 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 363.9 | 219.7 | 1.66× faster |
| Output reuse: arctan | 8 × 3, float64 | 337.9 | 203.7 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,000.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,000.0 | 1.66× faster |
| Arguments: fromiter count | 8 Python integers | 511.3 | 307.8 | 1.66× faster |
| operator.xor | 1,024 elements | 473.2 | 284.6 | 1.66× faster |
| in-place bitwise or | 3 elements | 992.0 | 596.0 | 1.66× faster |
| in-place bitwise xor | 3 elements | 992.0 | 596.0 | 1.66× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 406.9 | 244.3 | 1.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,250.5 | 750.5 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 745.3 | 447.2 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.2 | 148.9 | 1.67× faster |
| in-place floor divide | 3 elements | 992.0 | 595.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 992.5 | 595.0 | 1.67× faster |
| isfinite | 1,024 elements | 308.8 | 184.5 | 1.67× faster |
| exp | 3 elements | 204.9 | 122.3 | 1.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,400.0 | 1.68× faster |
| integer true divide | 1,024 elements, int64 | 1,050.0 | 624.9 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 417.4 | 248.4 | 1.68× faster |
| bitwise and | 1,024 elements | 410.0 | 243.8 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 636.0 | 377.6 | 1.68× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,072.2 | 636.0 | 1.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 369.9 | 219.2 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 268.0 | 158.8 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 370.3 | 219.4 | 1.69× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.5 | 1,600.0 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 755.2 | 447.2 | 1.69× faster |
| fmin.different | 3 elements | 204.9 | 121.3 | 1.69× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.2 | 258.4 | 1.69× faster |
| floor divide | 1,024 elements | 4,130.5 | 2,440.9 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,660.1 | 980.0 | 1.69× faster |
| integer operator.subtract | 1,024 elements, int64 | 440.2 | 259.5 | 1.70× faster |
| fmax | 3 elements | 228.7 | 134.8 | 1.70× faster |
| copy | 3 elements | 258.6 | 152.2 | 1.70× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 506.3 | 297.8 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 337.9 | 198.7 | 1.70× faster |
| integer add | 3 elements, int64 | 204.5 | 120.2 | 1.70× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 5,700.0 | 1.70× faster |
| not equal | 1,024 elements | 374.4 | 220.0 | 1.70× faster |
| bitwise or | 1,024 elements | 416.6 | 244.5 | 1.70× faster |
| log2 | 3 elements | 211.8 | 124.3 | 1.70× faster |
| operator.floordiv | 1,024 elements | 1,178.2 | 691.2 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.5 | 1.71× faster |
| power | 1,024 elements | 5,990.8 | 3,496.9 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,191.0 | 695.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,191.0 | 695.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 699.9 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 699.9 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.5 | 1,400.0 | 1.71× faster |
| arcsinh | 1,024 elements | 5,815.7 | 3,389.7 | 1.72× faster |
| integer not equal | 1,024 elements, int64 | 372.5 | 217.0 | 1.72× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,600.0 | 1.72× faster |
| pow | 1,024 elements | 6,020.4 | 3,498.0 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,100.0 | 4,700.0 | 1.72× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 188.2 | 109.2 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 423.4 | 245.4 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,000.0 | 6,950.5 | 1.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,537.5 | 3,781.0 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 447.2 | 258.4 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.5 | 1,300.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 422.7 | 244.1 | 1.73× faster |
| integer operator.less | 1,024 elements, int64 | 413.2 | 238.6 | 1.73× faster |
| signbit | 1,024 elements | 297.9 | 172.0 | 1.73× faster |
| floor divide | 3 elements | 215.4 | 124.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,200.0 | 4,700.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.5 | 1.75× faster |
| Output reuse: square | 8 × 3, float64 | 278.2 | 159.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 2,050.0 | 1.76× faster |
| Output reuse: floor | 512 × 3, float64 | 437.2 | 248.5 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| atleast 2d | 1,024 elements | 318.2 | 180.5 | 1.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| integer operator.true divide | 3 elements, int64 | 484.3 | 274.4 | 1.76× faster |
| Array method: astype | 1,024 elements | 435.5 | 246.7 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,953.2 | 5,062.8 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: expm1 | 8 × 3, float64 | 352.8 | 198.7 | 1.78× faster |
| concatenate | 1,024 elements | 592.7 | 333.2 | 1.78× faster |
| fromiter | 3 elements | 372.7 | 209.0 | 1.78× faster |
| Array method: min | 1,024 elements | 413.8 | 231.9 | 1.78× faster |
| fmin.different | 1,024 elements | 375.4 | 210.3 | 1.79× faster |
| arcsinh | 3 elements | 214.8 | 120.3 | 1.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: log1p | 8 × 3, float64 | 372.7 | 208.7 | 1.79× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 699.9 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,400.0 | 4,700.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,789.7 | 2,120.4 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 391.5 | 218.5 | 1.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,087.7 | 7,855.1 | 1.79× faster |
| logical xor | 3 elements | 209.6 | 116.8 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 784.3 | 436.8 | 1.80× faster |
| atleast 2d | 3 elements | 325.2 | 181.0 | 1.80× faster |
| trunc | 1,024 elements | 334.6 | 186.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,170.0 | 650.0 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 536.6 | 298.1 | 1.80× faster |
| Output reuse: greater | 512 × 3, float64 | 536.6 | 298.1 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,600.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 2,600.0 | 1.81× faster |
| ndim | 3 elements | 136.7 | 75.6 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,500.0 | 4,700.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,500.0 | 4,700.0 | 1.81× faster |
| empty like | 3 elements | 176.4 | 97.4 | 1.81× faster |
| Arguments: take clip | 512 × 3, float64 | 1,618.3 | 893.5 | 1.81× faster |
| integer subtract | 3 elements, int64 | 205.8 | 113.6 | 1.81× faster |
| Output reuse: logical not | 8 × 3, float64 | 288.1 | 159.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: sign | 8 × 3, float64 | 288.2 | 159.0 | 1.81× faster |
| Array method: astype | 3 elements | 188.5 | 103.8 | 1.82× faster |
| Output reuse: clip | 512 × 3, float64 | 1,570.0 | 864.5 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.5 | 1,650.0 | 1.82× faster |
| arctan2 | 3 elements | 220.1 | 121.0 | 1.82× faster |
| true divide | 3 elements | 205.3 | 112.8 | 1.82× faster |
| divide | 3 elements | 203.5 | 111.7 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| subtract | 1,024 elements | 392.1 | 215.0 | 1.82× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 362.4 | 198.5 | 1.83× faster |
| arcsin | 3 elements | 231.7 | 126.8 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,500.0 | 4,650.5 | 1.83× faster |
| sinh | 3 elements | 214.8 | 117.4 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 536.6 | 293.2 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 546.5 | 298.1 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| logical or | 3 elements | 209.8 | 114.4 | 1.83× faster |
| rint | 3 elements | 196.9 | 106.9 | 1.84× faster |
| integer minimum | 1,024 elements, int64 | 385.9 | 209.5 | 1.84× faster |
| Output reuse: log | 8 × 3, float64 | 347.8 | 188.8 | 1.84× faster |
| Output reuse: log2 | 8 × 3, float64 | 347.8 | 188.8 | 1.84× faster |
| ndim | 1,024 elements | 141.2 | 76.6 | 1.84× faster |
| concatenate | 3 elements | 327.2 | 177.5 | 1.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,800.5 | 6,400.0 | 1.84× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,070.0 | 580.0 | 1.84× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| size | 3 elements | 170.1 | 92.0 | 1.85× faster |
| isscalar | 3 elements | 452.5 | 244.6 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| size | 1,024 elements | 169.6 | 91.5 | 1.85× faster |
| logical and | 1,024 elements | 656.5 | 354.1 | 1.85× faster |
| integer maximum | 1,024 elements, int64 | 388.8 | 209.7 | 1.85× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 699.9 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 536.5 | 288.2 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,450.0 | 1.86× faster |
| Output reuse: sqrt | 8 × 3, float64 | 278.2 | 149.1 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 278.2 | 149.0 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 278.3 | 149.0 | 1.87× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 575.8 | 308.0 | 1.87× faster |
| Output reuse: ceil | 8 × 3, float64 | 288.2 | 154.1 | 1.87× faster |
| Output reuse: floor | 8 × 3, float64 | 288.2 | 154.0 | 1.87× faster |
| unique: return counts | 512 elements | 6,190.1 | 3,305.0 | 1.87× faster |
| Array method: flatten | 3 elements | 171.2 | 91.4 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 745.3 | 397.5 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 298.1 | 158.9 | 1.88× faster |
| operator.divmod | 3 elements | 495.4 | 264.0 | 1.88× faster |
| logical or | 1,024 elements | 656.5 | 349.4 | 1.88× faster |
| empty like | 1,024 elements | 188.8 | 100.4 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 750.3 | 397.5 | 1.89× faster |
| Output reuse: sign | 512 × 3, float64 | 844.6 | 447.2 | 1.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 526.7 | 278.2 | 1.89× faster |
| Output reuse: tan | 8 × 3, float64 | 357.8 | 188.8 | 1.90× faster |
| Output reuse: arcsin | 8 × 3, float64 | 357.8 | 188.8 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 546.6 | 288.2 | 1.90× faster |
| integer divmod | 3 elements, int64 | 476.5 | 251.0 | 1.90× faster |
| integer pow | 3 elements, int64 | 209.9 | 110.5 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,700.0 | 5,100.0 | 1.90× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 5,100.0 | 1.90× faster |
| where(condition): 1d | 512 elements | 1,000.0 | 525.0 | 1.90× faster |
| signbit | 3 elements | 200.9 | 105.4 | 1.91× faster |
| Output reuse: sinh | 8 × 3, float64 | 407.4 | 213.7 | 1.91× faster |
| arctan | 3 elements | 202.9 | 106.4 | 1.91× faster |
| fmin | 1,024 elements | 454.5 | 238.2 | 1.91× faster |
| operator.floordiv | 3 elements | 224.4 | 117.6 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,100.0 | 1.91× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,380.0 | 720.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| integer power | 3 elements, int64 | 207.2 | 108.1 | 1.92× faster |
| Output reuse: floor divide | 8 × 3, float64 | 477.0 | 248.4 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.0 | 5,150.0 | 1.92× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 764.4 | 397.5 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,000.0 | 5,200.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,600.0 | 8,100.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: abs | 8 × 3, float64 | 288.1 | 149.1 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 288.1 | 149.1 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 288.1 | 149.1 | 1.93× faster |
| Output reuse: negative | 8 × 3, float64 | 288.2 | 149.1 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 288.1 | 149.0 | 1.93× faster |
| square | 3 elements | 202.9 | 104.9 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 288.2 | 149.0 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 288.2 | 149.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| copy | 1,024 elements | 395.3 | 203.9 | 1.94× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 313.3 | 161.6 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,600.0 | 4,950.0 | 1.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,800.0 | 6,600.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.0 | 5,000.5 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 5,000.0 | 1.94× faster |
| log | 3 elements | 206.8 | 106.4 | 1.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,750.0 | 900.0 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 357.7 | 183.8 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 367.6 | 188.8 | 1.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 367.6 | 188.8 | 1.95× faster |
| abs | 1,024 elements | 337.5 | 173.3 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 774.3 | 397.5 | 1.95× faster |
| isinf | 3 elements | 204.9 | 104.9 | 1.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 1,100.0 | 1.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 920.0 | 470.0 | 1.96× faster |
| isnan | 3 elements | 207.3 | 105.9 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 467.1 | 238.5 | 1.96× faster |
| hypot | 3 elements | 209.4 | 106.9 | 1.96× faster |
| random.uniform | 1,024 elements | 4,344.4 | 2,214.8 | 1.96× faster |
| integer divide | 1,024 elements, int64 | 1,053.6 | 536.3 | 1.96× faster |
| isfinite | 3 elements | 210.3 | 106.9 | 1.97× faster |
| Output reuse: positive | 8 × 3, float64 | 293.2 | 149.0 | 1.97× faster |
| logical not | 1,024 elements | 603.3 | 306.4 | 1.97× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 705.5 | 357.8 | 1.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 705.5 | 357.7 | 1.97× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 705.6 | 357.7 | 1.97× faster |
| absolute | 1,024 elements | 343.4 | 174.0 | 1.97× faster |
| Output reuse: tan | 512 × 3, float64 | 5,256.6 | 2,663.1 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,985.6 | 1,003.6 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,240.4 | 3,150.0 | 1.98× faster |
| negative | 1,024 elements | 342.4 | 172.7 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 203.4 | 102.4 | 1.99× faster |
| integer operator.add | 1,024 elements, int64 | 437.6 | 220.3 | 1.99× faster |
| right shift | 3 elements | 211.4 | 106.4 | 1.99× faster |
| Output reuse: exp | 512 × 3, float64 | 4,128.8 | 2,076.8 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,100.0 | 10,600.0 | 1.99× faster |
| integer operator.add | 3 elements, int64 | 232.9 | 117.0 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,439.4 | 1,721.6 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,200.0 | 600.5 | 2.00× faster |
| column stack | 1,024 elements | 1,433.5 | 717.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 357.7 | 178.9 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 516.7 | 258.4 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,390.0 | 695.0 | 2.00× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,330.4 | 665.2 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.5 | 1,300.0 | 2.00× faster |
| log1p | 3 elements | 242.7 | 120.3 | 2.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,100.0 | 5,500.5 | 2.02× faster |
| integer positive | 3 elements, int64 | 180.7 | 89.4 | 2.02× faster |
| integer operator.multiply | 3 elements, int64 | 233.5 | 115.4 | 2.02× faster |
| fmin | 3 elements | 269.0 | 132.8 | 2.03× faster |
| Output reuse: log10 | 8 × 3, float64 | 382.5 | 188.8 | 2.03× faster |
| logical and | 3 elements | 202.8 | 100.1 | 2.03× faster |
| bitwise xor | 3 elements | 207.9 | 102.5 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,050.0 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 596.2 | 293.2 | 2.03× faster |
| Array method: max | 1,024 elements | 466.4 | 229.1 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,850.5 | 1,400.0 | 2.04× faster |
| bitwise and | 3 elements | 207.3 | 101.7 | 2.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,600.5 | 5,200.0 | 2.04× faster |
| logical not | 3 elements | 195.8 | 96.0 | 2.04× faster |
| 3D vector component-wise division | pre-existing rows | 228.7 | 112.1 | 2.04× faster |
| integer operator.subtract | 3 elements, int64 | 234.3 | 114.8 | 2.04× faster |
| cos | 3 elements | 193.3 | 94.7 | 2.04× faster |
| arccos | 3 elements | 199.2 | 97.3 | 2.05× faster |
| not equal | 3 elements | 205.1 | 100.1 | 2.05× faster |
| log1p | 1,024 elements | 4,318.1 | 2,107.3 | 2.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,100.0 | 5,400.0 | 2.06× faster |
| copysign | 3 elements | 228.2 | 110.9 | 2.06× faster |
| integer remainder | 3 elements, int64 | 212.7 | 103.3 | 2.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,900.0 | 6,750.0 | 2.06× faster |
| 2D vector component-wise division | pre-existing rows | 227.2 | 110.2 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| sign | 1,024 elements | 622.7 | 301.3 | 2.07× faster |
| tan | 3 elements | 220.1 | 106.4 | 2.07× faster |
| invert | 3 elements | 184.6 | 89.0 | 2.07× faster |
| integer operator.negative | 1,024 elements, int64 | 351.2 | 169.3 | 2.07× faster |
| integer operator.power | 3 elements, int64 | 227.1 | 109.4 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.5 | 1,300.0 | 2.08× faster |
| hypot | 1,024 elements | 3,554.2 | 1,709.6 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,250.5 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| greater | 3 elements | 207.1 | 99.4 | 2.08× faster |
| integer minimum | 3 elements, int64 | 208.4 | 100.0 | 2.08× faster |
| integer equal | 3 elements, int64 | 204.5 | 98.1 | 2.08× faster |
| tan | 1,024 elements | 3,604.9 | 1,727.7 | 2.09× faster |
| bitwise or | 3 elements | 206.7 | 99.0 | 2.09× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 940.0 | 450.0 | 2.09× faster |
| sign | 3 elements | 192.7 | 92.2 | 2.09× faster |
| floor | 1,024 elements | 374.9 | 179.3 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,200.5 | 4,400.0 | 2.09× faster |
| integer not equal | 3 elements, int64 | 209.8 | 100.2 | 2.09× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,290.6 | 616.1 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| greater equal | 3 elements | 214.1 | 101.9 | 2.10× faster |
| Output reuse: power | 512 × 3, float64 | 8,595.5 | 4,084.1 | 2.10× faster |
| isscalar | 1,024 elements | 450.5 | 213.8 | 2.11× faster |
| expm1 | 1,024 elements | 3,266.4 | 1,549.9 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| bitwise not | 3 elements | 188.6 | 89.3 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,300.0 | 4,400.0 | 2.11× faster |
| integer greater equal | 3 elements, int64 | 205.8 | 97.3 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.5 | 1,300.0 | 2.12× faster |
| integer maximum | 3 elements, int64 | 212.5 | 100.3 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,900.0 | 4,200.0 | 2.12× faster |
| right shift | 1,024 elements | 529.7 | 249.9 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,600.0 | 5,000.0 | 2.12× faster |
| exp | 1,024 elements | 2,983.4 | 1,407.2 | 2.12× faster |
| equal | 3 elements | 211.3 | 99.6 | 2.12× faster |
| integer less | 3 elements, int64 | 215.8 | 101.6 | 2.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| less | 3 elements | 206.8 | 97.2 | 2.13× faster |
| positive | 3 elements | 196.2 | 92.1 | 2.13× faster |
| less equal | 3 elements | 240.5 | 112.3 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| sum method: out | 8 × 4 × 3, float64 | 900.0 | 420.0 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,650.5 | 1,700.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.5 | 1,600.0 | 2.16× faster |
| maximum | 3 elements | 213.6 | 99.0 | 2.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 407.4 | 188.8 | 2.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 407.0 | 188.6 | 2.16× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 407.1 | 188.6 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,250.5 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,800.0 | 5,000.0 | 2.16× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,447.2 | 1,132.8 | 2.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.5 | 5,600.0 | 2.16× faster |
| left shift | 1,024 elements | 433.9 | 200.6 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,600.0 | 4,900.0 | 2.16× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,968.5 | 2,295.4 | 2.16× faster |
| left shift | 3 elements | 216.5 | 100.0 | 2.17× faster |
| bitwise invert | 3 elements | 195.4 | 90.2 | 2.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 900.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,400.0 | 4,800.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| integer absolute | 3 elements, int64 | 187.1 | 86.3 | 2.17× faster |
| expm1 | 3 elements | 236.2 | 108.9 | 2.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,200.0 | 4,700.0 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,700.0 | 6,300.0 | 2.17× faster |
| minimum | 3 elements | 216.8 | 99.4 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,700.0 | 4,900.0 | 2.18× faster |
| log10 | 3 elements | 244.6 | 111.9 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,500.0 | 4,800.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| sqrt | 3 elements | 187.9 | 85.6 | 2.20× faster |
| integer negative | 1,024 elements, int64 | 359.8 | 163.7 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| interp.periodic | 1,024 elements | 20,887.1 | 9,459.0 | 2.21× faster |
| Output reuse: power | 8 × 3, float64 | 526.7 | 238.5 | 2.21× faster |
| operator.right shift | 3 elements | 233.3 | 105.6 | 2.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 417.3 | 188.8 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,500.0 | 9,700.0 | 2.22× faster |
| sin | 3 elements | 210.3 | 94.8 | 2.22× faster |
| operator.left shift | 1,024 elements | 462.8 | 208.3 | 2.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 397.5 | 178.9 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 899.9 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 899.9 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 899.9 | 2.22× faster |
| Output reuse: subtract | 8 × 3, float64 | 397.5 | 178.8 | 2.22× faster |
| Output reuse: divide | 8 × 3, float64 | 397.5 | 178.8 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,350.0 | 4,650.5 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,100.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| operator.right shift | 1,024 elements | 513.9 | 230.3 | 2.23× faster |
| Arguments: tobytes order | 512 × 3, float64 | 709.8 | 318.0 | 2.23× faster |
| integer positive | 1,024 elements, int64 | 375.6 | 168.2 | 2.23× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 850.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 1,050.0 | 2.24× faster |
| 2D vector unary plus | pre-existing rows | 203.3 | 90.7 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 223.7 | 99.8 | 2.24× faster |
| arange | 3 elements | 224.1 | 99.7 | 2.25× faster |
| Output reuse: add | 8 × 3, float64 | 402.4 | 178.9 | 2.25× faster |
| power | 3 elements | 224.5 | 99.8 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,787.0 | 794.0 | 2.25× faster |
| integer operator.bitwise or | 3 elements, int64 | 226.0 | 100.3 | 2.25× faster |
| 3D vector unary plus | pre-existing rows | 203.4 | 90.1 | 2.26× faster |
| integer operator.bitwise and | 3 elements, int64 | 227.2 | 100.3 | 2.27× faster |
| operator.left shift | 3 elements | 226.6 | 100.0 | 2.27× faster |
| integer operator.less | 3 elements, int64 | 227.0 | 100.1 | 2.27× faster |
| negative | 3 elements | 194.8 | 85.7 | 2.27× faster |
| copysign | 1,024 elements | 626.5 | 275.5 | 2.27× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,601.0 | 8,600.0 | 2.28× faster |
| result type | 3 elements | 143.2 | 62.8 | 2.28× faster |
| absolute | 3 elements | 196.2 | 86.0 | 2.28× faster |
| integer operator.negative | 3 elements, int64 | 203.7 | 89.2 | 2.28× faster |
| result type | 1,024 elements | 144.6 | 63.3 | 2.28× faster |
| integer floor divide | 3 elements, int64 | 236.5 | 103.4 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 384.7 | 168.0 | 2.29× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,224.0 | 534.5 | 2.29× faster |
| abs | 3 elements | 194.5 | 84.9 | 2.29× faster |
| 2D vector absolute value | pre-existing rows | 196.4 | 85.7 | 2.29× faster |
| 3D vector absolute value | pre-existing rows | 197.2 | 86.0 | 2.29× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 248.6 | 108.4 | 2.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 850.0 | 2.29× faster |
| operator.xor | 3 elements | 540.8 | 235.7 | 2.29× faster |
| integer operator.equal | 3 elements, int64 | 230.0 | 100.2 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 4,715.1 | 2,047.0 | 2.30× faster |
| integer operator.not equal | 3 elements, int64 | 232.9 | 101.1 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,700.0 | 4,200.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,700.0 | 1,600.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,850.0 | 800.0 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,850.5 | 800.0 | 2.31× faster |
| integer operator.greater | 3 elements, int64 | 234.1 | 101.2 | 2.31× faster |
| integer operator.greater equal | 3 elements, int64 | 234.3 | 101.2 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,800.0 | 3,800.0 | 2.32× faster |
| integer operator.positive | 3 elements, int64 | 208.1 | 89.6 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,600.5 | 3,700.0 | 2.32× faster |
| integer operator.less equal | 3 elements, int64 | 227.4 | 97.8 | 2.33× faster |
| ceil | 1,024 elements | 367.6 | 157.7 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,360.6 | 4,014.5 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 980.0 | 420.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| unravel index | 3 elements | 434.6 | 186.0 | 2.34× faster |
| integer abs | 3 elements, int64 | 190.6 | 81.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,900.0 | 3,800.0 | 2.34× faster |
| arccos | 1,024 elements | 3,846.5 | 1,640.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,050.0 | 1,300.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,500.0 | 4,900.0 | 2.35× faster |
| Arguments: reshape copy | 512 × 3, float64 | 933.2 | 397.5 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,150.0 | 2.35× faster |
| Output reuse: hypot | 8 × 3, float64 | 467.0 | 198.7 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,700.0 | 3,700.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 850.5 | 2.35× faster |
| integer abs | 1,024 elements, int64 | 377.5 | 160.2 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| pow | 3 elements | 226.7 | 96.1 | 2.36× faster |
| vstack | 1,024 elements | 1,422.1 | 602.7 | 2.36× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,335.4 | 565.9 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,500.0 | 3,600.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,500.0 | 3,600.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| column stack | 3 elements | 988.5 | 418.2 | 2.36× faster |
| bitwise not | 1,024 elements | 393.1 | 166.3 | 2.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.5 | 1,100.0 | 2.36× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,527.6 | 2,760.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,700.0 | 4,100.0 | 2.37× faster |
| divmod | 1,024 elements | 4,300.0 | 1,816.7 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,800.5 | 4,550.5 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| invert | 1,024 elements | 392.0 | 164.7 | 2.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,050.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.2 | 2,305.4 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 399.3 | 167.2 | 2.39× faster |
| add | 3 elements | 201.9 | 84.4 | 2.39× faster |
| floor | 3 elements | 196.5 | 82.1 | 2.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,400.0 | 8,101.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,800.0 | 4,500.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,400.0 | 3,500.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,400.0 | 3,500.0 | 2.40× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| bitwise invert | 1,024 elements | 397.1 | 165.4 | 2.40× faster |
| integer operator.absolute | 3 elements, int64 | 209.2 | 87.0 | 2.40× faster |
| reshape | 1,024 elements | 445.0 | 185.0 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,500.0 | 2,700.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,400.0 | 3,900.0 | 2.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,880.0 | 780.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,401.0 | 3,900.0 | 2.41× faster |
| Output reuse: minimum | 8 × 3, float64 | 407.4 | 169.0 | 2.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,300.4 | 953.9 | 2.41× faster |
| Output reuse: maximum | 8 × 3, float64 | 407.5 | 168.9 | 2.41× faster |
| ceil | 3 elements | 218.2 | 90.4 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,350.0 | 1,800.0 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 914.2 | 377.6 | 2.42× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,900.0 | 4,500.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| integer operator.absolute | 1,024 elements, int64 | 453.0 | 186.9 | 2.42× faster |
| Array method: min | 3 elements | 310.5 | 127.9 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,400.0 | 2.43× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 675.1 | 277.9 | 2.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.5 | 800.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.5 | 800.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.5 | 800.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.5 | 800.0 | 2.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,955.0 | 800.0 | 2.44× faster |
| Array method: max | 3 elements | 321.6 | 131.6 | 2.44× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,300.0 | 3,800.0 | 2.45× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,300.0 | 3,800.0 | 2.45× faster |
| repeat | 1,024 elements | 1,584.2 | 646.9 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| around.decimals | 3 elements | 1,331.6 | 542.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| integer less equal | 3 elements, int64 | 238.5 | 96.8 | 2.46× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,060.5 | 1,242.1 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,450.5 | 1,400.0 | 2.46× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,394.9 | 565.9 | 2.46× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,053.3 | 427.3 | 2.47× faster |
| Arguments: reshape copy | 8 × 3, float64 | 709.8 | 287.9 | 2.47× faster |
| integer operator.invert | 1,024 elements, int64 | 385.7 | 156.4 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Array method: prod | 3 elements | 374.4 | 151.7 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 417.4 | 169.0 | 2.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,200.5 | 1,700.0 | 2.47× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,900.0 | 3,600.0 | 2.47× faster |
| full | 1,024 elements | 599.2 | 242.0 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,050.0 | 2.48× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,050.0 | 2.48× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| round.decimals | 3 elements | 1,345.5 | 541.0 | 2.49× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,000.0 | 3,600.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 800.0 | 2.50× faster |
| integer mod | 3 elements, int64 | 243.3 | 97.3 | 2.50× faster |
| Arguments: full like shape | 512 × 3, float64 | 982.8 | 392.5 | 2.50× faster |
| frombuffer | 3 elements | 187.0 | 74.6 | 2.51× faster |
| frombuffer | 1,024 elements | 187.5 | 74.6 | 2.51× faster |
| integer negative | 3 elements, int64 | 248.9 | 98.8 | 2.52× faster |
| log2 | 1,024 elements | 3,263.4 | 1,292.3 | 2.53× faster |
| subtract | 3 elements | 202.1 | 79.9 | 2.53× faster |
| log | 1,024 elements | 3,111.7 | 1,229.7 | 2.53× faster |
| array equiv | 1,024 elements | 1,085.5 | 428.6 | 2.53× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 750.0 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| vstack | 3 elements | 1,083.5 | 425.1 | 2.55× faster |
| squeeze | 1 × 3 | 197.9 | 77.6 | 2.55× faster |
| nonzero | 3 elements | 365.5 | 143.2 | 2.55× faster |
| searchsorted | 1,024 elements | 8,031.0 | 3,145.6 | 2.55× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,600.0 | 1,800.0 | 2.56× faster |
| diag | 32 elements | 850.3 | 332.7 | 2.56× faster |
| eye | 32 × 32 | 858.2 | 335.1 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 3,560.0 | 1,390.0 | 2.56× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 992.8 | 387.5 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 407.5 | 159.0 | 2.56× faster |
| Arguments: unique equal nan | 512 elements | 5,946.8 | 2,320.3 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.5 | 800.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| shape | 3 elements | 155.1 | 60.2 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,350.0 | 1,300.0 | 2.58× faster |
| bool | scalar 3 | 159.1 | 61.7 | 2.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.5 | 1,200.0 | 2.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,590.0 | 615.0 | 2.59× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,002.7 | 387.5 | 2.59× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,501.4 | 1,739.0 | 2.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,701.0 | 2,200.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.5 | 1,100.0 | 2.59× faster |
| array equal | 1,024 elements | 901.0 | 347.6 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.4 | 159.0 | 2.59× faster |
| Output reuse: log | 512 × 3, float64 | 4,511.3 | 1,739.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,450.5 | 2,100.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.5 | 1,000.0 | 2.60× faster |
| diagonal | 1 × 3 | 441.1 | 169.6 | 2.60× faster |
| bool | scalar 1,024 | 189.0 | 72.6 | 2.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,590.0 | 610.0 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 1,800.0 | 2.61× faster |
| multiply | 3 elements | 203.3 | 77.8 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,000.0 | 4,200.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,000.0 | 4,200.0 | 2.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 840.0 | 2.62× faster |
| fliplr | 3 elements | 237.2 | 90.5 | 2.62× faster |
| Output reuse: equal | 8 × 3, float64 | 417.3 | 159.0 | 2.62× faster |
| Output reuse: greater | 8 × 3, float64 | 417.3 | 159.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: less | 8 × 3, float64 | 417.4 | 159.0 | 2.63× faster |
| Output reuse: less equal | 8 × 3, float64 | 417.4 | 159.0 | 2.63× faster |
| sinh | 1,024 elements | 5,430.9 | 2,063.5 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,750.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| arctan2 | 1,024 elements | 6,912.7 | 2,615.2 | 2.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 999.9 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,900.0 | 4,100.0 | 2.66× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,388.5 | 1,271.9 | 2.66× faster |
| Output reuse: left shift | 512 × 3, int64 | 715.4 | 268.3 | 2.67× faster |
| Output reuse: right shift | 512 × 3, int64 | 715.4 | 268.3 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 2,100.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,080.0 | 780.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,050.0 | 2.68× faster |
| unravel index | 1,024 elements | 1,663.3 | 619.6 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,750.5 | 4,000.0 | 2.69× faster |
| sin out | 512 elements | 1,950.0 | 725.1 | 2.69× faster |
| cos | 1,024 elements | 3,840.0 | 1,425.0 | 2.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,150.0 | 2.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,150.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,200.5 | 2,300.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.5 | 2,000.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,701.0 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,250.5 | 1,200.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,600.0 | 3,900.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,600.5 | 3,900.0 | 2.72× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,382.7 | 873.7 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| integer operator.invert | 3 elements, int64 | 232.1 | 85.1 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,282.4 | 3,030.8 | 2.73× faster |
| full like | 1,024 elements | 713.0 | 260.1 | 2.74× faster |
| ones | 1,024 elements | 658.4 | 240.1 | 2.74× faster |
| transpose | 16 × 64 | 269.0 | 98.0 | 2.74× faster |
| 2D vector addition | pre-existing rows | 234.1 | 85.2 | 2.75× faster |
| Output reuse: sin | 512 × 3, float64 | 4,998.3 | 1,818.5 | 2.75× faster |
| 3D vector addition | pre-existing rows | 234.1 | 85.0 | 2.75× faster |
| Output reuse: positive | 512 × 3, float64 | 725.4 | 263.3 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| Output reuse: logical not | 512 × 3, float64 | 824.8 | 298.1 | 2.77× faster |
| Array method: any | 3 elements | 626.5 | 226.2 | 2.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 6,100.0 | 2.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,300.0 | 1,550.0 | 2.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,550.0 | 2,000.0 | 2.77× faster |
| Arguments: take wrap | 8 × 3, float64 | 704.9 | 253.2 | 2.78× faster |
| eye | 2 × 2 | 640.9 | 230.2 | 2.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| diagonal | 32 × 32 | 446.5 | 160.1 | 2.79× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,785.0 | 640.0 | 2.79× faster |
| diag | 3 elements | 692.2 | 247.6 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: clip | 8 × 3, float64 | 1,232.1 | 437.2 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.5 | 1,100.0 | 2.82× faster |
| Arguments: index range | 512 × 3, float64 | 15,745.6 | 5,584.6 | 2.82× faster |
| 2D vector subtraction | pre-existing rows | 229.1 | 81.1 | 2.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| 3D vector negation | pre-existing rows | 239.5 | 84.7 | 2.83× faster |
| 3D vector subtraction | pre-existing rows | 230.8 | 81.6 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,950.0 | 2,100.0 | 2.83× faster |
| sort | 3 elements, non-monotonic | 469.9 | 165.6 | 2.84× faster |
| normalize | 1,024 elements | 1,533.7 | 540.4 | 2.84× faster |
| count nonzero | 3 elements | 191.9 | 67.6 | 2.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 536.6 | 188.8 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.5 | 1,300.0 | 2.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,050.5 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| divmod | 3 elements | 480.8 | 168.1 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.5 | 1,100.5 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.5 | 1,100.0 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.5 | 2,300.0 | 2.87× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,479.7 | 1,211.2 | 2.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 330.2 | 114.5 | 2.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 790.1 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D vector component-wise multiplication | pre-existing rows | 233.6 | 80.8 | 2.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 234.5 | 81.1 | 2.89× faster |
| Output reuse: stack | 8 × 3, float64 | 1,465.7 | 506.8 | 2.89× faster |
| shape | 1,024 elements | 182.5 | 63.1 | 2.89× faster |
| random.randint | 1,024 elements | 7,425.5 | 2,562.1 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,000.0 | 2.90× faster |
| array equiv | 3 elements | 907.0 | 312.3 | 2.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,570.0 | 540.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,100.5 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,528.5 | 523.1 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| in-place mod | 1,024 elements | 2,184.0 | 744.5 | 2.93× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 467.0 | 159.0 | 2.94× faster |
| Output reuse: left shift | 8 × 3, int64 | 467.0 | 159.0 | 2.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 467.1 | 159.0 | 2.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 467.1 | 159.0 | 2.94× faster |
| Arguments: interp period | 512 elements | 8,041.6 | 2,732.6 | 2.94× faster |
| transpose | 1 × 3 | 288.4 | 98.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.5 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| nanmax | 1,024 elements, finite/NaN | 1,536.5 | 520.6 | 2.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 432.7 | 146.6 | 2.95× faster |
| arange | 1,024 elements | 523.3 | 177.2 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,401.0 | 4,500.0 | 2.98× faster |
| intp | scalar 1,024 | 184.0 | 61.7 | 2.98× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,806.8 | 605.6 | 2.98× faster |
| reshape | 3 elements | 502.7 | 167.6 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.9 | 417.0 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,816.8 | 605.6 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,200.0 | 4,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 800.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 477.0 | 159.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,650.5 | 4,550.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,300.5 | 2,100.0 | 3.00× faster |
| trace | 32 × 32 | 654.9 | 217.3 | 3.01× faster |
| intp | scalar 3 | 188.0 | 62.2 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,300.0 | 4,400.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,301.0 | 4,400.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,350.5 | 4,400.5 | 3.03× faster |
| outer | 1,024 elements | 5,870.9 | 1,932.8 | 3.04× faster |
| fliplr | 1,024 elements | 234.2 | 77.1 | 3.04× faster |
| Arguments: take clip | 8 × 3, float64 | 814.1 | 268.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| Array protocol: iter | 3 int64 elements | 389.8 | 127.8 | 3.05× faster |
| matmul | 3 elements | 386.6 | 126.7 | 3.05× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,680.0 | 550.0 | 3.05× faster |
| positive | 1,024 elements | 527.7 | 172.7 | 3.06× faster |
| all | 1,024 elements | 1,134.5 | 371.2 | 3.06× faster |
| sin | 1,024 elements | 3,811.8 | 1,247.1 | 3.06× faster |
| integer pow | 1,024 elements, int64 | 1,254.2 | 410.1 | 3.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,450.0 | 800.0 | 3.06× faster |
| int64 | scalar 3 | 186.0 | 60.7 | 3.06× faster |
| int64 | scalar 1,024 | 184.5 | 60.2 | 3.06× faster |
| Output reuse: sum | 512 × 3, float64 | 4,541.2 | 1,480.6 | 3.07× faster |
| isneginf | 1,024 elements | 950.7 | 308.8 | 3.08× faster |
| integer power | 1,024 elements, int64 | 1,259.2 | 409.0 | 3.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.1 | 580.0 | 3.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 452.5 | 146.4 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| Array method: sum | 1,024 elements | 469.5 | 151.7 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,000.0 | 4,200.0 | 3.10× faster |
| Arguments: index tuple | 8 × 3, float64 | 923.3 | 297.9 | 3.10× faster |
| frombuffer.offset | 1,024 elements | 352.1 | 113.4 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| frombuffer.offset | 3 elements | 352.1 | 112.9 | 3.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,750.0 | 1,200.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| Arguments: index tuple | 512 × 3, float64 | 933.2 | 298.1 | 3.13× faster |
| take | 3 elements | 560.4 | 178.5 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,200.0 | 4,200.0 | 3.14× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 873.6 | 277.9 | 3.14× faster |
| trace | 1 × 3 | 661.8 | 210.3 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,000.0 | 3.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 754.5 | 238.3 | 3.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 754.6 | 238.3 | 3.17× faster |
| Array method: prod | 1,024 elements | 1,395.3 | 440.6 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,110.0 | 350.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,350.0 | 2,000.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.5 | 1,100.0 | 3.18× faster |
| Output reuse: round | 512 × 3, float64 | 854.6 | 268.3 | 3.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 12,816.9 | 4,020.8 | 3.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 580.0 | 3.19× faster |
| array equal | 3 elements | 728.5 | 228.2 | 3.19× faster |
| linspace: dtype=float64 | 512 samples | 2,845.0 | 890.0 | 3.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,800.0 | 1,500.0 | 3.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 764.4 | 238.3 | 3.21× faster |
| 2D vector addition | existing row, tuple as left operand | 362.6 | 112.4 | 3.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,550.0 | 480.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| Array method: any | 1,024 elements | 725.0 | 223.8 | 3.24× faster |
| Output reuse: std | 512 × 3, float64 | 13,558.9 | 4,183.4 | 3.24× faster |
| random.rand | 3 elements | 363.7 | 112.0 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,560.0 | 480.0 | 3.25× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 449.6 | 138.1 | 3.26× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 873.7 | 268.0 | 3.26× faster |
| rollaxis | 16 × 64 | 428.6 | 131.3 | 3.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,073.2 | 327.9 | 3.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 640.0 | 3.28× faster |
| ix  | 1,024 elements | 1,407.5 | 428.2 | 3.29× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 447.3 | 135.8 | 3.29× faster |
| rollaxis | 1 × 3 | 443.0 | 134.3 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,150.0 | 3.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,150.0 | 3.30× faster |
| broadcast arrays | 3 elements | 777.2 | 234.7 | 3.31× faster |
| 2D vector addition | indexed row, tuple as left operand | 451.9 | 136.3 | 3.32× faster |
| broadcast arrays | 1,024 elements | 784.6 | 236.2 | 3.32× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,046.6 | 1,818.4 | 3.33× faster |
| stack | 3 elements | 1,154.9 | 347.3 | 3.33× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 369.6 | 111.1 | 3.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,407.6 | 4,024.4 | 3.33× faster |
| Arguments: std correction | 512 × 3, float64 | 13,412.6 | 4,024.4 | 3.33× faster |
| Arguments: searchsorted right | 512 elements | 694.9 | 208.5 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D vector addition | indexed row, tuple as right operand | 453.5 | 135.8 | 3.34× faster |
| flatnonzero | 3 elements | 654.4 | 195.9 | 3.34× faster |
| cumprod | 1,024 elements | 3,671.4 | 1,097.3 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 456.7 | 136.0 | 3.36× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 460.7 | 137.0 | 3.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| ix  | 3 elements | 1,398.3 | 414.2 | 3.38× faster |
| Output reuse: argmin | 8 × 3, float64 | 705.5 | 208.7 | 3.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 705.5 | 208.7 | 3.38× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 443.7 | 131.2 | 3.38× faster |
| argmax | 1,024 elements | 900.0 | 266.0 | 3.38× faster |
| integer mod | 1,024 elements, int64 | 1,376.2 | 406.7 | 3.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 650.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 426.1 | 125.7 | 3.39× faster |
| 2D vector addition | existing row, tuple as right operand | 377.2 | 111.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: fromiter count | 512 Python integers | 5,971.6 | 1,753.8 | 3.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 468.2 | 137.4 | 3.41× faster |
| 3D vector addition | indexed row, tuple as left operand | 469.3 | 137.7 | 3.41× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,393.4 | 408.7 | 3.41× faster |
| stack | 1,024 elements | 1,772.4 | 518.9 | 3.42× faster |
| integer remainder | 1,024 elements, int64 | 1,394.3 | 407.7 | 3.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,800.5 | 1,400.0 | 3.43× faster |
| where | 3 elements | 432.2 | 125.8 | 3.44× faster |
| fromiter | 1,024 elements | 11,421.6 | 3,321.9 | 3.44× faster |
| nonzero | 1,024 elements | 1,933.3 | 560.9 | 3.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| identity | 32 × 32 | 1,182.4 | 342.6 | 3.45× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 384.3 | 111.3 | 3.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 4,800.0 | 3.46× faster |
| integer operator.matmul | 3 elements, int64 | 397.3 | 114.8 | 3.46× faster |
| diff | 1,024 elements | 1,426.6 | 412.2 | 3.46× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,850.5 | 1,400.0 | 3.46× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,826.7 | 526.7 | 3.47× faster |
| ones like | 1,024 elements | 846.6 | 244.0 | 3.47× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.5 | 950.0 | 3.47× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,495.0 | 430.0 | 3.48× faster |
| Array method: sum | 3 elements | 320.4 | 92.1 | 3.48× faster |
| Output reuse: mean | 512 × 3, float64 | 5,172.1 | 1,480.6 | 3.49× faster |
| linspace: dtype=int64 | 512 samples | 3,390.1 | 970.0 | 3.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,450.0 | 700.0 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 476.2 | 136.0 | 3.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,568.7 | 447.2 | 3.51× faster |
| 3D vector addition | indexed row, tuple as right operand | 477.9 | 136.0 | 3.51× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,818.5 | 516.7 | 3.52× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 478.7 | 136.0 | 3.52× faster |
| Arguments: searchsorted right | 8 elements | 665.2 | 188.6 | 3.53× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 850.5 | 3.53× faster |
| diff | 3 elements | 1,205.8 | 341.6 | 3.53× faster |
| log10 | 1,024 elements | 4,746.2 | 1,339.6 | 3.54× faster |
| 3D vector addition | existing row, tuple as left operand | 378.1 | 106.3 | 3.56× faster |
| amax | 3 elements | 787.4 | 221.3 | 3.56× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,755.5 | 1,335.3 | 3.56× faster |
| remainder | 1,024 elements | 4,077.9 | 1,140.4 | 3.58× faster |
| moveaxis | 1 × 3 | 1,769.7 | 494.8 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| moveaxis | 16 × 64 | 1,777.1 | 495.3 | 3.59× faster |
| linspace: dtype=bool | 512 samples | 3,090.0 | 860.0 | 3.59× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 714.8 | 198.6 | 3.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 600.0 | 3.60× faster |
| meshgrid | two 32-element vectors | 6,859.0 | 1,899.5 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,222.2 | 337.8 | 3.62× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,995.6 | 1,927.8 | 3.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,550.5 | 700.0 | 3.64× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,021.3 | 1,649.6 | 3.65× faster |
| where | 1,024 elements | 965.3 | 264.1 | 3.66× faster |
| Output reuse: radians | 512 × 3, float64 | 1,455.8 | 397.5 | 3.66× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,540.0 | 420.0 | 3.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.5 | 900.0 | 3.67× faster |
| integer divmod | 1,024 elements, int64 | 2,410.8 | 656.0 | 3.68× faster |
| ravel multi index | 3 elements | 531.1 | 144.2 | 3.68× faster |
| linspace: retstep=True | 512 samples | 2,655.0 | 720.0 | 3.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 369.5 | 100.2 | 3.69× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,212.3 | 327.9 | 3.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,700.0 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 505.5 | 136.3 | 3.71× faster |
| vecdot | 3 elements | 347.6 | 93.5 | 3.72× faster |
| identity | 2 × 2 | 934.3 | 250.1 | 3.74× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| flatnonzero | 1,024 elements | 2,272.4 | 600.7 | 3.78× faster |
| linalg.norm | 1,024 elements | 994.3 | 262.7 | 3.78× faster |
| Array protocol: repr | 1,024 int64 elements | 17,529.8 | 4,630.3 | 3.79× faster |
| zeros like: dtype=bool | 8 elements | 720.0 | 190.0 | 3.79× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,250.5 | 2,700.0 | 3.80× faster |
| matmul | 1,024 elements | 736.6 | 193.8 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,300.0 | 2,700.0 | 3.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 376.0 | 98.3 | 3.83× faster |
| deg2rad | 1,024 elements | 1,004.9 | 262.6 | 3.83× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,340.0 | 350.0 | 3.83× faster |
| 2D vector subtraction | existing row, tuple as left operand | 367.4 | 95.8 | 3.84× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,570.0 | 930.0 | 3.84× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,401.0 | 2,700.0 | 3.85× faster |
| radians | 1,024 elements | 1,009.7 | 262.0 | 3.85× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 372.1 | 96.5 | 3.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 380.8 | 98.7 | 3.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,641.5 | 1,977.5 | 3.86× faster |
| isposinf | 1,024 elements | 1,192.4 | 308.3 | 3.87× faster |
| 2D vector subtraction | existing row, tuple as right operand | 368.9 | 95.3 | 3.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 391.5 | 101.1 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| broadcast shapes | 3 elements | 773.7 | 198.9 | 3.89× faster |
| integer divide | 3 elements, int64 | 454.0 | 116.4 | 3.90× faster |
| integer true divide | 3 elements, int64 | 457.5 | 117.1 | 3.91× faster |
| broadcast shapes | 1,024 elements | 777.7 | 198.9 | 3.91× faster |
| Array protocol: reversed | 1,024 int64 elements | 18,642.3 | 4,760.7 | 3.92× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,550.0 | 650.0 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,600.0 | 2,700.0 | 3.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 395.2 | 99.6 | 3.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 600.0 | 4.00× faster |
| zeros like: dtype=int | 8 elements | 720.0 | 180.0 | 4.00× faster |
| zeros like: dtype=float | 8 elements | 720.0 | 180.0 | 4.00× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,270.8 | 317.7 | 4.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,450.1 | 610.0 | 4.02× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 387.3 | 96.4 | 4.02× faster |
| 3D vector subtraction | existing row, tuple as right operand | 394.7 | 98.1 | 4.02× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,083.1 | 268.3 | 4.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,086.8 | 516.7 | 4.04× faster |
| hstack | 1,024 elements | 1,223.0 | 302.1 | 4.05× faster |
| zeros like: dtype=bool | 512 elements | 770.0 | 190.0 | 4.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,960.0 | 480.0 | 4.08× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 24,465.3 | 5,990.1 | 4.08× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,415.2 | 833.9 | 4.10× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,680.0 | 410.0 | 4.10× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,560.0 | 380.0 | 4.11× faster |
| unique: return index | 512 elements | 7,310.1 | 1,780.0 | 4.11× faster |
| Array method: all | 3 elements | 524.9 | 127.6 | 4.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,300.5 | 800.5 | 4.12× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,440.1 | 833.9 | 4.13× faster |
| zeros like: dtype=float | 512 elements | 870.0 | 210.0 | 4.14× faster |
| expand dims | 3 elements | 1,033.8 | 248.6 | 4.16× faster |
| full like | 3 elements | 513.2 | 123.3 | 4.16× faster |
| broadcast to | 1,024 elements | 1,349.0 | 322.7 | 4.18× faster |
| Output reuse: amax | 512 × 3, float64 | 7,239.1 | 1,729.0 | 4.19× faster |
| ptp | 1,024 elements | 1,338.6 | 318.7 | 4.20× faster |
| expand dims | 1,024 elements | 1,044.2 | 248.6 | 4.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 25,135.4 | 5,950.1 | 4.22× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,750.5 | 2,300.0 | 4.24× faster |
| operator.divmod | 1,024 elements | 2,800.6 | 660.5 | 4.24× faster |
| squared distance | 1,024 elements | 1,224.3 | 288.2 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,300.0 | 4.26× faster |
| full | 3 elements | 424.3 | 99.4 | 4.27× faster |
| broadcast to | 3 elements | 1,403.2 | 328.7 | 4.27× faster |
| around | 1,024 elements | 764.3 | 178.5 | 4.28× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,450.8 | 337.8 | 4.29× faster |
| Output reuse: var | 512 × 3, float64 | 12,927.9 | 3,000.9 | 4.31× faster |
| linspace: endpoint=False | 512 samples | 2,460.0 | 570.0 | 4.32× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,460.7 | 337.8 | 4.32× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,439.6 | 2,874.2 | 4.33× faster |
| Arguments: var correction | 512 × 3, float64 | 12,494.2 | 2,881.7 | 4.34× faster |
| cumsum | 1,024 elements | 3,749.7 | 863.2 | 4.34× faster |
| distance | 1,024 elements | 1,436.0 | 330.2 | 4.35× faster |
| bincount | 1,024 elements | 1,070.6 | 245.6 | 4.36× faster |
| meshgrid | two 3-element vectors | 6,030.0 | 1,381.8 | 4.36× faster |
| rad2deg | 1,024 elements | 1,006.8 | 230.5 | 4.37× faster |
| Output reuse: prod | 512 × 3, float64 | 3,691.5 | 844.6 | 4.37× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 22,475.4 | 5,140.1 | 4.37× faster |
| Array protocol: iter | 1,024 int64 elements | 21,572.3 | 4,932.3 | 4.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| degrees | 1,024 elements | 1,004.5 | 229.6 | 4.38× faster |
| Output reuse: stack | 512 × 3, float64 | 4,103.9 | 934.1 | 4.39× faster |
| operator.matmul | 3 elements | 371.4 | 84.5 | 4.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,310.5 | 297.9 | 4.40× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 200.0 | 4.40× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,700.5 | 2,200.0 | 4.41× faster |
| array | 1,024 elements | 16,176.2 | 3,650.9 | 4.43× faster |
| interp | 1,024 elements | 2,782.6 | 627.0 | 4.44× faster |
| array split | 1,024 elements | 3,854.6 | 868.2 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| clip | 1,024 elements | 1,428.6 | 321.4 | 4.44× faster |
| interp.unordered | 3 elements | 463.4 | 103.9 | 4.46× faster |
| Output reuse: round | 8 × 3, float64 | 665.8 | 149.1 | 4.47× faster |
| repeat | 3 elements | 531.6 | 118.8 | 4.47× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,010.8 | 894.3 | 4.48× faster |
| array split | 3 elements | 3,271.9 | 728.5 | 4.49× faster |
| Output reuse: take | 512 × 3, float64 | 1,743.9 | 387.5 | 4.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,960.0 | 435.0 | 4.51× faster |
| 2D vector cross product | pre-existing rows | 295.5 | 65.3 | 4.53× faster |
| interp | 3 elements | 461.9 | 101.9 | 4.53× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,090.0 | 460.0 | 4.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,589.9 | 347.8 | 4.57× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,085.0 | 2,861.8 | 4.57× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,149.8 | 904.2 | 4.59× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,472.5 | 973.8 | 4.59× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 920.0 | 200.0 | 4.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 23,510.4 | 5,100.1 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,150.5 | 900.0 | 4.61× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,020.0 | 435.0 | 4.64× faster |
| 3D vector addition | existing row, tuple as right operand | 440.1 | 94.5 | 4.66× faster |
| vecdot | 1,024 elements | 720.0 | 154.6 | 4.66× faster |
| 3D vector dot product | pre-existing rows | 304.7 | 65.2 | 4.67× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,010.9 | 853.8 | 4.70× faster |
| split | 1,024 elements | 4,354.8 | 926.9 | 4.70× faster |
| argwhere | 1,024 elements | 2,898.6 | 615.0 | 4.71× faster |
| split | 3 elements | 3,770.1 | 798.6 | 4.72× faster |
| inner | 3 elements | 375.4 | 79.1 | 4.75× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,511.7 | 526.2 | 4.77× faster |
| dot | 3 elements | 308.0 | 64.5 | 4.78× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,629.7 | 337.8 | 4.82× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,533.8 | 317.7 | 4.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,825.1 | 585.0 | 4.83× faster |
| round | 1,024 elements | 846.3 | 173.2 | 4.89× faster |
| prod | 1,024 elements | 1,856.2 | 379.4 | 4.89× faster |
| integer greater | 3 elements, int64 | 556.9 | 113.8 | 4.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.1 | 470.0 | 4.92× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,024.5 | 814.8 | 4.94× faster |
| inner | 1,024 elements | 754.3 | 151.7 | 4.97× faster |
| dot | 1,024 elements | 658.1 | 132.3 | 4.97× faster |
| operator.matmul | 1,024 elements | 739.9 | 146.7 | 5.04× faster |
| Output reuse: prod | 8 × 3, float64 | 1,103.0 | 218.6 | 5.05× faster |
| Output reuse: logical and | 8 × 3, float64 | 904.3 | 178.9 | 5.05× faster |
| Output reuse: sum | 8 × 3, float64 | 1,162.6 | 228.5 | 5.09× faster |
| squared length | 1,024 elements | 683.7 | 133.9 | 5.11× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,171.5 | 228.3 | 5.13× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,331.6 | 258.4 | 5.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.5 | 1,200.0 | 5.17× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,666.3 | 1,475.7 | 5.20× faster |
| std | 1,024 elements | 5,149.4 | 990.5 | 5.20× faster |
| Output reuse: logical xor | 8 × 3, float64 | 904.3 | 173.9 | 5.20× faster |
| Output reuse: isneginf | 8 × 3, float64 | 775.1 | 149.0 | 5.20× faster |
| vector norm: ord=1, axis=0 | 8 elements | 940.0 | 180.0 | 5.22× faster |
| amin | 1,024 elements | 857.4 | 164.0 | 5.23× faster |
| amax | 1,024 elements | 1,003.5 | 191.4 | 5.24× faster |
| Array method: mean | 1,024 elements | 1,379.3 | 262.5 | 5.25× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,732.4 | 327.6 | 5.29× faster |
| Output reuse: amax | 8 × 3, float64 | 1,212.3 | 228.5 | 5.31× faster |
| determinant | 32 × 32 | 5,372.6 | 1,008.7 | 5.33× faster |
| Output reuse: take | 8 × 3, float64 | 953.9 | 178.9 | 5.33× faster |
| linalg.det | 32 × 32 | 5,375.5 | 1,002.1 | 5.36× faster |
| Array method: mean | 3 elements | 1,186.9 | 220.8 | 5.38× faster |
| Output reuse: all | 8 × 3, float64 | 1,122.9 | 208.6 | 5.38× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,357.8 | 436.8 | 5.40× faster |
| Output reuse: logical or | 8 × 3, float64 | 914.2 | 169.0 | 5.41× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,239.6 | 1,152.7 | 5.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| diagflat | 32 elements | 2,176.9 | 401.8 | 5.42× faster |
| 2D vector dot product | pre-existing rows | 349.7 | 64.2 | 5.45× faster |
| Arguments: index memoryview | 8 × 3, float64 | 923.3 | 168.8 | 5.47× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,006.9 | 1,093.1 | 5.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| Output reuse: amin | 8 × 3, float64 | 1,202.4 | 218.6 | 5.50× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 1,900.0 | 5.53× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 1,800.5 | 5.55× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,450.1 | 440.0 | 5.57× faster |
| argmin | 1,024 elements | 908.0 | 161.6 | 5.62× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,360.0 | 420.0 | 5.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,315.1 | 410.0 | 5.65× faster |
| 3D vector squared length | pre-existing rows | 345.7 | 61.2 | 5.65× faster |
| hstack | 3 elements | 822.9 | 145.2 | 5.67× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,500.0 | 440.0 | 5.68× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,469.4 | 258.2 | 5.69× faster |
| Array protocol: contains | 1,024 int64 elements | 995.4 | 174.2 | 5.71× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,495.2 | 2,520.0 | 5.75× faster |
| Arguments: unique options | 512 elements | 14,117.5 | 2,429.6 | 5.81× faster |
| ones | 3 elements | 477.7 | 81.9 | 5.83× faster |
| diagflat | 3 elements | 1,964.1 | 336.6 | 5.84× faster |
| 2D vector squared length | pre-existing rows | 345.1 | 59.0 | 5.85× faster |
| unique: return index | 8 elements | 2,410.1 | 410.1 | 5.88× faster |
| 2D vector negation | pre-existing rows | 499.7 | 85.0 | 5.88× faster |
| Output reuse: amin | 512 × 3, float64 | 7,244.0 | 1,232.1 | 5.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,660.2 | 1,470.0 | 5.89× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,685.1 | 1,470.0 | 5.91× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,130.0 | 190.0 | 5.95× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,568.3 | 1,103.0 | 5.95× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,632.9 | 1,112.9 | 5.96× faster |
| isclose | 1,024 elements | 8,947.4 | 1,496.2 | 5.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,100.0 | 6.00× faster |
| argmin | 3 elements | 662.3 | 109.9 | 6.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 7,187.8 | 1,192.4 | 6.03× faster |
| linspace: dtype=float64 | 8 samples | 2,480.0 | 410.0 | 6.05× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,030.4 | 4,450.1 | 6.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 7,187.8 | 1,182.5 | 6.08× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,460.2 | 1,860.0 | 6.16× faster |
| squared length | 3 elements | 362.3 | 58.6 | 6.18× faster |
| argmax | 3 elements | 674.3 | 108.9 | 6.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,000.0 | 6.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 1,000.0 | 6.20× faster |
| random.uniform | 3 elements | 952.9 | 153.3 | 6.22× faster |
| zeros like | 1,024 elements | 792.5 | 126.7 | 6.25× faster |
| around | 3 elements | 640.9 | 102.4 | 6.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,950.0 | 950.0 | 6.26× faster |
| Output reuse: isposinf | 8 × 3, float64 | 934.1 | 149.0 | 6.27× faster |
| round | 3 elements | 604.8 | 96.2 | 6.29× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 21,880.3 | 3,480.1 | 6.29× faster |
| linspace: dtype=int64 | 8 samples | 2,830.1 | 450.0 | 6.29× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,187.4 | 188.8 | 6.29× faster |
| ravel multi index | 1,024 elements | 3,449.9 | 548.5 | 6.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,300.5 | 1,000.0 | 6.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,301.0 | 1,000.0 | 6.30× faster |
| sum | 1,024 elements | 992.1 | 157.0 | 6.32× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,950.0 | 1,700.0 | 6.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,800.5 | 900.0 | 6.45× faster |
| linspace: dtype=bool | 8 samples | 2,650.0 | 410.0 | 6.46× faster |
| linspace: retstep=True | 8 samples | 2,280.0 | 350.0 | 6.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,900.0 | 900.0 | 6.56× faster |
| searchsorted | 3 elements | 542.0 | 82.5 | 6.57× faster |
| Output reuse: any | 8 × 3, float64 | 1,371.3 | 208.7 | 6.57× faster |
| ones like | 3 elements | 665.3 | 100.9 | 6.59× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,970.7 | 297.8 | 6.62× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,216.2 | 183.7 | 6.62× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,520.3 | 228.5 | 6.65× faster |
| linspace | 1,024 elements | 2,659.4 | 398.6 | 6.67× faster |
| isneginf | 3 elements | 707.6 | 105.4 | 6.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,450.5 | 1,100.0 | 6.77× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,850.5 | 1,600.0 | 6.78× faster |
| tile | 1,024 elements | 1,936.8 | 284.4 | 6.81× faster |
| outer | 3 elements | 1,000.4 | 146.7 | 6.82× faster |
| ptp | 3 elements | 1,164.5 | 170.1 | 6.85× faster |
| linspace: endpoint=False | 8 samples | 2,125.0 | 310.0 | 6.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| argsort | 3 elements, non-monotonic | 797.1 | 115.9 | 6.88× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,540.2 | 223.6 | 6.89× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,840.1 | 410.0 | 6.93× faster |
| zeros like | 3 elements | 592.5 | 85.0 | 6.97× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,600.0 | 800.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 800.0 | 7.00× faster |
| Arguments: interp period | 8 elements | 4,958.9 | 704.9 | 7.03× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,490.1 | 1,490.0 | 7.04× faster |
| any | 3 elements | 998.5 | 141.2 | 7.07× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 800.0 | 7.12× faster |
| allclose | 1,024 elements | 10,021.9 | 1,396.3 | 7.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 800.0 | 7.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,583.5 | 218.4 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.5 | 800.0 | 7.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 21,715.3 | 2,980.0 | 7.29× faster |
| prod | 3 elements | 812.0 | 109.9 | 7.39× faster |
| squared distance | 3 elements | 537.6 | 71.6 | 7.51× faster |
| mod | 1,024 elements | 10,083.9 | 1,340.2 | 7.52× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 23,625.3 | 3,135.0 | 7.54× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.5 | 800.0 | 7.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,500.3 | 2,950.1 | 7.63× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,545.4 | 2,940.1 | 7.67× faster |
| nansum | 1,024 elements, finite/NaN | 3,701.0 | 481.8 | 7.68× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,065.3 | 3,000.1 | 7.69× faster |
| 2D vector squared distance | pre-existing rows | 543.3 | 70.2 | 7.74× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 23,175.3 | 2,990.0 | 7.75× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,639.6 | 208.7 | 7.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,495.4 | 2,980.1 | 7.88× faster |
| cumsum | 3 elements | 924.9 | 116.4 | 7.95× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 800.0 | 8.00× faster |
| interp.unordered | 1,024 elements | 39,494.4 | 4,930.7 | 8.01× faster |
| cumprod | 3 elements | 835.2 | 104.0 | 8.03× faster |
| any | 1,024 elements | 1,138.2 | 141.7 | 8.03× faster |
| indices | 2 × 2 | 1,455.4 | 180.5 | 8.06× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 1,990.1 | 245.0 | 8.12× faster |
| interp.periodic | 3 elements | 4,755.1 | 578.8 | 8.22× faster |
| amin | 3 elements | 759.7 | 92.0 | 8.26× faster |
| isposinf | 3 elements | 867.7 | 104.9 | 8.27× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,000.0 | 240.0 | 8.33× faster |
| mean | 1,024 elements | 1,585.7 | 188.4 | 8.42× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,435.0 | 170.0 | 8.44× faster |
| sum | 3 elements | 820.4 | 97.1 | 8.45× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,599.8 | 188.8 | 8.47× faster |
| clip | 3 elements | 1,119.3 | 131.4 | 8.52× faster |
| 3D vector squared distance | pre-existing rows | 544.5 | 62.1 | 8.77× faster |
| Output reuse: mean | 8 × 3, float64 | 2,022.2 | 228.5 | 8.85× faster |
| roll | 1,024 elements | 3,828.8 | 423.7 | 9.04× faster |
| Output reuse: any | 512 × 3, float64 | 4,193.4 | 457.1 | 9.17× faster |
| fabs | 1,024 elements | 1,802.0 | 196.4 | 9.18× faster |
| cross | 1,024 × 3 | 14,162.5 | 1,497.5 | 9.46× faster |
| linalg.norm | 3 elements | 647.6 | 68.4 | 9.47× faster |
| 3D vector distance | pre-existing rows | 899.3 | 93.8 | 9.59× faster |
| 2D vector length (norm) | pre-existing rows | 664.1 | 69.2 | 9.60× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,730.0 | 180.0 | 9.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,235.1 | 750.0 | 9.65× faster |
| all | 3 elements | 978.1 | 100.1 | 9.77× faster |
| 2D vector distance | pre-existing rows | 916.8 | 93.6 | 9.79× faster |
| distance | 3 elements | 908.1 | 92.3 | 9.84× faster |
| 3D vector length (norm) | pre-existing rows | 670.0 | 67.1 | 9.99× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,643.2 | 263.3 | 10.04× faster |
| Output reuse: all | 512 × 3, float64 | 4,302.7 | 427.3 | 10.07× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,633.2 | 1,631.0 | 10.20× faster |
| nansum | 3 elements, finite/NaN | 1,972.6 | 190.9 | 10.33× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,350.1 | 218.6 | 10.75× faster |
| mean | 3 elements | 1,486.3 | 135.2 | 10.99× faster |
| Output reuse: std | 8 × 3, float64 | 4,749.8 | 427.3 | 11.12× faster |
| determinant | 3 × 3 | 1,249.6 | 111.0 | 11.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,880.4 | 1,397.3 | 11.37× faster |
| unique: return counts | 8 elements | 4,345.1 | 380.0 | 11.43× faster |
| Output reuse: var | 8 × 3, float64 | 4,491.5 | 387.5 | 11.59× faster |
| linalg.det | 3 × 3 | 1,285.3 | 110.5 | 11.63× faster |
| random.randint | 3 elements | 2,274.0 | 191.1 | 11.90× faster |
| Arguments: unique equal nan | 8 elements | 4,278.9 | 357.4 | 11.97× faster |
| normalize | 3 elements | 998.6 | 82.9 | 12.05× faster |
| linspace | 3 elements | 2,089.3 | 171.6 | 12.18× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 23,830.4 | 1,880.0 | 12.68× faster |
| mean method: out | 512 × 4 × 3, float64 | 23,395.3 | 1,830.0 | 12.78× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 23,450.4 | 1,830.1 | 12.81× faster |
| 2D vector normalization | pre-existing rows | 1,042.7 | 80.6 | 12.94× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,785.1 | 515.1 | 13.17× faster |
| 3D vector normalization | pre-existing rows | 1,038.7 | 78.5 | 13.23× faster |
| argwhere | 3 elements | 1,345.1 | 101.6 | 13.24× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 24,020.3 | 1,810.0 | 13.27× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,616.5 | 347.4 | 13.29× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,510.1 | 565.1 | 13.29× faster |
| mean function: out | 512 × 4 × 3, float64 | 24,025.3 | 1,790.0 | 13.42× faster |
| roll | 3 elements | 3,657.2 | 272.0 | 13.45× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 25,960.4 | 1,880.0 | 13.81× faster |
| tile | 3 elements | 1,687.1 | 121.3 | 13.91× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,889.5 | 347.5 | 14.07× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 26,475.4 | 1,860.0 | 14.23× faster |
| Arguments: unique options | 8 elements | 7,525.3 | 526.2 | 14.30× faster |
| Arguments: var correction | 8 × 3, float64 | 4,586.6 | 317.7 | 14.44× faster |
| Arguments: std correction | 8 × 3, float64 | 4,830.0 | 327.6 | 14.74× faster |
| nanmax | 3 elements, finite/NaN | 1,451.9 | 96.0 | 15.12× faster |
| Array protocol: contains | 3 int64 elements | 858.0 | 56.5 | 15.19× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,556.9 | 297.8 | 15.30× faster |
| sum method: out | 512 × 4 × 3, float64 | 21,850.3 | 1,385.1 | 15.78× faster |
| nanmin | 3 elements, finite/NaN | 1,477.3 | 93.5 | 15.80× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 21,965.4 | 1,390.0 | 15.80× faster |
| sum function: out | 512 × 4 × 3, float64 | 22,595.3 | 1,360.1 | 16.61× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,800.0 | 1,100.0 | 17.09× faster |
| unique | 1,024 elements | 6,856.8 | 400.3 | 17.13× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 23,625.3 | 1,360.0 | 17.37× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,653.9 | 317.7 | 17.80× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,787.5 | 715.5 | 19.27× faster |
| unique | 3 elements | 4,329.0 | 191.4 | 22.62× faster |
| std | 3 elements | 4,462.7 | 194.4 | 22.96× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,401.0 | 605.6 | 27.08× faster |
| unique: axis=0, return index | 8 × 2 | 13,490.2 | 470.0 | 28.70× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,715.3 | 625.1 | 29.94× faster |
| isclose | 3 elements | 7,245.8 | 232.2 | 31.20× faster |
| unique: axis=0, return counts | 512 × 2 | 116,046.7 | 3,690.1 | 31.45× faster |
| unique: axis=0, return counts | 8 × 2 | 15,365.3 | 480.1 | 32.00× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 131,346.9 | 3,940.0 | 33.34× faster |
| unique: axis=0, return index | 512 × 2 | 118,181.7 | 3,335.0 | 35.44× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,184.3 | 4,332.5 | 39.74× faster |
| allclose | 3 elements | 8,239.8 | 129.3 | 63.73× faster |
| Array protocol: repr | 3 int64 elements | 11,079.2 | 105.8 | 104.72× faster |
| 3D vector cross product | pre-existing rows | 9,520.2 | 87.2 | 109.18× faster |
| cross | 3 elements | 9,473.7 | 85.8 | 110.42× faster |
| coplanar | 4 points | 11,381.3 | 45.8 | 248.50× faster |
| coplanar | 1,024 points | 593,704.7 | 829.0 | 716.17× faster |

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

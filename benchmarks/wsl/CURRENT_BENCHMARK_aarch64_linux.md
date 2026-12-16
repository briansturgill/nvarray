# nvarray full benchmark (aarch64, linux)

**2026-12-16 01:37 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.20× faster** · Average nvarray vs NumPy: **3.69× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D prod reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,000.0 | 11,600.0 | 2.90× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 148.3 | 168.1 | 1.13× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 148.3 | 158.2 | 1.07× slower |
| Arguments: astype copy **NumPy wins** | 8 × 3, float64 | 158.2 | 168.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 58.9 | 61.9 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 58.9 | 61.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.9 | 61.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 60.4 | 60.9 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 49.2 | 49.3 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 49.1 | 48.9 | 1.00× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 76,149.1 | 72,776.0 | 1.05× faster |
| Array method: tolist | 3 elements | 116.1 | 109.4 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 64,676.2 | 60,821.4 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 188.4 | 176.9 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 148.3 | 138.4 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 148.3 | 138.4 | 1.07× faster |
| Array method: tolist | 1,024 elements | 14,240.8 | 13,247.2 | 1.08× faster |
| Array method: tolist.rows | 3 × 3 float64 | 188.1 | 172.8 | 1.09× faster |
| Array method: tobytes | 3 elements | 85.6 | 77.5 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 63,088.1 | 56,599.3 | 1.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 799.9 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,193.3 | 1,045.9 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,045.7 | 914.7 | 1.14× faster |
| Array method: transpose | 1,024 elements | 157.9 | 138.1 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 51,387.3 | 44,587.6 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 123.4 | 106.1 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 254.6 | 218.4 | 1.17× faster |
| Array method: transpose | 3 elements | 157.4 | 133.7 | 1.18× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 642.7 | 533.9 | 1.20× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.5 | 326.2 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 168.0 | 138.4 | 1.21× faster |
| Output reuse: sign | 512 × 3, float64 | 840.4 | 692.0 | 1.21× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 336.2 | 276.8 | 1.21× faster |
| arange | 1,024 elements | 540.8 | 443.3 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 899.9 | 1.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,250.0 | 9,189.9 | 1.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 405.3 | 326.2 | 1.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,225.0 | 9,030.0 | 1.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,600.0 | 6,900.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,425.3 | 1,142.6 | 1.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 2,000.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 1,000.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 750.0 | 600.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 750.0 | 600.0 | 1.25× faster |
| in-place power | 3 elements | 741.5 | 593.0 | 1.25× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,415.0 | 9,110.0 | 1.25× faster |
| concatenate | 3 elements | 330.2 | 262.4 | 1.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 950.0 | 1.26× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 950.0 | 1.26× faster |
| Arguments: bincount weights | 8 elements | 375.7 | 296.6 | 1.27× faster |
| Output reuse: sqrt | 512 × 3, float64 | 702.0 | 553.6 | 1.27× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 900.0 | 1.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 900.0 | 1.28× faster |
| Arguments: fromiter count | 8 Python integers | 543.8 | 425.2 | 1.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,750.0 | 2,150.0 | 1.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 2,500.0 | 1.28× faster |
| Array method: ravel | 3 elements | 100.2 | 78.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 100.3 | 77.9 | 1.29× faster |
| in-place mod | 1,024 elements | 2,175.0 | 1,681.0 | 1.29× faster |
| in-place power | 1,024 elements | 1,087.5 | 840.5 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 850.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 850.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| fromiter | 1,024 elements | 12,418.6 | 9,572.4 | 1.30× faster |
| flip | 1,024 elements | 292.6 | 225.2 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,146.8 | 880.0 | 1.30× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 830.5 | 632.8 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,400.0 | 6,400.0 | 1.31× faster |
| squeeze | 1 × 3 | 194.6 | 147.0 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 6,416.6 | 4,814.9 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 799.9 | 600.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 6,400.0 | 4,800.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 1,050.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 899.9 | 1.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 899.9 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 899.5 | 1.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 410.3 | 306.5 | 1.34× faster |
| Array method: reshape | 1,024 elements | 173.6 | 129.5 | 1.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,154.0 | 851.4 | 1.36× faster |
| atleast 1d | 3 elements | 173.8 | 128.2 | 1.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,300.0 | 6,100.0 | 1.36× faster |
| concatenate | 1,024 elements | 576.2 | 423.3 | 1.36× faster |
| unique | 1,024 elements | 6,875.3 | 5,050.7 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 296.6 | 217.5 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,050.0 | 1.37× faster |
| subtract | 1,024 elements | 403.0 | 295.0 | 1.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 950.0 | 1.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 950.0 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,300.0 | 950.0 | 1.37× faster |
| maximum | 1,024 elements | 407.2 | 296.2 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,400.0 | 6,100.0 | 1.38× faster |
| floor divide | 1,024 elements | 4,128.8 | 2,996.8 | 1.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,950.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 900.0 | 650.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 650.0 | 1.38× faster |
| Arguments: take clip | 8 × 3, float64 | 711.9 | 514.1 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| atleast 1d | 1,024 elements | 174.8 | 125.7 | 1.39× faster |
| hypot | 1,024 elements | 3,635.1 | 2,609.3 | 1.39× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,650.0 | 1.40× faster |
| empty | 3 elements | 115.9 | 83.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| Output reuse: isinf | 512 × 3, float64 | 415.3 | 296.6 | 1.40× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.9 | 257.0 | 1.40× faster |
| count nonzero | 1,024 elements | 505.9 | 359.9 | 1.41× faster |
| flip | 3 elements | 294.6 | 209.4 | 1.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,950.0 | 1.41× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 849.5 | 1.41× faster |
| minimum | 1,024 elements | 421.2 | 297.7 | 1.41× faster |
| random.seed | seed value | 1,166.3 | 823.3 | 1.42× faster |
| iterable | 1,024 elements | 96.0 | 67.3 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 296.6 | 207.6 | 1.43× faster |
| in-place floor divide | 3 elements | 988.9 | 692.0 | 1.43× faster |
| in-place mod | 3 elements | 989.0 | 692.0 | 1.43× faster |
| nvarray | 3 elements | 117.9 | 82.4 | 1.43× faster |
| divide | 1,024 elements | 437.8 | 304.7 | 1.44× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,600.0 | 1.44× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,396.9 | 4,449.1 | 1.44× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,038.1 | 721.8 | 1.44× faster |
| integer greater equal | 1,024 elements, int64 | 366.2 | 253.7 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,350.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,350.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,450.0 | 1.45× faster |
| add | 1,024 elements | 419.5 | 289.5 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 286.7 | 197.8 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,446.9 | 1,687.1 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 731.6 | 504.3 | 1.45× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 365.8 | 252.1 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 533.9 | 365.8 | 1.46× faster |
| sign | 1,024 elements | 652.7 | 447.0 | 1.46× faster |
| multiply | 1,024 elements | 419.8 | 287.3 | 1.46× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.7 | 257.0 | 1.46× faster |
| true divide | 1,024 elements | 414.0 | 283.0 | 1.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 622.9 | 425.1 | 1.47× faster |
| Output reuse: square | 512 × 3, float64 | 435.0 | 296.6 | 1.47× faster |
| divmod | 1,024 elements | 4,461.7 | 3,040.4 | 1.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 950.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 276.9 | 187.8 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 2,100.0 | 1.48× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 2,300.0 | 1.48× faster |
| Output reuse: arctan | 8 × 3, float64 | 336.2 | 227.4 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,084.8 | 2,086.1 | 1.48× faster |
| isinf | 1,024 elements | 307.9 | 207.9 | 1.48× faster |
| isnan | 1,024 elements | 310.9 | 208.9 | 1.49× faster |
| fmin.different | 1,024 elements | 360.4 | 242.1 | 1.49× faster |
| Arguments: take wrap | 8 × 3, float64 | 721.7 | 484.5 | 1.49× faster |
| var | 3 elements | 4,062.4 | 2,716.4 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,261.3 | 2,847.4 | 1.50× faster |
| empty | 1,024 elements | 137.1 | 91.6 | 1.50× faster |
| nvarray | 1,024 elements | 180.3 | 120.4 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 1,186.0 | 791.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 2,500.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 700.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,650.0 | 1,100.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 999.9 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,187.0 | 791.0 | 1.50× faster |
| in-place right shift | 3 elements | 890.0 | 593.0 | 1.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,032.6 | 687.9 | 1.50× faster |
| var | 1,024 elements | 4,681.2 | 3,111.4 | 1.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,501.4 | 1,661.0 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,300.0 | 2,850.0 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,300.0 | 2,850.0 | 1.51× faster |
| iterable | 3 elements | 96.5 | 63.9 | 1.51× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,060.6 | 4,004.2 | 1.51× faster |
| Arguments: astype dtype | 512 × 3, float64 | 524.0 | 346.0 | 1.51× faster |
| float64 | scalar 1,024 | 105.9 | 69.8 | 1.52× faster |
| Output reuse: ceil | 512 × 3, float64 | 435.0 | 286.7 | 1.52× faster |
| zeros | 1,024 elements | 207.8 | 136.9 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 405.3 | 266.9 | 1.52× faster |
| sqrt | 1,024 elements | 511.2 | 335.5 | 1.52× faster |
| Output reuse: add | 512 × 3, float64 | 588.3 | 385.6 | 1.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,450.0 | 950.0 | 1.53× faster |
| Array method: reshape | 3 elements | 153.4 | 100.4 | 1.53× faster |
| float64 | scalar 3 | 105.9 | 69.3 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 850.0 | 1.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 850.0 | 1.53× faster |
| Arguments: astype dtype | 8 × 3, float64 | 257.1 | 168.1 | 1.53× faster |
| operator.floordiv | 1,024 elements | 1,048.9 | 684.4 | 1.53× faster |
| Arguments: take clip | 512 × 3, float64 | 1,621.5 | 1,057.9 | 1.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,500.0 | 1.53× faster |
| zeros | 3 elements | 121.1 | 78.9 | 1.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 593.2 | 385.6 | 1.54× faster |
| Output reuse: multiply | 512 × 3, float64 | 593.2 | 385.6 | 1.54× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 650.0 | 1.54× faster |
| indices | 32 × 32 | 1,983.2 | 1,288.1 | 1.54× faster |
| sinh | 3 elements | 213.4 | 138.6 | 1.54× faster |
| operator.divmod | 1,024 elements | 1,692.1 | 1,098.0 | 1.54× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,400.0 | 5,449.5 | 1.54× faster |
| Output reuse: log1p | 8 × 3, float64 | 365.8 | 237.3 | 1.54× faster |
| Output reuse: arcsin | 8 × 3, float64 | 351.0 | 227.4 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 1,685.0 | 1,091.5 | 1.54× faster |
| Arguments: empty like shape | 8 × 3, float64 | 336.1 | 217.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| arcsinh | 3 elements | 216.8 | 140.1 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,124.9 | 3,310.0 | 1.55× faster |
| bincount | 3 elements | 206.4 | 133.2 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| where(condition): 1d | 8 elements | 310.0 | 200.0 | 1.55× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 721.7 | 464.7 | 1.55× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 721.8 | 464.7 | 1.55× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 721.8 | 464.7 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,303.6 | 1,483.0 | 1.55× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,825.1 | 2,459.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| integer remainder | 1,024 elements, int64 | 1,376.1 | 884.4 | 1.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,987.3 | 1,275.4 | 1.56× faster |
| frombuffer.writable | 3 elements | 155.9 | 100.0 | 1.56× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 524.0 | 336.1 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,250.0 | 800.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,250.0 | 800.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,250.0 | 800.0 | 1.56× faster |
| Output reuse: rint | 512 × 3, float64 | 425.1 | 271.9 | 1.56× faster |
| frombuffer.writable | 1,024 elements | 156.4 | 100.0 | 1.56× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,500.0 | 1.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,500.0 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,160.0 | 3,290.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 435.0 | 276.9 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 700.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| sqrt out | 512 elements | 440.0 | 280.0 | 1.57× faster |
| Output reuse: floor | 512 × 3, float64 | 435.0 | 276.8 | 1.57× faster |
| integer mod | 1,024 elements, int64 | 1,394.0 | 885.6 | 1.57× faster |
| Array protocol: unpickle | 3 int64 elements | 2,218.9 | 1,408.3 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,650.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 5,200.0 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 5,200.0 | 1.58× faster |
| logical xor | 1,024 elements | 814.1 | 515.9 | 1.58× faster |
| sin out | 8 elements | 300.0 | 190.0 | 1.58× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 950.0 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 950.0 | 1.58× faster |
| fmin | 3 elements | 223.8 | 141.6 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,600.0 | 6,700.0 | 1.58× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 600.0 | 1.58× faster |
| trunc | 1,024 elements | 342.6 | 216.3 | 1.58× faster |
| Arguments: bincount weights | 512 elements | 830.5 | 524.0 | 1.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,450.0 | 1.59× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,250.0 | 5,200.0 | 1.59× faster |
| Output reuse: log | 8 × 3, float64 | 346.0 | 217.5 | 1.59× faster |
| Output reuse: log2 | 8 × 3, float64 | 346.0 | 217.5 | 1.59× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,415.8 | 889.2 | 1.59× faster |
| square | 1,024 elements | 336.6 | 211.4 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,900.0 | 8,100.0 | 1.59× faster |
| Output reuse: round | 512 × 3, float64 | 850.3 | 533.9 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,350.0 | 2,100.0 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 750.0 | 1.60× faster |
| fmin | 1,024 elements | 406.4 | 253.0 | 1.61× faster |
| array | 3 elements | 198.6 | 123.5 | 1.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 6,600.0 | 4,100.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,050.0 | 1.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,500.0 | 1,550.0 | 1.61× faster |
| expm1 | 3 elements | 204.5 | 126.7 | 1.61× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 415.3 | 257.1 | 1.62× faster |
| random.rand | 1,024 elements | 3,569.8 | 2,208.2 | 1.62× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,211.8 | 2,605.2 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| vecdot | 1,024 elements | 710.4 | 438.1 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: trunc | 512 × 3, float64 | 435.0 | 267.0 | 1.63× faster |
| greater | 1,024 elements | 370.0 | 226.7 | 1.63× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,300.0 | 6,300.0 | 1.63× faster |
| Output reuse: expm1 | 8 × 3, float64 | 355.9 | 217.5 | 1.64× faster |
| log1p | 3 elements | 210.9 | 128.7 | 1.64× faster |
| take | 1,024 elements | 1,192.1 | 727.2 | 1.64× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 5,000.0 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 632.8 | 385.6 | 1.64× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,050.0 | 4,900.0 | 1.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: negative | 512 × 3, float64 | 454.8 | 276.8 | 1.64× faster |
| Output reuse: exp | 8 × 3, float64 | 341.1 | 207.6 | 1.64× faster |
| Output reuse: sqrt | 8 × 3, float64 | 276.8 | 168.1 | 1.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 850.0 | 1.65× faster |
| sqrt out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.5 | 504.2 | 1.65× faster |
| integer less equal | 1,024 elements, int64 | 364.3 | 221.1 | 1.65× faster |
| Output reuse: isfinite | 8 × 3, float64 | 276.9 | 168.0 | 1.65× faster |
| integer less | 1,024 elements, int64 | 363.2 | 220.3 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 766.2 | 464.6 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,077.7 | 652.6 | 1.65× faster |
| remainder | 1,024 elements | 4,017.0 | 2,432.1 | 1.65× faster |
| integer greater | 1,024 elements, int64 | 364.8 | 220.7 | 1.65× faster |
| round.decimals | 1,024 elements | 1,826.7 | 1,104.5 | 1.65× faster |
| around.decimals | 1,024 elements | 1,827.2 | 1,104.5 | 1.65× faster |
| log2 | 3 elements | 202.0 | 121.8 | 1.66× faster |
| copy | 3 elements | 251.5 | 151.5 | 1.66× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,600.0 | 1.66× faster |
| degrees | 3 elements | 209.3 | 126.0 | 1.66× faster |
| deg2rad | 3 elements | 209.7 | 126.2 | 1.66× faster |
| rad2deg | 3 elements | 208.0 | 125.1 | 1.66× faster |
| mod | 1,024 elements | 4,172.0 | 2,508.0 | 1.66× faster |
| radians | 3 elements | 209.4 | 125.7 | 1.67× faster |
| in-place bitwise or | 3 elements | 988.0 | 593.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 988.0 | 593.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 900.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 988.5 | 593.0 | 1.67× faster |
| equal | 1,024 elements | 379.6 | 227.7 | 1.67× faster |
| in-place left shift | 3 elements | 989.0 | 593.0 | 1.67× faster |
| power | 3 elements | 240.0 | 143.8 | 1.67× faster |
| prod | 1,024 elements | 1,841.6 | 1,101.5 | 1.67× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 275.0 | 1.67× faster |
| integer equal | 1,024 elements, int64 | 363.7 | 217.4 | 1.67× faster |
| pow | 3 elements | 240.1 | 143.5 | 1.67× faster |
| remainder | 3 elements | 229.4 | 137.1 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,200.0 | 4,900.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 761.3 | 454.8 | 1.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,190.0 | 710.0 | 1.68× faster |
| left shift | 1,024 elements | 449.5 | 268.0 | 1.68× faster |
| fmax | 1,024 elements | 393.1 | 234.2 | 1.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| Array method: astype | 1,024 elements | 410.3 | 244.2 | 1.68× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 365.8 | 217.5 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 5,907.4 | 3,509.9 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| Output reuse: sinh | 8 × 3, float64 | 400.5 | 237.3 | 1.69× faster |
| size | 3 elements | 169.8 | 100.5 | 1.69× faster |
| arcsinh | 1,024 elements | 5,796.6 | 3,430.7 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| trunc | 3 elements | 208.9 | 123.3 | 1.69× faster |
| multiply | 3 elements | 225.7 | 133.2 | 1.69× faster |
| signbit | 1,024 elements | 287.1 | 169.3 | 1.70× faster |
| Array method: copy | 3 elements | 158.6 | 93.5 | 1.70× faster |
| integer multiply | 1,024 elements, int64 | 539.8 | 318.2 | 1.70× faster |
| greater equal | 1,024 elements | 380.9 | 224.4 | 1.70× faster |
| Output reuse: negative | 8 × 3, float64 | 276.9 | 163.1 | 1.70× faster |
| less | 1,024 elements | 381.0 | 224.3 | 1.70× faster |
| square | 3 elements | 201.0 | 118.3 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| less equal | 1,024 elements | 383.0 | 225.0 | 1.70× faster |
| fabs | 3 elements | 198.0 | 116.3 | 1.70× faster |
| Output reuse: sign | 8 × 3, float64 | 286.7 | 168.1 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,700.0 | 1.71× faster |
| Array method: copy | 1,024 elements | 294.8 | 172.7 | 1.71× faster |
| isfinite | 1,024 elements | 305.9 | 179.2 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 524.0 | 306.5 | 1.71× faster |
| power | 1,024 elements | 5,946.4 | 3,475.8 | 1.71× faster |
| Output reuse: log | 512 × 3, float64 | 4,488.7 | 2,620.0 | 1.71× faster |
| Array method: flatten | 3 elements | 160.9 | 93.9 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,186.0 | 692.0 | 1.71× faster |
| Array method: all | 1,024 elements | 689.5 | 402.3 | 1.71× faster |
| arctan | 1,024 elements | 2,986.7 | 1,742.6 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,750.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,186.5 | 692.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,186.5 | 692.0 | 1.71× faster |
| Output reuse: take | 8 × 3, float64 | 983.8 | 573.5 | 1.72× faster |
| subtract | 3 elements | 223.3 | 130.0 | 1.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,600.0 | 1.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,600.0 | 1.72× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,488.6 | 2,610.2 | 1.72× faster |
| Array method: flatten | 1,024 elements | 297.9 | 173.0 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,450.0 | 1.72× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,200.0 | 5,900.0 | 1.73× faster |
| ndim | 3 elements | 136.1 | 78.7 | 1.73× faster |
| add | 3 elements | 232.9 | 134.4 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 750.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| log | 1,024 elements | 3,136.7 | 1,805.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,650.0 | 2,100.0 | 1.74× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 13,569.8 | 7,800.8 | 1.74× faster |
| pow | 1,024 elements | 5,990.2 | 3,442.9 | 1.74× faster |
| diagonal | 32 × 32 | 459.9 | 263.9 | 1.74× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,284.6 | 3,030.3 | 1.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 10,650.0 | 6,100.0 | 1.75× faster |
| fromiter | 3 elements | 392.1 | 224.5 | 1.75× faster |
| log2 | 1,024 elements | 3,232.7 | 1,849.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 276.8 | 158.2 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 276.8 | 158.2 | 1.75× faster |
| Output reuse: signbit | 8 × 3, float64 | 276.8 | 158.2 | 1.75× faster |
| Output reuse: invert | 8 × 3, int64 | 276.8 | 158.2 | 1.75× faster |
| Output reuse: log10 | 8 × 3, float64 | 380.6 | 217.5 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 553.7 | 316.4 | 1.75× faster |
| Output reuse: cos | 8 × 3, float64 | 346.0 | 197.7 | 1.75× faster |
| Output reuse: positive | 8 × 3, float64 | 276.9 | 158.2 | 1.75× faster |
| Output reuse: isinf | 8 × 3, float64 | 276.9 | 158.2 | 1.75× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,420.0 | 810.0 | 1.75× faster |
| atleast 2d | 3 elements | 320.8 | 182.7 | 1.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,740.0 | 990.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 286.7 | 163.1 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,898.3 | 5,062.1 | 1.76× faster |
| copysign | 3 elements | 219.8 | 124.8 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| atleast 2d | 1,024 elements | 320.8 | 181.7 | 1.77× faster |
| integer operator.less | 1,024 elements, int64 | 382.7 | 216.7 | 1.77× faster |
| integer operator.less equal | 1,024 elements, int64 | 385.3 | 217.8 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 2,600.0 | 1.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,500.0 | 4,800.0 | 1.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,500.0 | 4,800.0 | 1.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,500.0 | 4,800.0 | 1.77× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 385.6 | 217.5 | 1.77× faster |
| integer operator.equal | 1,024 elements, int64 | 385.1 | 216.8 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 791.0 | 445.0 | 1.78× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 474.6 | 267.0 | 1.78× faster |
| integer operator.greater | 1,024 elements, int64 | 385.4 | 216.6 | 1.78× faster |
| integer operator.multiply | 1,024 elements, int64 | 581.0 | 326.4 | 1.78× faster |
| fmax | 3 elements | 228.2 | 128.2 | 1.78× faster |
| Output reuse: abs | 8 × 3, float64 | 281.8 | 158.2 | 1.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| integer operator.greater equal | 1,024 elements, int64 | 388.5 | 217.5 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,600.0 | 4,800.0 | 1.79× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 442.2 | 246.6 | 1.79× faster |
| integer minimum | 1,024 elements, int64 | 396.7 | 221.2 | 1.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,050.0 | 1,700.0 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 479.5 | 267.0 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,850.0 | 2,700.0 | 1.80× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,084.9 | 16,159.9 | 1.80× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,350.0 | 750.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,500.0 | 1.80× faster |
| Output reuse: tan | 8 × 3, float64 | 355.9 | 197.7 | 1.80× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 445.1 | 247.2 | 1.80× faster |
| integer maximum | 1,024 elements, int64 | 398.7 | 220.8 | 1.81× faster |
| Output reuse: equal | 512 × 3, float64 | 553.6 | 306.5 | 1.81× faster |
| Output reuse: less equal | 512 × 3, float64 | 553.6 | 306.5 | 1.81× faster |
| Output reuse: greater equal | 512 × 3, float64 | 553.6 | 306.5 | 1.81× faster |
| Output reuse: less | 512 × 3, float64 | 553.7 | 306.5 | 1.81× faster |
| Output reuse: greater | 512 × 3, float64 | 553.7 | 306.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,600.0 | 1.81× faster |
| Output reuse: trunc | 8 × 3, float64 | 286.7 | 158.2 | 1.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 286.7 | 158.2 | 1.81× faster |
| Output reuse: isnan | 8 × 3, float64 | 286.7 | 158.2 | 1.81× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,450.0 | 800.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| arcsin | 1,024 elements | 3,655.0 | 2,016.4 | 1.81× faster |
| integer not equal | 1,024 elements, int64 | 392.5 | 216.4 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 439.9 | 242.5 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,800.0 | 5,400.0 | 1.81× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 484.4 | 266.9 | 1.81× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 5,500.0 | 1.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,050.0 | 5,500.0 | 1.83× faster |
| right shift | 1,024 elements | 504.6 | 276.1 | 1.83× faster |
| bitwise or | 1,024 elements | 460.4 | 251.5 | 1.83× faster |
| diagonal | 1 × 3 | 439.6 | 240.1 | 1.83× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,394.0 | 761.3 | 1.83× faster |
| empty like | 3 elements | 173.3 | 94.6 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| not equal | 1,024 elements | 393.3 | 214.4 | 1.83× faster |
| operator.xor | 1,024 elements | 441.5 | 240.6 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,100.0 | 5,500.0 | 1.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 5,500.0 | 1.84× faster |
| bitwise xor | 1,024 elements | 462.2 | 251.0 | 1.84× faster |
| floor divide | 3 elements | 241.3 | 131.0 | 1.84× faster |
| Output reuse: remainder | 8 × 3, float64 | 474.6 | 257.1 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 2,600.0 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| bitwise and | 1,024 elements | 453.6 | 245.5 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 484.4 | 262.0 | 1.85× faster |
| Output reuse: sin | 8 × 3, float64 | 365.8 | 197.7 | 1.85× faster |
| Output reuse: arccos | 8 × 3, float64 | 365.8 | 197.7 | 1.85× faster |
| rint | 1,024 elements | 331.2 | 178.7 | 1.85× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,850.0 | 5,300.0 | 1.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 210.2 | 112.9 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,450.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,450.0 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,450.0 | 1.86× faster |
| arctan | 3 elements | 202.0 | 108.4 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,703.3 | 3,593.9 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| operator.left shift | 1,024 elements | 492.0 | 263.5 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,900.0 | 5,300.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,900.0 | 5,300.0 | 1.87× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 573.5 | 306.5 | 1.87× faster |
| 2D vector component-wise multiplication | pre-existing rows | 254.9 | 136.0 | 1.87× faster |
| Output reuse: fabs | 8 × 3, float64 | 296.6 | 158.2 | 1.87× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,650.0 | 1.88× faster |
| 2D vector addition | pre-existing rows | 254.1 | 135.1 | 1.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,900.0 | 2,600.0 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 255.6 | 135.6 | 1.88× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 302.9 | 160.6 | 1.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,800.0 | 1.89× faster |
| rint | 3 elements | 197.5 | 104.5 | 1.89× faster |
| 3D vector addition | pre-existing rows | 256.6 | 135.6 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 524.0 | 276.8 | 1.89× faster |
| frombuffer | 3 elements | 186.6 | 98.5 | 1.89× faster |
| ceil | 1,024 elements | 359.7 | 189.8 | 1.90× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,100.0 | 580.0 | 1.90× faster |
| in-place floor divide | 1,024 elements | 1,878.0 | 989.0 | 1.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 1,000.0 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 461.8 | 243.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,600.0 | 5,050.0 | 1.90× faster |
| operator.right shift | 1,024 elements | 526.8 | 277.0 | 1.90× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 771.2 | 405.3 | 1.90× faster |
| floor | 1,024 elements | 362.9 | 190.5 | 1.90× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 415.3 | 217.5 | 1.91× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 415.3 | 217.5 | 1.91× faster |
| copy | 1,024 elements | 389.6 | 204.0 | 1.91× faster |
| Output reuse: clip | 512 × 3, float64 | 1,586.8 | 830.5 | 1.91× faster |
| 3D vector subtraction | pre-existing rows | 255.8 | 133.8 | 1.91× faster |
| Output reuse: exp | 512 × 3, float64 | 3,974.6 | 2,076.3 | 1.91× faster |
| integer operator.not equal | 1,024 elements, int64 | 414.5 | 216.5 | 1.91× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| frombuffer | 1,024 elements | 188.1 | 98.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,600.0 | 5,000.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 474.6 | 247.1 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,650.0 | 1,900.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: fmin | 512 × 3, float64 | 761.3 | 395.5 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 196.5 | 102.0 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,300.0 | 6,900.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,600.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,400.0 | 1.93× faster |
| bincount | 1,024 elements | 1,065.4 | 552.0 | 1.93× faster |
| logical xor | 3 elements | 230.5 | 119.4 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,449.5 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,099.5 | 1,600.0 | 1.94× faster |
| log | 3 elements | 200.5 | 103.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 800.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,650.0 | 1.94× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,918.0 | 988.7 | 1.94× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 5,000.0 | 1.94× faster |
| exp | 3 elements | 203.0 | 104.5 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| arctan2 | 3 elements | 246.5 | 126.6 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,900.0 | 1.95× faster |
| divide | 3 elements | 225.7 | 115.8 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 771.2 | 395.5 | 1.95× faster |
| log10 | 3 elements | 215.3 | 110.4 | 1.95× faster |
| random.uniform | 1,024 elements | 4,411.0 | 2,261.8 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 771.2 | 395.4 | 1.95× faster |
| signbit | 3 elements | 198.0 | 101.5 | 1.95× faster |
| mod | 3 elements | 268.1 | 137.4 | 1.95× faster |
| integer pow | 1,024 elements, int64 | 1,260.5 | 645.9 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 405.4 | 207.7 | 1.95× faster |
| logical or | 1,024 elements | 691.8 | 354.1 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 2,199.5 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,257.8 | 642.8 | 1.96× faster |
| isfinite | 3 elements | 204.5 | 104.5 | 1.96× faster |
| 2D vector subtraction | pre-existing rows | 256.7 | 131.1 | 1.96× faster |
| Output reuse: invert | 512 × 3, int64 | 524.0 | 267.0 | 1.96× faster |
| column stack | 1,024 elements | 1,388.1 | 705.5 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 603.1 | 306.5 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,849.5 | 5,000.0 | 1.97× faster |
| log1p | 1,024 elements | 4,208.0 | 2,134.2 | 1.97× faster |
| logical and | 1,024 elements | 709.1 | 359.5 | 1.97× faster |
| logical or | 3 elements | 231.8 | 117.2 | 1.98× faster |
| true divide | 3 elements | 244.8 | 123.7 | 1.98× faster |
| linalg.norm | 1,024 elements | 993.9 | 501.8 | 1.98× faster |
| integer operator.power | 1,024 elements, int64 | 1,282.4 | 647.3 | 1.98× faster |
| integer divmod | 3 elements, int64 | 489.8 | 247.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,218.8 | 3,134.2 | 1.98× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,591.8 | 800.8 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,950.0 | 5,000.0 | 1.99× faster |
| where(condition): 1d | 512 elements | 1,015.0 | 510.0 | 1.99× faster |
| isinf | 3 elements | 204.5 | 102.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,800.0 | 5,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 474.6 | 237.3 | 2.00× faster |
| operator.divmod | 3 elements | 520.8 | 259.9 | 2.00× faster |
| size | 1,024 elements | 168.8 | 84.2 | 2.00× faster |
| fmin.different | 3 elements | 203.5 | 101.5 | 2.00× faster |
| Output reuse: tan | 512 × 3, float64 | 5,334.0 | 2,659.6 | 2.01× faster |
| isnan | 3 elements | 204.9 | 102.0 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 8,900.0 | 2.01× faster |
| ndim | 1,024 elements | 159.9 | 79.2 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,400.0 | 5,150.0 | 2.02× faster |
| Array method: astype | 3 elements | 205.1 | 101.5 | 2.02× faster |
| exp | 1,024 elements | 2,979.7 | 1,473.3 | 2.02× faster |
| integer add | 1,024 elements, int64 | 425.1 | 209.9 | 2.03× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 380.6 | 187.8 | 2.03× faster |
| normalize | 1,024 elements | 1,568.3 | 773.4 | 2.03× faster |
| Output reuse: left shift | 512 × 3, int64 | 721.8 | 355.9 | 2.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,800.0 | 5,800.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,800.0 | 5,300.0 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,400.0 | 4,600.0 | 2.04× faster |
| integer true divide | 1,024 elements, int64 | 1,087.1 | 530.3 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,000.0 | 2.05× faster |
| empty like | 1,024 elements | 200.0 | 97.5 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,700.0 | 5,200.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 5,100.0 | 2.06× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,750.0 | 850.0 | 2.06× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,364.4 | 662.4 | 2.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,500.0 | 4,600.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,549.5 | 5,100.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 3,596.1 | 1,737.9 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| integer divide | 1,024 elements, int64 | 1,098.6 | 530.2 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,150.0 | 2,000.0 | 2.08× faster |
| Output reuse: take | 512 × 3, float64 | 1,764.8 | 850.3 | 2.08× faster |
| negative | 1,024 elements | 363.5 | 175.1 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,500.0 | 1,200.0 | 2.08× faster |
| integer negative | 1,024 elements, int64 | 348.6 | 167.0 | 2.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 940.0 | 450.0 | 2.09× faster |
| abs | 1,024 elements | 362.0 | 173.2 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| sin | 3 elements | 217.4 | 103.8 | 2.09× faster |
| bitwise or | 3 elements | 225.4 | 107.4 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,112.6 | 529.5 | 2.10× faster |
| arange | 3 elements | 254.3 | 121.0 | 2.10× faster |
| Output reuse: power | 512 × 3, float64 | 8,581.8 | 4,083.3 | 2.10× faster |
| integer power | 3 elements, int64 | 216.6 | 102.9 | 2.10× faster |
| isscalar | 1,024 elements | 450.5 | 213.9 | 2.11× faster |
| Array method: max | 1,024 elements | 436.0 | 207.0 | 2.11× faster |
| logical and | 3 elements | 235.4 | 111.7 | 2.11× faster |
| minimum | 3 elements | 233.6 | 110.7 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| expm1 | 1,024 elements | 3,252.5 | 1,539.6 | 2.11× faster |
| isscalar | 3 elements | 451.0 | 213.4 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,300.0 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 222.5 | 105.1 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 692.1 | 326.3 | 2.12× faster |
| shape | 1,024 elements | 154.5 | 72.8 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,305.1 | 613.0 | 2.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,280.0 | 13,750.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| Array method: min | 1,024 elements | 443.7 | 207.7 | 2.14× faster |
| floor | 3 elements | 211.5 | 99.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,450.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,700.0 | 5,000.0 | 2.14× faster |
| hypot | 3 elements | 236.9 | 110.6 | 2.14× faster |
| ceil | 3 elements | 211.2 | 98.6 | 2.14× faster |
| Output reuse: right shift | 512 × 3, int64 | 741.5 | 346.1 | 2.14× faster |
| logical not | 1,024 elements | 629.9 | 293.7 | 2.14× faster |
| integer pow | 3 elements, int64 | 221.0 | 103.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,800.0 | 4,100.0 | 2.15× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,953.3 | 2,303.7 | 2.15× faster |
| integer operator.negative | 1,024 elements, int64 | 356.7 | 165.7 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: divide | 8 × 3, float64 | 405.4 | 187.9 | 2.16× faster |
| Output reuse: power | 8 × 3, float64 | 533.9 | 247.2 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,800.0 | 5,000.0 | 2.16× faster |
| bitwise and | 3 elements | 230.5 | 106.6 | 2.16× faster |
| right shift | 3 elements | 220.5 | 101.9 | 2.16× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 900.0 | 2.17× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,400.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,900.0 | 4,099.5 | 2.17× faster |
| integer operator.add | 1,024 elements, int64 | 459.8 | 211.5 | 2.17× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,418.8 | 652.6 | 2.17× faster |
| bitwise xor | 3 elements | 231.6 | 106.5 | 2.17× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 970.0 | 445.0 | 2.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,250.0 | 4,700.0 | 2.18× faster |
| Output reuse: hypot | 8 × 3, float64 | 474.5 | 217.5 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| arcsin | 3 elements | 243.1 | 111.4 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,400.0 | 4,300.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,400.0 | 4,300.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,500.0 | 4,800.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,500.0 | 4,800.0 | 2.19× faster |
| positive | 3 elements | 214.0 | 97.3 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| integer equal | 3 elements, int64 | 223.4 | 101.5 | 2.20× faster |
| integer less | 3 elements, int64 | 225.2 | 102.3 | 2.20× faster |
| integer greater | 3 elements, int64 | 225.9 | 102.6 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,300.0 | 8,300.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,600.0 | 3,900.0 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,900.0 | 2.21× faster |
| tan | 3 elements | 212.8 | 96.4 | 2.21× faster |
| maximum | 3 elements | 261.7 | 118.5 | 2.21× faster |
| Output reuse: multiply | 8 × 3, float64 | 415.2 | 187.9 | 2.21× faster |
| Output reuse: fmin | 8 × 3, float64 | 415.2 | 187.9 | 2.21× faster |
| integer not equal | 3 elements, int64 | 226.1 | 102.3 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: subtract | 8 × 3, float64 | 415.2 | 187.8 | 2.21× faster |
| Output reuse: maximum | 8 × 3, float64 | 415.2 | 187.8 | 2.21× faster |
| Arguments: reshape copy | 8 × 3, float64 | 721.7 | 326.2 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| Array method: prod | 3 elements | 378.7 | 170.8 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,650.0 | 3,900.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,100.0 | 4,100.0 | 2.22× faster |
| integer minimum | 3 elements, int64 | 215.2 | 96.9 | 2.22× faster |
| integer less equal | 3 elements, int64 | 227.0 | 102.2 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 899.9 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 899.9 | 2.22× faster |
| 3D vector component-wise division | pre-existing rows | 252.0 | 113.3 | 2.22× faster |
| tan | 1,024 elements | 4,058.8 | 1,820.6 | 2.23× faster |
| less equal | 3 elements | 237.0 | 106.3 | 2.23× faster |
| 2D vector component-wise division | pre-existing rows | 251.2 | 112.5 | 2.23× faster |
| greater equal | 3 elements | 234.9 | 105.2 | 2.23× faster |
| integer mod | 3 elements, int64 | 224.2 | 100.4 | 2.23× faster |
| equal | 3 elements | 233.6 | 104.6 | 2.23× faster |
| cos | 3 elements | 215.8 | 96.6 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 227.5 | 101.8 | 2.23× faster |
| integer multiply | 3 elements, int64 | 224.5 | 100.3 | 2.24× faster |
| integer operator.power | 3 elements, int64 | 235.4 | 105.1 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,200.0 | 4,100.0 | 2.24× faster |
| diag | 3 elements | 645.6 | 287.6 | 2.24× faster |
| arccos | 3 elements | 212.5 | 94.6 | 2.25× faster |
| integer subtract | 3 elements, int64 | 224.3 | 99.8 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 800.0 | 2.25× faster |
| result type | 3 elements | 149.9 | 66.6 | 2.25× faster |
| interp.periodic | 1,024 elements | 21,207.6 | 9,410.0 | 2.25× faster |
| sum method: out | 8 × 4 × 3, float64 | 925.0 | 410.0 | 2.26× faster |
| not equal | 3 elements | 235.0 | 104.1 | 2.26× faster |
| less | 3 elements | 235.1 | 104.0 | 2.26× faster |
| Output reuse: add | 8 × 3, float64 | 425.1 | 187.9 | 2.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 425.1 | 187.9 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 425.1 | 187.8 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| Output reuse: round | 8 × 3, float64 | 672.3 | 296.6 | 2.27× faster |
| vstack | 1,024 elements | 1,359.4 | 598.5 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 900.0 | 2.28× faster |
| unique: return counts | 512 elements | 7,460.0 | 3,275.0 | 2.28× faster |
| Output reuse: copysign | 8 × 3, float64 | 405.3 | 177.9 | 2.28× faster |
| left shift | 3 elements | 264.2 | 115.8 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 247.8 | 108.1 | 2.29× faster |
| integer positive | 3 elements, int64 | 203.3 | 88.6 | 2.29× faster |
| logical not | 3 elements | 210.7 | 91.8 | 2.30× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,382.7 | 1,038.1 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,350.0 | 2.30× faster |
| operator.floordiv | 3 elements | 236.1 | 102.7 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,800.0 | 7,300.0 | 2.30× faster |
| integer maximum | 3 elements, int64 | 224.1 | 97.1 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 390.3 | 168.9 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,849.5 | 800.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,700.0 | 1,600.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,549.5 | 1,100.0 | 2.32× faster |
| integer add | 3 elements, int64 | 219.3 | 94.6 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 711.8 | 306.5 | 2.32× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,323.4 | 4,009.1 | 2.33× faster |
| invert | 3 elements | 209.4 | 89.9 | 2.33× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,426.5 | 2,758.4 | 2.33× faster |
| integer negative | 3 elements, int64 | 205.3 | 88.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| column stack | 3 elements | 987.1 | 422.3 | 2.34× faster |
| integer operator.bitwise and | 3 elements, int64 | 242.3 | 103.6 | 2.34× faster |
| integer operator.bitwise or | 3 elements, int64 | 247.2 | 105.5 | 2.34× faster |
| sign | 3 elements | 215.4 | 91.8 | 2.35× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,150.0 | 2.35× faster |
| Arguments: reshape copy | 512 × 3, float64 | 929.4 | 395.5 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| Output reuse: cos | 512 × 3, float64 | 4,834.6 | 2,056.5 | 2.35× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 850.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 850.0 | 2.35× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 849.5 | 2.35× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,447.7 | 2,313.6 | 2.35× faster |
| integer operator.remainder | 3 elements, int64 | 239.0 | 101.5 | 2.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| transpose | 1 × 3 | 265.3 | 111.9 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,900.0 | 3,750.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,950.0 | 3,750.0 | 2.39× faster |
| integer absolute | 3 elements, int64 | 204.8 | 85.8 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,600.0 | 3,600.0 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 394.7 | 165.2 | 2.39× faster |
| operator.right shift | 3 elements | 247.8 | 103.7 | 2.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,500.0 | 6,900.0 | 2.39× faster |
| bitwise not | 3 elements | 205.9 | 86.1 | 2.39× faster |
| unravel index | 3 elements | 423.8 | 177.2 | 2.39× faster |
| integer abs | 3 elements, int64 | 205.0 | 85.5 | 2.40× faster |
| integer abs | 1,024 elements, int64 | 395.2 | 164.8 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 999.9 | 2.40× faster |
| bitwise invert | 3 elements | 197.8 | 82.3 | 2.40× faster |
| arccos | 1,024 elements | 3,710.0 | 1,540.7 | 2.41× faster |
| integer operator.less | 3 elements, int64 | 244.9 | 101.7 | 2.41× faster |
| absolute | 3 elements | 219.4 | 91.1 | 2.41× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 5,800.0 | 2.41× faster |
| absolute | 1,024 elements | 394.2 | 162.9 | 2.42× faster |
| copysign | 1,024 elements | 644.6 | 266.3 | 2.42× faster |
| searchsorted | 1,024 elements | 7,680.2 | 3,170.8 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,900.0 | 4,500.0 | 2.42× faster |
| integer operator.greater | 3 elements, int64 | 246.4 | 101.6 | 2.43× faster |
| 2D vector unary plus | pre-existing rows | 233.4 | 96.2 | 2.43× faster |
| integer operator.greater equal | 3 elements, int64 | 246.6 | 101.6 | 2.43× faster |
| integer operator.equal | 3 elements, int64 | 249.1 | 102.6 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,400.0 | 2.43× faster |
| integer operator.not equal | 3 elements, int64 | 247.8 | 101.8 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| sqrt | 3 elements | 205.9 | 84.5 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| integer operator.less equal | 3 elements, int64 | 247.7 | 101.5 | 2.44× faster |
| operator.left shift | 3 elements | 249.2 | 102.1 | 2.44× faster |
| nonzero | 3 elements | 350.5 | 143.6 | 2.44× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,703.3 | 2,743.6 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,000.0 | 4,500.0 | 2.44× faster |
| bitwise invert | 1,024 elements | 403.2 | 164.8 | 2.45× faster |
| repeat | 1,024 elements | 1,568.3 | 640.6 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 406.2 | 165.9 | 2.45× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,005.0 | 410.0 | 2.45× faster |
| reshape | 3 elements | 426.2 | 173.8 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,800.0 | 4,400.0 | 2.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| invert | 1,024 elements | 413.5 | 167.8 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,450.0 | 1,400.0 | 2.46× faster |
| bitwise not | 1,024 elements | 404.2 | 163.9 | 2.47× faster |
| integer operator.multiply | 3 elements, int64 | 248.6 | 100.7 | 2.47× faster |
| Output reuse: less | 8 × 3, float64 | 415.3 | 168.1 | 2.47× faster |
| Output reuse: less equal | 8 × 3, float64 | 415.3 | 168.1 | 2.47× faster |
| Output reuse: greater equal | 8 × 3, float64 | 415.3 | 168.1 | 2.47× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| bool | scalar 1,024 | 155.4 | 62.9 | 2.47× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 11,750.0 | 4,750.0 | 2.47× faster |
| Output reuse: copysign | 512 × 3, float64 | 929.4 | 375.7 | 2.47× faster |
| integer operator.subtract | 3 elements, int64 | 248.4 | 100.4 | 2.47× faster |
| integer operator.add | 3 elements, int64 | 248.3 | 100.3 | 2.48× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,050.0 | 2.48× faster |
| integer remainder | 3 elements, int64 | 243.2 | 97.9 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,700.0 | 3,500.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,700.0 | 4,300.0 | 2.49× faster |
| negative | 3 elements | 212.0 | 85.1 | 2.49× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,820.0 | 730.0 | 2.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| 3D vector absolute value | pre-existing rows | 214.2 | 85.5 | 2.51× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,049.5 | 3,600.0 | 2.51× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,050.0 | 3,600.0 | 2.51× faster |
| bool | scalar 3 | 159.4 | 63.4 | 2.51× faster |
| integer operator.negative | 3 elements, int64 | 216.5 | 86.0 | 2.52× faster |
| integer operator.absolute | 1,024 elements, int64 | 413.9 | 164.3 | 2.52× faster |
| Output reuse: stack | 512 × 3, float64 | 4,533.1 | 1,799.4 | 2.52× faster |
| 2D vector absolute value | pre-existing rows | 210.9 | 83.6 | 2.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,000.0 | 2.52× faster |
| Output reuse: equal | 8 × 3, float64 | 425.1 | 168.1 | 2.53× faster |
| Output reuse: greater | 8 × 3, float64 | 425.1 | 168.1 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: not equal | 8 × 3, float64 | 425.2 | 168.1 | 2.53× faster |
| abs | 3 elements | 214.0 | 84.6 | 2.53× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| Output reuse: positive | 512 × 3, float64 | 726.7 | 286.7 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,600.0 | 2.54× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,399.5 | 3,700.0 | 2.54× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| integer operator.invert | 3 elements, int64 | 224.1 | 87.8 | 2.55× faster |
| array equiv | 1,024 elements | 1,110.9 | 434.7 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 3,560.0 | 1,390.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| log10 | 1,024 elements | 4,722.8 | 1,840.1 | 2.57× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,185.0 | 850.0 | 2.57× faster |
| around.decimals | 3 elements | 1,340.1 | 521.3 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| diag | 32 elements | 843.6 | 327.2 | 2.58× faster |
| integer operator.invert | 1,024 elements, int64 | 414.6 | 160.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| array equal | 1,024 elements | 904.0 | 349.0 | 2.59× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,115.0 | 430.0 | 2.59× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,848.9 | 711.9 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| round.decimals | 3 elements | 1,369.8 | 526.7 | 2.60× faster |
| vstack | 3 elements | 1,080.2 | 414.9 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 222.8 | 85.2 | 2.62× faster |
| reshape | 1,024 elements | 428.7 | 163.9 | 2.62× faster |
| full | 1,024 elements | 621.8 | 237.6 | 2.62× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,087.6 | 415.3 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,000.0 | 4,200.0 | 2.62× faster |
| arctan2 | 1,024 elements | 7,167.9 | 2,736.7 | 2.62× faster |
| greater | 3 elements | 265.1 | 101.1 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,945.0 | 740.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,649.5 | 1,000.0 | 2.65× faster |
| integer operator.positive | 3 elements, int64 | 220.7 | 83.2 | 2.65× faster |
| Array method: any | 3 elements | 605.9 | 228.2 | 2.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 900.0 | 2.67× faster |
| eye | 32 × 32 | 856.4 | 320.8 | 2.67× faster |
| sin out | 512 elements | 1,950.0 | 730.0 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,660.0 | 620.0 | 2.68× faster |
| operator.xor | 3 elements | 264.3 | 98.7 | 2.68× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,300.0 | 2.68× faster |
| Arguments: unique equal nan | 512 elements | 6,040.9 | 2,254.2 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,750.0 | 4,000.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,050.0 | 4,100.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,945.0 | 720.0 | 2.70× faster |
| cos | 1,024 elements | 4,014.6 | 1,485.2 | 2.70× faster |
| eye | 2 × 2 | 625.7 | 231.2 | 2.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,030.0 | 750.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,381.3 | 1,245.8 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,245.7 | 3,035.3 | 2.72× faster |
| Array method: max | 3 elements | 357.2 | 131.4 | 2.72× faster |
| transpose | 16 × 64 | 259.9 | 95.5 | 2.72× faster |
| sinh | 1,024 elements | 5,563.9 | 2,040.1 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,800.0 | 3,950.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,400.0 | 4,900.0 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,655.0 | 605.0 | 2.74× faster |
| Output reuse: sin | 512 × 3, float64 | 4,983.0 | 1,819.2 | 2.74× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,350.0 | 2.74× faster |
| 3D vector negation | pre-existing rows | 234.2 | 85.4 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,150.0 | 3,700.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,850.0 | 1,400.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D vector negation | pre-existing rows | 232.8 | 84.5 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,500.0 | 4,900.0 | 2.76× faster |
| Array method: min | 3 elements | 357.8 | 129.8 | 2.76× faster |
| array equiv | 3 elements | 877.7 | 317.8 | 2.76× faster |
| sin | 1,024 elements | 3,648.1 | 1,319.2 | 2.77× faster |
| Output reuse: stack | 8 × 3, float64 | 1,463.2 | 529.0 | 2.77× faster |
| 3D vector unary plus | pre-existing rows | 232.3 | 83.9 | 2.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 1,100.0 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 900.0 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 5,700.0 | 2,050.0 | 2.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| full like | 1,024 elements | 731.2 | 262.4 | 2.79× faster |
| Output reuse: sum | 512 × 3, float64 | 4,122.9 | 1,473.1 | 2.80× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,361.5 | 1,196.4 | 2.81× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 889.9 | 316.4 | 2.81× faster |
| count nonzero | 3 elements | 222.8 | 79.2 | 2.81× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,450.5 | 1,226.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,249.5 | 4,700.0 | 2.82× faster |
| unravel index | 1,024 elements | 1,667.8 | 588.6 | 2.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,150.0 | 2.87× faster |
| nanmax | 1,024 elements, finite/NaN | 1,496.5 | 520.8 | 2.87× faster |
| nanmin | 1,024 elements, finite/NaN | 1,503.0 | 522.8 | 2.87× faster |
| shape | 3 elements | 181.2 | 62.9 | 2.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,050.0 | 2,100.0 | 2.88× faster |
| result type | 1,024 elements | 167.8 | 58.1 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,300.0 | 4,600.0 | 2.89× faster |
| int64 | scalar 1,024 | 179.2 | 61.9 | 2.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,000.0 | 2.90× faster |
| Arguments: index range | 512 × 3, float64 | 15,626.3 | 5,378.5 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| intp | scalar 3 | 180.2 | 61.9 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| stack | 1,024 elements | 1,550.8 | 531.3 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| sort | 3 elements, non-monotonic | 474.8 | 162.4 | 2.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,020.0 | 690.0 | 2.93× faster |
| int64 | scalar 3 | 182.7 | 62.4 | 2.93× faster |
| divmod | 3 elements | 511.0 | 173.5 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,199.5 | 2,100.0 | 2.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 731.6 | 247.2 | 2.96× faster |
| Output reuse: clip | 8 × 3, float64 | 1,275.4 | 430.1 | 2.97× faster |
| ones | 1,024 elements | 695.6 | 234.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,950.0 | 2.97× faster |
| diff | 1,024 elements | 1,405.0 | 472.3 | 2.97× faster |
| intp | scalar 1,024 | 182.7 | 61.4 | 2.98× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,829.1 | 613.0 | 2.98× faster |
| trace | 32 × 32 | 649.0 | 217.3 | 2.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,150.0 | 2,050.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,500.0 | 4,500.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| Arguments: searchsorted right | 8 elements | 682.2 | 227.4 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 563.6 | 187.8 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,550.0 | 4,500.0 | 3.01× faster |
| random.randint | 1,024 elements | 7,806.3 | 2,589.9 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,300.0 | 4,400.0 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,300.0 | 4,400.0 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,650.0 | 2,200.0 | 3.02× faster |
| outer | 1,024 elements | 5,858.0 | 1,926.2 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,150.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.1 | 2,200.0 | 3.05× faster |
| trace | 1 × 3 | 627.2 | 205.9 | 3.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| Arguments: index range | 8 × 3, float64 | 1,305.1 | 425.2 | 3.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,450.0 | 2,100.0 | 3.07× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,690.0 | 550.0 | 3.07× faster |
| array equal | 3 elements | 712.4 | 231.7 | 3.07× faster |
| flatnonzero | 3 elements | 627.2 | 203.5 | 3.08× faster |
| Arguments: interp period | 512 elements | 8,295.2 | 2,689.2 | 3.08× faster |
| all | 1,024 elements | 1,131.3 | 366.6 | 3.09× faster |
| isneginf | 1,024 elements | 939.6 | 303.0 | 3.10× faster |
| fliplr | 3 elements | 232.2 | 74.8 | 3.10× faster |
| fliplr | 1,024 elements | 230.7 | 74.3 | 3.10× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,166.6 | 375.7 | 3.11× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,166.6 | 375.7 | 3.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,550.0 | 2,100.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| Arguments: index tuple | 8 × 3, float64 | 959.1 | 306.5 | 3.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,660.0 | 530.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| Array protocol: iter | 3 int64 elements | 413.5 | 131.5 | 3.14× faster |
| positive | 1,024 elements | 534.4 | 169.4 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,186.5 | 375.7 | 3.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 357.5 | 113.0 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,800.0 | 1,200.0 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,140.0 | 360.0 | 3.17× faster |
| Arguments: index tuple | 512 × 3, float64 | 939.3 | 296.6 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 2,050.0 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Array method: any | 1,024 elements | 730.7 | 228.2 | 3.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 580.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| flatnonzero | 1,024 elements | 2,258.4 | 700.5 | 3.22× faster |
| frombuffer.offset | 3 elements | 350.0 | 108.4 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| argmax | 1,024 elements | 890.6 | 274.3 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 353.5 | 108.4 | 3.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,099.5 | 3.27× faster |
| Output reuse: std | 512 × 3, float64 | 13,515.4 | 4,127.8 | 3.27× faster |
| Array method: sum | 1,024 elements | 487.6 | 148.7 | 3.28× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,935.0 | 590.0 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,750.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 15,718.0 | 4,738.8 | 3.32× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,001.4 | 1,809.3 | 3.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,000.0 | 1,500.0 | 3.33× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 791.0 | 237.3 | 3.33× faster |
| Arguments: full like shape | 8 × 3, float64 | 791.0 | 237.3 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 692.1 | 207.6 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 692.1 | 207.6 | 3.33× faster |
| linspace: dtype=float64 | 512 samples | 2,970.0 | 890.0 | 3.34× faster |
| distance | 1,024 elements | 1,455.6 | 435.7 | 3.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| broadcast arrays | 1,024 elements | 793.1 | 236.1 | 3.36× faster |
| stack | 3 elements | 1,166.7 | 347.0 | 3.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 550.0 | 3.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 899.7 | 267.0 | 3.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,620.0 | 480.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,620.0 | 480.0 | 3.38× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,201.2 | 355.9 | 3.38× faster |
| Arguments: ones like shape | 8 × 3, float64 | 800.8 | 237.2 | 3.38× faster |
| Arguments: std correction | 512 × 3, float64 | 13,456.1 | 3,984.4 | 3.38× faster |
| cumprod | 1,024 elements | 3,668.1 | 1,085.1 | 3.38× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,545.1 | 3,994.3 | 3.39× faster |
| random.rand | 3 elements | 365.3 | 107.6 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,450.0 | 1,300.0 | 3.42× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,688.5 | 3,994.3 | 3.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,300.0 | 3.46× faster |
| identity | 32 × 32 | 1,182.2 | 339.6 | 3.48× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,480.2 | 998.6 | 3.49× faster |
| expand dims | 1,024 elements | 993.1 | 284.2 | 3.49× faster |
| broadcast arrays | 3 elements | 801.0 | 229.2 | 3.49× faster |
| moveaxis | 16 × 64 | 1,718.8 | 491.6 | 3.50× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,868.6 | 533.9 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| nonzero | 1,024 elements | 1,921.8 | 547.5 | 3.51× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,510.0 | 430.0 | 3.51× faster |
| moveaxis | 1 × 3 | 1,744.6 | 494.6 | 3.53× faster |
| Output reuse: mean | 512 × 3, float64 | 5,215.4 | 1,473.2 | 3.54× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 483.2 | 136.4 | 3.54× faster |
| Arguments: searchsorted right | 512 elements | 702.0 | 197.8 | 3.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,300.0 | 2,900.0 | 3.55× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,581.9 | 444.9 | 3.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,000.0 | 1,400.0 | 3.57× faster |
| diff | 3 elements | 1,185.6 | 331.7 | 3.57× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,580.0 | 720.0 | 3.58× faster |
| Output reuse: radians | 512 × 3, float64 | 1,453.4 | 405.3 | 3.59× faster |
| meshgrid | two 32-element vectors | 6,577.3 | 1,831.2 | 3.59× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,829.1 | 509.2 | 3.59× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,314.9 | 365.8 | 3.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 500.7 | 139.0 | 3.60× faster |
| ravel multi index | 3 elements | 562.4 | 155.9 | 3.61× faster |
| squared distance | 1,024 elements | 1,259.4 | 348.6 | 3.61× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,300.0 | 2,850.0 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 498.5 | 137.9 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| vecdot | 3 elements | 344.1 | 95.0 | 3.62× faster |
| linspace: dtype=int64 | 512 samples | 3,565.0 | 980.0 | 3.64× faster |
| ones like | 1,024 elements | 874.8 | 240.1 | 3.64× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 502.4 | 137.6 | 3.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,750.0 | 1,300.0 | 3.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,600.0 | 2,900.0 | 3.66× faster |
| ix  | 1,024 elements | 1,493.0 | 407.9 | 3.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,829.7 | 1,315.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 498.4 | 135.4 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 503.7 | 136.8 | 3.68× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 505.9 | 137.2 | 3.69× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,028.9 | 1,092.5 | 3.69× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 513.0 | 139.0 | 3.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,920.0 | 520.0 | 3.69× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,206.2 | 326.2 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 515.3 | 139.0 | 3.71× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 493.3 | 133.0 | 3.71× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,033.9 | 1,087.5 | 3.71× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,211.2 | 326.3 | 3.71× faster |
| identity | 2 × 2 | 933.7 | 251.5 | 3.71× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.5 | 137.1 | 3.72× faster |
| 3D vector addition | indexed row, tuple as right operand | 515.7 | 138.0 | 3.74× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,330.5 | 1,156.8 | 3.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,500.0 | 2,800.0 | 3.75× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,340.4 | 1,156.8 | 3.75× faster |
| 3D vector addition | indexed row, tuple as left operand | 515.7 | 137.4 | 3.75× faster |
| broadcast shapes | 1,024 elements | 749.5 | 199.5 | 3.76× faster |
| where | 3 elements | 442.8 | 117.6 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 518.9 | 137.8 | 3.77× faster |
| broadcast shapes | 3 elements | 751.5 | 199.5 | 3.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 900.0 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 524.8 | 138.7 | 3.78× faster |
| integer operator.matmul | 3 elements, int64 | 425.7 | 112.4 | 3.79× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,555.0 | 410.0 | 3.79× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,480.0 | 390.0 | 3.79× faster |
| radians | 1,024 elements | 1,026.0 | 268.9 | 3.82× faster |
| linspace: retstep=True | 512 samples | 2,770.0 | 725.0 | 3.82× faster |
| linspace: dtype=bool | 512 samples | 3,220.0 | 840.0 | 3.83× faster |
| ix  | 3 elements | 1,494.8 | 389.3 | 3.84× faster |
| hstack | 1,024 elements | 1,187.9 | 309.0 | 3.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,166.7 | 301.6 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,667.3 | 1,967.5 | 3.90× faster |
| where | 1,024 elements | 982.9 | 251.8 | 3.90× faster |
| 2D vector subtraction | existing row, tuple as left operand | 406.8 | 104.0 | 3.91× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,370.0 | 350.0 | 3.91× faster |
| rollaxis | 16 × 64 | 436.1 | 111.4 | 3.91× faster |
| isposinf | 1,024 elements | 1,188.6 | 303.5 | 3.92× faster |
| take | 3 elements | 566.8 | 144.6 | 3.92× faster |
| rollaxis | 1 × 3 | 437.1 | 111.4 | 3.92× faster |
| Array method: sum | 3 elements | 344.3 | 87.2 | 3.95× faster |
| matmul | 3 elements | 482.2 | 121.5 | 3.97× faster |
| inner | 3 elements | 367.8 | 92.1 | 3.99× faster |
| matmul | 1,024 elements | 766.6 | 191.8 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| deg2rad | 1,024 elements | 1,057.7 | 262.5 | 4.03× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.3 | 102.7 | 4.04× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,605.2 | 642.7 | 4.05× faster |
| Array method: all | 3 elements | 546.8 | 134.5 | 4.07× faster |
| ptp | 1,024 elements | 1,311.4 | 322.3 | 4.07× faster |
| 3D vector addition | existing row, tuple as left operand | 421.7 | 103.5 | 4.07× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,076.2 | 509.2 | 4.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 423.2 | 103.5 | 4.09× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,485.1 | 850.3 | 4.10× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 180.0 | 4.11× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,590.0 | 385.0 | 4.13× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 425.0 | 102.9 | 4.13× faster |
| integer true divide | 3 elements, int64 | 489.3 | 118.4 | 4.13× faster |
| full like | 3 elements | 512.4 | 123.8 | 4.14× faster |
| 2D vector addition | existing row, tuple as right operand | 424.1 | 101.9 | 4.16× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,520.0 | 605.0 | 4.17× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 180.0 | 4.17× faster |
| integer divide | 3 elements, int64 | 489.0 | 117.3 | 4.17× faster |
| expand dims | 3 elements | 1,013.9 | 243.1 | 4.17× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,710.0 | 410.0 | 4.17× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 700.0 | 4.17× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,443.5 | 346.0 | 4.17× faster |
| 2D vector subtraction | existing row, tuple as right operand | 427.2 | 102.1 | 4.18× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,572.0 | 375.7 | 4.18× faster |
| Output reuse: amax | 512 × 3, float64 | 7,202.6 | 1,720.3 | 4.19× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,011.2 | 1,433.6 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 425.7 | 101.5 | 4.19× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 190.0 | 4.21× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,542.4 | 365.8 | 4.22× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,127.2 | 267.0 | 4.22× faster |
| 3D vector subtraction | existing row, tuple as left operand | 438.7 | 103.7 | 4.23× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,040.0 | 480.0 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 423.2 | 99.5 | 4.25× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 569.4 | 133.7 | 4.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 438.7 | 102.4 | 4.28× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 174.9 | 4.29× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,443.5 | 336.1 | 4.29× faster |
| interp | 1,024 elements | 2,737.1 | 637.1 | 4.30× faster |
| integer operator.true divide | 3 elements, int64 | 490.1 | 114.0 | 4.30× faster |
| Output reuse: var | 512 × 3, float64 | 12,689.9 | 2,951.3 | 4.30× faster |
| unique: return index | 512 elements | 8,850.0 | 2,055.0 | 4.31× faster |
| 3D vector addition | existing row, tuple as right operand | 440.2 | 101.9 | 4.32× faster |
| broadcast to | 1,024 elements | 1,416.8 | 327.2 | 4.33× faster |
| full | 3 elements | 413.4 | 95.0 | 4.35× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.4 | 102.3 | 4.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.5 | 102.3 | 4.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| degrees | 1,024 elements | 1,023.0 | 233.1 | 4.39× faster |
| array | 1,024 elements | 16,071.6 | 3,659.4 | 4.39× faster |
| operator.matmul | 3 elements | 373.8 | 85.1 | 4.39× faster |
| cumsum | 1,024 elements | 3,749.5 | 853.5 | 4.39× faster |
| rad2deg | 1,024 elements | 1,024.2 | 232.0 | 4.41× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| round | 1,024 elements | 774.1 | 174.7 | 4.43× faster |
| around | 1,024 elements | 776.2 | 174.8 | 4.44× faster |
| broadcast to | 3 elements | 1,446.5 | 325.7 | 4.44× faster |
| array split | 1,024 elements | 3,826.8 | 856.9 | 4.47× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,028.9 | 899.7 | 4.48× faster |
| array split | 3 elements | 3,272.3 | 728.2 | 4.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,514.9 | 6,119.9 | 4.50× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,274.0 | 504.3 | 4.51× faster |
| interp.unordered | 3 elements | 462.4 | 102.5 | 4.51× faster |
| clip | 1,024 elements | 1,426.1 | 313.8 | 4.54× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,000.0 | 2,200.0 | 4.55× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,394.1 | 306.5 | 4.55× faster |
| linspace: endpoint=False | 512 samples | 2,600.0 | 570.0 | 4.56× faster |
| meshgrid | two 3-element vectors | 6,121.8 | 1,340.1 | 4.57× faster |
| Arguments: var correction | 512 × 3, float64 | 13,317.7 | 2,911.7 | 4.57× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,367.1 | 2,916.6 | 4.58× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 27,989.9 | 6,090.0 | 4.60× faster |
| interp | 3 elements | 458.9 | 99.5 | 4.61× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,439.3 | 959.1 | 4.63× faster |
| Output reuse: logical or | 8 × 3, float64 | 870.0 | 187.8 | 4.63× faster |
| 2D vector addition | existing row, tuple as left operand | 477.2 | 103.0 | 4.63× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,200.0 | 2,200.0 | 4.64× faster |
| Arguments: index memoryview | 8 × 3, float64 | 964.0 | 207.6 | 4.64× faster |
| split | 3 elements | 3,708.4 | 797.5 | 4.65× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| split | 1,024 elements | 4,295.6 | 921.3 | 4.66× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,599.5 | 2,916.6 | 4.66× faster |
| zeros like: dtype=int | 512 elements | 910.0 | 195.0 | 4.67× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,863.9 | 4,886.2 | 4.68× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 3,979.5 | 850.3 | 4.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 3,750.0 | 800.0 | 4.69× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 24,560.0 | 5,230.0 | 4.70× faster |
| Output reuse: logical and | 8 × 3, float64 | 909.6 | 192.8 | 4.72× faster |
| 2D vector cross product | pre-existing rows | 342.9 | 72.5 | 4.73× faster |
| Output reuse: isneginf | 8 × 3, float64 | 795.9 | 168.1 | 4.73× faster |
| zeros like: dtype=float | 512 elements | 900.0 | 190.0 | 4.74× faster |
| argwhere | 1,024 elements | 2,899.1 | 609.4 | 4.76× faster |
| Array method: mean | 1,024 elements | 1,320.8 | 277.2 | 4.76× faster |
| Output reuse: logical xor | 8 × 3, float64 | 899.7 | 187.9 | 4.79× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,450.0 | 510.0 | 4.80× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 472.5 | 98.3 | 4.81× faster |
| Array protocol: iter | 1,024 int64 elements | 23,081.9 | 4,801.8 | 4.81× faster |
| Output reuse: prod | 512 × 3, float64 | 4,004.2 | 830.5 | 4.82× faster |
| repeat | 3 elements | 558.4 | 115.8 | 4.82× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 965.0 | 200.0 | 4.83× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,060.0 | 425.0 | 4.85× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,680.8 | 346.0 | 4.86× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 25,370.0 | 5,220.0 | 4.86× faster |
| operator.matmul | 1,024 elements | 740.6 | 152.0 | 4.87× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,394.7 | 899.7 | 4.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,651.1 | 336.1 | 4.91× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,900.0 | 590.0 | 4.92× faster |
| inner | 1,024 elements | 742.6 | 151.0 | 4.92× faster |
| dot | 1,024 elements | 670.8 | 134.8 | 4.98× faster |
| Output reuse: sum | 8 × 3, float64 | 1,146.9 | 227.4 | 5.04× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,216.7 | 815.7 | 5.17× faster |
| 3D vector dot product | pre-existing rows | 342.5 | 65.8 | 5.21× faster |
| squared length | 1,024 elements | 699.7 | 133.8 | 5.23× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,657.4 | 1,463.3 | 5.23× faster |
| 2D vector dot product | pre-existing rows | 339.7 | 64.9 | 5.23× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,374.9 | 450.0 | 5.28× faster |
| amin | 1,024 elements | 903.8 | 170.8 | 5.29× faster |
| linalg.det | 32 × 32 | 5,225.1 | 984.9 | 5.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,107.4 | 207.6 | 5.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,216.1 | 227.4 | 5.35× faster |
| argmin | 1,024 elements | 890.1 | 165.8 | 5.37× faster |
| amax | 1,024 elements | 908.4 | 168.9 | 5.38× faster |
| std | 1,024 elements | 5,088.1 | 944.6 | 5.39× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,268.3 | 1,146.9 | 5.47× faster |
| Output reuse: all | 8 × 3, float64 | 1,137.0 | 207.6 | 5.48× faster |
| Array method: mean | 3 elements | 1,219.8 | 221.3 | 5.51× faster |
| vector norm: ord=1, axis=0 | 8 elements | 995.0 | 180.0 | 5.53× faster |
| Output reuse: amin | 8 × 3, float64 | 1,206.2 | 217.5 | 5.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| diagflat | 32 elements | 2,163.4 | 386.6 | 5.60× faster |
| Output reuse: any | 8 × 3, float64 | 1,166.7 | 207.6 | 5.62× faster |
| determinant | 32 × 32 | 5,507.2 | 978.4 | 5.63× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,129.9 | 1,087.6 | 5.64× faster |
| squared length | 3 elements | 345.6 | 60.3 | 5.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,350.0 | 1,100.0 | 5.77× faster |
| Arguments: unique options | 512 elements | 14,281.6 | 2,461.8 | 5.80× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,705.0 | 1,500.0 | 5.80× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,500.0 | 430.0 | 5.81× faster |
| hstack | 3 elements | 818.4 | 140.7 | 5.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,100.0 | 5.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,950.0 | 1,535.0 | 5.83× faster |
| Output reuse: amin | 512 × 3, float64 | 7,187.8 | 1,225.9 | 5.86× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,175.0 | 200.0 | 5.88× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,410.0 | 410.0 | 5.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,705.0 | 1,480.0 | 5.88× faster |
| 2D vector squared length | pre-existing rows | 369.8 | 62.6 | 5.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,805.0 | 2,500.0 | 5.92× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,260.6 | 212.6 | 5.93× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,532.5 | 257.1 | 5.96× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 400.0 | 5.98× faster |
| argmax | 3 elements | 644.1 | 107.4 | 6.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,650.0 | 1,100.0 | 6.05× faster |
| dot | 3 elements | 365.6 | 60.4 | 6.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| argmin | 3 elements | 657.4 | 106.4 | 6.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,680.0 | 1,890.0 | 6.18× faster |
| Output reuse: isposinf | 8 × 3, float64 | 978.8 | 158.2 | 6.19× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,150.0 | 1,800.0 | 6.19× faster |
| around | 3 elements | 613.9 | 99.0 | 6.20× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,601.7 | 257.0 | 6.23× faster |
| Arguments: interp period | 8 elements | 5,101.7 | 815.7 | 6.25× faster |
| Array protocol: contains | 1,024 int64 elements | 1,084.0 | 173.3 | 6.26× faster |
| ravel multi index | 1,024 elements | 3,422.8 | 542.1 | 6.31× faster |
| unique: return index | 8 elements | 2,970.0 | 470.0 | 6.32× faster |
| diagflat | 3 elements | 1,880.7 | 296.5 | 6.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,000.0 | 6.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 1,000.0 | 6.40× faster |
| linspace: dtype=int64 | 8 samples | 2,980.0 | 465.0 | 6.41× faster |
| 3D vector squared length | pre-existing rows | 406.2 | 63.2 | 6.43× faster |
| ones | 3 elements | 513.4 | 79.7 | 6.44× faster |
| linspace | 1,024 elements | 2,735.5 | 423.5 | 6.46× faster |
| random.uniform | 3 elements | 957.6 | 147.7 | 6.48× faster |
| zeros like | 1,024 elements | 809.2 | 124.6 | 6.49× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,170.0 | 180.0 | 6.50× faster |
| sum | 1,024 elements | 999.6 | 153.4 | 6.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,549.5 | 1,000.0 | 6.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,900.0 | 900.0 | 6.56× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,176.5 | 178.0 | 6.61× faster |
| outer | 3 elements | 958.9 | 144.6 | 6.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 900.0 | 6.67× faster |
| searchsorted | 3 elements | 545.0 | 81.7 | 6.67× faster |
| linspace: dtype=float64 | 8 samples | 2,604.9 | 390.0 | 6.68× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,586.9 | 237.3 | 6.69× faster |
| argsort | 3 elements, non-monotonic | 749.0 | 111.4 | 6.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 900.0 | 6.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 900.0 | 6.78× faster |
| ones like | 3 elements | 671.3 | 98.5 | 6.82× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,000.0 | 1,600.0 | 6.88× faster |
| ptp | 3 elements | 1,165.8 | 169.3 | 6.89× faster |
| isneginf | 3 elements | 697.5 | 101.0 | 6.91× faster |
| isclose | 1,024 elements | 10,377.8 | 1,496.5 | 6.93× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,577.0 | 227.4 | 6.93× faster |
| tile | 1,024 elements | 1,881.2 | 270.8 | 6.95× faster |
| allclose | 1,024 elements | 9,721.3 | 1,395.6 | 6.97× faster |
| linspace: dtype=bool | 8 samples | 2,800.0 | 400.0 | 7.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 900.0 | 7.11× faster |
| any | 3 elements | 1,008.4 | 141.6 | 7.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 800.0 | 7.12× faster |
| linspace: endpoint=False | 8 samples | 2,230.0 | 310.0 | 7.19× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,650.0 | 1,480.0 | 7.20× faster |
| linspace: retstep=True | 8 samples | 2,450.0 | 340.0 | 7.21× faster |
| round | 3 elements | 633.4 | 87.5 | 7.24× faster |
| zeros like | 3 elements | 597.4 | 82.4 | 7.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 800.0 | 7.25× faster |
| prod | 3 elements | 790.1 | 108.9 | 7.26× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,850.0 | 800.0 | 7.31× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,900.0 | 800.0 | 7.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 800.0 | 7.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,591.8 | 207.6 | 7.67× faster |
| nansum | 1,024 elements, finite/NaN | 3,655.0 | 474.3 | 7.71× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,579.9 | 2,930.0 | 7.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,229.9 | 3,530.0 | 7.71× faster |
| cumsum | 3 elements | 869.3 | 112.4 | 7.73× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 23,300.0 | 2,990.0 | 7.79× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,350.0 | 800.0 | 7.94× faster |
| indices | 2 × 2 | 1,416.3 | 177.2 | 7.99× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,670.9 | 207.6 | 8.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,875.0 | 2,950.0 | 8.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,165.0 | 2,980.0 | 8.11× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,500.0 | 800.0 | 8.12× faster |
| any | 1,024 elements | 1,153.0 | 141.6 | 8.14× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,455.0 | 2,960.0 | 8.26× faster |
| cumprod | 3 elements | 836.9 | 100.8 | 8.30× faster |
| interp.unordered | 1,024 elements | 38,814.1 | 4,664.4 | 8.32× faster |
| mean | 1,024 elements | 1,547.5 | 185.6 | 8.34× faster |
| isposinf | 3 elements | 864.9 | 102.0 | 8.48× faster |
| amax | 3 elements | 808.5 | 94.3 | 8.57× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,110.0 | 245.0 | 8.61× faster |
| squared distance | 3 elements | 550.9 | 63.9 | 8.62× faster |
| amin | 3 elements | 816.9 | 94.4 | 8.65× faster |
| interp.periodic | 3 elements | 4,716.4 | 539.6 | 8.74× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,904.9 | 2,960.0 | 8.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,095.0 | 2,970.0 | 8.79× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,110.0 | 240.0 | 8.79× faster |
| 2D vector squared distance | pre-existing rows | 595.1 | 67.2 | 8.86× faster |
| Output reuse: any | 512 × 3, float64 | 4,152.5 | 464.7 | 8.94× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,520.0 | 170.0 | 8.94× faster |
| fabs | 1,024 elements | 1,790.1 | 200.0 | 8.95× faster |
| sum | 3 elements | 858.4 | 95.7 | 8.97× faster |
| roll | 1,024 elements | 3,787.6 | 421.8 | 8.98× faster |
| clip | 3 elements | 1,131.9 | 125.4 | 9.03× faster |
| 3D vector squared distance | pre-existing rows | 606.1 | 66.4 | 9.13× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,629.9 | 276.8 | 9.50× faster |
| 2D vector distance | pre-existing rows | 969.5 | 101.5 | 9.55× faster |
| Output reuse: mean | 8 × 3, float64 | 2,086.2 | 217.5 | 9.59× faster |
| cross | 1,024 × 3 | 14,220.7 | 1,474.9 | 9.64× faster |
| linalg.norm | 3 elements | 674.7 | 68.8 | 9.81× faster |
| 3D vector length (norm) | pre-existing rows | 700.5 | 71.4 | 9.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,460.0 | 760.0 | 9.82× faster |
| all | 3 elements | 964.0 | 97.9 | 9.85× faster |
| 2D vector length (norm) | pre-existing rows | 705.9 | 71.2 | 9.91× faster |
| distance | 3 elements | 929.0 | 92.4 | 10.05× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,810.0 | 180.0 | 10.06× faster |
| 3D vector distance | pre-existing rows | 972.2 | 93.0 | 10.45× faster |
| Arguments: unique equal nan | 8 elements | 4,384.9 | 415.2 | 10.56× faster |
| mean | 3 elements | 1,403.0 | 131.2 | 10.69× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,437.1 | 227.4 | 10.72× faster |
| nansum | 3 elements, finite/NaN | 1,974.8 | 183.2 | 10.78× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,584.3 | 1,532.2 | 10.82× faster |
| Output reuse: all | 512 × 3, float64 | 4,948.4 | 435.0 | 11.38× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,827.3 | 1,386.6 | 11.41× faster |
| Output reuse: std | 8 × 3, float64 | 4,879.1 | 415.3 | 11.75× faster |
| determinant | 3 × 3 | 1,292.7 | 108.3 | 11.94× faster |
| unique: return counts | 8 elements | 5,295.0 | 440.0 | 12.03× faster |
| random.randint | 3 elements | 2,263.2 | 187.9 | 12.04× faster |
| linalg.det | 3 × 3 | 1,326.0 | 108.8 | 12.19× faster |
| Output reuse: var | 8 × 3, float64 | 4,641.9 | 375.7 | 12.36× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,765.5 | 385.6 | 12.36× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,052.2 | 405.4 | 12.46× faster |
| normalize | 3 elements | 1,022.1 | 80.7 | 12.67× faster |
| linspace | 3 elements | 2,168.7 | 170.6 | 12.71× faster |
| Arguments: unique options | 8 elements | 7,756.3 | 603.1 | 12.86× faster |
| roll | 3 elements | 3,563.4 | 273.8 | 13.01× faster |
| 3D vector normalization | pre-existing rows | 1,115.0 | 84.7 | 13.16× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,953.4 | 375.7 | 13.18× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,696.3 | 355.9 | 13.20× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,930.0 | 520.0 | 13.33× faster |
| 2D vector normalization | pre-existing rows | 1,112.3 | 83.4 | 13.34× faster |
| tile | 3 elements | 1,652.5 | 123.3 | 13.40× faster |
| argwhere | 3 elements | 1,328.1 | 98.1 | 13.54× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 26,390.0 | 1,910.0 | 13.82× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,614.9 | 1,995.0 | 13.84× faster |
| nanmax | 3 elements, finite/NaN | 1,373.8 | 99.0 | 13.88× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,805.0 | 550.0 | 14.19× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,244.9 | 1,830.0 | 14.89× faster |
| Arguments: var correction | 8 × 3, float64 | 4,760.5 | 316.4 | 15.05× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,619.9 | 1,700.0 | 15.07× faster |
| nanmin | 3 elements, finite/NaN | 1,406.9 | 93.1 | 15.11× faster |
| Arguments: std correction | 8 × 3, float64 | 4,953.3 | 326.3 | 15.18× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,020.0 | 1,660.0 | 15.67× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,100.0 | 1,660.0 | 15.72× faster |
| Array protocol: contains | 3 int64 elements | 927.1 | 58.7 | 15.79× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 23,624.9 | 1,270.0 | 18.60× faster |
| sum method: out | 512 × 4 × 3, float64 | 23,994.9 | 1,270.0 | 18.89× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,732.9 | 711.8 | 19.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,719.9 | 1,240.0 | 19.94× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,819.9 | 1,230.0 | 20.18× faster |
| unique | 3 elements | 4,321.5 | 184.1 | 23.47× faster |
| std | 3 elements | 4,425.3 | 186.1 | 23.78× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,792.9 | 702.0 | 23.92× faster |
| unique: axis=0, return index | 8 × 2 | 13,865.0 | 470.0 | 29.50× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,209.9 | 620.0 | 30.98× faster |
| isclose | 3 elements | 8,547.1 | 264.4 | 32.33× faster |
| unique: axis=0, return counts | 8 × 2 | 15,770.0 | 480.0 | 32.85× faster |
| unique: axis=0, return counts | 512 × 2 | 125,089.7 | 3,689.9 | 33.90× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 137,624.7 | 3,940.0 | 34.93× faster |
| unique: axis=0, return index | 512 × 2 | 128,009.7 | 3,320.0 | 38.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,913.5 | 4,261.3 | 40.34× faster |
| allclose | 3 elements | 8,121.8 | 129.7 | 62.62× faster |
| 3D vector cross product | pre-existing rows | 10,133.3 | 92.8 | 109.20× faster |
| cross | 3 elements | 9,625.0 | 82.8 | 116.24× faster |
| Array protocol: repr | 3 int64 elements | 11,431.0 | 96.5 | 118.46× faster |
| coplanar | 4 points | 11,437.6 | 45.1 | 253.61× faster |
| coplanar | 1,024 points | 589,773.0 | 851.0 | 693.04× faster |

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

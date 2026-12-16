# nvarray full benchmark (aarch64, linux)

**2026-12-16 01:07 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.16× faster** · Average nvarray vs NumPy: **3.68× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 4,694.0 | 5,493.0 | 1.17× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,694.0 | 5,393.5 | 1.15× slower |
| asarray **NumPy wins** | 1,024 elements | 57.1 | 59.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.1 | 60.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 60.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 57.1 | 59.0 | 1.03× slower |
| Array method: tolistoftuples **NumPy wins** | 1,024 × 3 float64 | 62,753.0 | 63,407.6 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.7 | 47.8 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 47.9 | 47.7 | 1.00× faster |
| Output reuse: add | 512 × 3, float64 | 584.9 | 574.9 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 192.9 | 185.2 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 75,393.5 | 72,030.9 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 64,031.2 | 60,630.3 | 1.06× faster |
| Array method: tolist | 1,024 elements | 14,790.7 | 13,860.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 148.7 | 138.8 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 148.7 | 138.8 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 148.7 | 138.8 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 148.7 | 138.8 | 1.07× faster |
| Array method: tobytes | 3 elements | 88.6 | 81.5 | 1.09× faster |
| Array method: transpose | 3 elements | 164.7 | 150.3 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,170.7 | 1,054.5 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 235.9 | 210.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 198.0 | 176.1 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 899.0 | 799.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 49,206.1 | 43,620.7 | 1.13× faster |
| Array method: transpose | 1,024 elements | 162.3 | 142.9 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.6 | 138.8 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,042.7 | 908.0 | 1.15× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,048.5 | 899.0 | 1.17× faster |
| Arguments: astype copy | 8 × 3, float64 | 163.6 | 138.8 | 1.18× faster |
| Array method: tolist | 3 elements | 132.0 | 110.2 | 1.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.0 | 999.0 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.0 | 998.0 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,199.0 | 998.0 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 842.6 | 693.9 | 1.21× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 899.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,098.0 | 899.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 899.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 899.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,098.0 | 899.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,099.0 | 899.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,099.0 | 899.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,099.0 | 899.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,099.0 | 899.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,099.0 | 899.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,099.0 | 899.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,099.0 | 898.5 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,099.0 | 898.0 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 124.0 | 100.7 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,403.2 | 1,136.8 | 1.23× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 998.0 | 799.0 | 1.25× faster |
| in-place power | 3 elements | 743.5 | 595.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,135.9 | 8,908.6 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 999.0 | 799.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 999.0 | 799.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 999.0 | 799.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 999.0 | 799.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 999.0 | 799.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,498.0 | 1,198.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,498.0 | 1,198.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,498.0 | 1,198.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,498.0 | 1,198.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 999.0 | 798.0 | 1.25× faster |
| integer less equal | 1,024 elements, int64 | 367.8 | 292.5 | 1.26× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,199.0 | 948.5 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,589.0 | 6,792.0 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 703.8 | 555.1 | 1.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,120.9 | 8,753.9 | 1.27× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.3 | 327.1 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,398.0 | 1,098.0 | 1.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,546.5 | 1,997.0 | 1.28× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,148.5 | 898.0 | 1.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,315.6 | 8,828.8 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 898.0 | 699.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 898.0 | 699.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 899.0 | 699.5 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 898.5 | 699.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 898.5 | 699.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 898.5 | 699.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 898.5 | 699.0 | 1.29× faster |
| iterable | 1,024 elements | 96.3 | 74.9 | 1.29× faster |
| subtract | 1,024 elements | 383.9 | 298.5 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 899.0 | 699.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 899.0 | 699.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 899.0 | 699.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 899.0 | 699.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 899.0 | 699.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 899.0 | 699.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 899.0 | 699.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 899.0 | 699.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 899.0 | 699.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 899.0 | 699.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 899.0 | 699.0 | 1.29× faster |
| in-place mod | 3 elements | 893.0 | 694.0 | 1.29× faster |
| Array method: reshape | 1,024 elements | 151.1 | 117.1 | 1.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,389.0 | 6,491.0 | 1.29× faster |
| zeros | 1,024 elements | 167.7 | 129.7 | 1.29× faster |
| in-place mod | 1,024 elements | 2,180.0 | 1,685.0 | 1.29× faster |
| in-place power | 1,024 elements | 1,090.0 | 842.5 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 848.5 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 848.5 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 848.5 | 1.29× faster |
| fromiter | 1,024 elements | 12,125.0 | 9,369.5 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,099.0 | 848.5 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,298.0 | 999.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,298.0 | 999.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,298.0 | 998.5 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.0 | 998.5 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.0 | 998.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,298.0 | 998.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.5 | 998.0 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,746.5 | 2,097.0 | 1.31× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.3 | 317.2 | 1.31× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 862.4 | 654.2 | 1.32× faster |
| Array method: ravel | 3 elements | 105.1 | 79.4 | 1.32× faster |
| squeeze | 1 × 3 | 198.5 | 149.4 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,131.2 | 850.6 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 899.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,198.0 | 899.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.0 | 899.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.0 | 899.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 899.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 999.0 | 749.5 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.5 | 899.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.5 | 899.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.5 | 899.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,198.5 | 899.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 898.5 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,199.0 | 899.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,199.0 | 899.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,199.0 | 899.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.0 | 898.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.0 | 898.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 898.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.0 | 898.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 898.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 898.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.0 | 898.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.0 | 898.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 898.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 898.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.0 | 898.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.0 | 898.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,198.5 | 898.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 999.0 | 748.5 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 898.0 | 1.34× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 862.4 | 644.4 | 1.34× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,120.1 | 832.6 | 1.35× faster |
| concatenate | 3 elements | 336.9 | 250.1 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,696.0 | 1,997.0 | 1.35× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,148.5 | 848.5 | 1.35× faster |
| unique | 1,024 elements | 6,843.8 | 5,044.9 | 1.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,288.0 | 6,091.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,497.0 | 1,098.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,497.0 | 1,098.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,498.0 | 1,098.0 | 1.36× faster |
| hypot | 1,024 elements | 3,630.4 | 2,659.8 | 1.36× faster |
| maximum | 1,024 elements | 392.5 | 287.4 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,298.0 | 948.5 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 799.0 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 799.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 799.0 | 1.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 799.0 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 799.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 799.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 799.0 | 1.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 799.0 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 799.0 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 799.0 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 799.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 799.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 799.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 799.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 799.0 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,098.0 | 799.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.5 | 799.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.5 | 799.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,098.5 | 799.0 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.5 | 799.0 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,098.5 | 799.0 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,099.0 | 799.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,099.0 | 799.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 799.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,099.0 | 799.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,099.0 | 799.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,099.0 | 799.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,099.0 | 799.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,099.0 | 799.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,388.0 | 6,091.0 | 1.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 287.4 | 208.2 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 899.0 | 649.5 | 1.38× faster |
| minimum | 1,024 elements | 396.7 | 286.6 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,248.5 | 899.0 | 1.39× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,248.5 | 899.0 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,398.0 | 999.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,398.0 | 999.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,796.0 | 1,998.0 | 1.40× faster |
| Array method: ravel | 1,024 elements | 104.7 | 74.8 | 1.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,399.0 | 999.0 | 1.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,399.0 | 998.0 | 1.40× faster |
| concatenate | 1,024 elements | 597.9 | 426.2 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,096.0 | 2,197.0 | 1.41× faster |
| flip | 3 elements | 298.7 | 211.9 | 1.41× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,198.0 | 849.0 | 1.41× faster |
| arange | 1,024 elements | 527.8 | 374.0 | 1.41× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,198.0 | 848.5 | 1.41× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,198.0 | 848.5 | 1.41× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 322.2 | 228.0 | 1.41× faster |
| count nonzero | 1,024 elements | 434.2 | 306.6 | 1.42× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,396.0 | 2,397.0 | 1.42× faster |
| nvarray | 1,024 elements | 166.6 | 117.3 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,696.0 | 1,898.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,696.0 | 1,898.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,696.0 | 1,897.5 | 1.42× faster |
| flip | 1,024 elements | 302.7 | 212.9 | 1.42× faster |
| take | 1,024 elements | 1,174.0 | 825.7 | 1.42× faster |
| Output reuse: signbit | 512 × 3, float64 | 366.8 | 257.7 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 998.0 | 699.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 998.0 | 699.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 998.0 | 699.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 998.0 | 699.0 | 1.43× faster |
| in-place floor divide | 3 elements | 991.0 | 694.0 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 297.4 | 208.2 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 998.5 | 699.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 998.5 | 699.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 998.5 | 699.0 | 1.43× faster |
| atleast 1d | 3 elements | 175.2 | 122.6 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 297.4 | 208.1 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 999.0 | 699.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 999.0 | 699.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 999.0 | 699.0 | 1.43× faster |
| sign | 1,024 elements | 629.2 | 440.1 | 1.43× faster |
| atleast 1d | 1,024 elements | 176.6 | 123.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,148.5 | 799.0 | 1.44× faster |
| true divide | 1,024 elements | 398.7 | 277.1 | 1.44× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 422.2 | 293.1 | 1.44× faster |
| add | 1,024 elements | 394.4 | 273.7 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.0 | 899.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,345.7 | 1,624.0 | 1.44× faster |
| random.seed | seed value | 1,165.7 | 806.1 | 1.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,343.5 | 2,996.0 | 1.45× faster |
| operator.xor | 1,024 elements | 421.9 | 290.9 | 1.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,448.0 | 998.0 | 1.45× faster |
| multiply | 1,024 elements | 394.2 | 271.5 | 1.45× faster |
| divide | 1,024 elements | 418.8 | 288.3 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,598.0 | 1,099.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,195.0 | 2,197.0 | 1.45× faster |
| Array method: reshape | 3 elements | 147.9 | 101.7 | 1.45× faster |
| var | 1,024 elements | 4,673.0 | 3,196.4 | 1.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 594.8 | 406.4 | 1.46× faster |
| Output reuse: isfinite | 512 × 3, float64 | 406.4 | 277.6 | 1.46× faster |
| Output reuse: square | 512 × 3, float64 | 436.1 | 297.4 | 1.47× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 684.0 | 465.9 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 713.7 | 485.7 | 1.47× faster |
| Arguments: fromiter count | 8 Python integers | 495.7 | 337.0 | 1.47× faster |
| empty | 3 elements | 108.8 | 73.8 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,095.0 | 2,097.0 | 1.48× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 614.6 | 416.4 | 1.48× faster |
| nvarray | 3 elements | 111.0 | 75.2 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,003.4 | 678.8 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,396.0 | 2,297.0 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,396.0 | 2,297.0 | 1.48× faster |
| Arguments: sort descending | 512 × 3, float64 | 5,868.4 | 3,965.1 | 1.48× faster |
| var | 3 elements | 4,071.7 | 2,745.9 | 1.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,295.0 | 2,896.0 | 1.48× faster |
| sqrt | 1,024 elements | 500.4 | 337.4 | 1.48× faster |
| isinf | 1,024 elements | 309.1 | 208.4 | 1.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 574.9 | 386.6 | 1.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 693.8 | 465.9 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 693.9 | 465.9 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,077.6 | 723.1 | 1.49× faster |
| zeros | 3 elements | 111.8 | 74.9 | 1.49× faster |
| isnan | 1,024 elements | 311.1 | 208.4 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,242.7 | 2,835.1 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,097.0 | 1,399.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,097.0 | 1,399.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,145.5 | 2,098.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.0 | 799.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,198.0 | 799.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.0 | 799.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.0 | 799.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 799.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,198.0 | 799.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.0 | 799.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 799.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.0 | 799.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.0 | 799.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,198.0 | 799.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.0 | 799.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,198.0 | 799.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,198.0 | 799.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,198.0 | 799.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,198.0 | 799.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,198.0 | 799.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,198.0 | 799.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,198.0 | 799.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,198.0 | 799.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,198.0 | 799.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,498.0 | 999.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,498.0 | 999.0 | 1.50× faster |
| divmod | 1,024 elements | 4,459.4 | 2,973.6 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,048.5 | 699.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.5 | 799.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,397.0 | 1,598.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,097.0 | 1,398.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,198.5 | 799.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,097.0 | 1,398.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,198.5 | 799.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,198.5 | 799.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,092.8 | 2,061.8 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 356.9 | 237.9 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 356.9 | 237.9 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,296.0 | 2,197.0 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 505.6 | 337.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,198.0 | 798.5 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.0 | 799.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 799.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,199.0 | 799.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,199.0 | 799.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,199.0 | 799.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,199.0 | 799.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,199.0 | 799.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,199.0 | 799.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,199.0 | 799.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,199.0 | 799.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,199.0 | 799.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,199.0 | 799.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,199.0 | 799.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,199.0 | 799.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,199.0 | 799.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,199.0 | 799.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,199.0 | 799.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 899.0 | 599.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 899.0 | 599.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 893.0 | 595.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,498.0 | 998.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,498.0 | 998.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,498.0 | 998.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,498.0 | 998.0 | 1.50× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,631.7 | 4,411.2 | 1.50× faster |
| bitwise xor | 1,024 elements | 433.1 | 287.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 4,993.6 | 3,305.8 | 1.51× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,095.0 | 2,047.5 | 1.51× faster |
| empty | 1,024 elements | 131.6 | 86.8 | 1.52× faster |
| sinh | 3 elements | 211.4 | 139.4 | 1.52× faster |
| float64 | scalar 3 | 106.2 | 70.0 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,394.0 | 2,896.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 4,993.7 | 3,290.8 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,394.0 | 2,895.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,345.5 | 2,197.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,046.5 | 1,998.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,896.0 | 1,898.0 | 1.53× faster |
| where(condition): 1d | 8 elements | 289.6 | 189.8 | 1.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 574.9 | 376.7 | 1.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,498.0 | 1,635.6 | 1.53× faster |
| iterable | 3 elements | 96.3 | 63.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,061.6 | 3,965.1 | 1.53× faster |
| Arguments: fromiter count | 512 Python integers | 6,319.3 | 4,133.6 | 1.53× faster |
| frombuffer.writable | 3 elements | 156.3 | 102.2 | 1.53× faster |
| fmin | 3 elements | 229.2 | 149.8 | 1.53× faster |
| float64 | scalar 1,024 | 105.7 | 69.0 | 1.53× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,080.5 | 703.8 | 1.54× faster |
| sqrt out | 512 elements | 429.5 | 279.7 | 1.54× faster |
| Output reuse: ceil | 512 × 3, float64 | 426.3 | 277.6 | 1.54× faster |
| Output reuse: rint | 512 × 3, float64 | 426.3 | 277.5 | 1.54× faster |
| Arguments: take clip | 512 × 3, float64 | 1,605.9 | 1,040.9 | 1.54× faster |
| Output reuse: arctan | 8 × 3, float64 | 337.0 | 218.1 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,395.0 | 2,197.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,698.0 | 1,098.5 | 1.55× faster |
| bitwise and | 1,024 elements | 443.5 | 286.4 | 1.55× faster |
| trunc | 3 elements | 202.9 | 131.0 | 1.55× faster |
| ndim | 1,024 elements | 139.9 | 90.3 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,095.5 | 1,997.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,096.0 | 1,997.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 307.3 | 198.2 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,299.8 | 1,481.9 | 1.55× faster |
| integer remainder | 1,024 elements, int64 | 1,442.8 | 929.1 | 1.55× faster |
| Output reuse: trunc | 512 × 3, float64 | 431.2 | 277.5 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,398.0 | 899.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,398.0 | 899.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,398.0 | 899.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,398.0 | 899.0 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 277.6 | 178.4 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,399.0 | 899.0 | 1.56× faster |
| frombuffer.writable | 1,024 elements | 159.3 | 102.2 | 1.56× faster |
| integer divmod | 1,024 elements, int64 | 1,702.0 | 1,091.0 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 386.6 | 247.8 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,195.0 | 2,047.0 | 1.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,376.7 | 882.0 | 1.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,903.3 | 1,219.3 | 1.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,248.0 | 799.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,248.5 | 799.0 | 1.56× faster |
| logical xor | 1,024 elements | 785.9 | 502.1 | 1.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,347.0 | 1,498.0 | 1.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,346.5 | 1,497.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,098.0 | 699.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,295.0 | 2,097.0 | 1.57× faster |
| Output reuse: negative | 512 × 3, float64 | 436.2 | 277.6 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,393.5 | 2,796.0 | 1.57× faster |
| Output reuse: floor | 512 × 3, float64 | 436.1 | 277.5 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,296.0 | 2,097.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 436.2 | 277.5 | 1.57× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,099.0 | 699.0 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,188.0 | 5,192.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,996.0 | 1,897.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,996.0 | 1,897.0 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,784.0 | 8,089.5 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,586.5 | 6,692.0 | 1.58× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 948.5 | 599.5 | 1.58× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 807.9 | 510.5 | 1.58× faster |
| in-place bitwise or | 3 elements | 942.0 | 595.0 | 1.58× faster |
| in-place left shift | 3 elements | 942.0 | 595.0 | 1.58× faster |
| around.decimals | 1,024 elements | 1,769.9 | 1,117.4 | 1.58× faster |
| random.rand | 1,024 elements | 3,456.8 | 2,176.9 | 1.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,696.0 | 1,697.0 | 1.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,686.0 | 6,091.0 | 1.59× faster |
| Output reuse: log | 8 × 3, float64 | 346.9 | 218.1 | 1.59× faster |
| Output reuse: log2 | 8 × 3, float64 | 346.9 | 218.1 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,495.0 | 2,197.0 | 1.59× faster |
| operator.divmod | 1,024 elements | 1,659.0 | 1,042.8 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 346.9 | 218.0 | 1.59× faster |
| Output reuse: exp | 8 × 3, float64 | 332.1 | 208.1 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,288.0 | 5,192.5 | 1.60× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,396.0 | 1,498.0 | 1.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,396.0 | 1,498.0 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,598.0 | 999.0 | 1.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,196.0 | 1,998.0 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,199.0 | 749.5 | 1.60× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,389.0 | 5,243.5 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,195.0 | 1,997.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,195.0 | 1,997.0 | 1.60× faster |
| Output reuse: round | 512 × 3, float64 | 832.6 | 520.4 | 1.60× faster |
| Arguments: transpose axes | 8 × 3, float64 | 396.5 | 247.8 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,598.0 | 998.5 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,196.0 | 1,997.0 | 1.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,598.0 | 998.0 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,153.5 | 719.1 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 353.4 | 220.3 | 1.60× faster |
| floor divide | 1,024 elements | 4,136.7 | 2,575.3 | 1.61× faster |
| indices | 32 × 32 | 1,998.1 | 1,242.9 | 1.61× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,259.0 | 783.1 | 1.61× faster |
| log1p | 3 elements | 206.9 | 128.5 | 1.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,896.0 | 1,797.5 | 1.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,448.5 | 899.0 | 1.61× faster |
| round.decimals | 1,024 elements | 1,818.0 | 1,128.3 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,288.0 | 5,142.5 | 1.61× faster |
| Array method: astype | 1,024 elements | 377.3 | 233.9 | 1.61× faster |
| Output reuse: arcsin | 8 × 3, float64 | 351.9 | 218.1 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 363.3 | 225.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,097.5 | 1,298.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,098.0 | 1,298.0 | 1.62× faster |
| vecdot | 1,024 elements | 719.5 | 445.1 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,395.0 | 2,097.0 | 1.62× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,222.9 | 2,607.1 | 1.62× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,060.6 | 654.3 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,298.0 | 799.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,298.0 | 799.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,298.0 | 799.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,298.0 | 799.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,298.0 | 799.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,298.0 | 799.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,298.0 | 799.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,597.0 | 1,598.0 | 1.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,596.0 | 1,597.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,299.0 | 799.0 | 1.63× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,299.0 | 799.0 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 629.5 | 386.6 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,130.1 | 1,307.8 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,394.0 | 2,696.0 | 1.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,989.0 | 4,893.0 | 1.63× faster |
| Output reuse: maximum | 512 × 3, float64 | 753.3 | 461.0 | 1.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,093.6 | 669.2 | 1.63× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,287.0 | 6,292.0 | 1.63× faster |
| integer equal | 1,024 elements, int64 | 360.7 | 220.5 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,797.0 | 1,098.5 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,596.0 | 2,197.5 | 1.64× faster |
| in-place bitwise xor | 3 elements | 892.0 | 545.0 | 1.64× faster |
| array | 3 elements | 187.1 | 114.3 | 1.64× faster |
| Output reuse: logical not | 512 × 3, float64 | 827.7 | 505.5 | 1.64× faster |
| fromiter | 3 elements | 371.5 | 226.5 | 1.64× faster |
| radians | 3 elements | 194.1 | 118.3 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,196.0 | 1,947.5 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,594.0 | 2,797.0 | 1.64× faster |
| in-place bitwise or | 1,024 elements | 1,140.0 | 694.0 | 1.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,189.0 | 5,593.0 | 1.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,297.0 | 1,398.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,297.0 | 1,398.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,297.0 | 1,398.0 | 1.64× faster |
| integer less | 1,024 elements, int64 | 365.1 | 221.9 | 1.65× faster |
| exp | 3 elements | 203.4 | 123.6 | 1.65× faster |
| Arguments: bincount weights | 512 elements | 832.6 | 505.6 | 1.65× faster |
| Output reuse: positive | 8 × 3, float64 | 277.6 | 168.5 | 1.65× faster |
| Output reuse: sqrt | 8 × 3, float64 | 277.6 | 168.5 | 1.65× faster |
| fmax | 1,024 elements | 386.0 | 234.2 | 1.65× faster |
| deg2rad | 3 elements | 195.1 | 118.3 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,295.0 | 1,997.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,295.0 | 1,997.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,295.0 | 1,997.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,295.0 | 1,997.0 | 1.65× faster |
| pow | 3 elements | 222.0 | 134.3 | 1.65× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 426.2 | 257.7 | 1.65× faster |
| equal | 1,024 elements | 357.0 | 215.8 | 1.65× faster |
| power | 3 elements | 224.2 | 135.5 | 1.65× faster |
| greater | 1,024 elements | 354.8 | 214.2 | 1.66× faster |
| degrees | 3 elements | 196.8 | 118.8 | 1.66× faster |
| subtract | 3 elements | 210.0 | 126.5 | 1.66× faster |
| rad2deg | 3 elements | 196.9 | 118.5 | 1.66× faster |
| remainder | 1,024 elements | 4,067.7 | 2,446.3 | 1.66× faster |
| greater equal | 1,024 elements | 359.9 | 216.4 | 1.66× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 998.0 | 600.0 | 1.66× faster |
| add | 3 elements | 215.5 | 129.5 | 1.66× faster |
| log2 | 3 elements | 203.4 | 122.1 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 352.5 | 211.6 | 1.67× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 346.9 | 208.2 | 1.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,498.0 | 899.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,498.0 | 899.0 | 1.67× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 347.0 | 208.2 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,497.0 | 1,498.0 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 446.1 | 267.6 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 446.1 | 267.6 | 1.67× faster |
| multiply | 3 elements | 215.1 | 129.0 | 1.67× faster |
| in-place right shift | 3 elements | 991.0 | 594.0 | 1.67× faster |
| fmax | 3 elements | 228.7 | 137.0 | 1.67× faster |
| less | 1,024 elements | 359.8 | 215.3 | 1.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 456.0 | 272.6 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,188.0 | 4,893.0 | 1.67× faster |
| pow | 1,024 elements | 6,074.8 | 3,629.8 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 763.3 | 455.9 | 1.67× faster |
| arctan | 1,024 elements | 2,915.1 | 1,741.1 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,345.5 | 1,998.0 | 1.67× faster |
| sin out | 8 elements | 309.6 | 184.8 | 1.68× faster |
| Array method: copy | 3 elements | 148.1 | 88.4 | 1.68× faster |
| Output reuse: isnan | 8 × 3, float64 | 282.5 | 168.5 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,347.0 | 1,398.0 | 1.68× faster |
| mod | 1,024 elements | 4,190.3 | 2,492.1 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 542.3 | 322.5 | 1.68× faster |
| bincount | 3 elements | 228.7 | 136.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,695.0 | 2,196.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,196.0 | 1,897.5 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,196.0 | 1,897.0 | 1.68× faster |
| less equal | 1,024 elements | 365.0 | 216.3 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,696.0 | 1,597.5 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,697.0 | 1,598.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,697.0 | 1,598.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,696.0 | 1,597.0 | 1.69× faster |
| signbit | 1,024 elements | 282.3 | 167.2 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,288.0 | 5,493.0 | 1.69× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,368.2 | 809.0 | 1.69× faster |
| arcsinh | 1,024 elements | 5,803.8 | 3,429.1 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,197.0 | 1,298.0 | 1.69× faster |
| fabs | 3 elements | 198.5 | 117.1 | 1.70× faster |
| Output reuse: invert | 8 × 3, int64 | 277.6 | 163.6 | 1.70× faster |
| power | 1,024 elements | 5,920.0 | 3,488.7 | 1.70× faster |
| square | 1,024 elements | 329.0 | 193.5 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 505.5 | 297.3 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 337.1 | 198.2 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,297.0 | 1,348.5 | 1.70× faster |
| Output reuse: abs | 8 × 3, float64 | 287.4 | 168.5 | 1.71× faster |
| Output reuse: sign | 8 × 3, float64 | 287.5 | 168.5 | 1.71× faster |
| Output reuse: isfinite | 8 × 3, float64 | 287.5 | 168.5 | 1.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,495.0 | 2,047.5 | 1.71× faster |
| Array method: copy | 1,024 elements | 280.9 | 164.5 | 1.71× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,189.5 | 4,794.0 | 1.71× faster |
| isfinite | 1,024 elements | 305.1 | 178.6 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,693.0 | 2,746.5 | 1.71× faster |
| fmin | 1,024 elements | 399.4 | 233.7 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,189.0 | 694.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,189.0 | 694.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,189.0 | 694.0 | 1.71× faster |
| integer operator.greater | 1,024 elements, int64 | 364.5 | 212.7 | 1.71× faster |
| Output reuse: expm1 | 8 × 3, float64 | 356.8 | 208.2 | 1.71× faster |
| square | 3 elements | 202.4 | 118.1 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,396.0 | 1,398.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,396.0 | 1,398.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,198.0 | 699.0 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,198.0 | 699.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,198.0 | 699.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,198.0 | 699.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,198.0 | 699.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,198.0 | 699.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,198.0 | 699.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,198.0 | 699.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,198.0 | 699.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,198.0 | 699.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,198.0 | 699.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,794.0 | 2,797.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,199.0 | 699.5 | 1.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,397.0 | 1,398.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,397.0 | 1,398.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,397.0 | 1,398.0 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,199.0 | 699.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,199.0 | 699.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,199.0 | 699.0 | 1.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,199.0 | 699.0 | 1.72× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.5 | 2,617.0 | 1.72× faster |
| sqrt out | 8 elements | 274.6 | 159.8 | 1.72× faster |
| Output reuse: log | 512 × 3, float64 | 4,490.5 | 2,612.0 | 1.72× faster |
| Arguments: take clip | 8 × 3, float64 | 698.8 | 406.4 | 1.72× faster |
| integer not equal | 1,024 elements, int64 | 390.4 | 226.9 | 1.72× faster |
| Array method: flatten | 1,024 elements | 299.8 | 174.2 | 1.72× faster |
| Array method: flatten | 3 elements | 160.1 | 92.9 | 1.72× faster |
| atleast 2d | 1,024 elements | 321.0 | 186.1 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,794.0 | 2,197.0 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,187.0 | 5,893.0 | 1.73× faster |
| fmin.different | 1,024 elements | 357.7 | 206.9 | 1.73× faster |
| integer subtract | 1,024 elements, int64 | 424.6 | 245.2 | 1.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,596.0 | 1,498.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,596.0 | 1,498.0 | 1.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,298.0 | 749.0 | 1.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,298.0 | 749.0 | 1.73× faster |
| prod | 1,024 elements | 1,907.8 | 1,099.5 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 367.3 | 211.5 | 1.74× faster |
| integer operator.greater equal | 1,024 elements, int64 | 369.5 | 212.7 | 1.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,648.0 | 948.5 | 1.74× faster |
| Output reuse: sinh | 8 × 3, float64 | 396.5 | 228.0 | 1.74× faster |
| integer operator.equal | 1,024 elements, int64 | 367.3 | 211.1 | 1.74× faster |
| where(condition): 2d | 8 × 2 | 434.5 | 249.7 | 1.74× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,710.9 | 3,856.1 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,693.0 | 2,696.0 | 1.74× faster |
| Output reuse: less equal | 512 × 3, float64 | 535.2 | 307.3 | 1.74× faster |
| Arguments: tobytes order | 8 × 3, float64 | 267.7 | 153.7 | 1.74× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 535.3 | 307.3 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 535.3 | 307.3 | 1.74× faster |
| log2 | 1,024 elements | 3,191.9 | 1,831.9 | 1.74× faster |
| not equal | 1,024 elements | 441.3 | 252.8 | 1.75× faster |
| copy | 3 elements | 260.0 | 148.9 | 1.75× faster |
| bitwise or | 1,024 elements | 429.1 | 245.6 | 1.75× faster |
| remainder | 3 elements | 215.6 | 123.4 | 1.75× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,283.5 | 3,023.4 | 1.75× faster |
| mod | 3 elements | 223.9 | 128.1 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,097.0 | 1,199.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,495.0 | 1,998.0 | 1.75× faster |
| Output reuse: cos | 8 × 3, float64 | 346.9 | 198.3 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 277.5 | 158.6 | 1.75× faster |
| Output reuse: signbit | 8 × 3, float64 | 277.5 | 158.6 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,398.0 | 799.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,398.0 | 799.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,398.0 | 799.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,098.0 | 1,199.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,495.0 | 1,997.0 | 1.75× faster |
| Output reuse: trunc | 8 × 3, float64 | 277.6 | 158.6 | 1.75× faster |
| Output reuse: floor | 8 × 3, float64 | 277.6 | 158.6 | 1.75× faster |
| Output reuse: ceil | 8 × 3, float64 | 277.6 | 158.6 | 1.75× faster |
| arcsin | 1,024 elements | 3,589.9 | 2,050.7 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,398.0 | 798.5 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,595.0 | 2,047.5 | 1.76× faster |
| left shift | 1,024 elements | 455.7 | 259.5 | 1.76× faster |
| Output reuse: arccos | 8 × 3, float64 | 356.9 | 203.2 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 287.4 | 163.6 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,921.5 | 5,065.4 | 1.76× faster |
| log | 1,024 elements | 3,085.8 | 1,751.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,996.0 | 1,698.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,996.0 | 1,698.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,996.0 | 1,698.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,997.0 | 1,698.0 | 1.77× faster |
| atleast 2d | 3 elements | 327.0 | 185.1 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,646.5 | 1,498.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,297.0 | 1,298.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,297.0 | 1,298.0 | 1.77× faster |
| Output reuse: greater | 512 × 3, float64 | 535.3 | 302.3 | 1.77× faster |
| Output reuse: greater equal | 512 × 3, float64 | 535.3 | 302.3 | 1.77× faster |
| Output reuse: log10 | 8 × 3, float64 | 386.6 | 218.1 | 1.77× faster |
| Output reuse: equal | 512 × 3, float64 | 545.2 | 307.3 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 783.1 | 441.1 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,598.0 | 899.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,598.0 | 899.0 | 1.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,687.8 | 948.8 | 1.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,537.5 | 4,793.0 | 1.78× faster |
| ndim | 3 elements | 136.4 | 76.4 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,496.0 | 1,398.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,496.0 | 1,398.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,985.0 | 5,592.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,985.0 | 5,592.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,496.5 | 1,398.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.0 | 1,398.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.0 | 1,398.0 | 1.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,248.5 | 699.0 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 247.8 | 138.7 | 1.79× faster |
| 3D vector subtraction | pre-existing rows | 234.8 | 131.4 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,587.5 | 4,793.0 | 1.79× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 515.4 | 287.5 | 1.79× faster |
| right shift | 1,024 elements | 484.2 | 269.7 | 1.80× faster |
| Output reuse: tan | 8 × 3, float64 | 356.8 | 198.3 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,696.0 | 1,498.0 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,696.0 | 1,498.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,696.0 | 1,498.0 | 1.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,696.0 | 1,498.0 | 1.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,696.0 | 1,497.5 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,643.6 | 2,023.7 | 1.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 13,674.7 | 7,593.2 | 1.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,696.0 | 1,497.0 | 1.80× faster |
| unique: return counts | 512 elements | 6,197.1 | 3,435.6 | 1.80× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,594.0 | 2,546.5 | 1.80× faster |
| integer operator.subtract | 1,024 elements, int64 | 420.7 | 233.1 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,245.5 | 1,798.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,347.0 | 1,298.0 | 1.81× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,937.5 | 5,493.0 | 1.81× faster |
| Output reuse: isinf | 8 × 3, float64 | 287.4 | 158.7 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,896.0 | 1,598.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,896.0 | 1,598.0 | 1.81× faster |
| arcsinh | 3 elements | 218.8 | 120.6 | 1.81× faster |
| integer mod | 1,024 elements, int64 | 1,688.8 | 930.1 | 1.82× faster |
| integer operator.multiply | 1,024 elements, int64 | 621.0 | 339.6 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 408.1 | 223.1 | 1.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 233.7 | 127.7 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 404.8 | 221.1 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,099.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,099.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,099.0 | 599.9 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,098.5 | 599.5 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,746.0 | 1,498.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,099.0 | 599.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,099.0 | 599.0 | 1.83× faster |
| trunc | 1,024 elements | 338.9 | 184.6 | 1.84× faster |
| operator.right shift | 1,024 elements | 500.2 | 272.4 | 1.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,087.0 | 5,493.0 | 1.84× faster |
| 2D vector addition | pre-existing rows | 233.8 | 127.3 | 1.84× faster |
| random.uniform | 1,024 elements | 4,031.4 | 2,193.7 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,692.5 | 3,096.0 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,693.0 | 3,096.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,593.5 | 2,497.0 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,187.0 | 4,993.0 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 233.7 | 126.9 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,935.5 | 5,392.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,397.0 | 1,299.0 | 1.85× faster |
| logical and | 1,024 elements | 646.8 | 350.4 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,397.0 | 1,298.5 | 1.85× faster |
| in-place left shift | 1,024 elements | 1,189.0 | 644.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,586.0 | 5,192.0 | 1.85× faster |
| Output reuse: sin | 8 × 3, float64 | 356.9 | 193.3 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,586.5 | 5,192.0 | 1.85× faster |
| operator.left shift | 1,024 elements | 470.3 | 254.7 | 1.85× faster |
| 2D vector subtraction | pre-existing rows | 234.8 | 127.1 | 1.85× faster |
| log10 | 3 elements | 206.4 | 111.6 | 1.85× faster |
| rint | 1,024 elements | 328.5 | 177.6 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,236.5 | 4,993.0 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 733.6 | 396.5 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 733.6 | 396.5 | 1.85× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 495.6 | 267.7 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,985.0 | 5,392.5 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,887.0 | 4,793.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,298.0 | 699.5 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,298.0 | 699.0 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,298.0 | 699.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,596.0 | 1,398.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,596.0 | 1,398.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,596.0 | 1,398.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,596.0 | 1,398.0 | 1.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,596.0 | 1,398.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,298.0 | 699.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,298.0 | 699.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,298.0 | 699.0 | 1.86× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,298.0 | 699.0 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,298.5 | 699.0 | 1.86× faster |
| Array method: all | 1,024 elements | 765.2 | 411.7 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,696.0 | 1,448.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,696.0 | 1,447.5 | 1.86× faster |
| 3D vector addition | pre-existing rows | 237.3 | 127.4 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,697.0 | 1,447.5 | 1.86× faster |
| empty like | 3 elements | 177.6 | 95.3 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,686.0 | 5,192.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,796.0 | 1,498.0 | 1.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 395.5 | 211.6 | 1.87× faster |
| rint | 3 elements | 200.5 | 107.2 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,896.0 | 1,548.0 | 1.87× faster |
| frombuffer | 3 elements | 188.6 | 100.7 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,995.0 | 1,598.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,995.0 | 1,598.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,995.5 | 1,598.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,996.0 | 1,598.0 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,987.0 | 4,793.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,995.5 | 1,597.5 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 297.4 | 158.6 | 1.88× faster |
| normalize | 1,024 elements | 1,553.7 | 826.7 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,693.0 | 2,496.5 | 1.88× faster |
| frombuffer | 1,024 elements | 188.5 | 100.2 | 1.88× faster |
| Output reuse: take | 8 × 3, float64 | 951.7 | 505.6 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,697.5 | 899.0 | 1.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 505.5 | 267.7 | 1.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,395.0 | 1,797.5 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,698.0 | 899.0 | 1.89× faster |
| logical or | 1,024 elements | 657.7 | 348.0 | 1.89× faster |
| ceil | 1,024 elements | 342.7 | 181.3 | 1.89× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,646.5 | 1,398.0 | 1.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,646.5 | 1,398.0 | 1.89× faster |
| Output reuse: invert | 512 × 3, int64 | 525.4 | 277.5 | 1.89× faster |
| diagonal | 32 × 32 | 460.5 | 243.1 | 1.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 713.7 | 376.7 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,595.0 | 1,897.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,595.0 | 1,897.0 | 1.90× faster |
| Output reuse: left shift | 8 × 3, int64 | 451.0 | 237.9 | 1.90× faster |
| Output reuse: fmin | 512 × 3, float64 | 753.4 | 396.5 | 1.90× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 447.8 | 235.5 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,686.0 | 5,093.0 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 584.9 | 307.3 | 1.90× faster |
| Output reuse: clip | 512 × 3, float64 | 1,566.3 | 822.7 | 1.90× faster |
| isscalar | 3 elements | 454.0 | 238.2 | 1.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 189.5 | 99.4 | 1.91× faster |
| true divide | 3 elements | 198.5 | 104.1 | 1.91× faster |
| floor divide | 3 elements | 218.1 | 114.3 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 197.0 | 103.2 | 1.91× faster |
| linalg.norm | 1,024 elements | 989.8 | 517.2 | 1.91× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,148.5 | 600.0 | 1.91× faster |
| arctan | 3 elements | 204.4 | 106.7 | 1.92× faster |
| divide | 3 elements | 211.5 | 110.4 | 1.92× faster |
| Output reuse: right shift | 512 × 3, int64 | 684.0 | 356.9 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 456.0 | 237.9 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,148.5 | 599.0 | 1.92× faster |
| Output reuse: floor divide | 8 × 3, float64 | 475.8 | 247.9 | 1.92× faster |
| diagonal | 1 × 3 | 459.5 | 239.2 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,496.5 | 1,298.0 | 1.92× faster |
| floor | 1,024 elements | 349.5 | 181.5 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,695.9 | 1,398.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,696.0 | 1,398.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,696.0 | 1,398.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,696.0 | 1,398.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,696.0 | 1,398.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,696.0 | 1,398.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,696.0 | 1,398.0 | 1.93× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,787.0 | 5,593.0 | 1.93× faster |
| copysign | 3 elements | 245.6 | 127.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,995.5 | 1,547.5 | 1.94× faster |
| bincount | 1,024 elements | 1,076.7 | 556.2 | 1.94× faster |
| Array method: astype | 3 elements | 184.1 | 95.1 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,996.0 | 1,547.5 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,486.0 | 4,893.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,196.0 | 1,647.5 | 1.94× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,688.0 | 4,994.0 | 1.94× faster |
| size | 1,024 elements | 175.2 | 90.3 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,283.0 | 6,841.5 | 1.94× faster |
| copy | 1,024 elements | 392.0 | 201.9 | 1.94× faster |
| not equal | 3 elements | 220.9 | 113.7 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,495.0 | 1,798.0 | 1.94× faster |
| Output reuse: left shift | 512 × 3, int64 | 693.9 | 356.9 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,536.0 | 4,893.0 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 763.2 | 391.6 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,994.0 | 2,047.0 | 1.95× faster |
| arctan2 | 3 elements | 228.8 | 117.2 | 1.95× faster |
| logical xor | 3 elements | 213.2 | 109.1 | 1.95× faster |
| integer pow | 1,024 elements, int64 | 1,325.6 | 677.9 | 1.96× faster |
| signbit | 3 elements | 202.9 | 103.7 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 465.9 | 237.9 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,586.0 | 4,893.0 | 1.96× faster |
| log | 3 elements | 205.4 | 104.7 | 1.96× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,576.1 | 802.9 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,745.5 | 1,398.0 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,745.5 | 1,398.0 | 1.96× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 555.1 | 282.5 | 1.96× faster |
| Output reuse: tan | 512 × 3, float64 | 5,243.8 | 2,666.6 | 1.97× faster |
| negative | 1,024 elements | 338.2 | 171.7 | 1.97× faster |
| integer power | 1,024 elements, int64 | 1,326.3 | 672.9 | 1.97× faster |
| Output reuse: exp | 512 × 3, float64 | 4,034.5 | 2,042.1 | 1.98× faster |
| operator.divmod | 3 elements | 486.4 | 245.8 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,686.0 | 4,893.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,225.2 | 3,142.3 | 1.98× faster |
| Output reuse: power | 512 × 3, float64 | 8,574.5 | 4,321.9 | 1.98× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,029.7 | 518.6 | 1.99× faster |
| integer operator.power | 1,024 elements, int64 | 1,268.2 | 637.7 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,877.5 | 8,989.0 | 1.99× faster |
| Array method: min | 1,024 elements | 416.9 | 209.5 | 1.99× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,198.0 | 600.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,784.0 | 893.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,199.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,995.0 | 1,498.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 998.7 | 499.4 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,596.0 | 1,298.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,994.0 | 1,997.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,596.0 | 1,298.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,796.0 | 1,398.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,796.0 | 1,398.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,796.0 | 1,398.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,796.0 | 1,398.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,796.0 | 1,398.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,796.0 | 1,398.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,796.0 | 1,398.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,796.0 | 1,398.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,796.0 | 1,398.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,796.0 | 1,398.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,796.0 | 1,398.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,796.0 | 1,398.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,396.0 | 1,698.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,198.0 | 599.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,198.0 | 599.0 | 2.00× faster |
| arange | 3 elements | 228.2 | 114.1 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 376.6 | 188.3 | 2.00× faster |
| isnan | 3 elements | 204.4 | 102.2 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,597.0 | 1,298.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,197.0 | 1,098.0 | 2.00× faster |
| log1p | 1,024 elements | 4,214.1 | 2,105.8 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,199.0 | 599.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,199.0 | 599.0 | 2.00× faster |
| integer true divide | 1,024 elements, int64 | 1,103.0 | 549.8 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 320.8 | 159.9 | 2.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 26,002.0 | 12,948.6 | 2.01× faster |
| column stack | 1,024 elements | 1,425.0 | 709.5 | 2.01× faster |
| Array method: max | 1,024 elements | 399.4 | 198.7 | 2.01× faster |
| integer divide | 1,024 elements, int64 | 1,106.2 | 549.3 | 2.01× faster |
| isfinite | 3 elements | 207.9 | 103.2 | 2.01× faster |
| logical or | 3 elements | 211.9 | 105.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,684.0 | 5,292.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,285.0 | 5,093.0 | 2.02× faster |
| fmin.different | 3 elements | 205.4 | 101.7 | 2.02× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 26,171.8 | 12,943.5 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,243.5 | 2,097.0 | 2.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,092.0 | 2,996.0 | 2.03× faster |
| abs | 1,024 elements | 334.9 | 164.6 | 2.03× faster |
| integer add | 1,024 elements, int64 | 437.3 | 214.6 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,585.0 | 5,193.0 | 2.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,587.0 | 5,193.0 | 2.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,387.0 | 5,094.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,388.0 | 4,594.0 | 2.04× faster |
| integer floor divide | 3 elements, int64 | 219.0 | 107.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,294.0 | 2,097.0 | 2.05× faster |
| isinf | 3 elements | 209.4 | 102.2 | 2.05× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 26,511.3 | 12,923.6 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,885.0 | 5,793.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,895.0 | 1,897.0 | 2.05× faster |
| integer divmod | 3 elements, int64 | 495.9 | 241.3 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,495.0 | 1,698.0 | 2.06× faster |
| expm1 | 3 elements | 224.8 | 109.2 | 2.06× faster |
| integer greater equal | 3 elements, int64 | 217.0 | 105.2 | 2.06× faster |
| integer negative | 1,024 elements, int64 | 349.8 | 169.4 | 2.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,095.0 | 1,498.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,095.5 | 1,498.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,095.0 | 1,497.5 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,095.0 | 1,497.0 | 2.07× faster |
| integer equal | 3 elements, int64 | 217.6 | 105.2 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,896.0 | 1,398.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,896.0 | 1,398.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,143.5 | 1,997.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,144.0 | 1,997.0 | 2.08× faster |
| absolute | 1,024 elements | 341.8 | 164.7 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,697.0 | 1,299.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,696.0 | 1,298.5 | 2.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,078.6 | 519.3 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,696.0 | 1,298.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,697.0 | 1,298.0 | 2.08× faster |
| bitwise or | 3 elements | 206.8 | 99.3 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,497.0 | 1,198.0 | 2.08× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,487.5 | 4,544.5 | 2.09× faster |
| integer operator.add | 1,024 elements, int64 | 424.1 | 203.0 | 2.09× faster |
| floor | 3 elements | 196.7 | 94.1 | 2.09× faster |
| maximum | 3 elements | 214.7 | 102.7 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 3,385.1 | 1,618.9 | 2.09× faster |
| nonzero | 3 elements | 353.8 | 169.2 | 2.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 918.9 | 439.4 | 2.09× faster |
| right shift | 3 elements | 205.1 | 98.0 | 2.09× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,992.4 | 951.7 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,097.0 | 999.0 | 2.10× faster |
| logical not | 1,024 elements | 607.2 | 289.2 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,097.0 | 998.5 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,097.0 | 998.5 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,097.0 | 998.5 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,097.0 | 998.5 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,097.0 | 998.5 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,146.5 | 1,498.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,097.0 | 998.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,097.0 | 998.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,097.0 | 998.0 | 2.10× faster |
| integer not equal | 3 elements, int64 | 224.8 | 106.9 | 2.10× faster |
| bitwise xor | 3 elements | 213.3 | 101.4 | 2.10× faster |
| ceil | 3 elements | 197.5 | 93.8 | 2.11× faster |
| Output reuse: subtract | 8 × 3, float64 | 396.5 | 188.3 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 396.5 | 188.3 | 2.11× faster |
| Output reuse: fmax | 8 × 3, float64 | 396.5 | 188.3 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,995.0 | 1,897.0 | 2.11× faster |
| Output reuse: add | 8 × 3, float64 | 396.6 | 188.3 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,898.0 | 899.0 | 2.11× faster |
| integer less | 3 elements, int64 | 224.2 | 106.1 | 2.11× faster |
| bitwise and | 3 elements | 215.1 | 101.7 | 2.12× faster |
| exp | 1,024 elements | 2,919.0 | 1,379.9 | 2.12× faster |
| size | 3 elements | 168.2 | 79.4 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,595.0 | 1,697.0 | 2.12× faster |
| integer pow | 3 elements, int64 | 216.3 | 102.1 | 2.12× faster |
| expm1 | 1,024 elements | 3,261.9 | 1,538.2 | 2.12× faster |
| equal | 3 elements | 218.2 | 102.8 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,546.5 | 1,198.0 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,395.0 | 1,597.0 | 2.13× faster |
| minimum | 3 elements | 219.2 | 103.1 | 2.13× faster |
| integer less equal | 3 elements, int64 | 224.4 | 105.5 | 2.13× faster |
| integer power | 3 elements, int64 | 216.4 | 101.7 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,195.5 | 1,498.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,195.0 | 1,497.0 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,095.0 | 1,448.0 | 2.14× faster |
| invert | 3 elements | 194.9 | 91.1 | 2.14× faster |
| empty like | 1,024 elements | 203.9 | 95.3 | 2.14× faster |
| Output reuse: power | 8 × 3, float64 | 530.3 | 247.8 | 2.14× faster |
| integer greater | 3 elements, int64 | 214.7 | 100.2 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,996.0 | 1,397.5 | 2.14× faster |
| hypot | 3 elements | 218.6 | 101.9 | 2.15× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,956.3 | 2,309.7 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,787.0 | 4,094.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,644.5 | 1,697.0 | 2.15× faster |
| arcsin | 3 elements | 237.2 | 110.2 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,796.0 | 1,298.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,796.0 | 1,298.0 | 2.15× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 406.4 | 188.3 | 2.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 406.4 | 188.3 | 2.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,696.0 | 1,248.5 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,696.0 | 1,248.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,696.0 | 1,248.0 | 2.16× faster |
| Output reuse: multiply | 8 × 3, float64 | 396.5 | 183.4 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,585.0 | 4,893.1 | 2.16× faster |
| greater equal | 3 elements | 220.5 | 101.9 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,596.0 | 1,198.5 | 2.17× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,685.0 | 5,393.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,596.0 | 1,198.0 | 2.17× faster |
| tan | 3 elements | 198.3 | 91.5 | 2.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,947.0 | 898.0 | 2.17× faster |
| Output reuse: take | 512 × 3, float64 | 1,784.3 | 822.7 | 2.17× faster |
| less equal | 3 elements | 221.1 | 101.9 | 2.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,187.0 | 4,694.0 | 2.17× faster |
| cos | 3 elements | 200.3 | 92.2 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,688.0 | 3,994.0 | 2.18× faster |
| integer remainder | 3 elements, int64 | 215.6 | 99.1 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,694.0 | 1,697.0 | 2.18× faster |
| isscalar | 1,024 elements | 458.5 | 210.4 | 2.18× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,318.4 | 604.7 | 2.18× faster |
| integer add | 3 elements, int64 | 215.0 | 98.6 | 2.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,397.0 | 1,099.0 | 2.18× faster |
| sin | 3 elements | 200.5 | 91.9 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,595.0 | 1,647.5 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,685.0 | 4,893.0 | 2.18× faster |
| Output reuse: hypot | 8 × 3, float64 | 456.0 | 208.2 | 2.19× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 28,354.0 | 12,913.6 | 2.20× faster |
| less | 3 elements | 220.9 | 100.6 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,197.0 | 999.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,197.0 | 999.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,197.0 | 999.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,197.0 | 999.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,197.0 | 998.5 | 2.20× faster |
| 2D vector component-wise division | pre-existing rows | 230.4 | 104.7 | 2.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,197.0 | 998.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,197.0 | 998.0 | 2.20× faster |
| integer mod | 3 elements, int64 | 220.0 | 99.9 | 2.20× faster |
| shape | 1,024 elements | 155.3 | 70.5 | 2.20× faster |
| 3D vector component-wise division | pre-existing rows | 231.5 | 105.0 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,276.5 | 8,289.0 | 2.20× faster |
| logical and | 3 elements | 247.4 | 112.2 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,388.0 | 3,795.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,194.0 | 1,897.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,388.0 | 3,794.0 | 2.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,097.0 | 948.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,095.0 | 1,398.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,096.0 | 1,398.0 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,096.0 | 1,398.0 | 2.21× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 406.4 | 183.4 | 2.22× faster |
| integer multiply | 3 elements, int64 | 221.7 | 100.0 | 2.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 396.5 | 178.4 | 2.22× faster |
| interp.periodic | 1,024 elements | 20,979.6 | 9,437.9 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,434.5 | 4,693.0 | 2.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,240.5 | 2,796.0 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 226.2 | 101.3 | 2.23× faster |
| bitwise not | 3 elements | 190.5 | 85.3 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,485.0 | 4,693.0 | 2.23× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,897.0 | 849.0 | 2.23× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 376.7 | 168.5 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 938.8 | 419.5 | 2.24× faster |
| tan | 1,024 elements | 4,018.2 | 1,792.4 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,143.5 | 1,847.5 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,246.5 | 999.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,797.0 | 799.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,797.0 | 799.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,797.5 | 799.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,797.5 | 799.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,145.5 | 1,398.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,798.0 | 799.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,798.0 | 799.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,798.0 | 799.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,798.0 | 799.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,798.0 | 799.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,798.0 | 799.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,798.0 | 799.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,696.0 | 1,198.0 | 2.25× faster |
| integer subtract | 3 elements, int64 | 222.9 | 99.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,797.0 | 798.0 | 2.25× faster |
| sign | 3 elements | 200.0 | 88.5 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,395.0 | 1,498.0 | 2.27× faster |
| operator.floordiv | 3 elements | 220.4 | 97.2 | 2.27× faster |
| left shift | 3 elements | 219.5 | 96.7 | 2.27× faster |
| integer operator.negative | 1,024 elements, int64 | 359.2 | 158.2 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,497.0 | 1,099.0 | 2.27× faster |
| Arguments: tobytes order | 512 × 3, float64 | 698.8 | 307.3 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 233.6 | 102.7 | 2.27× faster |
| vstack | 1,024 elements | 1,377.9 | 605.3 | 2.28× faster |
| Output reuse: maximum | 8 × 3, float64 | 406.4 | 178.5 | 2.28× faster |
| result type | 3 elements | 143.0 | 62.8 | 2.28× faster |
| Output reuse: not equal | 8 × 3, float64 | 406.4 | 178.4 | 2.28× faster |
| integer operator.less equal | 3 elements, int64 | 231.0 | 101.2 | 2.28× faster |
| logical not | 3 elements | 196.6 | 86.1 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 4,688.8 | 2,052.0 | 2.28× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,195.0 | 1,398.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,195.0 | 1,398.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,195.0 | 1,398.0 | 2.29× faster |
| integer operator.equal | 3 elements, int64 | 231.1 | 101.1 | 2.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,679.0 | 7,291.0 | 2.29× faster |
| result type | 1,024 elements | 142.9 | 62.4 | 2.29× faster |
| integer minimum | 3 elements, int64 | 222.5 | 96.9 | 2.30× faster |
| integer operator.not equal | 3 elements, int64 | 232.3 | 101.1 | 2.30× faster |
| integer negative | 3 elements, int64 | 206.0 | 89.6 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,296.0 | 998.5 | 2.30× faster |
| positive | 3 elements | 197.8 | 86.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,296.0 | 998.0 | 2.30× faster |
| greater | 3 elements | 223.4 | 97.1 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,297.0 | 998.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,297.0 | 998.0 | 2.30× faster |
| integer maximum | 3 elements, int64 | 223.4 | 96.9 | 2.31× faster |
| Output reuse: minimum | 8 × 3, float64 | 411.4 | 178.4 | 2.31× faster |
| integer operator.greater equal | 3 elements, int64 | 234.1 | 101.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,995.5 | 1,298.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,996.0 | 1,298.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,996.0 | 1,298.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,996.0 | 1,298.0 | 2.31× faster |
| integer positive | 3 elements, int64 | 205.5 | 89.0 | 2.31× faster |
| integer operator.bitwise or | 3 elements, int64 | 229.8 | 99.4 | 2.31× faster |
| column stack | 3 elements | 961.1 | 415.3 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 223.3 | 96.3 | 2.32× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,327.9 | 4,014.7 | 2.32× faster |
| operator.xor | 3 elements | 226.4 | 97.2 | 2.33× faster |
| arccos | 1,024 elements | 3,700.4 | 1,588.4 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,097.0 | 899.0 | 2.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 908.9 | 389.5 | 2.33× faster |
| integer absolute | 3 elements, int64 | 192.1 | 82.0 | 2.34× faster |
| amax | 1,024 elements | 879.7 | 374.8 | 2.35× faster |
| integer abs | 3 elements, int64 | 204.2 | 86.9 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,346.5 | 998.0 | 2.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,995.0 | 1,698.0 | 2.35× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,379.1 | 1,011.1 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,997.0 | 848.5 | 2.35× faster |
| Output reuse: stack | 512 × 3, float64 | 4,178.2 | 1,774.4 | 2.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,497.8 | 2,755.8 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,471.8 | 2,319.5 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,596.0 | 1,099.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,596.0 | 1,099.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,596.0 | 1,098.5 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,596.0 | 1,098.5 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,596.0 | 1,098.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,596.0 | 1,098.0 | 2.36× faster |
| operator.right shift | 3 elements | 232.0 | 98.0 | 2.37× faster |
| operator.left shift | 3 elements | 230.6 | 97.4 | 2.37× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,057.4 | 868.9 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,246.5 | 948.5 | 2.37× faster |
| sqrt | 3 elements | 193.3 | 81.6 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,391.0 | 2,696.0 | 2.37× faster |
| 2D vector absolute value | pre-existing rows | 194.2 | 81.9 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,897.0 | 799.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,897.0 | 799.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,897.5 | 799.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,897.5 | 799.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,897.5 | 799.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,897.5 | 799.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,897.5 | 799.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,897.5 | 799.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,897.5 | 799.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,897.5 | 799.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,898.0 | 799.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,898.0 | 799.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,898.0 | 799.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,898.0 | 799.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,897.5 | 798.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,897.0 | 798.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,897.0 | 798.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,898.0 | 798.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,787.0 | 3,694.0 | 2.38× faster |
| unravel index | 3 elements | 426.2 | 179.1 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,095.0 | 1,298.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,192.5 | 2,597.0 | 2.38× faster |
| invert | 1,024 elements | 383.0 | 160.6 | 2.38× faster |
| integer absolute | 1,024 elements, int64 | 377.4 | 158.2 | 2.39× faster |
| diag | 3 elements | 691.2 | 289.3 | 2.39× faster |
| absolute | 3 elements | 197.4 | 82.6 | 2.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,479.0 | 6,891.0 | 2.39× faster |
| Output reuse: round | 8 × 3, float64 | 664.1 | 277.5 | 2.39× faster |
| reshape | 3 elements | 429.2 | 179.1 | 2.40× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,747.8 | 729.1 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,784.0 | 4,493.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,396.0 | 998.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,887.0 | 3,695.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,646.5 | 1,098.0 | 2.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 406.4 | 168.6 | 2.41× faster |
| Output reuse: equal | 8 × 3, float64 | 406.4 | 168.5 | 2.41× faster |
| Output reuse: less | 8 × 3, float64 | 406.4 | 168.5 | 2.41× faster |
| Output reuse: less equal | 8 × 3, float64 | 406.4 | 168.5 | 2.41× faster |
| Output reuse: greater | 8 × 3, float64 | 406.4 | 168.5 | 2.41× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,982.0 | 5,793.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,437.5 | 3,495.0 | 2.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,182.0 | 5,042.5 | 2.42× faster |
| Array method: min | 3 elements | 316.3 | 130.9 | 2.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 911.9 | 376.7 | 2.42× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,130.0 | 465.9 | 2.43× faster |
| integer operator.remainder | 3 elements, int64 | 225.5 | 92.9 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,488.0 | 3,495.0 | 2.43× faster |
| negative | 3 elements | 197.7 | 81.3 | 2.43× faster |
| integer positive | 1,024 elements, int64 | 405.4 | 166.7 | 2.43× faster |
| 3D vector absolute value | pre-existing rows | 197.4 | 81.1 | 2.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,947.0 | 799.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,947.5 | 799.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,947.5 | 799.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,947.5 | 799.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,947.5 | 799.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,947.5 | 799.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,947.5 | 799.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,947.5 | 799.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,947.5 | 799.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,947.5 | 799.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,947.5 | 799.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,947.5 | 799.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,947.5 | 799.0 | 2.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 921.8 | 376.6 | 2.45× faster |
| abs | 3 elements | 195.8 | 79.9 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,392.0 | 2,197.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,785.0 | 4,394.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,696.0 | 1,098.0 | 2.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,696.0 | 1,098.0 | 2.46× faster |
| integer operator.multiply | 3 elements, int64 | 230.4 | 93.6 | 2.46× faster |
| bitwise not | 1,024 elements | 386.5 | 156.9 | 2.46× faster |
| repeat | 1,024 elements | 1,578.4 | 639.1 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,194.0 | 1,698.0 | 2.47× faster |
| integer operator.positive | 1,024 elements, int64 | 400.4 | 162.1 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,194.0 | 1,697.5 | 2.47× faster |
| Array method: max | 3 elements | 315.5 | 127.6 | 2.47× faster |
| bool | scalar 1,024 | 159.8 | 64.5 | 2.48× faster |
| integer operator.absolute | 1,024 elements, int64 | 399.7 | 161.3 | 2.48× faster |
| integer operator.invert | 1,024 elements, int64 | 400.3 | 161.4 | 2.48× faster |
| integer operator.add | 3 elements, int64 | 231.1 | 93.0 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,018.5 | 1,209.4 | 2.50× faster |
| Array method: prod | 3 elements | 379.1 | 151.8 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,496.0 | 999.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,996.0 | 1,199.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,997.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,997.0 | 799.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,997.0 | 799.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,997.0 | 799.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,497.0 | 999.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,492.0 | 2,197.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 8,987.0 | 3,595.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,987.0 | 3,595.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,997.5 | 799.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,997.5 | 799.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,997.5 | 799.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,485.0 | 4,194.0 | 2.50× faster |
| bitwise invert | 1,024 elements | 384.3 | 153.7 | 2.50× faster |
| integer operator.subtract | 3 elements, int64 | 232.0 | 92.4 | 2.51× faster |
| searchsorted | 1,024 elements | 7,948.4 | 3,163.7 | 2.51× faster |
| bool | scalar 3 | 160.8 | 64.0 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,286.5 | 3,695.0 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,287.0 | 3,695.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,585.0 | 4,194.0 | 2.52× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,897.0 | 749.5 | 2.53× faster |
| round.decimals | 3 elements | 1,332.7 | 526.5 | 2.53× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,897.0 | 749.0 | 2.53× faster |
| arccos | 3 elements | 211.1 | 83.0 | 2.54× faster |
| vstack | 3 elements | 1,096.1 | 430.2 | 2.55× faster |
| diag | 32 elements | 836.6 | 328.0 | 2.55× faster |
| 2D vector unary plus | pre-existing rows | 211.3 | 82.8 | 2.55× faster |
| Arguments: full like shape | 512 × 3, float64 | 961.6 | 376.6 | 2.55× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 659.2 | 257.7 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,047.0 | 799.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,047.5 | 799.0 | 2.56× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,453.2 | 2,517.8 | 2.56× faster |
| array equiv | 1,024 elements | 1,112.9 | 434.2 | 2.56× faster |
| integer abs | 1,024 elements, int64 | 398.1 | 155.1 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 212.8 | 82.9 | 2.57× faster |
| Output reuse: positive | 512 × 3, float64 | 713.8 | 277.6 | 2.57× faster |
| integer operator.invert | 3 elements, int64 | 212.8 | 82.7 | 2.57× faster |
| integer operator.negative | 3 elements, int64 | 212.9 | 82.4 | 2.58× faster |
| copysign | 1,024 elements | 689.2 | 266.4 | 2.59× faster |
| around.decimals | 3 elements | 1,355.1 | 523.5 | 2.59× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,657.9 | 639.2 | 2.59× faster |
| full | 1,024 elements | 620.2 | 238.7 | 2.60× faster |
| Arguments: unique equal nan | 512 elements | 5,898.1 | 2,270.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,596.0 | 999.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,596.0 | 999.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,596.0 | 999.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,596.0 | 999.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,597.0 | 999.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,596.0 | 998.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,596.0 | 998.0 | 2.60× faster |
| reshape | 1,024 elements | 437.6 | 168.2 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,885.0 | 3,794.0 | 2.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 988.8 | 379.5 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 3,545.5 | 1,358.3 | 2.61× faster |
| log10 | 1,024 elements | 4,761.9 | 1,822.0 | 2.61× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,348.1 | 515.5 | 2.62× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,377.9 | 525.4 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,097.0 | 799.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,097.0 | 799.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,097.0 | 799.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,097.5 | 799.0 | 2.63× faster |
| array equal | 1,024 elements | 935.3 | 355.8 | 2.63× faster |
| Arguments: reshape copy | 8 × 3, float64 | 703.8 | 267.7 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 212.7 | 80.9 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,392.0 | 2,047.0 | 2.63× faster |
| integer operator.less | 3 elements, int64 | 258.7 | 98.2 | 2.63× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,847.5 | 699.5 | 2.64× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,847.5 | 699.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,695.0 | 1,398.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,695.0 | 1,398.0 | 2.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 971.4 | 366.7 | 2.65× faster |
| integer operator.positive | 3 elements, int64 | 218.9 | 82.6 | 2.65× faster |
| sin out | 512 elements | 1,937.5 | 729.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,884.0 | 4,094.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,884.5 | 4,094.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,397.0 | 899.0 | 2.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,397.0 | 899.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,195.0 | 1,198.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,997.0 | 748.5 | 2.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 981.3 | 366.8 | 2.68× faster |
| arctan2 | 1,024 elements | 7,201.5 | 2,683.7 | 2.68× faster |
| transpose | 1 × 3 | 264.5 | 98.2 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,985.5 | 3,695.0 | 2.70× faster |
| cos | 1,024 elements | 3,939.6 | 1,455.8 | 2.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,608.0 | 594.2 | 2.71× faster |
| eye | 32 × 32 | 873.3 | 322.0 | 2.71× faster |
| 2D vector negation | pre-existing rows | 214.3 | 79.0 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,257.3 | 3,043.2 | 2.71× faster |
| transpose | 16 × 64 | 266.5 | 98.2 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,897.0 | 699.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,897.0 | 699.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,897.0 | 699.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,897.0 | 699.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,897.0 | 699.0 | 2.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,794.0 | 1,398.0 | 2.71× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,897.6 | 699.1 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,897.5 | 699.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,897.5 | 699.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,898.0 | 699.0 | 2.72× faster |
| sinh | 1,024 elements | 5,507.6 | 2,027.9 | 2.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,588.0 | 584.2 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,585.0 | 3,894.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,585.0 | 3,894.0 | 2.72× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 288.1 | 105.8 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,995.0 | 1,098.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,995.5 | 1,098.0 | 2.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,996.0 | 1,098.0 | 2.73× faster |
| eye | 2 × 2 | 627.2 | 229.7 | 2.73× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,182.0 | 5,193.0 | 2.73× faster |
| fliplr | 3 elements | 242.6 | 88.8 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 4,986.1 | 1,824.0 | 2.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,596.0 | 948.5 | 2.74× faster |
| Array method: any | 3 elements | 620.2 | 226.3 | 2.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,060.7 | 386.6 | 2.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,375.3 | 1,229.2 | 2.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,394.0 | 1,598.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,492.0 | 1,997.0 | 2.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,872.6 | 679.2 | 2.76× faster |
| unravel index | 1,024 elements | 1,665.7 | 603.9 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,792.0 | 2,097.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,896.5 | 1,048.5 | 2.76× faster |
| 3D vector negation | pre-existing rows | 216.4 | 78.3 | 2.76× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,496.0 | 899.0 | 2.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,497.1 | 899.0 | 2.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,894.0 | 1,398.0 | 2.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,646.5 | 948.5 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,381.0 | 4,793.1 | 2.79× faster |
| shape | 3 elements | 166.2 | 59.5 | 2.79× faster |
| count nonzero | 3 elements | 188.6 | 67.5 | 2.79× faster |
| array equiv | 3 elements | 886.2 | 316.6 | 2.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,797.0 | 999.0 | 2.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,797.0 | 998.5 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,891.0 | 2,097.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,480.0 | 4,793.0 | 2.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,967.5 | 699.1 | 2.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,096.0 | 1,099.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,191.0 | 2,197.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,096.0 | 1,098.5 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,095.0 | 1,098.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,095.0 | 1,098.0 | 2.82× faster |
| full like | 1,024 elements | 735.8 | 261.0 | 2.82× faster |
| sin | 1,024 elements | 3,714.8 | 1,317.6 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,096.0 | 1,098.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,096.0 | 1,098.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,096.0 | 1,098.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,096.0 | 1,098.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,096.0 | 1,098.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,096.0 | 1,098.0 | 2.82× faster |
| ones | 1,024 elements | 652.0 | 230.1 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,091.0 | 2,146.5 | 2.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 535.3 | 188.3 | 2.84× faster |
| Output reuse: sum | 512 × 3, float64 | 4,143.5 | 1,457.2 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,695.0 | 1,298.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,081.0 | 4,593.5 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,081.0 | 4,593.0 | 2.85× faster |
| Output reuse: stack | 8 × 3, float64 | 1,442.4 | 505.6 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,997.0 | 699.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,997.0 | 699.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,997.0 | 699.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,997.0 | 699.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,145.5 | 1,098.0 | 2.86× faster |
| broadcast arrays | 3 elements | 787.0 | 274.4 | 2.87× faster |
| random.randint | 1,024 elements | 7,420.6 | 2,582.1 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,296.5 | 799.0 | 2.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,593.0 | 1,598.0 | 2.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,593.5 | 1,598.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,297.0 | 799.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,744.5 | 1,298.0 | 2.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,596.0 | 899.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,792.0 | 1,997.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,792.0 | 1,997.0 | 2.90× faster |
| bitwise invert | 3 elements | 271.5 | 93.6 | 2.90× faster |
| Arguments: index range | 512 × 3, float64 | 15,577.9 | 5,362.8 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,195.0 | 1,098.5 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,195.0 | 1,098.5 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,195.0 | 1,098.0 | 2.91× faster |
| intp | scalar 3 | 182.1 | 62.5 | 2.91× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,358.1 | 465.9 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,541.5 | 1,897.0 | 2.92× faster |
| sort | 3 elements, non-monotonic | 479.3 | 163.2 | 2.94× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,675.1 | 6,684.9 | 2.94× faster |
| intp | scalar 1,024 | 185.6 | 63.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,892.0 | 1,997.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,892.0 | 1,997.0 | 2.95× faster |
| Output reuse: clip | 8 × 3, float64 | 1,229.2 | 416.4 | 2.95× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,095.5 | 1,048.5 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,191.0 | 2,097.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,191.0 | 2,097.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,490.5 | 2,197.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,281.0 | 4,493.5 | 2.96× faster |
| int64 | scalar 1,024 | 185.1 | 62.5 | 2.96× faster |
| squared distance | 1,024 elements | 1,039.1 | 350.5 | 2.96× faster |
| Array method: sum | 1,024 elements | 470.2 | 158.4 | 2.97× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,957.5 | 659.2 | 2.97× faster |
| int64 | scalar 3 | 185.6 | 62.5 | 2.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,540.0 | 2,197.0 | 2.98× faster |
| outer | 1,024 elements | 5,759.7 | 1,931.1 | 2.98× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,553.7 | 1,189.5 | 2.99× faster |
| argmax | 1,024 elements | 885.2 | 296.2 | 2.99× faster |
| nanmax | 1,024 elements, finite/NaN | 1,547.6 | 517.0 | 2.99× faster |
| all | 1,024 elements | 1,106.2 | 369.0 | 3.00× faster |
| trace | 32 × 32 | 644.0 | 214.8 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,295.0 | 1,099.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,995.5 | 999.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,295.5 | 1,099.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,590.0 | 2,197.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,590.5 | 2,197.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,995.5 | 998.5 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,793.0 | 1,597.0 | 3.00× faster |
| Array protocol: iter | 1,024 int64 elements | 19,823.0 | 6,584.3 | 3.01× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,083.6 | 359.6 | 3.01× faster |
| trace | 1 × 3 | 625.7 | 207.4 | 3.02× faster |
| diff | 1,024 elements | 1,458.8 | 481.8 | 3.03× faster |
| array equal | 3 elements | 730.9 | 241.1 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,381.0 | 4,394.0 | 3.05× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,896.0 | 948.5 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,492.0 | 1,797.5 | 3.06× faster |
| broadcast arrays | 1,024 elements | 787.4 | 257.5 | 3.06× faster |
| Arguments: interp period | 512 elements | 8,093.8 | 2,636.8 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,181.0 | 4,294.0 | 3.07× faster |
| nanmin | 1,024 elements, finite/NaN | 1,591.8 | 518.5 | 3.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,994.0 | 1,298.5 | 3.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,841.5 | 1,897.0 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,281.0 | 4,293.0 | 3.09× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,578.0 | 509.4 | 3.10× faster |
| isneginf | 1,024 elements | 936.8 | 302.2 | 3.10× faster |
| divmod | 3 elements | 484.4 | 156.0 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,892.0 | 1,897.5 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,891.0 | 1,897.0 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,892.0 | 1,897.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,592.0 | 1,797.5 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,797.0 | 899.0 | 3.11× faster |
| stack | 1,024 elements | 1,546.5 | 496.1 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,496.0 | 799.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,496.0 | 799.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,496.5 | 799.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,445.0 | 1,098.5 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,641.5 | 1,797.5 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,197.0 | 699.0 | 3.14× faster |
| positive | 1,024 elements | 523.0 | 166.3 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,291.0 | 1,997.0 | 3.15× faster |
| Array protocol: iter | 3 int64 elements | 392.7 | 124.5 | 3.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,794.0 | 1,198.0 | 3.17× faster |
| Output reuse: std | 512 × 3, float64 | 13,089.8 | 4,123.7 | 3.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 327.7 | 103.2 | 3.18× faster |
| frombuffer.offset | 3 elements | 351.8 | 110.7 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,495.0 | 1,099.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,495.0 | 1,098.5 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,495.0 | 1,098.0 | 3.18× faster |
| matmul | 3 elements | 382.8 | 120.1 | 3.19× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,833.8 | 574.9 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 12,767.6 | 3,994.8 | 3.20× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,838.8 | 575.0 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 357.7 | 111.6 | 3.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,896.0 | 899.0 | 3.22× faster |
| fliplr | 1,024 elements | 243.1 | 75.4 | 3.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,291.0 | 1,947.5 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 14,974.0 | 4,630.1 | 3.23× faster |
| flatnonzero | 3 elements | 634.6 | 196.0 | 3.24× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,055.1 | 4,004.7 | 3.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,191.0 | 1,897.0 | 3.26× faster |
| Array method: any | 1,024 elements | 740.3 | 226.8 | 3.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,594.0 | 1,098.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,595.0 | 1,098.0 | 3.27× faster |
| Arguments: searchsorted right | 512 elements | 683.9 | 208.2 | 3.28× faster |
| Output reuse: argmax | 8 × 3, float64 | 684.0 | 208.1 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 2,826.4 | 858.9 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,592.0 | 1,698.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,592.0 | 1,698.0 | 3.29× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.9 | 381.7 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,295.0 | 999.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,295.0 | 999.0 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,295.0 | 998.0 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,295.0 | 998.0 | 3.30× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,169.1 | 3,985.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,644.5 | 1,098.0 | 3.32× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,558.1 | 469.4 | 3.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,995.0 | 899.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,995.0 | 899.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,995.5 | 899.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,996.0 | 899.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,995.0 | 898.0 | 3.34× faster |
| random.rand | 3 elements | 372.5 | 111.3 | 3.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,777.7 | 529.3 | 3.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 5,997.2 | 1,784.3 | 3.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,847.6 | 549.3 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,390.5 | 1,898.0 | 3.37× faster |
| diff | 3 elements | 1,153.6 | 342.4 | 3.37× faster |
| cumprod | 1,024 elements | 3,684.3 | 1,090.0 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,558.0 | 459.4 | 3.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,395.0 | 999.0 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,395.0 | 999.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,395.5 | 999.0 | 3.40× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 708.7 | 208.2 | 3.40× faster |
| Arguments: index tuple | 512 × 3, float64 | 911.9 | 267.6 | 3.41× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,667.9 | 489.4 | 3.41× faster |
| Arguments: full like shape | 8 × 3, float64 | 743.5 | 218.1 | 3.41× faster |
| Array method: sum | 3 elements | 327.5 | 96.0 | 3.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,094.0 | 1,198.0 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,094.0 | 1,198.0 | 3.42× faster |
| Arguments: searchsorted right | 8 elements | 644.3 | 188.4 | 3.42× faster |
| take | 3 elements | 596.4 | 173.7 | 3.43× faster |
| moveaxis | 1 × 3 | 1,725.2 | 501.6 | 3.44× faster |
| nonzero | 1,024 elements | 1,914.3 | 556.2 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 5,035.7 | 1,457.2 | 3.46× faster |
| Output reuse: argmin | 8 × 3, float64 | 703.8 | 203.2 | 3.46× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 439.9 | 126.8 | 3.47× faster |
| 2D vector addition | indexed row, tuple as left operand | 449.8 | 129.6 | 3.47× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,772.7 | 509.3 | 3.48× faster |
| Arguments: index tuple | 8 × 3, float64 | 931.8 | 267.7 | 3.48× faster |
| moveaxis | 16 × 64 | 1,740.1 | 498.7 | 3.49× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,495.0 | 999.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,495.0 | 999.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,194.0 | 1,198.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,495.0 | 998.0 | 3.50× faster |
| identity | 32 × 32 | 1,208.7 | 342.9 | 3.52× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,819.0 | 515.5 | 3.53× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 454.1 | 128.5 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,082.0 | 3,395.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 456.3 | 127.8 | 3.57× faster |
| Output reuse: radians | 512 × 3, float64 | 1,457.1 | 406.4 | 3.59× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,814.0 | 505.6 | 3.59× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.1 | 218.1 | 3.59× faster |
| Arguments: ones like shape | 8 × 3, float64 | 783.1 | 218.1 | 3.59× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,566.2 | 436.2 | 3.59× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 459.9 | 127.9 | 3.60× faster |
| ones like | 1,024 elements | 867.8 | 241.1 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 467.3 | 129.5 | 3.61× faster |
| stack | 3 elements | 1,139.1 | 315.2 | 3.61× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 468.9 | 129.7 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 455.4 | 125.8 | 3.62× faster |
| flatnonzero | 1,024 elements | 2,206.0 | 607.3 | 3.63× faster |
| 2D vector addition | indexed row, tuple as right operand | 458.4 | 125.9 | 3.64× faster |
| 3D vector addition | indexed row, tuple as left operand | 476.9 | 130.5 | 3.65× faster |
| meshgrid | two 32-element vectors | 6,701.4 | 1,833.4 | 3.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,498.1 | 409.5 | 3.66× faster |
| linspace: dtype=int64 | 512 samples | 3,435.7 | 938.8 | 3.66× faster |
| vecdot | 3 elements | 352.8 | 96.3 | 3.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,296.0 | 899.0 | 3.67× faster |
| ravel multi index | 3 elements | 524.0 | 142.9 | 3.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 462.6 | 125.9 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,482.0 | 3,395.0 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 450.9 | 122.6 | 3.68× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 395.3 | 107.4 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,132.5 | 3,295.0 | 3.68× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 470.1 | 127.5 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 470.6 | 127.4 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 400.2 | 108.0 | 3.71× faster |
| zeros like: dtype=bool | 8 elements | 704.1 | 189.8 | 3.71× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,486.8 | 669.1 | 3.72× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,807.6 | 1,288.7 | 3.73× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,827.7 | 489.4 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,332.5 | 3,296.0 | 3.74× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,308.4 | 349.6 | 3.74× faster |
| where | 3 elements | 414.9 | 110.8 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 466.3 | 124.4 | 3.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,336.8 | 1,149.9 | 3.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,395.5 | 899.0 | 3.78× faster |
| linspace: retstep=True | 512 samples | 2,646.6 | 699.1 | 3.79× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,054.3 | 1,070.5 | 3.79× faster |
| 3D vector addition | indexed row, tuple as right operand | 479.6 | 126.5 | 3.79× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,059.3 | 1,070.5 | 3.79× faster |
| identity | 2 × 2 | 950.2 | 250.1 | 3.80× faster |
| linspace: dtype=bool | 512 samples | 3,101.0 | 813.9 | 3.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,381.4 | 1,149.8 | 3.81× faster |
| broadcast shapes | 1,024 elements | 763.6 | 200.0 | 3.82× faster |
| broadcast shapes | 3 elements | 762.6 | 199.5 | 3.82× faster |
| matmul | 1,024 elements | 743.9 | 194.6 | 3.82× faster |
| rollaxis | 16 × 64 | 428.7 | 112.1 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,445.5 | 899.0 | 3.83× faster |
| ix  | 1,024 elements | 1,474.4 | 383.8 | 3.84× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,301.7 | 3,201.9 | 3.84× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,652.6 | 1,972.6 | 3.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,495.0 | 899.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,495.0 | 899.0 | 3.89× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,100.4 | 282.5 | 3.90× faster |
| repeat | 3 elements | 532.4 | 136.0 | 3.91× faster |
| rollaxis | 1 × 3 | 441.1 | 112.6 | 3.92× faster |
| where | 1,024 elements | 944.8 | 241.0 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,528.1 | 389.5 | 3.92× faster |
| 2D vector subtraction | existing row, tuple as left operand | 378.7 | 95.9 | 3.95× faster |
| isposinf | 1,024 elements | 1,192.3 | 301.7 | 3.95× faster |
| 2D vector addition | existing row, tuple as left operand | 378.8 | 95.4 | 3.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 377.6 | 94.9 | 3.98× faster |
| radians | 1,024 elements | 1,018.3 | 255.2 | 3.99× faster |
| deg2rad | 1,024 elements | 1,018.8 | 254.9 | 4.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,189.6 | 297.4 | 4.00× faster |
| ix  | 3 elements | 1,470.5 | 366.1 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 382.2 | 94.5 | 4.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 381.2 | 94.2 | 4.05× faster |
| Array method: all | 3 elements | 521.1 | 128.7 | 4.05× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,209.4 | 297.4 | 4.07× faster |
| 2D vector addition | existing row, tuple as right operand | 382.2 | 93.8 | 4.07× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,061.9 | 505.6 | 4.08× faster |
| 3D vector subtraction | existing row, tuple as left operand | 396.8 | 97.2 | 4.08× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,468.1 | 359.5 | 4.08× faster |
| zeros like: dtype=float | 8 elements | 694.1 | 169.8 | 4.09× faster |
| 3D vector addition | existing row, tuple as left operand | 396.8 | 96.8 | 4.10× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,708.5 | 6,996.1 | 4.10× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 373.5 | 90.9 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,495.0 | 848.5 | 4.12× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 388.2 | 94.1 | 4.13× faster |
| Output reuse: var | 512 × 3, float64 | 12,272.0 | 2,963.9 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,896.0 | 699.0 | 4.14× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 372.5 | 89.7 | 4.15× faster |
| ptp | 1,024 elements | 1,312.9 | 316.1 | 4.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 398.2 | 95.6 | 4.17× faster |
| full | 3 elements | 405.4 | 97.2 | 4.17× faster |
| zeros like: dtype=int | 8 elements | 709.1 | 169.8 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 399.0 | 95.3 | 4.19× faster |
| 3D vector addition | existing row, tuple as right operand | 396.5 | 94.6 | 4.19× faster |
| hstack | 1,024 elements | 1,224.9 | 291.9 | 4.20× faster |
| Output reuse: amax | 512 × 3, float64 | 7,196.7 | 1,714.9 | 4.20× faster |
| expand dims | 1,024 elements | 1,027.6 | 244.6 | 4.20× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 5,942.8 | 1,412.6 | 4.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,945.5 | 699.0 | 4.21× faster |
| integer true divide | 3 elements, int64 | 481.3 | 114.1 | 4.22× faster |
| Arguments: var correction | 512 × 3, float64 | 12,108.4 | 2,864.8 | 4.23× faster |
| zeros like: dtype=bool | 512 elements | 739.0 | 174.8 | 4.23× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,400.0 | 802.9 | 4.23× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,400.1 | 802.9 | 4.23× faster |
| unique: return index | 512 elements | 7,240.8 | 1,707.8 | 4.24× faster |
| broadcast to | 1,024 elements | 1,397.8 | 328.5 | 4.26× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 393.3 | 92.4 | 4.26× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,967.5 | 459.5 | 4.28× faster |
| interp | 1,024 elements | 2,774.7 | 647.0 | 4.29× faster |
| integer divide | 3 elements, int64 | 489.0 | 113.6 | 4.30× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,457.2 | 337.1 | 4.32× faster |
| expand dims | 3 elements | 1,071.8 | 247.6 | 4.33× faster |
| broadcast to | 3 elements | 1,425.0 | 329.0 | 4.33× faster |
| operator.matmul | 3 elements | 367.2 | 84.4 | 4.35× faster |
| distance | 1,024 elements | 1,590.7 | 363.7 | 4.37× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,856.3 | 649.1 | 4.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,901.3 | 659.1 | 4.40× faster |
| full like | 3 elements | 544.8 | 123.6 | 4.41× faster |
| cumsum | 1,024 elements | 3,771.0 | 855.4 | 4.41× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,686.0 | 2,197.0 | 4.41× faster |
| array split | 1,024 elements | 3,791.3 | 857.9 | 4.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,447.2 | 327.1 | 4.42× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,548.1 | 349.6 | 4.43× faster |
| linspace: endpoint=False | 512 samples | 2,456.9 | 554.3 | 4.43× faster |
| Output reuse: prod | 512 × 3, float64 | 3,657.8 | 822.8 | 4.45× faster |
| array split | 3 elements | 3,290.2 | 739.8 | 4.45× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,278.7 | 287.5 | 4.45× faster |
| Output reuse: logical and | 8 × 3, float64 | 882.2 | 198.2 | 4.45× faster |
| around | 1,024 elements | 766.6 | 172.2 | 4.45× faster |
| zeros like: dtype=int | 512 elements | 848.9 | 189.7 | 4.47× faster |
| zeros like: dtype=float | 512 elements | 848.9 | 189.7 | 4.47× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,916.3 | 2,874.7 | 4.49× faster |
| interp.unordered | 3 elements | 464.4 | 103.2 | 4.50× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,985.0 | 2,196.5 | 4.55× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 26,895.9 | 5,912.5 | 4.55× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 908.9 | 199.7 | 4.55× faster |
| integer operator.true divide | 3 elements, int64 | 462.9 | 101.6 | 4.56× faster |
| clip | 1,024 elements | 1,409.5 | 309.3 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 23,185.6 | 5,083.5 | 4.56× faster |
| Output reuse: logical xor | 8 × 3, float64 | 862.4 | 188.4 | 4.58× faster |
| split | 1,024 elements | 4,259.7 | 926.4 | 4.60× faster |
| 2D vector cross product | pre-existing rows | 298.7 | 64.9 | 4.60× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,421.1 | 956.6 | 4.62× faster |
| interp | 3 elements | 464.4 | 100.2 | 4.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 23,824.8 | 5,118.5 | 4.65× faster |
| rad2deg | 1,024 elements | 1,018.5 | 218.7 | 4.66× faster |
| degrees | 1,024 elements | 1,017.0 | 218.1 | 4.66× faster |
| round | 1,024 elements | 772.2 | 165.1 | 4.68× faster |
| argwhere | 1,024 elements | 2,875.7 | 611.8 | 4.70× faster |
| meshgrid | two 3-element vectors | 6,387.4 | 1,355.6 | 4.71× faster |
| split | 3 elements | 3,736.3 | 789.4 | 4.73× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,128.7 | 872.3 | 4.73× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,133.6 | 872.3 | 4.74× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 3,994.8 | 842.6 | 4.74× faster |
| dot | 3 elements | 299.2 | 63.1 | 4.74× faster |
| Array method: mean | 1,024 elements | 1,313.4 | 275.9 | 4.76× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,097.3 | 439.5 | 4.77× faster |
| 3D vector dot product | pre-existing rows | 310.4 | 64.9 | 4.78× faster |
| 2D vector dot product | pre-existing rows | 309.9 | 64.4 | 4.81× faster |
| Output reuse: isneginf | 8 × 3, float64 | 763.3 | 158.6 | 4.81× faster |
| dot | 1,024 elements | 661.3 | 136.7 | 4.84× faster |
| array | 1,024 elements | 16,061.7 | 3,314.5 | 4.85× faster |
| inner | 3 elements | 385.0 | 79.4 | 4.85× faster |
| operator.matmul | 1,024 elements | 745.3 | 152.8 | 4.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 1,997.5 | 409.5 | 4.88× faster |
| inner | 1,024 elements | 745.8 | 151.3 | 4.93× faster |
| Output reuse: logical or | 8 × 3, float64 | 882.2 | 178.5 | 4.94× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,074.1 | 822.7 | 4.95× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,327.1 | 469.4 | 4.96× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,630.7 | 327.1 | 4.99× faster |
| squared length | 1,024 elements | 675.7 | 134.4 | 5.03× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.3 | 218.1 | 5.04× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,526.6 | 297.4 | 5.13× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,531.5 | 297.4 | 5.15× faster |
| std | 1,024 elements | 5,012.9 | 965.1 | 5.19× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,652.6 | 1,467.1 | 5.22× faster |
| amin | 1,024 elements | 854.4 | 163.4 | 5.23× faster |
| Output reuse: prod | 8 × 3, float64 | 1,090.4 | 208.2 | 5.24× faster |
| vector norm: ord=1, axis=0 | 8 elements | 943.8 | 179.8 | 5.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,149.9 | 218.1 | 5.27× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,547.6 | 480.8 | 5.30× faster |
| determinant | 32 × 32 | 5,587.2 | 1,050.6 | 5.32× faster |
| linalg.det | 32 × 32 | 5,549.2 | 1,043.0 | 5.32× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,287.1 | 429.4 | 5.33× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,821.4 | 529.3 | 5.33× faster |
| Array method: mean | 3 elements | 1,186.4 | 222.3 | 5.34× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,908.0 | 1,090.4 | 5.42× faster |
| squared length | 3 elements | 331.0 | 60.2 | 5.50× faster |
| Output reuse: all | 8 × 3, float64 | 1,120.1 | 203.2 | 5.51× faster |
| Output reuse: isposinf | 8 × 3, float64 | 931.8 | 168.6 | 5.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,092.0 | 1,099.0 | 5.54× faster |
| Output reuse: amax | 8 × 3, float64 | 1,209.4 | 218.1 | 5.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,091.0 | 1,098.0 | 5.55× faster |
| zeros like | 1,024 elements | 783.0 | 139.4 | 5.62× faster |
| diagflat | 32 elements | 2,189.2 | 389.0 | 5.63× faster |
| 3D vector squared length | pre-existing rows | 339.5 | 60.3 | 5.63× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,195.5 | 1,100.3 | 5.63× faster |
| 2D vector squared length | pre-existing rows | 336.8 | 59.6 | 5.65× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,250.2 | 396.5 | 5.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,240.5 | 1,098.0 | 5.68× faster |
| argmin | 1,024 elements | 897.6 | 157.8 | 5.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,291.0 | 1,098.0 | 5.73× faster |
| Array protocol: contains | 1,024 int64 elements | 994.9 | 173.6 | 5.73× faster |
| Output reuse: any | 8 × 3, float64 | 1,140.0 | 198.3 | 5.75× faster |
| Arguments: index memoryview | 8 × 3, float64 | 911.9 | 158.6 | 5.75× faster |
| Output reuse: amin | 8 × 3, float64 | 1,209.4 | 208.2 | 5.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,391.0 | 1,098.5 | 5.82× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,506.7 | 257.7 | 5.85× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,655.4 | 282.5 | 5.86× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,381.7 | 2,441.9 | 5.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,883.7 | 1,508.1 | 5.89× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,118.6 | 189.8 | 5.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,490.0 | 1,099.0 | 5.91× faster |
| isclose | 1,024 elements | 8,834.0 | 1,495.5 | 5.91× faster |
| Output reuse: amin | 512 × 3, float64 | 7,206.5 | 1,219.2 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,491.0 | 1,098.0 | 5.91× faster |
| Arguments: unique options | 512 elements | 14,071.2 | 2,379.1 | 5.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,629.1 | 1,458.1 | 5.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,941.5 | 998.0 | 5.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,649.0 | 1,448.2 | 5.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,590.5 | 1,099.0 | 6.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,337.0 | 389.5 | 6.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,411.9 | 399.5 | 6.04× faster |
| argmax | 3 elements | 649.0 | 106.7 | 6.08× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,312.0 | 379.5 | 6.09× faster |
| ones | 3 elements | 476.1 | 76.9 | 6.19× faster |
| around | 3 elements | 618.7 | 99.7 | 6.21× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,118.6 | 179.8 | 6.22× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,515.4 | 1,832.7 | 6.28× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,684.0 | 1,698.0 | 6.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,291.0 | 998.0 | 6.30× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,125.1 | 178.4 | 6.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,692.0 | 899.0 | 6.33× faster |
| ravel multi index | 1,024 elements | 3,429.6 | 541.3 | 6.34× faster |
| hstack | 3 elements | 818.4 | 129.0 | 6.34× faster |
| argmin | 3 elements | 668.4 | 105.2 | 6.35× faster |
| random.uniform | 3 elements | 950.6 | 149.0 | 6.38× faster |
| sum | 1,024 elements | 973.4 | 151.7 | 6.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,792.0 | 898.5 | 6.45× faster |
| outer | 3 elements | 992.9 | 152.8 | 6.50× faster |
| searchsorted | 3 elements | 548.3 | 84.3 | 6.50× faster |
| ones like | 3 elements | 665.9 | 102.2 | 6.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,191.0 | 948.5 | 6.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,891.5 | 899.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,891.5 | 899.0 | 6.55× faster |
| unique: return index | 8 elements | 2,402.0 | 364.5 | 6.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,941.5 | 899.0 | 6.61× faster |
| argsort | 3 elements, non-monotonic | 737.8 | 111.6 | 6.61× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,585.0 | 1,598.0 | 6.62× faster |
| linspace: dtype=float64 | 8 samples | 2,471.9 | 369.5 | 6.69× faster |
| ptp | 3 elements | 1,151.1 | 171.7 | 6.70× faster |
| diagflat | 3 elements | 1,987.2 | 296.2 | 6.71× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,541.4 | 228.0 | 6.76× faster |
| linspace: dtype=int64 | 8 samples | 2,856.3 | 419.5 | 6.81× faster |
| isneginf | 3 elements | 690.2 | 101.2 | 6.82× faster |
| linspace | 1,024 elements | 2,639.0 | 386.0 | 6.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,191.0 | 899.0 | 6.89× faster |
| linspace: retstep=True | 8 samples | 2,287.1 | 329.6 | 6.94× faster |
| linspace: dtype=bool | 8 samples | 2,646.6 | 379.5 | 6.97× faster |
| tile | 1,024 elements | 1,893.4 | 271.4 | 6.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,591.0 | 799.0 | 7.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,592.0 | 799.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,592.0 | 799.0 | 7.00× faster |
| 3D vector squared distance | pre-existing rows | 532.0 | 75.9 | 7.01× faster |
| linspace: endpoint=False | 8 samples | 2,112.4 | 299.6 | 7.05× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,642.0 | 799.0 | 7.06× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,546.4 | 218.1 | 7.09× faster |
| any | 3 elements | 1,021.6 | 143.9 | 7.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,390.0 | 899.0 | 7.11× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,209.3 | 168.5 | 7.18× faster |
| allclose | 1,024 elements | 10,005.5 | 1,393.8 | 7.18× faster |
| round | 3 elements | 606.1 | 83.8 | 7.23× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,531.6 | 1,448.1 | 7.27× faster |
| indices | 2 × 2 | 1,410.6 | 192.0 | 7.35× faster |
| prod | 3 elements | 796.9 | 107.2 | 7.43× faster |
| cumsum | 3 elements | 885.2 | 118.6 | 7.46× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,571.1 | 208.1 | 7.55× faster |
| zeros like | 3 elements | 589.2 | 77.7 | 7.58× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,091.0 | 799.0 | 7.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,491.4 | 2,936.3 | 7.66× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,476.4 | 2,906.3 | 7.73× faster |
| 2D vector squared distance | pre-existing rows | 520.4 | 67.2 | 7.74× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,090.7 | 2,976.2 | 7.76× faster |
| Arguments: interp period | 8 elements | 4,926.6 | 634.4 | 7.77× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 22,990.8 | 2,936.3 | 7.83× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,556.3 | 198.3 | 7.85× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,291.0 | 799.0 | 7.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 23,245.5 | 2,946.3 | 7.89× faster |
| nansum | 1,024 elements, finite/NaN | 3,741.2 | 473.8 | 7.90× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,645.5 | 208.1 | 7.91× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,390.3 | 2,956.3 | 7.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,570.0 | 3,465.6 | 7.96× faster |
| interp.unordered | 1,024 elements | 35,260.7 | 4,416.0 | 7.98× faster |
| any | 1,024 elements | 1,164.5 | 143.4 | 8.12× faster |
| squared distance | 3 elements | 523.9 | 64.3 | 8.15× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 24,349.1 | 2,926.3 | 8.32× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,997.5 | 239.7 | 8.33× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,007.4 | 239.7 | 8.37× faster |
| cumprod | 3 elements | 796.9 | 95.0 | 8.39× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,428.2 | 169.8 | 8.41× faster |
| amax | 3 elements | 787.5 | 93.2 | 8.45× faster |
| isposinf | 3 elements | 878.2 | 102.2 | 8.59× faster |
| mean | 1,024 elements | 1,598.2 | 185.6 | 8.61× faster |
| interp.periodic | 3 elements | 4,824.9 | 558.7 | 8.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,989.5 | 799.0 | 8.75× faster |
| sum | 3 elements | 831.1 | 93.9 | 8.85× faster |
| fabs | 1,024 elements | 1,794.2 | 198.5 | 9.04× faster |
| clip | 3 elements | 1,138.4 | 125.7 | 9.06× faster |
| Output reuse: any | 512 × 3, float64 | 4,153.5 | 455.9 | 9.11× faster |
| roll | 1,024 elements | 3,803.2 | 416.3 | 9.14× faster |
| Output reuse: mean | 8 × 3, float64 | 2,022.2 | 218.1 | 9.27× faster |
| cross | 1,024 × 3 | 14,169.7 | 1,505.3 | 9.41× faster |
| linalg.norm | 3 elements | 650.8 | 68.6 | 9.49× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,636.7 | 277.5 | 9.50× faster |
| 2D vector length (norm) | pre-existing rows | 666.3 | 69.7 | 9.56× faster |
| 3D vector length (norm) | pre-existing rows | 669.0 | 69.9 | 9.57× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,727.8 | 179.8 | 9.61× faster |
| distance | 3 elements | 885.9 | 91.1 | 9.72× faster |
| 2D vector distance | pre-existing rows | 919.3 | 93.3 | 9.85× faster |
| 3D vector distance | pre-existing rows | 923.4 | 93.4 | 9.89× faster |
| amin | 3 elements | 887.9 | 88.3 | 10.06× faster |
| all | 3 elements | 968.7 | 95.6 | 10.13× faster |
| Output reuse: all | 512 × 3, float64 | 4,272.4 | 416.3 | 10.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,300.8 | 699.1 | 10.44× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,617.7 | 1,545.1 | 10.76× faster |
| nansum | 3 elements, finite/NaN | 2,000.1 | 185.1 | 10.81× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,359.2 | 218.1 | 10.82× faster |
| mean | 3 elements | 1,432.5 | 131.5 | 10.89× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,817.8 | 1,386.3 | 11.41× faster |
| random.randint | 3 elements | 2,291.1 | 190.7 | 12.01× faster |
| Output reuse: std | 8 × 3, float64 | 4,723.4 | 391.6 | 12.06× faster |
| Output reuse: var | 8 × 3, float64 | 4,480.6 | 366.8 | 12.22× faster |
| determinant | 3 × 3 | 1,320.3 | 105.7 | 12.49× faster |
| linalg.det | 3 × 3 | 1,335.1 | 105.9 | 12.61× faster |
| normalize | 3 elements | 997.5 | 78.9 | 12.64× faster |
| linspace | 3 elements | 2,052.2 | 159.7 | 12.85× faster |
| mean method: out | 512 × 4 × 3, float64 | 23,310.4 | 1,807.7 | 12.90× faster |
| 3D vector normalization | pre-existing rows | 1,038.9 | 80.4 | 12.92× faster |
| Arguments: unique equal nan | 8 elements | 4,287.3 | 327.1 | 13.11× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 23,450.2 | 1,777.8 | 13.19× faster |
| unique: return counts | 8 elements | 4,354.5 | 329.6 | 13.21× faster |
| 2D vector normalization | pre-existing rows | 1,066.1 | 80.3 | 13.28× faster |
| tile | 3 elements | 1,710.3 | 126.5 | 13.52× faster |
| roll | 3 elements | 3,690.1 | 271.9 | 13.57× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,716.4 | 489.4 | 13.72× faster |
| argwhere | 3 elements | 1,307.1 | 94.0 | 13.91× faster |
| mean function: out | 512 × 4 × 3, float64 | 24,968.3 | 1,767.8 | 14.12× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,624.4 | 327.1 | 14.14× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 25,028.2 | 1,757.7 | 14.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,867.2 | 337.0 | 14.44× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,610.3 | 509.3 | 14.94× faster |
| Array protocol: contains | 3 int64 elements | 857.1 | 56.4 | 15.20× faster |
| Arguments: var correction | 8 × 3, float64 | 4,535.0 | 297.4 | 15.25× faster |
| nanmax | 3 elements, finite/NaN | 1,428.0 | 92.8 | 15.39× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,782.9 | 307.3 | 15.56× faster |
| Arguments: std correction | 8 × 3, float64 | 4,807.7 | 307.3 | 15.64× faster |
| Arguments: unique options | 8 elements | 7,503.9 | 475.8 | 15.77× faster |
| nanmin | 3 elements, finite/NaN | 1,464.7 | 91.3 | 16.04× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,559.8 | 277.6 | 16.43× faster |
| sum function: out | 512 × 4 × 3, float64 | 23,320.3 | 1,358.3 | 17.17× faster |
| sum method: out | 512 × 4 × 3, float64 | 23,655.0 | 1,368.3 | 17.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 23,475.1 | 1,338.3 | 17.54× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 23,889.6 | 1,358.3 | 17.59× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,739.1 | 703.8 | 19.52× faster |
| std | 3 elements | 4,357.0 | 218.8 | 19.91× faster |
| unique | 3 elements | 4,840.0 | 171.1 | 28.29× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,465.1 | 535.3 | 30.76× faster |
| isclose | 3 elements | 7,179.3 | 228.7 | 31.39× faster |
| unique: axis=0, return index | 8 × 2 | 13,587.7 | 419.5 | 32.39× faster |
| unique: axis=0, return counts | 512 × 2 | 120,397.0 | 3,625.4 | 33.21× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,696.2 | 559.3 | 33.43× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 133,585.3 | 3,865.1 | 34.56× faster |
| unique: axis=0, return counts | 8 × 2 | 15,415.4 | 439.4 | 35.08× faster |
| unique: axis=0, return index | 512 × 2 | 124,981.3 | 3,295.8 | 37.92× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,213.0 | 4,242.6 | 40.36× faster |
| allclose | 3 elements | 8,217.3 | 130.5 | 62.97× faster |
| cross | 3 elements | 9,553.0 | 82.2 | 116.22× faster |
| 3D vector cross product | pre-existing rows | 9,699.3 | 83.1 | 116.72× faster |
| Array protocol: repr | 3 int64 elements | 12,925.1 | 103.0 | 125.49× faster |
| coplanar | 4 points | 11,461.4 | 45.2 | 253.57× faster |
| coplanar | 1,024 points | 612,207.5 | 859.7 | 712.12× faster |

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

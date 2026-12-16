# nvarray full benchmark (aarch64, linux)

**2026-12-16 01:21 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **2.15× faster** · Average nvarray vs NumPy: **3.68× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D Boolean mask selection **NumPy wins** | 48 × 64 source, int64, reversed | 4,399.0 | 16,470.0 | 3.74× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,783.0 | 9,509.5 | 2.51× slower |
| asarray **NumPy wins** | 3 elements | 57.6 | 62.6 | 1.09× slower |
| asarray **NumPy wins** | 1,024 elements | 58.1 | 63.1 | 1.09× slower |
| Arguments: astype copy **NumPy wins** | 512 × 3, float64 | 164.6 | 169.9 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.6 | 60.1 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.6 | 60.1 | 1.03× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,063.3 | 1,088.3 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.6 | 48.0 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 48.1 | 48.1 | same speed |
| Array method: transpose | 1,024 elements | 161.2 | 158.7 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 181.1 | 175.4 | 1.03× faster |
| Array method: tolist | 3 elements | 112.7 | 108.3 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 78,941.3 | 74,311.9 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 149.6 | 139.9 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 149.6 | 139.9 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 149.6 | 139.9 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 149.6 | 139.9 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 67,336.6 | 62,912.4 | 1.07× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,666.9 | 10,869.1 | 1.07× faster |
| Array method: tobytes | 3 elements | 82.0 | 75.3 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 232.6 | 211.3 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,483.1 | 58,518.5 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,207.1 | 1,068.7 | 1.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 819.0 | 716.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 53,745.3 | 46,675.1 | 1.15× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,074.0 | 920.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 124.1 | 106.1 | 1.17× faster |
| Array method: tolist | 1,024 elements | 15,490.5 | 13,192.2 | 1.17× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 1,023.0 | 1.20× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.0 | 1,022.0 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 1,022.0 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.0 | 1,022.0 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.0 | 1,022.0 | 1.20× faster |
| atleast 1d | 3 elements | 175.2 | 145.7 | 1.20× faster |
| Array method: transpose | 3 elements | 173.7 | 144.2 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 849.4 | 699.5 | 1.21× faster |
| Arguments: fromiter count | 512 Python integers | 5,924.3 | 4,876.7 | 1.21× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,125.0 | 921.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,125.0 | 921.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,125.0 | 921.0 | 1.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,523.7 | 9,431.8 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,125.0 | 920.5 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,125.0 | 920.5 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,125.0 | 920.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 920.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 920.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 920.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,125.0 | 920.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 920.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 920.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 920.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 920.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 920.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 920.0 | 1.22× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,125.0 | 920.0 | 1.22× faster |
| nvarray | 1,024 elements | 173.6 | 141.6 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,419.0 | 1,154.7 | 1.23× faster |
| Array method: ravel | 1,024 elements | 93.3 | 75.5 | 1.24× faster |
| Array method: reshape | 1,024 elements | 143.9 | 116.2 | 1.24× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,127.0 | 904.4 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,022.5 | 818.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,023.0 | 818.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,023.0 | 818.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,023.0 | 818.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,023.0 | 818.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 1,023.0 | 818.0 | 1.25× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,278.5 | 1,022.0 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 169.5 | 134.9 | 1.26× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 971.5 | 1.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.0 | 971.5 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,795.5 | 6,955.0 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 699.5 | 549.7 | 1.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 2,865.0 | 2,250.0 | 1.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,608.5 | 2,046.0 | 1.27× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,176.0 | 921.0 | 1.28× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,176.0 | 920.0 | 1.28× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.0 | 920.0 | 1.28× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.5 | 920.0 | 1.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,273.5 | 2,557.0 | 1.28× faster |
| Output reuse: isfinite | 512 × 3, float64 | 409.7 | 319.8 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 5,115.0 | 3,989.0 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 920.0 | 716.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 920.5 | 716.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 921.0 | 716.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 921.0 | 716.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 921.0 | 716.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 921.0 | 716.0 | 1.29× faster |
| in-place floor divide | 3 elements | 898.0 | 698.0 | 1.29× faster |
| zeros | 3 elements | 114.7 | 89.1 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 869.5 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,125.0 | 869.5 | 1.29× faster |
| in-place mod | 1,024 elements | 2,194.0 | 1,695.0 | 1.29× faster |
| in-place power | 1,024 elements | 1,097.0 | 847.5 | 1.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 10,946.0 | 8,439.5 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,329.0 | 1,023.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,329.0 | 1,023.0 | 1.30× faster |
| Array method: tolist.rows | 3 × 3 float64 | 214.7 | 165.2 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.0 | 1,023.0 | 1.30× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,330.0 | 1,022.0 | 1.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 279.8 | 214.9 | 1.30× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,959.8 | 1,499.0 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,591.0 | 6,546.0 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,133.3 | 862.0 | 1.31× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,483.5 | 1,125.0 | 1.32× faster |
| Output reuse: isnan | 512 × 3, float64 | 409.7 | 309.8 | 1.32× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 921.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 921.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 818.0 | 614.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 818.0 | 614.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 818.0 | 614.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 818.0 | 614.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 818.0 | 614.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 818.0 | 614.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,022.0 | 767.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,022.0 | 767.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,022.0 | 767.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.5 | 921.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.5 | 921.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 920.5 | 1.33× faster |
| maximum | 1,024 elements | 399.0 | 299.3 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,228.0 | 921.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.0 | 921.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,864.0 | 2,148.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 920.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 920.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 920.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 920.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 920.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,227.0 | 920.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 920.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,227.0 | 920.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 920.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,227.0 | 920.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,227.0 | 920.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.0 | 920.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 920.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 920.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.0 | 920.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,227.0 | 920.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,432.0 | 1,073.5 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,228.0 | 920.5 | 1.33× faster |
| in-place power | 3 elements | 798.0 | 598.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,228.0 | 920.0 | 1.33× faster |
| nvarray | 3 elements | 114.4 | 85.0 | 1.35× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,380.5 | 1,023.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,760.0 | 2,045.0 | 1.35× faster |
| unique | 1,024 elements | 6,805.9 | 5,036.0 | 1.35× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 628.3 | 464.6 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,353.0 | 1,739.0 | 1.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 971.5 | 716.0 | 1.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 971.5 | 716.0 | 1.36× faster |
| minimum | 1,024 elements | 405.3 | 298.7 | 1.36× faster |
| round.decimals | 1,024 elements | 1,882.0 | 1,384.5 | 1.36× faster |
| Output reuse: isinf | 512 × 3, float64 | 409.7 | 299.8 | 1.37× faster |
| arange | 1,024 elements | 543.8 | 397.4 | 1.37× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,085.2 | 5,166.5 | 1.37× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 329.1 | 239.8 | 1.37× faster |
| hypot | 1,024 elements | 3,592.1 | 2,617.2 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 5,828.0 | 4,243.5 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 819.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 819.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,125.0 | 819.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 819.0 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 819.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 819.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 818.5 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 818.5 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,125.0 | 818.5 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 818.5 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 818.5 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 818.5 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 818.5 | 1.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,438.0 | 6,137.0 | 1.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 818.1 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 818.1 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 818.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 818.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,125.0 | 818.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 818.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 818.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 818.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 818.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 818.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,125.0 | 818.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,125.0 | 818.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,125.0 | 818.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,125.0 | 818.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,125.0 | 818.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,125.0 | 818.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,761.0 | 1,994.0 | 1.38× faster |
| Arguments: fromiter count | 8 Python integers | 498.7 | 359.8 | 1.39× faster |
| true divide | 1,024 elements | 419.8 | 302.8 | 1.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,592.0 | 6,187.5 | 1.39× faster |
| subtract | 1,024 elements | 401.2 | 288.4 | 1.39× faster |
| count nonzero | 1,024 elements | 432.0 | 310.3 | 1.39× faster |
| sign | 1,024 elements | 628.9 | 451.5 | 1.39× faster |
| random.seed | seed value | 1,135.4 | 814.1 | 1.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,864.0 | 2,046.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,863.0 | 2,045.0 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,074.0 | 767.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,148.0 | 1,534.0 | 1.40× faster |
| multiply | 1,024 elements | 401.0 | 286.2 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,432.0 | 1,022.0 | 1.40× faster |
| add | 1,024 elements | 397.4 | 283.1 | 1.40× faster |
| Output reuse: radians | 8 × 3, float64 | 294.8 | 209.9 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 869.5 | 1.41× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 869.5 | 1.41× faster |
| Output reuse: divmod | 8 × 3, float64 | 719.5 | 509.7 | 1.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.5 | 869.5 | 1.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.0 | 869.5 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,228.0 | 869.5 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,228.0 | 869.5 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,228.0 | 869.5 | 1.41× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,455.0 | 1,738.0 | 1.41× faster |
| empty | 1,024 elements | 137.5 | 97.3 | 1.41× faster |
| where(condition): 1d | 8 elements | 296.7 | 209.7 | 1.41× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,478.0 | 2,455.0 | 1.42× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,640.5 | 4,686.8 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,760.5 | 1,943.0 | 1.42× faster |
| Array method: reshape | 3 elements | 142.1 | 99.7 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 797.9 | 559.6 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,022.0 | 716.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,022.0 | 716.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,022.0 | 716.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,022.0 | 716.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,022.5 | 716.0 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 299.8 | 209.9 | 1.43× faster |
| in-place mod | 3 elements | 997.0 | 698.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,023.0 | 716.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,023.0 | 716.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,023.0 | 716.0 | 1.43× faster |
| zeros | 1,024 elements | 195.9 | 136.9 | 1.43× faster |
| Output reuse: square | 512 × 3, float64 | 429.7 | 299.8 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.0 | 819.0 | 1.44× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,176.0 | 819.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,176.0 | 818.5 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,176.0 | 818.5 | 1.44× faster |
| fromiter | 1,024 elements | 12,698.5 | 8,836.1 | 1.44× faster |
| Arguments: bincount weights | 8 elements | 359.0 | 249.8 | 1.44× faster |
| empty | 3 elements | 113.4 | 78.9 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,440.3 | 1,693.6 | 1.44× faster |
| Arguments: transpose axes | 8 × 3, float64 | 389.0 | 269.8 | 1.44× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,329.0 | 921.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,329.0 | 920.0 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,330.0 | 920.5 | 1.44× faster |
| atleast 1d | 1,024 elements | 177.2 | 122.1 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,272.0 | 2,250.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,272.0 | 2,250.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,637.0 | 1,125.0 | 1.46× faster |
| concatenate | 3 elements | 336.9 | 230.7 | 1.46× faster |
| Output reuse: subtract | 512 × 3, float64 | 569.6 | 389.7 | 1.46× faster |
| squeeze | 1 × 3 | 196.2 | 134.1 | 1.46× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,087.1 | 739.5 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,557.0 | 1,738.0 | 1.47× faster |
| Arguments: empty like shape | 8 × 3, float64 | 309.2 | 209.9 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,865.0 | 1,944.0 | 1.47× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 699.5 | 474.6 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 279.8 | 189.8 | 1.47× faster |
| 3D vector component-wise multiplication | pre-existing rows | 225.4 | 152.8 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,170.0 | 2,147.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,170.0 | 2,147.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,170.0 | 2,147.0 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,038.4 | 702.8 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,476.0 | 2,352.0 | 1.48× faster |
| sqrt | 1,024 elements | 497.5 | 336.6 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,478.0 | 2,353.0 | 1.48× faster |
| Output reuse: arctan | 8 × 3, float64 | 339.7 | 229.8 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,478.0 | 2,352.5 | 1.48× faster |
| divmod | 1,024 elements | 4,427.0 | 2,993.4 | 1.48× faster |
| Output reuse: signbit | 512 × 3, float64 | 369.8 | 249.9 | 1.48× faster |
| 2D vector component-wise multiplication | pre-existing rows | 224.9 | 151.9 | 1.48× faster |
| Array method: flatten | 3 elements | 153.5 | 103.6 | 1.48× faster |
| concatenate | 1,024 elements | 593.6 | 399.4 | 1.49× faster |
| Output reuse: add | 512 × 3, float64 | 579.6 | 389.7 | 1.49× faster |
| Output reuse: multiply | 512 × 3, float64 | 579.6 | 389.7 | 1.49× faster |
| Arguments: take clip | 512 × 3, float64 | 1,605.8 | 1,079.3 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 699.5 | 469.7 | 1.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 699.5 | 469.7 | 1.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,493.0 | 9,053.2 | 1.49× faster |
| flip | 1,024 elements | 410.4 | 275.3 | 1.49× faster |
| float64 | scalar 1,024 | 105.6 | 70.6 | 1.50× faster |
| logical xor | 1,024 elements | 773.3 | 516.8 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,277.1 | 2,858.1 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 819.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 819.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 819.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 819.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 819.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 920.0 | 614.0 | 1.50× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,073.9 | 3,386.1 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 818.5 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 818.5 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.0 | 818.5 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 920.5 | 614.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 920.5 | 614.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,228.0 | 819.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,228.0 | 819.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,228.0 | 819.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,228.0 | 819.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,228.0 | 819.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,228.0 | 819.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,228.0 | 819.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,455.0 | 1,637.0 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 359.8 | 239.9 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 818.1 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,227.0 | 818.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,375.0 | 2,250.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 818.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 818.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 818.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 818.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,227.0 | 818.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,227.0 | 818.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,227.0 | 818.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,227.0 | 818.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,227.0 | 818.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,148.0 | 1,432.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 921.0 | 614.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 921.0 | 614.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 921.0 | 614.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 921.0 | 614.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,197.0 | 798.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,222.5 | 2,148.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.0 | 818.5 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,228.0 | 818.5 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,227.5 | 818.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,228.0 | 818.1 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,228.0 | 818.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,228.0 | 818.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,228.0 | 818.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,228.0 | 818.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,228.0 | 818.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,228.0 | 818.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,228.0 | 818.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,228.0 | 818.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,228.0 | 818.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,228.0 | 818.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,228.0 | 818.0 | 1.50× faster |
| in-place bitwise or | 3 elements | 898.0 | 598.0 | 1.50× faster |
| in-place right shift | 3 elements | 898.0 | 598.0 | 1.50× faster |
| around.decimals | 1,024 elements | 1,817.9 | 1,209.8 | 1.50× faster |
| float64 | scalar 3 | 105.6 | 70.1 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,036.6 | 688.1 | 1.51× faster |
| Array method: ravel | 3 elements | 109.5 | 72.6 | 1.51× faster |
| copysign | 3 elements | 220.7 | 146.2 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,508.4 | 1,658.9 | 1.51× faster |
| isnan | 1,024 elements | 311.8 | 206.2 | 1.51× faster |
| isinf | 1,024 elements | 311.3 | 205.7 | 1.51× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,094.4 | 3,365.5 | 1.51× faster |
| bitwise or | 1,024 elements | 438.4 | 289.5 | 1.51× faster |
| integer less | 1,024 elements, int64 | 330.5 | 217.9 | 1.52× faster |
| Output reuse: arcsin | 8 × 3, float64 | 349.7 | 229.8 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,272.0 | 2,148.0 | 1.52× faster |
| power | 3 elements | 231.5 | 151.6 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 352.6 | 230.7 | 1.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,659.0 | 1,739.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,659.0 | 1,739.0 | 1.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,330.0 | 869.5 | 1.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,353.0 | 1,534.0 | 1.53× faster |
| array | 3 elements | 196.6 | 128.1 | 1.53× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,114.8 | 726.1 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,399.0 | 2,865.0 | 1.54× faster |
| Output reuse: abs | 512 × 3, float64 | 429.7 | 279.8 | 1.54× faster |
| Output reuse: floor | 512 × 3, float64 | 429.7 | 279.8 | 1.54× faster |
| Output reuse: ceil | 512 × 3, float64 | 429.7 | 279.8 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,397.0 | 2,863.0 | 1.54× faster |
| flip | 3 elements | 305.3 | 198.7 | 1.54× faster |
| pow | 3 elements | 233.1 | 151.7 | 1.54× faster |
| integer remainder | 1,024 elements, int64 | 1,357.0 | 883.0 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,046.0 | 1,330.0 | 1.54× faster |
| greater equal | 1,024 elements | 405.2 | 262.6 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,476.0 | 2,250.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,476.5 | 2,250.0 | 1.55× faster |
| Output reuse: log2 | 8 × 3, float64 | 339.8 | 219.9 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,738.5 | 1,125.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,738.5 | 1,125.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,739.0 | 1,125.0 | 1.55× faster |
| bincount | 3 elements | 220.7 | 142.7 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,318.4 | 1,499.0 | 1.55× faster |
| operator.divmod | 1,024 elements | 1,647.6 | 1,064.6 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,170.0 | 2,045.0 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,432.0 | 921.0 | 1.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,432.0 | 921.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,432.0 | 921.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,432.0 | 921.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,432.0 | 921.0 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,432.0 | 921.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,432.0 | 921.0 | 1.55× faster |
| Output reuse: log | 8 × 3, float64 | 349.7 | 224.9 | 1.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,432.5 | 921.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 4,297.0 | 2,762.0 | 1.56× faster |
| var | 3 elements | 4,203.9 | 2,701.4 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,432.5 | 920.5 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,432.0 | 920.0 | 1.56× faster |
| var | 1,024 elements | 4,936.2 | 3,169.8 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,990.0 | 2,557.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,272.0 | 2,096.5 | 1.56× faster |
| subtract | 3 elements | 210.9 | 135.1 | 1.56× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,092.0 | 8,386.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,278.5 | 818.5 | 1.56× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 359.0 | 229.8 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,278.5 | 818.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,279.0 | 818.0 | 1.56× faster |
| Arguments: take clip | 8 × 3, float64 | 688.2 | 439.7 | 1.57× faster |
| mod | 3 elements | 225.8 | 144.2 | 1.57× faster |
| integer mod | 1,024 elements, int64 | 1,396.4 | 890.6 | 1.57× faster |
| integer multiply | 1,024 elements, int64 | 541.3 | 345.2 | 1.57× faster |
| rad2deg | 3 elements | 195.0 | 124.3 | 1.57× faster |
| remainder | 3 elements | 223.6 | 142.5 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 346.0 | 220.5 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 341.0 | 217.3 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 329.8 | 209.9 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,125.0 | 716.0 | 1.57× faster |
| sqrt out | 512 elements | 450.0 | 286.4 | 1.57× faster |
| Output reuse: negative | 512 × 3, float64 | 439.7 | 279.8 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,374.0 | 2,147.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,376.0 | 2,148.0 | 1.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,251.0 | 1,432.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,375.0 | 2,147.0 | 1.57× faster |
| Output reuse: round | 512 × 3, float64 | 849.4 | 539.7 | 1.57× faster |
| degrees | 3 elements | 196.1 | 124.5 | 1.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 4,194.5 | 2,660.0 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,386.5 | 5,318.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,387.0 | 5,318.0 | 1.58× faster |
| deg2rad | 3 elements | 194.2 | 123.1 | 1.58× faster |
| radians | 3 elements | 194.8 | 123.4 | 1.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 3,069.0 | 1,944.0 | 1.58× faster |
| sin out | 8 elements | 306.8 | 194.3 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,841.0 | 6,853.0 | 1.58× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 972.0 | 614.0 | 1.58× faster |
| Output reuse: sign | 8 × 3, float64 | 284.8 | 179.8 | 1.58× faster |
| Array method: copy | 3 elements | 149.1 | 94.1 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,591.0 | 5,420.0 | 1.59× faster |
| iterable | 3 elements | 96.1 | 60.6 | 1.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,352.0 | 1,483.0 | 1.59× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 349.0 | 219.9 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 349.1 | 219.9 | 1.59× faster |
| square | 3 elements | 205.2 | 129.1 | 1.59× faster |
| greater | 1,024 elements | 354.1 | 222.7 | 1.59× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 7,161.0 | 4,501.0 | 1.59× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 429.7 | 269.8 | 1.59× faster |
| Output reuse: rint | 512 × 3, float64 | 429.7 | 269.8 | 1.59× faster |
| integer divmod | 1,024 elements, int64 | 1,668.2 | 1,045.2 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,488.5 | 5,318.0 | 1.60× faster |
| multiply | 3 elements | 215.6 | 134.9 | 1.60× faster |
| random.rand | 1,024 elements | 3,621.3 | 2,264.8 | 1.60× faster |
| less equal | 1,024 elements | 364.1 | 227.6 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,227.0 | 767.0 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,228.0 | 767.5 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,454.5 | 1,534.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,637.0 | 1,023.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,272.5 | 2,045.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,272.5 | 2,045.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,455.0 | 1,534.0 | 1.60× faster |
| Array method: all | 1,024 elements | 644.6 | 402.3 | 1.60× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,444.8 | 899.9 | 1.61× faster |
| take | 1,024 elements | 1,243.3 | 773.8 | 1.61× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,069.3 | 664.6 | 1.61× faster |
| equal | 1,024 elements | 360.5 | 224.0 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,186.7 | 736.5 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,489.0 | 5,267.0 | 1.61× faster |
| Output reuse: concatenate | 8 × 3, float64 | 499.7 | 309.8 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,148.0 | 1,330.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,149.0 | 1,330.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,239.0 | 1,384.8 | 1.62× faster |
| power | 1,024 elements | 6,175.9 | 3,817.9 | 1.62× faster |
| Arguments: empty like shape | 512 × 3, float64 | 339.8 | 209.9 | 1.62× faster |
| Output reuse: maximum | 512 × 3, float64 | 744.4 | 459.7 | 1.62× faster |
| remainder | 1,024 elements | 4,202.2 | 2,592.1 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,329.0 | 819.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,329.0 | 818.5 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,330.0 | 819.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,329.0 | 818.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.0 | 818.0 | 1.62× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,329.0 | 818.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,329.0 | 818.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,329.0 | 818.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,323.0 | 2,045.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,323.5 | 2,045.0 | 1.63× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,659.0 | 1,636.0 | 1.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,659.0 | 1,636.0 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,330.0 | 818.0 | 1.63× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.0 | 818.0 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,330.0 | 818.0 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,330.0 | 818.0 | 1.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,330.0 | 818.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,330.0 | 818.0 | 1.63× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,330.0 | 818.0 | 1.63× faster |
| less | 1,024 elements | 365.8 | 224.9 | 1.63× faster |
| Array method: flatten | 1,024 elements | 273.3 | 168.0 | 1.63× faster |
| add | 3 elements | 217.4 | 133.5 | 1.63× faster |
| arcsinh | 3 elements | 224.2 | 137.6 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,499.0 | 2,761.0 | 1.63× faster |
| where(condition): 2d | 8 × 2 | 450.1 | 276.2 | 1.63× faster |
| Output reuse: minimum | 512 × 3, float64 | 749.5 | 459.7 | 1.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,182.0 | 5,011.0 | 1.63× faster |
| pow | 1,024 elements | 6,188.9 | 3,789.8 | 1.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,506.0 | 1,534.0 | 1.63× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,683.0 | 2,251.0 | 1.64× faster |
| Output reuse: expm1 | 8 × 3, float64 | 359.8 | 219.9 | 1.64× faster |
| floor divide | 1,024 elements | 4,150.9 | 2,533.5 | 1.64× faster |
| mod | 1,024 elements | 4,195.8 | 2,557.6 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 639.5 | 389.8 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,272.0 | 1,994.0 | 1.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,352.0 | 1,432.0 | 1.64× faster |
| integer operator.less equal | 1,024 elements, int64 | 378.2 | 230.2 | 1.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,353.0 | 1,432.0 | 1.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,353.0 | 1,432.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,353.0 | 1,432.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,353.0 | 1,432.0 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,706.0 | 2,864.0 | 1.64× faster |
| Output reuse: sqrt | 8 × 3, float64 | 279.8 | 169.9 | 1.65× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 518.6 | 314.8 | 1.65× faster |
| Array method: copy | 1,024 elements | 281.6 | 170.8 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 377.4 | 228.8 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,375.0 | 2,045.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,636.0 | 6,443.0 | 1.65× faster |
| integer operator.less | 1,024 elements, int64 | 374.7 | 226.9 | 1.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,455.0 | 1,483.0 | 1.66× faster |
| divide | 1,024 elements | 478.2 | 288.7 | 1.66× faster |
| Output reuse: logical not | 512 × 3, float64 | 829.4 | 499.7 | 1.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 8,490.0 | 5,115.0 | 1.66× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,511.0 | 5,727.0 | 1.66× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,511.5 | 5,727.0 | 1.66× faster |
| rint | 3 elements | 203.7 | 122.6 | 1.66× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 698.1 | 419.7 | 1.66× faster |
| in-place left shift | 3 elements | 997.0 | 599.0 | 1.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,534.0 | 921.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 379.7 | 227.9 | 1.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,023.0 | 614.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,023.0 | 614.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,023.0 | 614.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,023.0 | 614.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,023.0 | 614.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,023.0 | 614.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,023.0 | 614.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,557.0 | 1,534.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,579.0 | 2,147.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,579.0 | 2,147.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,069.0 | 1,841.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 997.0 | 598.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 997.0 | 598.0 | 1.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 13,121.2 | 7,854.7 | 1.67× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,386.1 | 828.6 | 1.67× faster |
| not equal | 1,024 elements | 377.6 | 225.7 | 1.67× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,387.0 | 5,011.0 | 1.67× faster |
| Output reuse: log10 | 8 × 3, float64 | 384.7 | 229.8 | 1.67× faster |
| indices | 32 × 32 | 2,134.8 | 1,272.3 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,783.0 | 2,249.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,273.0 | 1,944.0 | 1.68× faster |
| right shift | 1,024 elements | 510.7 | 303.3 | 1.68× faster |
| Output reuse: take | 8 × 3, float64 | 959.4 | 569.6 | 1.68× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 454.7 | 269.8 | 1.69× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 539.6 | 319.8 | 1.69× faster |
| Output reuse: rint | 8 × 3, float64 | 269.9 | 159.9 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,761.5 | 1,636.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,762.0 | 1,636.0 | 1.69× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,381.0 | 818.0 | 1.69× faster |
| Output reuse: negative | 8 × 3, float64 | 279.8 | 164.9 | 1.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,718.6 | 1,012.7 | 1.70× faster |
| left shift | 1,024 elements | 455.0 | 268.0 | 1.70× faster |
| Output reuse: cos | 8 × 3, float64 | 339.8 | 199.9 | 1.70× faster |
| prod | 1,024 elements | 1,883.5 | 1,105.7 | 1.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 459.6 | 269.8 | 1.70× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 459.6 | 269.8 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,836.0 | 2,251.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,834.5 | 2,250.0 | 1.70× faster |
| fmin | 1,024 elements | 391.9 | 229.7 | 1.71× faster |
| normalize | 1,024 elements | 1,597.8 | 936.2 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,386.0 | 4,910.0 | 1.71× faster |
| Array method: astype | 3 elements | 189.6 | 111.0 | 1.71× faster |
| fmin.different | 1,024 elements | 401.4 | 234.8 | 1.71× faster |
| Output reuse: greater equal | 512 × 3, float64 | 529.7 | 309.8 | 1.71× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,741.8 | 2,773.1 | 1.71× faster |
| log2 | 3 elements | 203.7 | 119.1 | 1.71× faster |
| arcsinh | 1,024 elements | 5,889.7 | 3,439.6 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,455.0 | 1,433.0 | 1.71× faster |
| 3D vector addition | pre-existing rows | 225.5 | 131.6 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,227.0 | 716.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,228.0 | 716.5 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,196.5 | 698.0 | 1.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,455.0 | 1,432.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,455.0 | 1,432.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,455.0 | 1,432.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,681.0 | 2,147.0 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,197.0 | 698.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,197.0 | 698.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,197.0 | 698.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,228.0 | 716.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,228.0 | 716.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,228.0 | 716.0 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,812.0 | 1,637.0 | 1.72× faster |
| sqrt out | 8 elements | 281.3 | 163.7 | 1.72× faster |
| fmax | 3 elements | 229.7 | 133.6 | 1.72× faster |
| arctan | 1,024 elements | 3,093.3 | 1,798.9 | 1.72× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,537.0 | 2,638.2 | 1.72× faster |
| Arguments: astype dtype | 8 × 3, float64 | 249.3 | 144.9 | 1.72× faster |
| integer subtract | 1,024 elements, int64 | 415.5 | 241.4 | 1.72× faster |
| ndim | 1,024 elements | 138.1 | 80.1 | 1.72× faster |
| Arguments: astype dtype | 512 × 3, float64 | 603.4 | 349.8 | 1.72× faster |
| isfinite | 1,024 elements | 302.3 | 175.2 | 1.73× faster |
| bitwise and | 1,024 elements | 432.7 | 250.5 | 1.73× faster |
| fabs | 3 elements | 206.7 | 119.6 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,433.0 | 6,034.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 424.9 | 245.6 | 1.73× faster |
| integer operator.multiply | 1,024 elements, int64 | 561.0 | 324.2 | 1.73× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,604.0 | 2,660.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,330.0 | 767.5 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,659.0 | 1,534.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,659.0 | 1,534.0 | 1.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,660.0 | 1,534.0 | 1.73× faster |
| operator.xor | 1,024 elements | 425.1 | 244.8 | 1.74× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,690.2 | 2,123.5 | 1.74× faster |
| Output reuse: sinh | 8 × 3, float64 | 399.8 | 229.9 | 1.74× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 434.8 | 250.0 | 1.74× faster |
| fmax | 1,024 elements | 403.4 | 231.7 | 1.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 10,332.0 | 5,933.0 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,762.0 | 1,586.0 | 1.74× faster |
| Output reuse: equal | 512 × 3, float64 | 539.6 | 309.8 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 539.6 | 309.8 | 1.74× faster |
| Output reuse: less equal | 512 × 3, float64 | 539.6 | 309.8 | 1.74× faster |
| Arguments: tobytes order | 8 × 3, float64 | 279.2 | 159.9 | 1.75× faster |
| vecdot | 1,024 elements | 728.3 | 416.9 | 1.75× faster |
| logical or | 1,024 elements | 634.7 | 363.2 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,431.5 | 818.5 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,432.0 | 818.5 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,432.0 | 818.5 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,578.0 | 2,045.0 | 1.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,591.0 | 4,910.0 | 1.75× faster |
| floor divide | 3 elements | 223.1 | 127.5 | 1.75× faster |
| Output reuse: abs | 8 × 3, float64 | 279.8 | 159.9 | 1.75× faster |
| Output reuse: floor | 8 × 3, float64 | 279.8 | 159.9 | 1.75× faster |
| Output reuse: ceil | 8 × 3, float64 | 279.8 | 159.9 | 1.75× faster |
| Output reuse: isnan | 8 × 3, float64 | 279.8 | 159.9 | 1.75× faster |
| Output reuse: signbit | 8 × 3, float64 | 279.8 | 159.9 | 1.75× faster |
| Output reuse: invert | 8 × 3, int64 | 279.8 | 159.9 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,432.0 | 818.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,432.0 | 818.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,432.0 | 818.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,432.0 | 818.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,432.0 | 818.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,432.0 | 818.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,432.0 | 818.0 | 1.75× faster |
| 3D vector subtraction | pre-existing rows | 231.2 | 132.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,433.0 | 818.0 | 1.75× faster |
| operator.left shift | 1,024 elements | 462.0 | 263.6 | 1.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 718.1 | 409.7 | 1.75× faster |
| log | 1,024 elements | 3,267.4 | 1,864.0 | 1.75× faster |
| Output reuse: greater | 512 × 3, float64 | 534.6 | 304.8 | 1.75× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 508.6 | 289.8 | 1.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,796.0 | 5,011.0 | 1.76× faster |
| Output reuse: tan | 8 × 3, float64 | 359.7 | 204.9 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,994.0 | 5,121.6 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,966.0 | 1,687.5 | 1.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,642.5 | 4,910.0 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 393.9 | 223.5 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 6,854.0 | 3,887.0 | 1.76× faster |
| Output reuse: log | 512 × 3, float64 | 4,971.6 | 2,818.1 | 1.76× faster |
| integer operator.not equal | 1,024 elements, int64 | 400.2 | 226.8 | 1.76× faster |
| ceil | 1,024 elements | 327.1 | 185.1 | 1.77× faster |
| 2D vector subtraction | pre-existing rows | 228.7 | 129.4 | 1.77× faster |
| 2D vector addition | pre-existing rows | 233.5 | 132.1 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 394.2 | 223.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,352.5 | 1,330.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,353.0 | 1,330.0 | 1.77× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,353.0 | 1,330.0 | 1.77× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,288.3 | 3,547.6 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 797.9 | 449.7 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,911.0 | 2,762.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,017.5 | 6,750.0 | 1.78× faster |
| Output reuse: isfinite | 8 × 3, float64 | 284.9 | 159.9 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,698.0 | 2,074.9 | 1.78× faster |
| Array method: min | 1,024 elements | 403.9 | 226.6 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,557.0 | 1,432.5 | 1.78× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,557.0 | 1,432.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,557.0 | 1,432.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,557.0 | 1,432.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,557.0 | 1,432.0 | 1.79× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 10,230.0 | 5,729.0 | 1.79× faster |
| fromiter | 3 elements | 368.4 | 206.0 | 1.79× faster |
| operator.right shift | 1,024 elements | 502.0 | 280.5 | 1.79× faster |
| integer greater | 1,024 elements, int64 | 393.8 | 220.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,796.0 | 4,909.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,819.0 | 5,472.0 | 1.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 199.9 | 111.3 | 1.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,761.0 | 1,534.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,761.0 | 1,534.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 359.8 | 199.9 | 1.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,761.5 | 1,534.0 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,761.5 | 1,534.0 | 1.80× faster |
| Output reuse: right shift | 8 × 3, int64 | 449.7 | 249.8 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,762.0 | 1,534.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,762.0 | 1,534.0 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,795.5 | 997.0 | 1.80× faster |
| Arguments: transpose axes | 512 × 3, float64 | 468.7 | 259.9 | 1.80× faster |
| log2 | 1,024 elements | 3,395.1 | 1,881.5 | 1.80× faster |
| floor | 1,024 elements | 337.2 | 186.8 | 1.81× faster |
| integer operator.greater equal | 1,024 elements, int64 | 403.3 | 223.3 | 1.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,864.0 | 1,585.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,805.0 | 2,659.0 | 1.81× faster |
| Arguments: bincount weights | 512 elements | 957.5 | 529.6 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,176.5 | 5,625.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,660.0 | 6,443.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,819.0 | 5,420.0 | 1.81× faster |
| Output reuse: positive | 8 × 3, float64 | 289.8 | 159.9 | 1.81× faster |
| Output reuse: trunc | 8 × 3, float64 | 289.8 | 159.9 | 1.81× faster |
| Output reuse: isinf | 8 × 3, float64 | 289.8 | 159.9 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,967.0 | 1,637.0 | 1.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,966.0 | 1,636.0 | 1.81× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,483.5 | 818.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,967.0 | 1,636.0 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,103.0 | 5,012.0 | 1.82× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,227.5 | 5,625.0 | 1.82× faster |
| iterable | 1,024 elements | 111.1 | 61.1 | 1.82× faster |
| signbit | 1,024 elements | 296.8 | 163.2 | 1.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,608.0 | 1,432.0 | 1.82× faster |
| exp | 3 elements | 209.7 | 115.1 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,512.0 | 5,216.0 | 1.82× faster |
| logical xor | 3 elements | 210.3 | 115.2 | 1.83× faster |
| ndim | 3 elements | 137.1 | 75.1 | 1.83× faster |
| size | 1,024 elements | 171.2 | 93.6 | 1.83× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 548.5 | 299.8 | 1.83× faster |
| Array method: astype | 1,024 elements | 444.8 | 243.1 | 1.83× faster |
| integer operator.add | 1,024 elements, int64 | 430.8 | 235.3 | 1.83× faster |
| divide | 3 elements | 209.3 | 114.3 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,125.5 | 614.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,125.5 | 614.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,812.5 | 1,534.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,813.0 | 1,534.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,126.0 | 614.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,126.0 | 614.0 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,330.0 | 5,625.0 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,205.0 | 5,012.0 | 1.84× faster |
| atleast 2d | 3 elements | 322.3 | 175.2 | 1.84× faster |
| Output reuse: left shift | 8 × 3, int64 | 459.7 | 249.8 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,580.0 | 1,944.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,806.0 | 2,607.5 | 1.84× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,227.0 | 665.0 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 479.7 | 259.9 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,455.0 | 1,330.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,911.0 | 2,660.0 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 738.1 | 399.7 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,352.0 | 6,137.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,785.0 | 2,046.0 | 1.85× faster |
| ceil | 3 elements | 197.9 | 106.9 | 1.85× faster |
| square | 1,024 elements | 343.9 | 185.7 | 1.85× faster |
| arcsin | 1,024 elements | 3,791.0 | 2,045.7 | 1.85× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,329.0 | 716.0 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,329.5 | 716.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,659.0 | 1,432.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,659.0 | 1,432.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,659.0 | 1,432.0 | 1.86× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,659.0 | 1,432.0 | 1.86× faster |
| arctan2 | 3 elements | 229.9 | 123.8 | 1.86× faster |
| Output reuse: vecdot | 8 × 3, float64 | 519.7 | 279.8 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,660.0 | 1,432.0 | 1.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,660.0 | 1,432.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,660.0 | 1,432.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,330.0 | 716.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,330.0 | 716.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,074.5 | 5,420.5 | 1.86× faster |
| true divide | 3 elements | 213.8 | 115.0 | 1.86× faster |
| unique: return counts | 512 elements | 6,259.3 | 3,364.8 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,761.5 | 1,483.0 | 1.86× faster |
| Output reuse: fmax | 512 × 3, float64 | 744.5 | 399.7 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 166.2 | 89.1 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,863.5 | 1,534.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,863.5 | 1,534.0 | 1.87× faster |
| Output reuse: clip | 512 × 3, float64 | 1,609.0 | 859.4 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,816.9 | 3,637.6 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,068.0 | 1,637.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,067.0 | 1,636.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,069.0 | 1,637.0 | 1.87× faster |
| Output reuse: fabs | 8 × 3, float64 | 299.8 | 159.9 | 1.87× faster |
| frombuffer.writable | 3 elements | 165.2 | 88.1 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 749.5 | 399.7 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,068.0 | 1,636.0 | 1.88× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,094.3 | 583.0 | 1.88× faster |
| atleast 2d | 1,024 elements | 330.8 | 176.2 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,614.0 | 5,114.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,614.0 | 5,114.0 | 1.88× faster |
| Output reuse: remainder | 8 × 3, float64 | 469.7 | 249.8 | 1.88× faster |
| arange | 3 elements | 238.4 | 126.6 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 753.0 | 399.8 | 1.88× faster |
| Output reuse: trunc | 512 × 3, float64 | 509.7 | 269.8 | 1.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,478.0 | 1,841.0 | 1.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,478.0 | 1,841.0 | 1.89× faster |
| Array method: max | 1,024 elements | 396.4 | 209.8 | 1.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,710.0 | 1,432.0 | 1.89× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,710.5 | 1,432.0 | 1.89× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,710.5 | 1,432.0 | 1.89× faster |
| trunc | 1,024 elements | 393.4 | 207.7 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,681.0 | 1,943.0 | 1.89× faster |
| Output reuse: sin | 8 × 3, float64 | 359.8 | 189.9 | 1.89× faster |
| expm1 | 3 elements | 227.7 | 120.1 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 589.6 | 309.7 | 1.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,295.0 | 2,249.0 | 1.91× faster |
| integer power | 1,024 elements, int64 | 1,230.3 | 643.7 | 1.91× faster |
| integer true divide | 1,024 elements, int64 | 1,009.2 | 527.6 | 1.91× faster |
| empty like | 3 elements | 178.2 | 93.1 | 1.91× faster |
| linalg.norm | 1,024 elements | 1,017.8 | 531.1 | 1.92× faster |
| logical and | 1,024 elements | 691.4 | 360.2 | 1.92× faster |
| maximum | 3 elements | 212.6 | 110.7 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,732.0 | 1,943.0 | 1.92× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,023.0 | 5,216.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,557.0 | 1,329.0 | 1.92× faster |
| Output reuse: invert | 512 × 3, int64 | 519.6 | 269.8 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,761.0 | 1,432.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,761.0 | 1,432.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,761.0 | 1,432.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,761.0 | 1,432.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,761.0 | 1,432.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,761.0 | 1,432.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,761.0 | 1,432.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,761.5 | 1,432.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,762.0 | 1,432.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,762.0 | 1,432.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,762.0 | 1,432.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,762.0 | 1,432.0 | 1.93× faster |
| Output reuse: left shift | 512 × 3, int64 | 694.6 | 359.7 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,864.0 | 1,483.0 | 1.93× faster |
| isscalar | 3 elements | 469.5 | 242.8 | 1.93× faster |
| integer less equal | 3 elements, int64 | 201.9 | 104.4 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,068.0 | 1,585.0 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 1,240.7 | 640.9 | 1.94× faster |
| bincount | 1,024 elements | 1,066.1 | 550.6 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,170.0 | 1,637.0 | 1.94× faster |
| integer not equal | 1,024 elements, int64 | 423.3 | 218.5 | 1.94× faster |
| integer divmod | 3 elements, int64 | 481.0 | 248.2 | 1.94× faster |
| random.uniform | 1,024 elements | 4,542.6 | 2,343.5 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,171.5 | 1,636.0 | 1.94× faster |
| greater equal | 3 elements | 219.1 | 113.0 | 1.94× faster |
| rint | 1,024 elements | 350.4 | 180.7 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,921.0 | 5,114.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,921.0 | 5,113.0 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,705.0 | 7,057.0 | 1.94× faster |
| Output reuse: right shift | 512 × 3, int64 | 699.5 | 359.7 | 1.94× faster |
| hypot | 3 elements | 207.9 | 106.9 | 1.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 11,148.0 | 5,727.0 | 1.95× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 478.1 | 245.3 | 1.95× faster |
| minimum | 3 elements | 220.1 | 112.8 | 1.95× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,954.8 | 999.3 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,282.7 | 655.6 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 321.3 | 164.2 | 1.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 941.0 | 480.6 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,023.0 | 521.7 | 1.96× faster |
| bitwise invert | 3 elements | 193.4 | 98.6 | 1.96× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,006.0 | 3,058.0 | 1.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,237.0 | 3,169.5 | 1.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,275.8 | 3,187.9 | 1.97× faster |
| integer divide | 1,024 elements, int64 | 1,038.1 | 527.1 | 1.97× faster |
| integer power | 3 elements, int64 | 206.9 | 105.0 | 1.97× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 374.8 | 189.8 | 1.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,598.9 | 809.4 | 1.98× faster |
| right shift | 3 elements | 211.9 | 107.0 | 1.98× faster |
| negative | 1,024 elements | 342.4 | 172.8 | 1.98× faster |
| bitwise or | 3 elements | 216.2 | 109.1 | 1.98× faster |
| expm1 | 1,024 elements | 3,348.5 | 1,688.8 | 1.98× faster |
| integer add | 1,024 elements, int64 | 418.2 | 210.8 | 1.98× faster |
| integer greater equal | 3 elements, int64 | 212.7 | 107.1 | 1.99× faster |
| integer pow | 3 elements, int64 | 209.0 | 105.1 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 207.3 | 104.2 | 1.99× faster |
| integer equal | 3 elements, int64 | 211.2 | 106.1 | 1.99× faster |
| integer less | 3 elements, int64 | 213.4 | 107.0 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,358.5 | 9,205.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 202.7 | 101.6 | 2.00× faster |
| floor | 3 elements | 196.7 | 98.5 | 2.00× faster |
| diagonal | 1 × 3 | 455.0 | 227.7 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,227.0 | 614.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,249.0 | 1,125.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,227.5 | 614.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,863.0 | 1,432.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,863.0 | 1,432.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,067.0 | 1,534.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,477.0 | 1,739.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,295.0 | 2,148.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,841.0 | 5,421.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,090.0 | 2,045.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,659.0 | 1,329.5 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,864.0 | 1,432.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,864.0 | 1,432.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,864.0 | 1,432.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,864.0 | 1,432.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,762.0 | 1,381.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,432.0 | 716.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,432.0 | 716.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,228.0 | 614.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,228.0 | 614.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,660.0 | 1,330.0 | 2.00× faster |
| absolute | 1,024 elements | 342.4 | 171.2 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,636.5 | 5,318.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,477.0 | 1,738.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,659.0 | 1,329.0 | 2.00× faster |
| fmin | 3 elements | 264.3 | 132.1 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,842.0 | 920.5 | 2.00× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,243.9 | 621.6 | 2.00× faster |
| integer not equal | 3 elements, int64 | 214.6 | 107.2 | 2.00× faster |
| arctan | 3 elements | 205.2 | 102.1 | 2.01× faster |
| logical and | 3 elements | 219.8 | 109.3 | 2.01× faster |
| trunc | 3 elements | 233.7 | 116.1 | 2.01× faster |
| integer greater | 3 elements, int64 | 213.2 | 105.9 | 2.01× faster |
| equal | 3 elements | 215.8 | 107.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,534.5 | 5,216.0 | 2.02× faster |
| left shift | 3 elements | 212.8 | 105.3 | 2.02× faster |
| isscalar | 1,024 elements | 458.5 | 226.7 | 2.02× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 26,852.6 | 13,275.5 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,141.5 | 2,045.5 | 2.02× faster |
| log | 3 elements | 203.7 | 100.6 | 2.02× faster |
| Output reuse: add | 8 × 3, float64 | 404.8 | 199.8 | 2.03× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,276.6 | 629.6 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,413.6 | 1,678.9 | 2.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,069.0 | 5,932.0 | 2.03× faster |
| bitwise and | 3 elements | 218.4 | 107.2 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,421.0 | 2,660.0 | 2.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,637.0 | 5,216.0 | 2.04× faster |
| greater | 3 elements | 211.2 | 103.4 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,614.0 | 4,705.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,614.0 | 4,705.0 | 2.04× faster |
| integer operator.subtract | 1,024 elements, int64 | 487.2 | 238.4 | 2.04× faster |
| tan | 3 elements | 198.5 | 97.1 | 2.04× faster |
| isnan | 3 elements | 205.7 | 100.6 | 2.04× faster |
| bitwise not | 3 elements | 192.8 | 94.2 | 2.05× faster |
| integer add | 3 elements, int64 | 204.1 | 99.7 | 2.05× faster |
| bitwise xor | 3 elements | 205.2 | 100.2 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,193.0 | 2,045.0 | 2.05× faster |
| integer mod | 3 elements, int64 | 203.3 | 99.1 | 2.05× faster |
| less | 3 elements | 220.2 | 107.3 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,356.4 | 659.5 | 2.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,943.5 | 5,318.0 | 2.06× faster |
| signbit | 3 elements | 203.2 | 98.6 | 2.06× faster |
| logical not | 1,024 elements | 607.4 | 294.7 | 2.06× faster |
| not equal | 3 elements | 222.2 | 107.8 | 2.06× faster |
| sin | 3 elements | 200.2 | 97.0 | 2.06× faster |
| integer remainder | 3 elements, int64 | 210.8 | 102.1 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,170.0 | 1,534.0 | 2.07× faster |
| Output reuse: power | 512 × 3, float64 | 8,984.0 | 4,347.1 | 2.07× faster |
| less equal | 3 elements | 220.9 | 106.8 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,966.0 | 1,432.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,966.0 | 1,432.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,966.0 | 1,432.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,762.0 | 1,330.0 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 226.4 | 109.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,761.0 | 1,329.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,761.0 | 1,329.0 | 2.08× faster |
| cos | 3 elements | 200.2 | 96.3 | 2.08× faster |
| isinf | 3 elements | 208.2 | 100.1 | 2.08× faster |
| isfinite | 3 elements | 207.2 | 99.6 | 2.08× faster |
| 3D vector component-wise division | pre-existing rows | 228.7 | 109.8 | 2.08× faster |
| exp | 1,024 elements | 3,072.2 | 1,473.6 | 2.08× faster |
| log1p | 1,024 elements | 4,399.1 | 2,108.7 | 2.09× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 961.4 | 460.2 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,353.0 | 1,125.0 | 2.09× faster |
| Output reuse: hypot | 8 × 3, float64 | 449.7 | 214.9 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,148.0 | 1,023.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,148.0 | 1,023.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,148.0 | 1,023.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,148.0 | 1,022.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,534.5 | 5,012.0 | 2.10× faster |
| abs | 3 elements | 195.7 | 93.1 | 2.10× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,906.0 | 13,265.2 | 2.10× faster |
| Output reuse: take | 512 × 3, float64 | 1,808.8 | 859.4 | 2.10× faster |
| Output reuse: subtract | 8 × 3, float64 | 399.7 | 189.9 | 2.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 399.7 | 189.9 | 2.10× faster |
| Output reuse: divide | 8 × 3, float64 | 399.7 | 189.9 | 2.10× faster |
| Output reuse: fmax | 8 × 3, float64 | 399.8 | 189.9 | 2.11× faster |
| integer negative | 1,024 elements, int64 | 357.6 | 169.8 | 2.11× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 379.0 | 179.9 | 2.11× faster |
| integer multiply | 3 elements, int64 | 210.1 | 99.7 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,943.0 | 920.0 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,785.0 | 6,035.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,709.5 | 1,278.5 | 2.12× faster |
| Output reuse: power | 8 × 3, float64 | 529.6 | 249.8 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,477.5 | 1,636.5 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,477.0 | 1,636.0 | 2.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,477.0 | 1,636.0 | 2.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,739.0 | 818.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,243.5 | 1,994.0 | 2.13× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.7 | 189.9 | 2.13× faster |
| Output reuse: minimum | 8 × 3, float64 | 404.7 | 189.8 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,273.0 | 1,534.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,273.0 | 1,534.0 | 2.13× faster |
| sign | 3 elements | 198.9 | 93.2 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,949.0 | 4,193.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,403.0 | 1,125.0 | 2.14× faster |
| operator.floordiv | 3 elements | 221.3 | 103.6 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,996.6 | 2,338.4 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,170.5 | 1,483.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,944.0 | 5,114.0 | 2.14× faster |
| integer subtract | 3 elements, int64 | 211.9 | 99.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 258.7 | 120.8 | 2.14× faster |
| copy | 1,024 elements | 434.5 | 202.7 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,534.0 | 4,909.5 | 2.15× faster |
| integer operator.less | 3 elements, int64 | 236.9 | 110.4 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,535.0 | 4,909.0 | 2.15× faster |
| integer operator.equal | 3 elements, int64 | 232.2 | 108.1 | 2.15× faster |
| integer minimum | 3 elements, int64 | 214.9 | 99.9 | 2.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,199.0 | 1,022.0 | 2.15× faster |
| integer maximum | 3 elements, int64 | 215.5 | 100.1 | 2.15× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.9 | 189.9 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,863.0 | 1,329.5 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,591.5 | 3,989.0 | 2.15× faster |
| Output reuse: tan | 512 × 3, float64 | 5,821.1 | 2,698.2 | 2.16× faster |
| positive | 3 elements | 196.4 | 91.0 | 2.16× faster |
| integer operator.bitwise or | 3 elements, int64 | 227.7 | 105.5 | 2.16× faster |
| Output reuse: maximum | 8 × 3, float64 | 409.7 | 189.8 | 2.16× faster |
| Output reuse: round | 8 × 3, float64 | 669.5 | 309.8 | 2.16× faster |
| invert | 3 elements | 194.4 | 89.8 | 2.16× faster |
| integer operator.greater equal | 3 elements, int64 | 241.0 | 111.3 | 2.17× faster |
| frombuffer | 3 elements | 189.7 | 87.6 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,642.0 | 3,989.0 | 2.17× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,966.0 | 5,523.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,658.5 | 1,227.0 | 2.17× faster |
| integer operator.greater | 3 elements, int64 | 240.6 | 110.9 | 2.17× faster |
| sum method: out | 8 × 4 × 3, float64 | 910.3 | 419.3 | 2.17× faster |
| fmin.different | 3 elements | 211.2 | 97.1 | 2.18× faster |
| integer operator.less equal | 3 elements, int64 | 239.6 | 110.1 | 2.18× faster |
| frombuffer | 1,024 elements | 190.7 | 87.6 | 2.18× faster |
| diagonal | 32 × 32 | 473.0 | 217.2 | 2.18× faster |
| sinh | 3 elements | 250.8 | 115.1 | 2.18× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 413.9 | 189.8 | 2.18× faster |
| integer operator.remainder | 3 elements, int64 | 227.7 | 104.4 | 2.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,455.0 | 1,125.0 | 2.18× faster |
| logical not | 3 elements | 198.5 | 90.9 | 2.18× faster |
| arccos | 3 elements | 199.9 | 91.3 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,199.0 | 5,114.0 | 2.19× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,082.2 | 13,275.5 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,534.0 | 4,807.0 | 2.19× faster |
| copysign | 1,024 elements | 672.7 | 306.8 | 2.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 1,023.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 1,023.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,250.0 | 1,023.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,250.0 | 1,023.0 | 2.20× faster |
| integer operator.bitwise and | 3 elements, int64 | 236.9 | 107.7 | 2.20× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,261.2 | 13,285.7 | 2.20× faster |
| Output reuse: exp | 512 × 3, float64 | 4,636.8 | 2,103.6 | 2.20× faster |
| empty like | 1,024 elements | 203.2 | 92.1 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,709.5 | 1,227.0 | 2.21× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,710.5 | 1,227.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,294.5 | 1,943.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,295.0 | 1,943.0 | 2.21× faster |
| operator.xor | 3 elements | 229.7 | 103.9 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,170.0 | 1,432.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,170.0 | 1,432.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,171.0 | 1,432.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,170.0 | 1,431.0 | 2.22× faster |
| tan | 1,024 elements | 3,998.7 | 1,804.5 | 2.22× faster |
| Array method: prod | 3 elements | 403.4 | 181.7 | 2.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 399.7 | 179.9 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,045.0 | 920.0 | 2.22× faster |
| 2D vector negation | pre-existing rows | 203.4 | 91.5 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,046.0 | 920.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,046.0 | 920.0 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,046.0 | 920.0 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,665.0 | 8,387.0 | 2.23× faster |
| integer absolute | 3 elements, int64 | 194.3 | 87.2 | 2.23× faster |
| operator.divmod | 3 elements | 561.9 | 252.1 | 2.23× faster |
| copy | 3 elements | 287.3 | 128.6 | 2.23× faster |
| integer abs | 3 elements, int64 | 196.0 | 87.7 | 2.23× faster |
| integer operator.negative | 1,024 elements, int64 | 384.5 | 172.0 | 2.24× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,944.0 | 869.5 | 2.24× faster |
| integer operator.multiply | 3 elements, int64 | 228.5 | 102.2 | 2.24× faster |
| interp.periodic | 1,024 elements | 21,054.7 | 9,415.4 | 2.24× faster |
| integer abs | 1,024 elements, int64 | 383.1 | 171.2 | 2.24× faster |
| operator.right shift | 3 elements | 233.6 | 104.1 | 2.24× faster |
| integer operator.absolute | 1,024 elements, int64 | 414.3 | 184.4 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,842.0 | 819.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,301.0 | 1,023.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,761.0 | 1,227.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,761.0 | 1,227.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,841.0 | 818.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,841.0 | 818.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,841.0 | 818.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,841.0 | 818.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,841.1 | 818.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,842.0 | 818.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,682.0 | 5,625.0 | 2.25× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,393.7 | 1,059.3 | 2.26× faster |
| integer absolute | 1,024 elements, int64 | 385.5 | 170.4 | 2.26× faster |
| integer positive | 1,024 elements, int64 | 392.4 | 173.4 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,478.0 | 1,534.5 | 2.27× faster |
| bool | scalar 1,024 | 164.7 | 72.6 | 2.27× faster |
| integer negative | 3 elements, int64 | 206.3 | 90.9 | 2.27× faster |
| result type | 1,024 elements | 140.3 | 61.8 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,557.0 | 1,125.0 | 2.27× faster |
| 2D vector absolute value | pre-existing rows | 192.3 | 84.6 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,558.0 | 1,125.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,557.0 | 1,124.5 | 2.27× faster |
| absolute | 3 elements | 189.7 | 83.4 | 2.27× faster |
| column stack | 1,024 elements | 1,560.1 | 685.2 | 2.28× faster |
| sqrt | 3 elements | 192.2 | 84.4 | 2.28× faster |
| Output reuse: greater equal | 8 × 3, float64 | 409.7 | 179.9 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,192.0 | 1,840.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,732.0 | 1,636.0 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,272.0 | 1,432.0 | 2.28× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,182.0 | 7,517.5 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,273.0 | 1,432.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,273.0 | 1,432.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,273.0 | 1,432.0 | 2.29× faster |
| integer positive | 3 elements, int64 | 206.5 | 90.3 | 2.29× faster |
| abs | 1,024 elements | 368.4 | 161.0 | 2.29× faster |
| log1p | 3 elements | 239.7 | 104.6 | 2.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,994.5 | 869.5 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,170.0 | 1,380.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,353.0 | 1,023.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,352.0 | 1,022.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,352.0 | 1,022.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,351.5 | 1,022.0 | 2.30× faster |
| negative | 3 elements | 196.2 | 85.2 | 2.30× faster |
| 3D vector absolute value | pre-existing rows | 195.8 | 85.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,068.0 | 1,330.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,068.0 | 1,329.0 | 2.31× faster |
| arccos | 1,024 elements | 3,763.4 | 1,628.3 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,783.0 | 1,636.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,783.0 | 1,636.0 | 2.31× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,892.0 | 818.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,892.0 | 818.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,892.0 | 818.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,892.0 | 818.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,000.0 | 3,887.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,001.0 | 3,886.0 | 2.32× faster |
| arcsin | 3 elements | 243.8 | 105.1 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,324.0 | 1,432.0 | 2.32× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,408.7 | 4,047.3 | 2.32× faster |
| Arguments: reshape copy | 512 × 3, float64 | 907.6 | 389.8 | 2.33× faster |
| log10 | 3 elements | 247.3 | 106.1 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,148.0 | 921.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,148.0 | 921.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,864.0 | 1,228.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,863.0 | 1,227.5 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,591.0 | 3,682.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,294.5 | 1,840.0 | 2.33× faster |
| Output reuse: less | 8 × 3, float64 | 409.7 | 174.8 | 2.34× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,403.0 | 1,023.0 | 2.35× faster |
| bitwise invert | 1,024 elements | 381.1 | 162.2 | 2.35× faster |
| integer operator.add | 3 elements, int64 | 236.9 | 100.8 | 2.35× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,046.0 | 869.5 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,045.0 | 869.0 | 2.35× faster |
| integer operator.subtract | 3 elements, int64 | 223.6 | 95.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,375.0 | 1,431.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,040.0 | 5,523.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,694.0 | 3,682.0 | 2.36× faster |
| operator.left shift | 3 elements | 234.3 | 99.2 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,659.0 | 1,125.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,659.0 | 1,125.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,659.0 | 1,125.0 | 2.36× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,659.0 | 1,125.0 | 2.36× faster |
| Output reuse: stack | 512 × 3, float64 | 4,771.8 | 2,018.7 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,660.0 | 1,125.0 | 2.36× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 992.1 | 419.4 | 2.37× faster |
| Array method: max | 3 elements | 310.6 | 131.3 | 2.37× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,769.8 | 746.8 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,943.0 | 819.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,943.0 | 819.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,943.0 | 818.5 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,943.0 | 818.5 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,943.0 | 818.5 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,942.0 | 818.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,942.5 | 818.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,942.5 | 818.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,942.5 | 818.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,943.0 | 818.1 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,943.0 | 818.1 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,944.0 | 818.5 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,943.0 | 818.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,943.0 | 818.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,943.0 | 818.0 | 2.38× faster |
| bitwise not | 1,024 elements | 391.0 | 164.6 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,943.5 | 818.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,943.5 | 818.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,944.0 | 818.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,944.0 | 818.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,944.0 | 818.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,944.0 | 818.0 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,557.0 | 1,074.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,169.5 | 1,329.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,171.0 | 1,329.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,171.0 | 1,329.0 | 2.39× faster |
| count nonzero | 3 elements | 190.2 | 79.6 | 2.39× faster |
| invert | 1,024 elements | 394.3 | 165.0 | 2.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,926.5 | 7,057.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,454.0 | 1,023.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,455.0 | 1,023.0 | 2.40× faster |
| 3D vector unary plus | pre-existing rows | 207.9 | 86.6 | 2.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,709.5 | 1,125.0 | 2.41× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,597.5 | 2,738.1 | 2.41× faster |
| size | 3 elements | 190.7 | 79.1 | 2.41× faster |
| Output reuse: equal | 8 × 3, float64 | 409.7 | 169.9 | 2.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 409.7 | 169.9 | 2.41× faster |
| Output reuse: less equal | 8 × 3, float64 | 409.7 | 169.9 | 2.41× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,319.0 | 5,932.0 | 2.41× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,351.4 | 559.7 | 2.41× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,376.4 | 569.6 | 2.42× faster |
| integer operator.negative | 3 elements, int64 | 220.4 | 91.2 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,148.0 | 4,603.0 | 2.42× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 678.2 | 279.8 | 2.42× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 254.2 | 104.8 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,470.5 | 2,250.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,944.0 | 4,500.0 | 2.43× faster |
| 2D vector addition | indexed row, tuple as left operand | 471.4 | 193.7 | 2.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,994.5 | 819.0 | 2.44× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,696.2 | 2,338.4 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,842.0 | 4,449.0 | 2.44× faster |
| 2D vector unary plus | pre-existing rows | 203.5 | 83.5 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,994.0 | 818.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,994.0 | 818.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,994.0 | 818.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,994.5 | 818.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,994.5 | 818.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,994.5 | 818.0 | 2.44× faster |
| integer operator.not equal | 3 elements, int64 | 242.8 | 99.5 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,127.8 | 869.5 | 2.45× faster |
| Array method: min | 3 elements | 315.4 | 128.6 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,760.0 | 1,125.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,761.0 | 1,125.0 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,761.0 | 1,125.0 | 2.45× faster |
| vstack | 1,024 elements | 1,405.5 | 572.1 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 225.9 | 91.7 | 2.46× faster |
| Output reuse: greater | 8 × 3, float64 | 419.7 | 169.9 | 2.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,340.0 | 2,556.0 | 2.48× faster |
| integer operator.positive | 1,024 elements, int64 | 426.2 | 171.8 | 2.48× faster |
| Output reuse: copysign | 512 × 3, float64 | 919.4 | 369.8 | 2.49× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,045.0 | 819.0 | 2.50× faster |
| round.decimals | 3 elements | 1,397.5 | 559.6 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,045.0 | 818.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,045.0 | 818.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,045.0 | 818.5 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,045.0 | 818.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,045.5 | 818.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,623.5 | 2,250.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,557.0 | 1,023.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,045.0 | 818.1 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,045.0 | 818.1 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,046.0 | 818.5 | 2.50× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,738.7 | 695.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,045.0 | 818.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,045.0 | 818.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,045.0 | 818.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,045.0 | 818.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,045.0 | 818.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,045.0 | 818.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,045.0 | 818.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,045.0 | 818.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,045.0 | 818.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,203.0 | 3,681.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,203.0 | 3,681.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,045.5 | 818.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,045.5 | 818.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,046.0 | 818.1 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,046.0 | 818.1 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,046.0 | 818.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,046.0 | 818.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,046.0 | 818.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,046.0 | 818.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,046.0 | 818.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,046.0 | 818.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,510.0 | 3,783.0 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,510.0 | 3,783.0 | 2.51× faster |
| integer operator.invert | 1,024 elements, int64 | 414.1 | 164.3 | 2.52× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,943.0 | 767.0 | 2.53× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,155.2 | 2,818.1 | 2.54× faster |
| log10 | 1,024 elements | 4,882.7 | 1,922.5 | 2.54× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 969.4 | 379.8 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,352.0 | 921.0 | 2.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,907.8 | 746.8 | 2.55× faster |
| transpose | 1 × 3 | 278.8 | 109.1 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,250.0 | 4,398.0 | 2.56× faster |
| Arguments: full like shape | 512 × 3, float64 | 999.3 | 389.7 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 3,646.9 | 1,421.9 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,841.0 | 716.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,522.0 | 2,147.0 | 2.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,170.0 | 1,227.0 | 2.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.8 | 874.6 | 2.58× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,059.3 | 409.7 | 2.59× faster |
| diag | 32 elements | 873.9 | 337.9 | 2.59× faster |
| bool | scalar 3 | 159.7 | 61.6 | 2.59× faster |
| repeat | 1,024 elements | 1,653.2 | 636.7 | 2.60× faster |
| arctan2 | 1,024 elements | 7,125.0 | 2,742.5 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,659.0 | 1,023.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,659.0 | 1,023.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,659.0 | 1,023.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,659.5 | 1,023.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,660.0 | 1,022.5 | 2.60× faster |
| Arguments: unique equal nan | 512 elements | 5,944.2 | 2,283.5 | 2.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,626.5 | 624.1 | 2.61× faster |
| Output reuse: positive | 512 × 3, float64 | 729.5 | 279.8 | 2.61× faster |
| shape | 3 elements | 156.7 | 60.1 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,544.0 | 2,505.5 | 2.61× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,005.0 | 767.2 | 2.61× faster |
| 3D vector negation | pre-existing rows | 205.2 | 78.5 | 2.61× faster |
| shape | 1,024 elements | 157.2 | 60.1 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,148.0 | 818.5 | 2.62× faster |
| Arguments: reshape copy | 8 × 3, float64 | 708.1 | 269.8 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,147.0 | 818.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,147.0 | 818.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,147.0 | 818.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,147.0 | 818.0 | 2.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,221.0 | 1,227.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,147.5 | 818.0 | 2.63× faster |
| Output reuse: cos | 512 × 3, float64 | 5,486.3 | 2,088.6 | 2.63× faster |
| array equiv | 1,024 elements | 1,100.2 | 418.4 | 2.63× faster |
| Arguments: ones like shape | 512 × 3, float64 | 999.3 | 379.7 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,966.5 | 1,125.0 | 2.64× faster |
| searchsorted | 1,024 elements | 8,320.8 | 3,153.3 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,783.0 | 1,432.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,783.5 | 1,432.0 | 2.64× faster |
| array equal | 1,024 elements | 924.5 | 349.4 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,626.5 | 613.8 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,841.5 | 4,091.0 | 2.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,057.0 | 2,659.0 | 2.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,057.0 | 2,659.0 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,466.0 | 2,812.5 | 2.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,329.5 | 3,887.0 | 2.66× faster |
| sin out | 512 elements | 1,984.2 | 746.6 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,572.5 | 2,096.0 | 2.66× faster |
| full | 1,024 elements | 611.1 | 229.7 | 2.66× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,045.0 | 767.0 | 2.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,045.0 | 767.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,455.0 | 920.0 | 2.67× faster |
| integer operator.invert | 3 elements, int64 | 232.0 | 86.8 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,943.5 | 4,091.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,126.0 | 3,784.0 | 2.68× faster |
| Arguments: tobytes order | 512 × 3, float64 | 829.5 | 309.8 | 2.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,170.0 | 1,176.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,341.0 | 2,352.0 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,329.4 | 3,088.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,466.0 | 2,762.0 | 2.70× faster |
| cos | 1,024 elements | 3,921.6 | 1,450.3 | 2.70× faster |
| trace | 32 × 32 | 637.7 | 235.8 | 2.70× faster |
| integer operator.absolute | 3 elements, int64 | 232.7 | 85.9 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,942.5 | 716.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,942.5 | 716.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,943.0 | 716.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,943.0 | 716.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,943.0 | 716.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,943.0 | 716.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,943.0 | 716.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,943.0 | 716.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,944.0 | 716.0 | 2.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,944.0 | 716.0 | 2.72× faster |
| Array method: any | 3 elements | 610.1 | 224.7 | 2.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,943.0 | 715.5 | 2.72× faster |
| Output reuse: stack | 8 × 3, float64 | 1,454.0 | 534.6 | 2.72× faster |
| unravel index | 3 elements | 447.0 | 164.2 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,067.0 | 1,125.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,068.0 | 1,125.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,068.0 | 1,124.5 | 2.73× faster |
| result type | 3 elements | 160.8 | 58.8 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,034.0 | 2,199.0 | 2.74× faster |
| vstack | 3 elements | 1,086.1 | 394.9 | 2.75× faster |
| unravel index | 1,024 elements | 1,687.8 | 613.6 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,807.5 | 5,012.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,341.0 | 2,301.0 | 2.76× faster |
| reshape | 1,024 elements | 453.0 | 164.2 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,932.0 | 2,148.0 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,932.0 | 2,148.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,858.5 | 5,011.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,681.5 | 1,329.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,119.0 | 1,125.0 | 2.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,523.0 | 5,216.5 | 2.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,994.5 | 716.0 | 2.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,989.0 | 1,432.0 | 2.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,989.0 | 1,432.0 | 2.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,989.0 | 1,432.0 | 2.79× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 529.7 | 189.9 | 2.79× faster |
| ones | 1,024 elements | 684.7 | 244.9 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,727.0 | 2,046.0 | 2.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 27,415.5 | 9,769.5 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,501.0 | 4,807.0 | 2.81× faster |
| full like | 1,024 elements | 735.3 | 261.3 | 2.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,332.3 | 828.6 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,170.0 | 1,125.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,170.0 | 1,125.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,170.0 | 1,125.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,170.0 | 1,125.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,170.0 | 1,125.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,170.0 | 1,125.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,170.0 | 1,125.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,170.0 | 1,125.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,170.0 | 1,125.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,170.0 | 1,125.0 | 2.82× faster |
| Output reuse: clip | 8 × 3, float64 | 1,239.2 | 439.7 | 2.82× faster |
| divmod | 3 elements | 484.4 | 171.5 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,296.0 | 4,705.0 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,932.0 | 2,096.5 | 2.83× faster |
| sin | 1,024 elements | 3,722.3 | 1,315.4 | 2.83× faster |
| sinh | 1,024 elements | 5,844.7 | 2,064.7 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,783.0 | 1,329.0 | 2.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,137.0 | 2,148.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,221.0 | 1,125.0 | 2.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 331.8 | 115.7 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,750.0 | 2,352.0 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,927.0 | 2,762.0 | 2.87× faster |
| squared distance | 1,024 elements | 1,035.9 | 360.3 | 2.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,034.5 | 2,096.5 | 2.88× faster |
| nonzero | 3 elements | 381.9 | 132.6 | 2.88× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,587.6 | 1,244.2 | 2.88× faster |
| random.randint | 1,024 elements | 7,756.4 | 2,687.4 | 2.89× faster |
| column stack | 3 elements | 1,047.6 | 362.9 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,659.0 | 921.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,659.0 | 921.0 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,648.0 | 2,301.5 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,659.0 | 920.0 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,625.0 | 1,943.5 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,108.0 | 2,455.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,965.5 | 1,023.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,965.0 | 1,022.5 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,965.0 | 1,022.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,967.0 | 1,022.5 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,966.0 | 1,022.0 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,273.0 | 1,125.0 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,853.0 | 2,352.0 | 2.91× faster |
| stack | 1,024 elements | 1,543.4 | 529.4 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,886.0 | 1,330.0 | 2.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,887.0 | 1,330.0 | 2.92× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,616.3 | 552.4 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,160.0 | 5,522.0 | 2.93× faster |
| all | 1,024 elements | 1,156.6 | 393.0 | 2.94× faster |
| int64 | scalar 3 | 194.7 | 66.1 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,728.0 | 1,944.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,728.0 | 1,943.0 | 2.95× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,702.5 | 1,249.2 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,858.5 | 4,653.5 | 2.98× faster |
| int64 | scalar 1,024 | 191.7 | 64.1 | 2.99× faster |
| Arguments: index range | 8 × 3, float64 | 1,256.7 | 419.7 | 2.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,761.0 | 921.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,762.0 | 921.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,454.0 | 818.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,375.0 | 1,125.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,444.0 | 2,148.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,444.0 | 2,148.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,444.0 | 2,148.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,500.0 | 4,500.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,137.0 | 2,045.5 | 3.00× faster |
| positive | 1,024 elements | 520.7 | 172.9 | 3.01× faster |
| eye | 32 × 32 | 871.4 | 289.3 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,449.0 | 4,449.0 | 3.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,670.3 | 1,209.2 | 3.04× faster |
| Array method: sum | 1,024 elements | 425.5 | 140.0 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,426.5 | 1,125.0 | 3.05× faster |
| matmul | 3 elements | 399.0 | 131.0 | 3.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,546.0 | 2,148.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,625.0 | 1,841.0 | 3.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,625.0 | 1,841.0 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,865.0 | 609.6 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,875.0 | 609.6 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,091.0 | 1,330.0 | 3.08× faster |
| intp | scalar 3 | 188.2 | 61.1 | 3.08× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,104.8 | 358.1 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,477.0 | 1,125.0 | 3.09× faster |
| eye | 2 × 2 | 655.7 | 211.7 | 3.10× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 471.8 | 152.3 | 3.10× faster |
| Array protocol: iter | 3 int64 elements | 407.0 | 131.3 | 3.10× faster |
| outer | 1,024 elements | 6,006.3 | 1,934.0 | 3.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,815.8 | 583.1 | 3.11× faster |
| nanmin | 1,024 elements, finite/NaN | 1,639.7 | 525.6 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,557.0 | 819.0 | 3.12× faster |
| array equal | 3 elements | 742.8 | 237.8 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,556.0 | 818.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,556.0 | 818.0 | 3.12× faster |
| Output reuse: sin | 512 × 3, float64 | 5,781.1 | 1,848.8 | 3.13× faster |
| Arguments: index tuple | 8 × 3, float64 | 937.5 | 299.8 | 3.13× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,728.4 | 552.3 | 3.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,892.5 | 603.6 | 3.14× faster |
| diag | 3 elements | 702.7 | 223.7 | 3.14× faster |
| random.rand | 3 elements | 345.9 | 109.8 | 3.15× faster |
| Arguments: index range | 512 × 3, float64 | 17,108.5 | 5,426.3 | 3.15× faster |
| intp | scalar 1,024 | 192.7 | 61.1 | 3.15× faster |
| diff | 1,024 elements | 1,394.5 | 441.5 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,885.0 | 1,227.0 | 3.17× faster |
| broadcast arrays | 3 elements | 787.8 | 248.8 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 12,736.5 | 4,022.3 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,915.5 | 920.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,579.0 | 1,125.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,579.5 | 1,125.0 | 3.18× faster |
| nanmax | 1,024 elements, finite/NaN | 1,673.3 | 524.5 | 3.19× faster |
| Output reuse: sum | 512 × 3, float64 | 4,726.8 | 1,479.0 | 3.20× faster |
| fliplr | 1,024 elements | 240.3 | 75.1 | 3.20× faster |
| Arguments: full like shape | 8 × 3, float64 | 767.9 | 239.8 | 3.20× faster |
| sort | 3 elements, non-monotonic | 496.5 | 154.7 | 3.21× faster |
| array equiv | 3 elements | 953.5 | 296.8 | 3.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,138.0 | 665.0 | 3.22× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 867.7 | 269.8 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,965.5 | 921.0 | 3.22× faster |
| linspace: dtype=float64 | 512 samples | 2,910.4 | 900.2 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,478.0 | 1,074.0 | 3.24× faster |
| reshape | 3 elements | 482.5 | 148.7 | 3.24× faster |
| fliplr | 3 elements | 243.8 | 75.1 | 3.25× faster |
| transpose | 16 × 64 | 301.3 | 92.6 | 3.25× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 767.9 | 234.9 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,681.0 | 1,125.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,682.0 | 1,125.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,016.5 | 921.0 | 3.28× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,595.8 | 485.9 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 15,560.9 | 4,733.2 | 3.29× faster |
| stack | 3 elements | 1,136.9 | 345.5 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,376.0 | 1,023.0 | 3.30× faster |
| around.decimals | 3 elements | 1,686.8 | 509.5 | 3.31× faster |
| Array method: any | 1,024 elements | 742.3 | 224.2 | 3.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,595.8 | 480.8 | 3.32× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,070.9 | 1,828.8 | 3.32× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 453.8 | 136.6 | 3.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,067.0 | 920.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,068.0 | 920.0 | 3.33× faster |
| isneginf | 1,024 elements | 1,000.6 | 299.8 | 3.34× faster |
| Arguments: ones like shape | 8 × 3, float64 | 768.0 | 229.9 | 3.34× faster |
| Output reuse: argmin | 8 × 3, float64 | 719.5 | 214.9 | 3.35× faster |
| Output reuse: std | 512 × 3, float64 | 14,020.6 | 4,187.1 | 3.35× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,808.0 | 1,432.5 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,808.0 | 1,432.0 | 3.36× faster |
| cumprod | 1,024 elements | 3,670.2 | 1,090.8 | 3.36× faster |
| Output reuse: argmax | 8 × 3, float64 | 709.5 | 209.9 | 3.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,249.0 | 665.0 | 3.38× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 459.8 | 135.9 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,499.0 | 1,329.0 | 3.39× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 713.1 | 209.9 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,477.0 | 1,023.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,477.0 | 1,023.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,477.0 | 1,023.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,477.0 | 1,022.0 | 3.40× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,534.1 | 450.0 | 3.41× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 467.3 | 137.0 | 3.41× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,778.4 | 4,037.3 | 3.41× faster |
| Array method: sum | 3 elements | 315.6 | 91.5 | 3.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 24,387.5 | 7,055.0 | 3.46× faster |
| 2D vector addition | indexed row, tuple as right operand | 476.6 | 137.8 | 3.46× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 468.7 | 135.5 | 3.46× faster |
| Arguments: searchsorted right | 8 elements | 658.2 | 189.9 | 3.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,375.0 | 971.5 | 3.47× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 484.3 | 139.4 | 3.47× faster |
| argmax | 1,024 elements | 911.5 | 262.3 | 3.48× faster |
| trace | 1 × 3 | 672.7 | 192.7 | 3.49× faster |
| linspace: dtype=int64 | 512 samples | 3,539.5 | 1,012.7 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,579.0 | 1,023.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,579.5 | 1,023.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,580.0 | 1,023.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,580.0 | 1,023.0 | 3.50× faster |
| broadcast arrays | 1,024 elements | 790.8 | 225.7 | 3.50× faster |
| integer operator.matmul | 3 elements, int64 | 406.0 | 115.5 | 3.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,499.0 | 1,278.0 | 3.52× faster |
| Arguments: interp period | 512 elements | 9,584.6 | 2,718.2 | 3.53× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,585.7 | 449.7 | 3.53× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,873.7 | 529.6 | 3.54× faster |
| nonzero | 1,024 elements | 1,948.6 | 550.6 | 3.54× faster |
| frombuffer.offset | 3 elements | 351.4 | 99.1 | 3.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,631.0 | 1,023.0 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 462.8 | 130.1 | 3.56× faster |
| Output reuse: radians | 512 × 3, float64 | 1,459.0 | 409.7 | 3.56× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,587.6 | 726.2 | 3.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 2,915.5 | 818.0 | 3.56× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,225.0 | 624.0 | 3.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 372.0 | 104.3 | 3.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,556.0 | 716.0 | 3.57× faster |
| moveaxis | 16 × 64 | 1,852.5 | 518.5 | 3.57× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,838.8 | 514.6 | 3.57× faster |
| 3D vector addition | indexed row, tuple as right operand | 494.7 | 138.3 | 3.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,478.0 | 971.5 | 3.58× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,109.3 | 309.8 | 3.58× faster |
| frombuffer.offset | 1,024 elements | 350.9 | 97.6 | 3.60× faster |
| ix  | 1,024 elements | 1,520.0 | 422.6 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 5,524.0 | 1,535.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,682.0 | 1,023.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,682.0 | 1,023.0 | 3.60× faster |
| where | 3 elements | 426.1 | 118.3 | 3.60× faster |
| Array method: all | 3 elements | 526.6 | 146.1 | 3.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,806.0 | 1,329.0 | 3.62× faster |
| linspace: dtype=bool | 512 samples | 3,186.5 | 879.7 | 3.62× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,199.2 | 329.8 | 3.64× faster |
| distance | 1,024 elements | 1,480.7 | 407.2 | 3.64× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 482.3 | 132.5 | 3.64× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,204.2 | 329.8 | 3.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,841.0 | 2,966.0 | 3.66× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 375.8 | 102.6 | 3.66× faster |
| linspace: retstep=True | 512 samples | 2,700.7 | 736.6 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 478.4 | 130.3 | 3.67× faster |
| 2D vector addition | existing row, tuple as left operand | 380.8 | 103.7 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,534.0 | 2,864.0 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,535.0 | 2,864.0 | 3.68× faster |
| vecdot | 3 elements | 352.4 | 95.6 | 3.69× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,097.2 | 1,109.3 | 3.69× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,017.3 | 274.9 | 3.70× faster |
| matmul | 1,024 elements | 763.1 | 206.1 | 3.70× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,092.3 | 1,104.3 | 3.71× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,112.1 | 299.8 | 3.71× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,559.7 | 419.4 | 3.72× faster |
| 3D vector addition | indexed row, tuple as left operand | 486.5 | 130.4 | 3.73× faster |
| ix  | 3 elements | 1,508.4 | 404.2 | 3.73× faster |
| 2D vector subtraction | existing row, tuple as right operand | 387.2 | 103.6 | 3.74× faster |
| ones like | 1,024 elements | 890.9 | 238.3 | 3.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 388.7 | 103.7 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,739.0 | 2,864.0 | 3.75× faster |
| where | 1,024 elements | 952.5 | 252.9 | 3.77× faster |
| diff | 3 elements | 1,220.3 | 323.3 | 3.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,478.0 | 921.0 | 3.78× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 397.3 | 105.1 | 3.78× faster |
| zeros like: dtype=bool | 8 elements | 736.6 | 194.3 | 3.79× faster |
| around | 1,024 elements | 763.3 | 201.2 | 3.79× faster |
| 3D vector addition | existing row, tuple as left operand | 395.9 | 104.3 | 3.80× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 392.5 | 103.4 | 3.80× faster |
| 2D vector addition | existing row, tuple as right operand | 392.1 | 103.0 | 3.81× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.3 | 136.6 | 3.82× faster |
| identity | 32 × 32 | 1,195.8 | 313.3 | 3.82× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,329.8 | 347.8 | 3.82× faster |
| flatnonzero | 1,024 elements | 2,280.9 | 595.6 | 3.83× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,493.1 | 1,169.2 | 3.84× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,699.8 | 1,993.7 | 3.86× faster |
| radians | 1,024 elements | 1,006.6 | 260.6 | 3.86× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 384.7 | 99.5 | 3.87× faster |
| integer divide | 3 elements, int64 | 439.6 | 113.3 | 3.88× faster |
| broadcast shapes | 3 elements | 761.3 | 196.2 | 3.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 408.6 | 105.2 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,579.0 | 921.0 | 3.89× faster |
| integer true divide | 3 elements, int64 | 459.8 | 118.3 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,578.5 | 920.0 | 3.89× faster |
| Arguments: searchsorted right | 512 elements | 817.8 | 209.9 | 3.90× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 542.7 | 139.2 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,988.5 | 1,023.0 | 3.90× faster |
| flatnonzero | 3 elements | 684.2 | 175.2 | 3.91× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,518.8 | 388.7 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,805.5 | 1,227.0 | 3.92× faster |
| zeros like: dtype=float | 8 elements | 721.2 | 184.1 | 3.92× faster |
| logical or | 3 elements | 501.1 | 127.9 | 3.92× faster |
| Output reuse: mean | 512 × 3, float64 | 5,816.1 | 1,484.0 | 3.92× faster |
| broadcast shapes | 1,024 elements | 771.8 | 196.7 | 3.92× faster |
| 3D vector subtraction | existing row, tuple as right operand | 407.6 | 103.8 | 3.93× faster |
| deg2rad | 1,024 elements | 1,012.4 | 257.7 | 3.93× faster |
| meshgrid | two 32-element vectors | 7,107.0 | 1,808.4 | 3.93× faster |
| moveaxis | 1 × 3 | 1,862.5 | 473.5 | 3.93× faster |
| hstack | 1,024 elements | 1,245.2 | 315.7 | 3.94× faster |
| zeros like: dtype=bool | 512 elements | 767.2 | 194.3 | 3.95× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,435.8 | 869.5 | 3.95× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,229.2 | 309.7 | 3.97× faster |
| 3D vector addition | existing row, tuple as right operand | 415.2 | 104.0 | 3.99× faster |
| ravel multi index | 3 elements | 546.1 | 136.6 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,681.0 | 920.0 | 4.00× faster |
| take | 3 elements | 611.6 | 152.7 | 4.01× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,516.0 | 623.9 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 424.6 | 104.9 | 4.05× faster |
| zeros like: dtype=int | 8 elements | 746.7 | 184.2 | 4.05× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,108.5 | 519.6 | 4.06× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 409.6 | 100.5 | 4.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,014.8 | 490.9 | 4.10× faster |
| interp | 1,024 elements | 2,824.0 | 687.7 | 4.11× faster |
| rollaxis | 1 × 3 | 442.5 | 107.6 | 4.11× faster |
| integer operator.true divide | 3 elements, int64 | 540.8 | 131.5 | 4.11× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,659.2 | 4,756.4 | 4.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,965.0 | 716.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,966.0 | 716.0 | 4.14× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,610.8 | 388.6 | 4.15× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,459.1 | 349.7 | 4.17× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,296.5 | 309.8 | 4.18× faster |
| Output reuse: amax | 512 × 3, float64 | 7,280.1 | 1,738.8 | 4.19× faster |
| unique: return index | 512 elements | 7,486.6 | 1,779.6 | 4.21× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,930.2 | 695.5 | 4.21× faster |
| isposinf | 1,024 elements | 1,269.3 | 300.3 | 4.23× faster |
| 2D vector subtraction | existing row, tuple as left operand | 439.7 | 103.8 | 4.24× faster |
| full like | 3 elements | 521.0 | 122.6 | 4.25× faster |
| expand dims | 1,024 elements | 1,048.1 | 246.3 | 4.26× faster |
| inner | 3 elements | 396.9 | 93.1 | 4.26× faster |
| identity | 2 × 2 | 975.0 | 227.2 | 4.29× faster |
| zeros like: dtype=int | 512 elements | 879.8 | 204.6 | 4.30× faster |
| broadcast to | 1,024 elements | 1,497.1 | 347.9 | 4.30× faster |
| linspace: endpoint=False | 512 samples | 2,531.9 | 583.1 | 4.34× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,081.5 | 1,169.2 | 4.35× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,459.0 | 334.8 | 4.36× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,327.0 | 2,352.0 | 4.39× faster |
| clip | 1,024 elements | 1,466.3 | 333.4 | 4.40× faster |
| degrees | 1,024 elements | 1,008.1 | 228.9 | 4.40× faster |
| rad2deg | 1,024 elements | 1,007.6 | 228.5 | 4.41× faster |
| cumsum | 1,024 elements | 3,795.5 | 858.9 | 4.42× faster |
| ptp | 1,024 elements | 1,327.4 | 300.3 | 4.42× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,253.7 | 959.3 | 4.43× faster |
| expand dims | 3 elements | 1,068.6 | 240.3 | 4.45× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,021.0 | 2,250.0 | 4.45× faster |
| broadcast to | 3 elements | 1,497.1 | 335.4 | 4.46× faster |
| operator.matmul | 3 elements | 373.4 | 83.6 | 4.47× faster |
| Output reuse: var | 512 × 3, float64 | 13,395.9 | 2,997.9 | 4.47× faster |
| round | 1,024 elements | 765.2 | 171.2 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 294.8 | 65.7 | 4.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,655.5 | 6,146.8 | 4.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 899.4 | 199.8 | 4.50× faster |
| zeros like: dtype=float | 512 elements | 879.8 | 194.4 | 4.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,359.1 | 299.8 | 4.53× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 930.9 | 204.6 | 4.55× faster |
| 3D vector dot product | pre-existing rows | 295.8 | 64.8 | 4.56× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,448.2 | 974.3 | 4.57× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,152.9 | 470.5 | 4.58× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,045.6 | 444.9 | 4.60× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,224.9 | 2,868.1 | 4.61× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,024.3 | 869.4 | 4.63× faster |
| Output reuse: logical xor | 8 × 3, float64 | 879.4 | 189.9 | 4.63× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,040.4 | 439.8 | 4.64× faster |
| array split | 1,024 elements | 3,967.2 | 854.9 | 4.64× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 24,822.5 | 5,277.4 | 4.70× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 27,676.0 | 5,875.7 | 4.71× faster |
| full | 3 elements | 419.4 | 88.6 | 4.73× faster |
| dot | 1,024 elements | 674.5 | 142.4 | 4.74× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,516.0 | 319.8 | 4.74× faster |
| rollaxis | 16 × 64 | 508.0 | 107.1 | 4.74× faster |
| argwhere | 1,024 elements | 3,023.2 | 636.5 | 4.75× faster |
| Output reuse: isneginf | 8 × 3, float64 | 759.5 | 159.9 | 4.75× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 24,715.1 | 5,200.8 | 4.75× faster |
| interp.unordered | 3 elements | 557.1 | 117.1 | 4.76× faster |
| array | 1,024 elements | 16,760.9 | 3,510.3 | 4.77× faster |
| 2D vector dot product | pre-existing rows | 307.8 | 64.3 | 4.79× faster |
| dot | 3 elements | 317.4 | 66.1 | 4.80× faster |
| operator.matmul | 1,024 elements | 741.8 | 154.2 | 4.81× faster |
| split | 3 elements | 3,942.7 | 813.9 | 4.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,648.9 | 339.8 | 4.85× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,070.3 | 1,454.0 | 4.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 899.4 | 184.9 | 4.86× faster |
| interp | 3 elements | 473.0 | 97.1 | 4.87× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,894.4 | 593.2 | 4.88× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,588.1 | 529.7 | 4.89× faster |
| split | 1,024 elements | 4,470.2 | 912.0 | 4.90× faster |
| meshgrid | two 3-element vectors | 6,308.7 | 1,281.8 | 4.92× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,137.0 | 229.9 | 4.95× faster |
| repeat | 3 elements | 558.6 | 112.6 | 4.96× faster |
| Output reuse: prod | 512 × 3, float64 | 4,222.2 | 849.4 | 4.97× faster |
| inner | 1,024 elements | 755.8 | 151.7 | 4.98× faster |
| Output reuse: sum | 8 × 3, float64 | 1,149.2 | 229.9 | 5.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,352.4 | 470.4 | 5.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,099.2 | 219.8 | 5.00× faster |
| squared length | 1,024 elements | 679.6 | 135.7 | 5.01× faster |
| array split | 3 elements | 3,451.6 | 687.7 | 5.02× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,580.8 | 314.8 | 5.02× faster |
| Arguments: var correction | 512 × 3, float64 | 14,430.3 | 2,873.0 | 5.02× faster |
| Array protocol: iter | 1,024 int64 elements | 21,843.5 | 4,303.1 | 5.08× faster |
| amin | 1,024 elements | 901.6 | 175.4 | 5.14× faster |
| amax | 1,024 elements | 879.2 | 170.5 | 5.16× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,219.1 | 429.7 | 5.16× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,709.8 | 1,484.0 | 5.20× faster |
| vector norm: ord=1, axis=0 | 8 elements | 961.5 | 184.1 | 5.22× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,746.8 | 899.4 | 5.28× faster |
| Arguments: index memoryview | 8 × 3, float64 | 927.5 | 174.9 | 5.30× faster |
| Output reuse: amax | 8 × 3, float64 | 1,219.2 | 229.9 | 5.30× faster |
| 3D vector squared length | pre-existing rows | 339.0 | 63.9 | 5.31× faster |
| 2D vector squared length | pre-existing rows | 337.6 | 63.0 | 5.36× faster |
| around | 3 elements | 625.2 | 116.6 | 5.36× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,238.4 | 1,159.2 | 5.38× faster |
| Output reuse: all | 8 × 3, float64 | 1,139.2 | 209.9 | 5.43× faster |
| argmax | 3 elements | 657.7 | 121.1 | 5.43× faster |
| determinant | 32 × 32 | 5,312.9 | 977.7 | 5.43× faster |
| squared length | 3 elements | 332.9 | 61.2 | 5.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,364.0 | 1,330.0 | 5.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,801.5 | 1,227.0 | 5.54× faster |
| Output reuse: amin | 8 × 3, float64 | 1,219.2 | 219.9 | 5.54× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,665.6 | 299.8 | 5.56× faster |
| Output reuse: any | 8 × 3, float64 | 1,169.2 | 209.9 | 5.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,978.0 | 1,431.0 | 5.58× faster |
| std | 1,024 elements | 5,291.6 | 948.0 | 5.58× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,145.8 | 204.6 | 5.60× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,591.9 | 819.4 | 5.60× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,408.6 | 429.5 | 5.61× faster |
| argmin | 1,024 elements | 895.9 | 159.2 | 5.63× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,362.6 | 419.3 | 5.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,341.0 | 1,125.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,341.0 | 1,125.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,341.0 | 1,125.0 | 5.64× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,466.1 | 259.9 | 5.64× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,490.4 | 439.8 | 5.66× faster |
| hstack | 3 elements | 834.4 | 146.6 | 5.69× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,625.5 | 2,556.9 | 5.72× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,853.8 | 1,534.4 | 5.77× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,140.2 | 1,575.4 | 5.80× faster |
| Array method: mean | 1,024 elements | 1,522.1 | 261.3 | 5.83× faster |
| Array method: mean | 3 elements | 1,248.3 | 212.2 | 5.88× faster |
| unique: return index | 8 elements | 2,475.1 | 419.3 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,034.0 | 1,022.0 | 5.90× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,515.6 | 1,099.3 | 5.93× faster |
| Output reuse: isposinf | 8 × 3, float64 | 949.3 | 159.9 | 5.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,464.9 | 1,759.5 | 5.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,699.0 | 1,125.0 | 5.95× faster |
| ones | 3 elements | 497.2 | 83.4 | 5.96× faster |
| Output reuse: amin | 512 × 3, float64 | 7,335.1 | 1,229.2 | 5.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,750.0 | 1,125.0 | 6.00× faster |
| diagflat | 32 elements | 2,284.4 | 379.4 | 6.02× faster |
| linspace: dtype=int64 | 8 samples | 2,905.3 | 480.8 | 6.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,753.9 | 1,943.6 | 6.05× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,248.0 | 1,840.0 | 6.11× faster |
| isclose | 1,024 elements | 9,125.1 | 1,480.6 | 6.16× faster |
| linalg.det | 32 × 32 | 6,130.0 | 991.5 | 6.18× faster |
| linspace: dtype=float64 | 8 samples | 2,542.1 | 409.2 | 6.21× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,155.9 | 184.1 | 6.28× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,129.3 | 179.8 | 6.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,443.5 | 1,022.0 | 6.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,443.5 | 1,022.0 | 6.30× faster |
| zeros like | 1,024 elements | 779.6 | 123.6 | 6.31× faster |
| sum | 1,024 elements | 977.8 | 154.9 | 6.31× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 848.7 | 133.7 | 6.35× faster |
| argmin | 3 elements | 660.2 | 103.6 | 6.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,879.5 | 921.0 | 6.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,932.0 | 921.0 | 6.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,932.0 | 921.0 | 6.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,932.0 | 920.0 | 6.45× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,553.9 | 239.9 | 6.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,034.0 | 921.0 | 6.55× faster |
| random.uniform | 3 elements | 919.4 | 139.9 | 6.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,392.5 | 971.5 | 6.58× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,838.5 | 1,636.0 | 6.62× faster |
| linspace | 1,024 elements | 2,723.6 | 410.9 | 6.63× faster |
| argsort | 3 elements, non-monotonic | 756.3 | 114.1 | 6.63× faster |
| ravel multi index | 1,024 elements | 3,569.3 | 537.6 | 6.64× faster |
| linspace: dtype=bool | 8 samples | 2,741.6 | 409.2 | 6.70× faster |
| linspace: retstep=True | 8 samples | 2,332.4 | 347.8 | 6.71× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,548.9 | 229.9 | 6.74× faster |
| Arguments: unique options | 512 elements | 16,840.2 | 2,498.4 | 6.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,194.7 | 177.0 | 6.75× faster |
| zeros like | 3 elements | 563.4 | 83.0 | 6.79× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,226.8 | 179.8 | 6.82× faster |
| round | 3 elements | 606.5 | 88.5 | 6.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,625.0 | 818.0 | 6.88× faster |
| diagflat | 3 elements | 2,065.7 | 297.8 | 6.94× faster |
| Arguments: interp period | 8 elements | 4,956.8 | 709.5 | 6.99× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,443.0 | 921.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,727.0 | 818.0 | 7.00× faster |
| ones like | 3 elements | 672.2 | 95.1 | 7.07× faster |
| cumsum | 3 elements | 929.0 | 130.6 | 7.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,853.7 | 1,524.2 | 7.12× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,828.0 | 818.0 | 7.12× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,828.5 | 818.0 | 7.13× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,585.8 | 219.8 | 7.21× faster |
| linspace: endpoint=False | 8 samples | 2,214.8 | 306.9 | 7.22× faster |
| isneginf | 3 elements | 725.8 | 99.1 | 7.32× faster |
| allclose | 1,024 elements | 10,278.8 | 1,397.5 | 7.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,034.0 | 818.0 | 7.38× faster |
| tile | 1,024 elements | 2,025.6 | 271.3 | 7.47× faster |
| ptp | 3 elements | 1,196.8 | 159.7 | 7.49× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,603.7 | 4,057.2 | 7.54× faster |
| searchsorted | 3 elements | 600.6 | 79.1 | 7.59× faster |
| interp.unordered | 1,024 elements | 34,574.0 | 4,501.7 | 7.68× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,288.5 | 818.0 | 7.69× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 23,134.9 | 3,006.9 | 7.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,549.1 | 3,027.4 | 7.78× faster |
| any | 3 elements | 1,036.1 | 132.6 | 7.81× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,948.0 | 3,058.1 | 7.83× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,648.9 | 209.9 | 7.86× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,442.0 | 818.0 | 7.88× faster |
| 3D vector squared distance | pre-existing rows | 530.5 | 67.2 | 7.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 5,675.0 | 716.0 | 7.93× faster |
| outer | 3 elements | 1,041.1 | 130.6 | 7.97× faster |
| isposinf | 3 elements | 934.0 | 116.6 | 8.01× faster |
| cumprod | 3 elements | 825.9 | 103.1 | 8.01× faster |
| 2D vector squared distance | pre-existing rows | 532.8 | 66.4 | 8.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,377.5 | 3,037.6 | 8.03× faster |
| squared distance | 3 elements | 523.3 | 64.3 | 8.14× faster |
| nansum | 1,024 elements, finite/NaN | 3,827.5 | 469.5 | 8.15× faster |
| prod | 3 elements | 862.4 | 104.6 | 8.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,512.8 | 3,068.3 | 8.31× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,045.9 | 245.5 | 8.33× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,046.0 | 245.5 | 8.33× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,452.6 | 173.9 | 8.35× faster |
| amax | 3 elements | 921.8 | 110.2 | 8.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,630.4 | 3,058.1 | 8.38× faster |
| amin | 3 elements | 797.3 | 94.8 | 8.41× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,683.9 | 199.9 | 8.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,927.1 | 3,058.0 | 8.48× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,397.5 | 3,027.3 | 8.72× faster |
| sum | 3 elements | 839.4 | 96.2 | 8.73× faster |
| clip | 3 elements | 1,175.3 | 134.5 | 8.74× faster |
| Output reuse: mean | 8 × 3, float64 | 2,028.7 | 229.8 | 8.83× faster |
| mean | 1,024 elements | 1,655.2 | 183.2 | 9.03× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,759.5 | 194.3 | 9.06× faster |
| Output reuse: any | 512 × 3, float64 | 4,267.1 | 469.7 | 9.08× faster |
| any | 1,024 elements | 1,211.3 | 132.6 | 9.13× faster |
| fabs | 1,024 elements | 1,816.4 | 196.7 | 9.23× faster |
| cross | 1,024 × 3 | 14,495.4 | 1,549.0 | 9.36× faster |
| 2D vector distance | pre-existing rows | 891.6 | 94.6 | 9.42× faster |
| indices | 2 × 2 | 1,525.1 | 161.7 | 9.43× faster |
| 3D vector distance | pre-existing rows | 892.5 | 94.3 | 9.46× faster |
| 2D vector length (norm) | pre-existing rows | 663.2 | 69.9 | 9.49× faster |
| linalg.norm | 3 elements | 680.0 | 71.3 | 9.54× faster |
| 3D vector length (norm) | pre-existing rows | 670.7 | 69.9 | 9.60× faster |
| distance | 3 elements | 927.9 | 95.9 | 9.68× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,493.2 | 767.2 | 9.77× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,648.2 | 269.9 | 9.81× faster |
| all | 3 elements | 1,008.2 | 102.1 | 9.87× faster |
| Output reuse: all | 512 × 3, float64 | 4,352.1 | 439.7 | 9.90× faster |
| roll | 1,024 elements | 3,943.7 | 394.9 | 9.99× faster |
| interp.periodic | 3 elements | 4,877.2 | 488.0 | 9.99× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,711.0 | 2,898.0 | 10.25× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,383.4 | 219.9 | 10.84× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,803.2 | 1,549.6 | 10.84× faster |
| nansum | 3 elements, finite/NaN | 2,032.6 | 180.7 | 11.25× faster |
| Output reuse: std | 8 × 3, float64 | 4,746.8 | 419.7 | 11.31× faster |
| linalg.det | 3 × 3 | 1,432.6 | 126.0 | 11.37× faster |
| determinant | 3 × 3 | 1,230.6 | 108.2 | 11.37× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,989.4 | 1,398.5 | 11.43× faster |
| Output reuse: var | 8 × 3, float64 | 4,492.0 | 389.8 | 11.52× faster |
| unique: return counts | 8 elements | 4,454.1 | 378.4 | 11.77× faster |
| Arguments: unique equal nan | 8 elements | 4,268.7 | 359.7 | 11.87× faster |
| linspace | 3 elements | 2,113.1 | 176.4 | 11.98× faster |
| normalize | 3 elements | 1,029.3 | 85.1 | 12.10× faster |
| mean | 3 elements | 1,551.6 | 127.6 | 12.16× faster |
| random.randint | 3 elements | 2,319.4 | 189.5 | 12.24× faster |
| 2D vector normalization | pre-existing rows | 1,024.5 | 83.2 | 12.31× faster |
| 3D vector normalization | pre-existing rows | 1,036.1 | 83.6 | 12.39× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,966.4 | 532.0 | 13.09× faster |
| argwhere | 3 elements | 1,354.4 | 103.3 | 13.11× faster |
| nanmax | 3 elements, finite/NaN | 1,463.0 | 110.6 | 13.23× faster |
| Array protocol: contains | 3 int64 elements | 875.4 | 66.1 | 13.24× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,594.0 | 572.7 | 13.26× faster |
| roll | 3 elements | 3,593.8 | 267.3 | 13.44× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,819.6 | 1,881.9 | 13.72× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,737.7 | 1,871.6 | 13.75× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,897.0 | 349.7 | 14.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,657.6 | 329.8 | 14.12× faster |
| Arguments: var correction | 8 × 3, float64 | 4,537.9 | 319.8 | 14.19× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,029.3 | 1,830.7 | 14.22× faster |
| Arguments: unique options | 8 elements | 7,520.0 | 519.7 | 14.47× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,428.1 | 1,825.6 | 14.48× faster |
| Arguments: std correction | 8 × 3, float64 | 4,817.2 | 329.8 | 14.61× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,807.2 | 319.7 | 15.04× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,528.0 | 299.8 | 15.10× faster |
| tile | 3 elements | 1,738.3 | 113.6 | 15.30× faster |
| nanmin | 3 elements, finite/NaN | 1,511.6 | 93.6 | 16.15× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,065.6 | 1,421.7 | 16.93× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,178.1 | 1,421.6 | 17.01× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,750.8 | 1,401.2 | 17.66× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,684.4 | 1,391.0 | 17.75× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,350.3 | 719.5 | 19.94× faster |
| Arguments: diff order axis | 512 × 3, float64 | 27,332.4 | 1,339.1 | 20.41× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 17,752.8 | 859.4 | 20.66× faster |
| unique | 3 elements | 4,255.0 | 198.1 | 21.48× faster |
| std | 3 elements | 4,588.3 | 205.2 | 22.36× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,944.9 | 589.6 | 28.74× faster |
| unique: axis=0, return index | 8 × 2 | 14,011.8 | 470.5 | 29.78× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,592.3 | 726.3 | 31.11× faster |
| unique: axis=0, return counts | 512 × 2 | 138,550.7 | 4,362.9 | 31.76× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 151,946.5 | 4,731.2 | 32.12× faster |
| unique: axis=0, return counts | 8 × 2 | 18,653.8 | 572.9 | 32.56× faster |
| isclose | 3 elements | 7,379.3 | 223.7 | 32.99× faster |
| unique: axis=0, return index | 512 × 2 | 133,519.6 | 3,406.5 | 39.20× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 177,887.3 | 4,357.1 | 40.83× faster |
| allclose | 3 elements | 8,432.4 | 121.6 | 69.35× faster |
| 3D vector cross product | pre-existing rows | 9,525.6 | 86.2 | 110.51× faster |
| cross | 3 elements | 9,778.4 | 88.0 | 111.12× faster |
| Array protocol: repr | 3 int64 elements | 11,303.8 | 95.7 | 118.12× faster |
| coplanar | 4 points | 11,680.9 | 53.6 | 217.93× faster |
| coplanar | 1,024 points | 627,609.8 | 857.3 | 732.08× faster |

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

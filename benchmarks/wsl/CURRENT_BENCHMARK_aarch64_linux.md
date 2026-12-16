# nvarray full benchmark (aarch64, linux)

**2026-12-15 18:56 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **2.10× faster** · Average nvarray vs NumPy: **3.64× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 56.6 | 59.1 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 57.1 | 59.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.6 | 60.1 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,742.0 | 2,844.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.6 | 60.1 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.5 | 52.7 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.5 | 52.6 | 1.00× slower |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 914.0 | 914.0 | same speed |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 914.0 | 914.0 | same speed |
| Arguments: astype copy | 8 × 3, float64 | 158.7 | 158.7 | same speed |
| Output reuse: sqrt | 512 × 3, float64 | 695.0 | 694.9 | 1.00× faster |
| Array method: tolist | 3 elements | 123.2 | 120.8 | 1.02× faster |
| Arguments: asarray copy | 512 × 3, float64 | 168.6 | 163.8 | 1.03× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 1,066.5 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,533.7 | 80,629.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,949.1 | 68,033.4 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 178.5 | 168.7 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 201.9 | 190.7 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,481.4 | 14,609.4 | 1.06× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 872.7 | 814.1 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 148.8 | 138.8 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 148.8 | 138.8 | 1.07× faster |
| Array method: tobytes | 3 elements | 90.8 | 83.4 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,051.0 | 962.1 | 1.09× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 1,016.0 | 1.10× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,016.0 | 914.0 | 1.11× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,449.5 | 1,299.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,651.1 | 63,269.1 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 899.0 | 799.0 | 1.13× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 899.0 | 799.0 | 1.13× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 899.5 | 799.0 | 1.13× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 900.0 | 799.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,557.3 | 50,930.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 256.5 | 226.9 | 1.13× faster |
| interp | 1,024 elements | 2,988.5 | 2,640.7 | 1.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,843.5 | 2,488.0 | 1.14× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,149.5 | 999.0 | 1.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 297.9 | 258.1 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 187.8 | 161.5 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 124.2 | 106.8 | 1.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,798.0 | 2,398.5 | 1.17× faster |
| Output reuse: logical not | 8 × 3, float64 | 278.0 | 238.3 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 700.0 | 600.0 | 1.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,798.0 | 2,398.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,742.0 | 2,336.0 | 1.17× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 327.3 | 277.7 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,320.0 | 1,118.0 | 1.18× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,320.0 | 1,117.0 | 1.18× faster |
| Output reuse: isfinite | 512 × 3, float64 | 387.2 | 327.6 | 1.18× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,320.5 | 1,117.0 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,249.0 | 2,742.0 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 2,742.0 | 1.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 964.5 | 813.0 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 188.5 | 158.8 | 1.19× faster |
| sqrt out | 512 elements | 446.9 | 375.8 | 1.19× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,219.0 | 1,016.0 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,219.0 | 1,016.0 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,219.0 | 1,016.0 | 1.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,219.0 | 1,016.0 | 1.20× faster |
| Output reuse: radians | 8 × 3, float64 | 297.8 | 248.2 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,199.0 | 999.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,199.5 | 999.0 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.0 | 1,015.0 | 1.20× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,219.0 | 1,015.0 | 1.20× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.0 | 1,015.0 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.0 | 1,015.0 | 1.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 999.0 | 1.20× faster |
| Array method: transpose | 3 elements | 197.2 | 164.0 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 982.8 | 814.1 | 1.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,398.0 | 2,798.0 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,290.7 | 1,061.5 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,117.0 | 914.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 914.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 914.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 914.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 914.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 914.0 | 1.22× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,117.0 | 914.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,117.0 | 914.0 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,117.0 | 914.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,117.0 | 914.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,118.0 | 914.0 | 1.22× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,118.0 | 914.0 | 1.22× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,118.0 | 914.0 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 461.6 | 377.3 | 1.22× faster |
| Array method: reshape | 1,024 elements | 158.3 | 129.2 | 1.23× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,599.0 | 1,300.0 | 1.23× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 649.5 | 1.23× faster |
| Arguments: fromiter count | 512 Python integers | 6,932.5 | 5,614.2 | 1.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,099.0 | 1,699.0 | 1.24× faster |
| in-place mod | 1,024 elements | 2,083.0 | 1,686.0 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,403.1 | 1,135.3 | 1.24× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,697.0 | 3,797.0 | 1.24× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,321.0 | 1,066.5 | 1.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 999.5 | 800.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,016.0 | 813.0 | 1.25× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.5 | 1,015.5 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,524.0 | 1,219.0 | 1.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,269.5 | 1,015.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,016.0 | 812.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,000.0 | 799.0 | 1.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,026.5 | 813.3 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,258.0 | 8,125.0 | 1.26× faster |
| sqrt | 1,024 elements | 520.2 | 411.7 | 1.26× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,219.0 | 964.5 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,402.0 | 2,691.5 | 1.26× faster |
| Array method: ravel | 1,024 elements | 107.0 | 84.6 | 1.26× faster |
| Array method: ravel | 3 elements | 107.4 | 84.6 | 1.27× faster |
| Output reuse: square | 8 × 3, float64 | 278.0 | 218.4 | 1.27× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,399.0 | 1,099.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,399.0 | 1,099.0 | 1.27× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,422.0 | 1,117.0 | 1.27× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,422.0 | 1,117.0 | 1.27× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,422.0 | 1,117.0 | 1.27× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,422.0 | 1,117.0 | 1.27× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,422.0 | 1,117.0 | 1.27× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,422.0 | 1,117.0 | 1.27× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,422.0 | 1,117.0 | 1.27× faster |
| zeros | 1,024 elements | 187.1 | 146.6 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,168.0 | 914.0 | 1.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 2,538.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 899.0 | 700.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 899.0 | 699.9 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,656.0 | 2,844.0 | 1.29× faster |
| in-place power | 3 elements | 892.5 | 694.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 899.0 | 699.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 899.0 | 699.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 699.0 | 1.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,954.0 | 7,719.0 | 1.29× faster |
| Array method: transpose | 1,024 elements | 204.7 | 158.5 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,574.5 | 1,219.0 | 1.29× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 347.1 | 267.7 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 1,016.0 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,320.0 | 1,016.0 | 1.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 1,016.0 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,320.0 | 1,016.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,320.0 | 1,016.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 1,016.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,320.0 | 1,016.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,320.0 | 1,016.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,320.5 | 1,016.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,321.0 | 1,016.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,299.0 | 999.0 | 1.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,320.0 | 1,015.0 | 1.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,320.0 | 1,015.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,998.0 | 2,298.0 | 1.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,453.0 | 2,641.0 | 1.31× faster |
| Output reuse: log2 | 8 × 3, float64 | 337.6 | 258.1 | 1.31× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,066.5 | 813.0 | 1.31× faster |
| maximum | 1,024 elements | 423.6 | 319.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 799.0 | 600.0 | 1.33× faster |
| in-place mod | 3 elements | 991.0 | 744.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,199.0 | 900.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,218.0 | 914.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,218.0 | 914.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,218.0 | 914.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,218.0 | 914.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.0 | 914.0 | 1.33× faster |
| float64 | scalar 1,024 | 109.3 | 82.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,219.0 | 914.5 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,198.0 | 2,399.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,625.0 | 1,219.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,218.5 | 914.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,656.0 | 2,742.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,422.0 | 1,066.5 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.0 | 1,066.5 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 600.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,198.0 | 2,398.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,219.0 | 914.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,219.0 | 914.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,219.0 | 914.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,219.0 | 914.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,219.0 | 914.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,219.0 | 914.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,219.0 | 914.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,219.0 | 914.0 | 1.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,219.0 | 914.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,219.0 | 914.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,219.0 | 914.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,219.0 | 914.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,199.0 | 899.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,199.0 | 899.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,625.0 | 1,218.0 | 1.33× faster |
| minimum | 1,024 elements | 422.4 | 316.0 | 1.34× faster |
| nvarray | 3 elements | 125.2 | 93.6 | 1.34× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,148.0 | 2,336.0 | 1.35× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,371.0 | 1,016.0 | 1.35× faster |
| add | 1,024 elements | 411.5 | 304.9 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,742.0 | 2,031.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,742.0 | 2,031.0 | 1.35× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,371.0 | 1,015.5 | 1.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,336.0 | 1,727.0 | 1.35× faster |
| unique | 1,024 elements | 8,072.8 | 5,966.6 | 1.35× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 949.5 | 700.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,452.5 | 2,539.0 | 1.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,430.0 | 6,196.0 | 1.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,430.0 | 6,196.0 | 1.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,304.2 | 958.1 | 1.36× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,016.6 | 744.6 | 1.37× faster |
| divide | 1,024 elements | 432.9 | 316.9 | 1.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,048.5 | 1,499.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 965.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,320.0 | 964.5 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,321.0 | 964.5 | 1.37× faster |
| multiply | 1,024 elements | 423.8 | 308.6 | 1.37× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,099.0 | 800.0 | 1.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 813.0 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 813.0 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 813.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 813.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 813.0 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 813.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 813.0 | 1.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 813.0 | 1.37× faster |
| in-place floor divide | 3 elements | 1,091.0 | 794.0 | 1.37× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,118.0 | 813.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,469.0 | 3,249.5 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,099.0 | 799.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,099.0 | 799.0 | 1.38× faster |
| subtract | 1,024 elements | 428.1 | 311.1 | 1.38× faster |
| Output reuse: maximum | 512 × 3, float64 | 744.6 | 541.1 | 1.38× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 799.0 | 1.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,096.5 | 3,698.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,516.8 | 9,044.1 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 899.0 | 649.5 | 1.38× faster |
| Output reuse: arcsin | 8 × 3, float64 | 357.4 | 258.2 | 1.38× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,799.0 | 1,299.0 | 1.38× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,243.0 | 896.5 | 1.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,249.5 | 900.0 | 1.39× faster |
| Arguments: take clip | 8 × 3, float64 | 704.1 | 505.8 | 1.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,348.0 | 2,398.0 | 1.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,399.0 | 1,000.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,399.0 | 1,000.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.0 | 1,016.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.0 | 1,016.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,422.0 | 1,016.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,422.0 | 1,016.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,422.0 | 1,016.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,422.0 | 1,016.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.0 | 1,016.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,422.0 | 1,016.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.0 | 1,016.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,422.0 | 1,016.0 | 1.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,399.0 | 999.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,399.0 | 999.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,399.0 | 999.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,399.0 | 999.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,399.0 | 999.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,399.0 | 999.0 | 1.40× faster |
| Output reuse: abs | 8 × 3, float64 | 278.0 | 198.5 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,422.0 | 1,015.0 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,422.0 | 1,015.0 | 1.40× faster |
| arange | 1,024 elements | 567.5 | 405.0 | 1.40× faster |
| Output reuse: signbit | 512 × 3, float64 | 431.8 | 307.8 | 1.40× faster |
| empty | 1,024 elements | 147.5 | 105.0 | 1.40× faster |
| concatenate | 3 elements | 374.1 | 266.3 | 1.40× faster |
| hypot | 1,024 elements | 3,982.0 | 2,832.7 | 1.41× faster |
| Arguments: empty like shape | 512 × 3, float64 | 342.2 | 243.2 | 1.41× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 426.4 | 1.41× faster |
| true divide | 1,024 elements | 456.7 | 324.3 | 1.41× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.5 | 863.5 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,398.0 | 1,699.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,406.3 | 5,246.9 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,219.0 | 863.5 | 1.41× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.0 | 863.5 | 1.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,438.0 | 1,727.0 | 1.41× faster |
| random.seed | seed value | 1,139.7 | 807.0 | 1.41× faster |
| sign | 1,024 elements | 648.7 | 458.3 | 1.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,676.7 | 8,954.1 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,726.0 | 1,219.0 | 1.42× faster |
| where(condition): 1d | 8 elements | 339.7 | 239.8 | 1.42× faster |
| Array method: reshape | 3 elements | 157.7 | 111.3 | 1.42× faster |
| concatenate | 1,024 elements | 645.4 | 454.6 | 1.42× faster |
| zeros | 3 elements | 123.1 | 86.7 | 1.42× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 536.1 | 377.2 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 2,285.5 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,758.0 | 2,640.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,758.0 | 2,640.0 | 1.42× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 515.7 | 361.9 | 1.42× faster |
| fromiter | 1,024 elements | 13,289.8 | 9,319.3 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 999.0 | 700.0 | 1.43× faster |
| in-place right shift | 3 elements | 991.0 | 694.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,015.5 | 711.0 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,998.0 | 2,099.0 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 793.4 | 555.4 | 1.43× faster |
| integer remainder | 1,024 elements, int64 | 1,541.0 | 1,076.0 | 1.43× faster |
| Output reuse: divmod | 8 × 3, float64 | 739.7 | 516.3 | 1.43× faster |
| Arguments: bincount weights | 8 elements | 426.4 | 297.5 | 1.43× faster |
| Output reuse: signbit | 8 × 3, float64 | 278.0 | 193.6 | 1.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,699.5 | 6,754.5 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,954.1 | 3,449.9 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,676.7 | 1,863.2 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,298.0 | 1,599.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,168.5 | 813.0 | 1.44× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 456.7 | 317.7 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,299.0 | 1,599.0 | 1.44× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,647.5 | 1,144.7 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,176.7 | 817.5 | 1.44× faster |
| Output reuse: isnan | 512 × 3, float64 | 471.6 | 327.6 | 1.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,656.0 | 2,539.0 | 1.44× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 357.0 | 247.9 | 1.44× faster |
| Arguments: empty like shape | 8 × 3, float64 | 357.1 | 247.9 | 1.44× faster |
| Output reuse: square | 512 × 3, float64 | 486.4 | 337.6 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 915.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,320.0 | 915.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.0 | 914.0 | 1.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 914.0 | 1.44× faster |
| Arguments: transpose axes | 8 × 3, float64 | 386.8 | 267.8 | 1.44× faster |
| Output reuse: arctan | 8 × 3, float64 | 387.2 | 268.0 | 1.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,299.0 | 899.0 | 1.44× faster |
| Output reuse: add | 512 × 3, float64 | 675.1 | 466.6 | 1.45× faster |
| empty | 3 elements | 121.7 | 84.1 | 1.45× faster |
| Output reuse: take | 8 × 3, float64 | 963.0 | 665.2 | 1.45× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,461.0 | 7,211.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,097.5 | 2,133.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 2,235.0 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,198.0 | 2,199.0 | 1.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,797.0 | 3,297.0 | 1.45× faster |
| atleast 1d | 3 elements | 209.7 | 144.1 | 1.46× faster |
| Output reuse: trunc | 512 × 3, float64 | 506.3 | 347.4 | 1.46× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,554.0 | 2,437.5 | 1.46× faster |
| atleast 1d | 1,024 elements | 205.2 | 140.6 | 1.46× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,099.0 | 749.5 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,199.0 | 1,499.0 | 1.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 749.5 | 1.47× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,031.4 | 8,874.2 | 1.47× faster |
| Arguments: transpose axes | 512 × 3, float64 | 466.1 | 317.3 | 1.47× faster |
| Output reuse: floor | 512 × 3, float64 | 496.4 | 337.5 | 1.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.0 | 168.6 | 1.47× faster |
| divmod | 1,024 elements | 4,780.2 | 3,246.7 | 1.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 277.9 | 188.7 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,844.0 | 1,930.0 | 1.47× faster |
| Output reuse: negative | 8 × 3, float64 | 278.0 | 188.6 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,422.0 | 964.5 | 1.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,574.5 | 1,066.5 | 1.48× faster |
| Output reuse: subtract | 512 × 3, float64 | 675.1 | 456.7 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,398.0 | 2,298.5 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,698.0 | 2,498.0 | 1.48× faster |
| flip | 1,024 elements | 352.8 | 238.0 | 1.48× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 695.0 | 466.7 | 1.49× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 724.0 | 486.0 | 1.49× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,852.0 | 6,602.0 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,659.7 | 2,452.2 | 1.49× faster |
| count nonzero | 1,024 elements | 501.8 | 335.9 | 1.49× faster |
| array | 3 elements | 205.3 | 137.3 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 813.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 899.0 | 600.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,199.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,199.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.5 | 813.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,523.0 | 1,016.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,219.0 | 813.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,219.0 | 813.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,219.0 | 813.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,349.5 | 900.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,523.5 | 1,016.0 | 1.50× faster |
| in-place left shift | 1,024 elements | 1,190.0 | 793.5 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,998.0 | 1,999.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,179.0 | 3,453.0 | 1.50× faster |
| Arguments: take wrap | 8 × 3, float64 | 714.1 | 476.1 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,656.0 | 2,437.5 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 417.0 | 278.0 | 1.50× faster |
| Output reuse: greater equal | 512 × 3, float64 | 536.1 | 357.4 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,998.0 | 1,998.5 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 387.2 | 258.1 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,656.0 | 2,437.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,047.0 | 2,031.0 | 1.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 267.8 | 178.5 | 1.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,438.0 | 1,625.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,399.0 | 1,599.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,399.0 | 1,599.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,099.0 | 1,399.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,099.0 | 1,399.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,099.0 | 1,399.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,523.0 | 1,015.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,523.0 | 1,015.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,523.0 | 1,015.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,199.0 | 799.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,199.0 | 799.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,199.0 | 799.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,199.0 | 799.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,199.0 | 799.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,199.0 | 799.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,199.0 | 799.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 893.0 | 595.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,219.0 | 812.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,219.0 | 812.0 | 1.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,049.5 | 699.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,524.0 | 1,015.0 | 1.50× faster |
| float64 | scalar 3 | 123.2 | 82.0 | 1.50× faster |
| Arguments: take clip | 512 × 3, float64 | 1,879.4 | 1,249.6 | 1.50× faster |
| fmax | 1,024 elements | 402.4 | 267.3 | 1.51× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 4,966.7 | 3,297.8 | 1.51× faster |
| Output reuse: round | 512 × 3, float64 | 972.9 | 645.3 | 1.51× faster |
| radians | 3 elements | 200.7 | 133.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,062.0 | 2,691.5 | 1.51× faster |
| flip | 3 elements | 356.2 | 236.0 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,925.7 | 1,936.0 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,098.0 | 2,049.0 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,996.0 | 3,298.0 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,996.0 | 3,298.0 | 1.51× faster |
| Output reuse: ceil | 512 × 3, float64 | 496.4 | 327.6 | 1.52× faster |
| Output reuse: rint | 512 × 3, float64 | 496.4 | 327.6 | 1.52× faster |
| random.rand | 1,024 elements | 3,679.1 | 2,423.1 | 1.52× faster |
| squeeze | 1 × 3 | 232.5 | 153.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,859.0 | 2,539.0 | 1.52× faster |
| Output reuse: exp | 8 × 3, float64 | 377.3 | 248.2 | 1.52× faster |
| isinf | 1,024 elements | 359.2 | 236.0 | 1.52× faster |
| nvarray | 1,024 elements | 193.9 | 127.3 | 1.52× faster |
| iterable | 1,024 elements | 108.3 | 71.1 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,249.5 | 2,133.0 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,113.3 | 4,666.1 | 1.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,472.5 | 965.0 | 1.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,310.8 | 1,514.0 | 1.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,641.0 | 1,726.5 | 1.53× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,258.0 | 6,703.5 | 1.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,336.0 | 1,523.0 | 1.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,336.0 | 1,523.0 | 1.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,336.5 | 1,523.0 | 1.53× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,223.0 | 7,313.0 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,602.6 | 1,042.6 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,062.0 | 2,641.0 | 1.54× faster |
| remainder | 3 elements | 243.5 | 158.3 | 1.54× faster |
| operator.floordiv | 1,024 elements | 1,143.3 | 743.2 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 397.1 | 258.1 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,062.0 | 2,640.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,031.5 | 1,320.0 | 1.54× faster |
| arctan | 1,024 elements | 3,339.3 | 2,169.7 | 1.54× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 704.1 | 456.2 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,699.0 | 1,099.0 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,699.0 | 1,099.0 | 1.55× faster |
| Array method: copy | 3 elements | 163.1 | 105.5 | 1.55× faster |
| pow | 3 elements | 248.1 | 160.4 | 1.55× faster |
| Arguments: bincount weights | 512 elements | 952.1 | 615.5 | 1.55× faster |
| integer greater equal | 1,024 elements, int64 | 402.0 | 259.6 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.4 | 407.0 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,148.0 | 2,032.0 | 1.55× faster |
| rad2deg | 3 elements | 202.4 | 130.5 | 1.55× faster |
| remainder | 1,024 elements | 4,419.3 | 2,848.8 | 1.55× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,277.5 | 5,332.5 | 1.55× faster |
| deg2rad | 3 elements | 200.9 | 129.3 | 1.55× faster |
| floor divide | 1,024 elements | 4,470.2 | 2,876.3 | 1.55× faster |
| in-place bitwise and | 1,024 elements | 1,388.0 | 893.0 | 1.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,399.0 | 900.0 | 1.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,399.0 | 900.0 | 1.55× faster |
| degrees | 3 elements | 202.4 | 130.2 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,421.0 | 914.0 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,422.0 | 914.5 | 1.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,399.0 | 899.5 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,798.0 | 1,799.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,399.0 | 899.5 | 1.56× faster |
| Output reuse: isfinite | 8 × 3, float64 | 278.0 | 178.7 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,422.0 | 914.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,422.0 | 914.0 | 1.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,422.0 | 914.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,399.0 | 899.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,399.0 | 899.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,399.0 | 899.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,399.0 | 899.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,399.0 | 899.0 | 1.56× faster |
| integer greater | 1,024 elements, int64 | 407.0 | 261.5 | 1.56× faster |
| greater | 1,024 elements | 388.9 | 249.7 | 1.56× faster |
| equal | 1,024 elements | 385.8 | 247.7 | 1.56× faster |
| Array method: astype | 1,024 elements | 433.2 | 278.1 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 401.2 | 257.3 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,897.0 | 2,498.0 | 1.56× faster |
| power | 3 elements | 248.9 | 159.3 | 1.56× faster |
| vecdot | 1,024 elements | 725.9 | 464.5 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,249.5 | 799.5 | 1.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,540.0 | 1,625.0 | 1.56× faster |
| operator.divmod | 1,024 elements | 1,823.7 | 1,166.7 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,249.5 | 799.0 | 1.56× faster |
| add | 3 elements | 229.0 | 146.4 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,598.0 | 2,298.0 | 1.57× faster |
| greater equal | 1,024 elements | 386.2 | 246.6 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 382.2 | 243.9 | 1.57× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,042.4 | 665.1 | 1.57× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,285.5 | 9,750.0 | 1.57× faster |
| less equal | 1,024 elements | 387.7 | 247.0 | 1.57× faster |
| integer divmod | 1,024 elements, int64 | 1,755.2 | 1,117.3 | 1.57× faster |
| in-place bitwise or | 3 elements | 1,091.0 | 694.0 | 1.57× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 421.5 | 268.1 | 1.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,099.0 | 699.0 | 1.57× faster |
| integer less | 1,024 elements, int64 | 404.4 | 257.2 | 1.57× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,750.0 | 6,195.0 | 1.57× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,034.0 | 4,467.6 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,280.5 | 3,352.0 | 1.58× faster |
| Array method: copy | 1,024 elements | 298.0 | 189.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,046.0 | 1,930.0 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,998.0 | 1,899.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,047.0 | 1,930.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,047.0 | 1,930.0 | 1.58× faster |
| sin out | 8 elements | 304.7 | 193.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,047.0 | 1,929.0 | 1.58× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 486.5 | 307.7 | 1.58× faster |
| mod | 3 elements | 245.8 | 155.4 | 1.58× faster |
| less | 1,024 elements | 388.2 | 245.4 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,243.0 | 5,840.5 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,298.0 | 1,449.5 | 1.59× faster |
| integer operator.greater equal | 1,024 elements, int64 | 404.4 | 254.9 | 1.59× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,379.5 | 5,281.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,157.0 | 6,399.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,742.0 | 1,727.0 | 1.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,742.0 | 1,727.0 | 1.59× faster |
| multiply | 3 elements | 233.1 | 146.8 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,698.5 | 1,699.0 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,349.1 | 849.4 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,742.0 | 1,726.0 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,548.0 | 1,599.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,179.0 | 3,250.0 | 1.59× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,430.0 | 5,281.5 | 1.60× faster |
| var | 1,024 elements | 5,258.6 | 3,292.1 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,199.0 | 749.5 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,874.5 | 3,046.0 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,599.0 | 999.0 | 1.60× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,599.0 | 999.0 | 1.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,032.0 | 1,269.5 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,625.0 | 1,015.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 749.5 | 1.60× faster |
| subtract | 3 elements | 237.5 | 148.1 | 1.60× faster |
| fmax | 3 elements | 233.5 | 145.6 | 1.60× faster |
| mod | 1,024 elements | 4,408.5 | 2,747.0 | 1.60× faster |
| Array method: flatten | 3 elements | 168.3 | 104.8 | 1.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,296.5 | 3,298.0 | 1.61× faster |
| Output reuse: expm1 | 8 × 3, float64 | 407.0 | 253.2 | 1.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,449.0 | 900.0 | 1.61× faster |
| Output reuse: sign | 8 × 3, float64 | 287.9 | 178.7 | 1.61× faster |
| Output reuse: not equal | 512 × 3, float64 | 575.8 | 357.4 | 1.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,793.0 | 1,727.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,748.5 | 1,699.0 | 1.62× faster |
| integer operator.less | 1,024 elements, int64 | 419.1 | 258.3 | 1.62× faster |
| frombuffer.writable | 1,024 elements | 177.4 | 109.3 | 1.62× faster |
| in-place power | 1,024 elements | 1,289.0 | 794.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,320.0 | 813.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 813.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,320.0 | 813.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.0 | 813.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,299.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,299.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,299.5 | 800.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,961.0 | 2,438.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,281.0 | 3,250.0 | 1.62× faster |
| where(condition): 2d | 8 × 2 | 519.7 | 319.8 | 1.63× faster |
| logical xor | 1,024 elements | 831.2 | 511.4 | 1.63× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,320.0 | 812.1 | 1.63× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 812.0 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,299.0 | 799.0 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,357.1 | 1,449.4 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,751.0 | 5,992.0 | 1.63× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,675.6 | 1,643.1 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,128.0 | 3,148.0 | 1.63× faster |
| integer operator.greater | 1,024 elements, int64 | 424.0 | 260.2 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,532.0 | 5,230.5 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,148.5 | 1,929.0 | 1.63× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,969.5 | 6,704.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,656.0 | 2,234.0 | 1.64× faster |
| integer operator.equal | 1,024 elements, int64 | 419.7 | 256.4 | 1.64× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,303.0 | 9,332.3 | 1.64× faster |
| Array method: flatten | 1,024 elements | 312.7 | 190.6 | 1.64× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,878.8 | 1,144.2 | 1.64× faster |
| indices | 32 × 32 | 2,136.9 | 1,300.8 | 1.64× faster |
| iterable | 3 elements | 111.3 | 67.6 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,843.5 | 1,727.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,798.0 | 1,698.5 | 1.65× faster |
| fmin | 1,024 elements | 438.7 | 266.3 | 1.65× faster |
| integer operator.less equal | 1,024 elements, int64 | 422.9 | 256.7 | 1.65× faster |
| integer subtract | 1,024 elements, int64 | 446.1 | 270.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,351.0 | 2,031.0 | 1.65× faster |
| Output reuse: sqrt | 8 × 3, float64 | 327.6 | 198.5 | 1.65× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,649.0 | 999.0 | 1.65× faster |
| Output reuse: negative | 512 × 3, float64 | 516.2 | 312.7 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,859.0 | 2,336.0 | 1.65× faster |
| take | 1,024 elements | 1,088.1 | 658.3 | 1.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,227.0 | 4,976.5 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,648.5 | 1,599.0 | 1.66× faster |
| unravel index | 1,024 elements | 1,627.2 | 978.8 | 1.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,499.0 | 900.0 | 1.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,539.0 | 1,524.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,523.0 | 914.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 991.5 | 595.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,498.0 | 1,499.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,499.0 | 899.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,063.0 | 2,438.0 | 1.67× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,349.1 | 809.5 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,157.0 | 6,094.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,062.0 | 2,437.0 | 1.67× faster |
| in-place left shift | 3 elements | 992.0 | 595.0 | 1.67× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,499.0 | 899.0 | 1.67× faster |
| log1p | 1,024 elements | 4,957.5 | 2,969.7 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,328.0 | 4,977.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,149.0 | 1,878.5 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,942.4 | 4,140.0 | 1.68× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,894.5 | 1,726.0 | 1.68× faster |
| prod | 1,024 elements | 1,846.3 | 1,100.5 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 5,271.7 | 3,137.3 | 1.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,271.7 | 3,137.2 | 1.68× faster |
| 3D vector addition | pre-existing rows | 259.2 | 153.9 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,929.0 | 1.68× faster |
| bitwise and | 1,024 elements | 452.1 | 268.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,698.0 | 1,599.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,698.0 | 1,599.0 | 1.69× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.4 | 154.3 | 1.69× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,349.0 | 799.0 | 1.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,349.0 | 799.0 | 1.69× faster |
| not equal | 1,024 elements | 417.5 | 247.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,817.5 | 6,398.0 | 1.69× faster |
| power | 1,024 elements | 6,607.0 | 3,906.0 | 1.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,099.0 | 649.5 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,468.0 | 2,640.0 | 1.69× faster |
| bincount | 3 elements | 207.7 | 122.7 | 1.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,234.5 | 1,320.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,961.0 | 2,336.0 | 1.70× faster |
| 3D vector subtraction | pre-existing rows | 262.3 | 154.6 | 1.70× faster |
| integer multiply | 1,024 elements, int64 | 583.5 | 343.8 | 1.70× faster |
| integer pow | 1,024 elements, int64 | 1,333.7 | 784.8 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,698.5 | 999.0 | 1.70× faster |
| pow | 1,024 elements | 6,616.0 | 3,885.7 | 1.70× faster |
| Output reuse: greater | 512 × 3, float64 | 625.5 | 367.3 | 1.70× faster |
| left shift | 1,024 elements | 493.6 | 289.5 | 1.71× faster |
| Output reuse: isinf | 8 × 3, float64 | 287.9 | 168.8 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,449.0 | 849.5 | 1.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,946.0 | 1,727.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,055.0 | 5,891.0 | 1.71× faster |
| 2D vector addition | pre-existing rows | 259.5 | 152.0 | 1.71× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 814.1 | 476.5 | 1.71× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,661.3 | 3,312.8 | 1.71× faster |
| Output reuse: cos | 8 × 3, float64 | 407.1 | 238.2 | 1.71× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,594.0 | 7,363.5 | 1.71× faster |
| log2 | 1,024 elements | 3,588.7 | 2,098.2 | 1.71× faster |
| log | 1,024 elements | 3,513.2 | 2,054.0 | 1.71× faster |
| operator.xor | 1,024 elements | 459.2 | 268.3 | 1.71× faster |
| floor divide | 3 elements | 240.8 | 140.6 | 1.71× faster |
| integer not equal | 1,024 elements, int64 | 419.8 | 245.1 | 1.71× faster |
| fabs | 3 elements | 237.5 | 138.6 | 1.71× faster |
| Output reuse: tan | 8 × 3, float64 | 357.4 | 208.5 | 1.71× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,282.5 | 10,665.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,656.0 | 2,132.5 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,398.5 | 1,399.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,219.0 | 711.0 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,219.0 | 711.0 | 1.71× faster |
| around.decimals | 1,024 elements | 2,110.1 | 1,228.2 | 1.72× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.2 | 337.2 | 1.72× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,983.8 | 2,894.0 | 1.72× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,574.5 | 914.0 | 1.72× faster |
| 2D vector subtraction | pre-existing rows | 268.4 | 155.8 | 1.72× faster |
| bitwise xor | 1,024 elements | 465.7 | 269.8 | 1.73× faster |
| trunc | 1,024 elements | 392.5 | 227.1 | 1.73× faster |
| Output reuse: invert | 8 × 3, int64 | 317.7 | 183.6 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 502.0 | 289.7 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,640.0 | 1,523.5 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 499.6 | 288.3 | 1.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,299.5 | 749.5 | 1.73× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 749.5 | 1.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,274.0 | 734.4 | 1.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,633.0 | 4,976.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,351.0 | 1,930.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,352.0 | 1,930.0 | 1.74× faster |
| Output reuse: trunc | 8 × 3, float64 | 327.6 | 188.6 | 1.74× faster |
| Output reuse: floor | 8 × 3, float64 | 327.6 | 188.6 | 1.74× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 466.6 | 268.1 | 1.74× faster |
| round.decimals | 1,024 elements | 2,069.9 | 1,188.5 | 1.74× faster |
| Arguments: astype dtype | 512 × 3, float64 | 604.9 | 347.1 | 1.74× faster |
| Output reuse: fabs | 8 × 3, float64 | 337.6 | 193.6 | 1.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,399.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,399.0 | 800.0 | 1.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,399.0 | 800.0 | 1.75× faster |
| Array method: all | 1,024 elements | 742.2 | 424.4 | 1.75× faster |
| in-place bitwise or | 1,024 elements | 1,388.0 | 793.5 | 1.75× faster |
| Output reuse: isnan | 8 × 3, float64 | 278.0 | 158.9 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,399.0 | 799.5 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,399.0 | 799.5 | 1.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,532.0 | 4,875.0 | 1.75× faster |
| in-place bitwise xor | 1,024 elements | 1,388.0 | 793.0 | 1.75× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,798.0 | 1,598.5 | 1.75× faster |
| Output reuse: arccos | 8 × 3, float64 | 417.0 | 238.2 | 1.75× faster |
| right shift | 1,024 elements | 534.2 | 305.1 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,399.0 | 799.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,399.0 | 799.0 | 1.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,399.0 | 799.0 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,422.0 | 812.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,399.5 | 799.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 799.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 799.0 | 1.75× faster |
| expm1 | 3 elements | 215.1 | 122.7 | 1.75× faster |
| bitwise or | 1,024 elements | 469.4 | 267.7 | 1.75× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 922.4 | 525.7 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 288.0 | 163.8 | 1.76× faster |
| Output reuse: abs | 512 × 3, float64 | 506.3 | 287.9 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 433.2 | 246.3 | 1.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,649.0 | 5,484.5 | 1.76× faster |
| arcsin | 3 elements | 217.1 | 123.2 | 1.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,401.5 | 1,930.0 | 1.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.5 | 124.5 | 1.76× faster |
| fromiter | 3 elements | 418.2 | 237.2 | 1.76× faster |
| exp | 1,024 elements | 2,745.6 | 1,557.1 | 1.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,047.0 | 1,727.0 | 1.76× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,047.0 | 1,727.0 | 1.76× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 824.0 | 466.6 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,296.0 | 2,998.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,336.0 | 1,320.0 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 436.3 | 246.2 | 1.77× faster |
| Output reuse: copysign | 8 × 3, float64 | 387.2 | 218.4 | 1.77× faster |
| operator.left shift | 1,024 elements | 512.5 | 289.0 | 1.77× faster |
| isfinite | 1,024 elements | 352.8 | 198.7 | 1.78× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 634.7 | 357.4 | 1.78× faster |
| 3D vector component-wise multiplication | pre-existing rows | 263.9 | 148.6 | 1.78× faster |
| integer operator.multiply | 1,024 elements, int64 | 639.9 | 360.3 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,599.0 | 900.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,599.0 | 900.0 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,198.0 | 1,799.0 | 1.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,625.0 | 914.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,578.5 | 6,500.5 | 1.78× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,194.1 | 669.5 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,539.0 | 1,422.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,539.0 | 1,422.0 | 1.79× faster |
| array split | 1,024 elements | 4,265.9 | 2,385.9 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,357.4 | 2,436.8 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,453.0 | 1,930.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,453.0 | 1,929.0 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 461.0 | 257.4 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,918.0 | 6,094.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,918.5 | 6,094.0 | 1.79× faster |
| square | 1,024 elements | 387.5 | 216.1 | 1.79× faster |
| signbit | 3 elements | 207.7 | 115.8 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,799.0 | 1,000.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,742.5 | 1,524.0 | 1.80× faster |
| integer operator.subtract | 1,024 elements, int64 | 510.4 | 283.6 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,742.0 | 1,523.5 | 1.80× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,396.0 | 2,998.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,742.0 | 1,523.0 | 1.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,742.0 | 1,523.0 | 1.80× faster |
| Output reuse: sin | 8 × 3, float64 | 357.4 | 198.5 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,301.0 | 1,828.0 | 1.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,301.0 | 1,828.0 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,596.0 | 3,098.0 | 1.81× faster |
| floor | 1,024 elements | 348.1 | 192.7 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,375.5 | 6,297.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,376.0 | 6,297.0 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,597.0 | 3,098.0 | 1.81× faster |
| Output reuse: floor divide | 8 × 3, float64 | 466.7 | 258.1 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,774.0 | 2,640.0 | 1.81× faster |
| operator.right shift | 1,024 elements | 551.3 | 304.6 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,945.0 | 1,625.0 | 1.81× faster |
| trunc | 3 elements | 240.5 | 132.7 | 1.81× faster |
| arcsinh | 1,024 elements | 6,320.4 | 3,485.9 | 1.81× faster |
| Output reuse: exp | 512 × 3, float64 | 4,606.5 | 2,531.6 | 1.82× faster |
| copysign | 3 elements | 255.9 | 140.6 | 1.82× faster |
| isnan | 1,024 elements | 364.7 | 200.2 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,148.0 | 1,727.0 | 1.82× faster |
| frombuffer | 3 elements | 188.3 | 103.3 | 1.82× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,149.0 | 1,727.0 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,149.0 | 1,727.0 | 1.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,149.0 | 1,727.0 | 1.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,148.5 | 1,726.5 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,148.0 | 1,726.0 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,148.0 | 1,726.0 | 1.82× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,032.0 | 8,227.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,852.0 | 5,383.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,099.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,099.5 | 600.0 | 1.83× faster |
| in-place floor divide | 1,024 elements | 2,181.0 | 1,190.0 | 1.83× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,675.5 | 914.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,938.0 | 4,875.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,235.0 | 1,219.0 | 1.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,352.0 | 1,828.0 | 1.83× faster |
| arctan2 | 3 elements | 242.2 | 132.0 | 1.83× faster |
| integer power | 1,024 elements, int64 | 1,307.2 | 711.8 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,578.5 | 6,298.0 | 1.84× faster |
| arange | 3 elements | 258.9 | 140.7 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,554.0 | 1,929.5 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,555.0 | 1,930.0 | 1.84× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,185.2 | 3,345.7 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,758.0 | 2,031.0 | 1.85× faster |
| logical xor | 3 elements | 235.2 | 127.1 | 1.85× faster |
| true divide | 3 elements | 230.4 | 124.5 | 1.85× faster |
| fmin | 3 elements | 276.7 | 149.5 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,641.0 | 1,422.0 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,321.0 | 711.0 | 1.86× faster |
| frombuffer.writable | 3 elements | 195.8 | 105.3 | 1.86× faster |
| rint | 1,024 elements | 326.9 | 175.4 | 1.86× faster |
| integer operator.power | 1,024 elements, int64 | 1,390.4 | 745.9 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,173.0 | 5,993.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,503.5 | 1,878.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,265.0 | 2,285.0 | 1.87× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,798.0 | 1,499.0 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,844.0 | 1,522.9 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,578.5 | 6,196.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,395.0 | 5,027.5 | 1.87× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,302.0 | 3,906.7 | 1.87× faster |
| sinh | 3 elements | 249.9 | 133.7 | 1.87× faster |
| operator.divmod | 3 elements | 545.5 | 291.8 | 1.87× faster |
| divide | 3 elements | 226.5 | 121.1 | 1.87× faster |
| Array method: max | 1,024 elements | 429.7 | 229.6 | 1.87× faster |
| Output reuse: divide | 512 × 3, float64 | 724.7 | 387.2 | 1.87× faster |
| square | 3 elements | 240.0 | 128.2 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 873.6 | 466.6 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 873.7 | 466.6 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,523.0 | 813.0 | 1.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,499.0 | 800.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,499.0 | 799.5 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,665.0 | 5,688.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,047.0 | 1,625.0 | 1.88× faster |
| ceil | 1,024 elements | 356.3 | 190.0 | 1.88× faster |
| logical and | 1,024 elements | 729.5 | 389.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,499.0 | 799.0 | 1.88× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,992.2 | 15,453.4 | 1.88× faster |
| ndim | 3 elements | 160.5 | 85.5 | 1.88× faster |
| Output reuse: remainder | 8 × 3, float64 | 466.6 | 248.2 | 1.88× faster |
| interp.periodic | 1,024 elements | 22,189.2 | 11,792.7 | 1.88× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.0 | 1,727.0 | 1.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.0 | 1,727.0 | 1.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 1,727.0 | 1.88× faster |
| Output reuse: logical not | 512 × 3, float64 | 953.0 | 506.3 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,249.5 | 1,726.0 | 1.88× faster |
| Output reuse: clip | 512 × 3, float64 | 1,831.7 | 972.9 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,726.0 | 1.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,726.0 | 1.88× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,726.0 | 1.88× faster |
| ndim | 1,024 elements | 161.0 | 85.5 | 1.88× faster |
| random.uniform | 1,024 elements | 4,631.8 | 2,454.9 | 1.89× faster |
| arcsinh | 3 elements | 255.9 | 135.6 | 1.89× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,283.7 | 14,973.7 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,453.0 | 1,828.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,836.5 | 4,672.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 882.7 | 466.6 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,656.0 | 1,929.0 | 1.90× faster |
| atleast 2d | 1,024 elements | 390.0 | 205.7 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,697.0 | 1,948.5 | 1.90× faster |
| Array method: min | 1,024 elements | 427.9 | 225.3 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,930.0 | 1,015.5 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,930.0 | 1,015.0 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,930.0 | 1,015.0 | 1.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,930.0 | 1,015.0 | 1.90× faster |
| Output reuse: minimum | 512 × 3, float64 | 888.6 | 466.6 | 1.90× faster |
| floor | 3 elements | 191.2 | 100.2 | 1.91× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,297.0 | 2,248.5 | 1.91× faster |
| integer negative | 1,024 elements, int64 | 366.2 | 191.6 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,235.0 | 1,168.0 | 1.91× faster |
| Array method: astype | 3 elements | 214.7 | 112.2 | 1.91× faster |
| arcsin | 1,024 elements | 3,940.5 | 2,057.4 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,336.0 | 1,219.0 | 1.92× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,782.0 | 6,145.0 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,169.2 | 609.6 | 1.92× faster |
| logical or | 3 elements | 236.9 | 122.9 | 1.93× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,221.6 | 1,151.6 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,699.0 | 1,399.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,699.0 | 1,399.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,946.0 | 1,524.0 | 1.93× faster |
| integer less | 3 elements, int64 | 234.5 | 121.3 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,946.0 | 1,523.0 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 595.7 | 307.8 | 1.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,148.0 | 1,625.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,149.0 | 1,625.0 | 1.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,351.0 | 1,727.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,352.0 | 1,727.0 | 1.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,298.0 | 1,699.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,352.0 | 1,726.5 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 327.6 | 168.7 | 1.94× faster |
| Output reuse: round | 8 × 3, float64 | 675.1 | 347.5 | 1.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,554.0 | 1,828.5 | 1.94× faster |
| Output reuse: left shift | 512 × 3, int64 | 695.0 | 357.4 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,477.0 | 5,891.0 | 1.95× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,413.2 | 724.8 | 1.95× faster |
| minimum | 3 elements | 236.6 | 121.2 | 1.95× faster |
| log10 | 3 elements | 243.5 | 124.7 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,367.0 | 2,234.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,367.0 | 2,234.0 | 1.95× faster |
| atleast 2d | 3 elements | 386.5 | 197.7 | 1.95× faster |
| rint | 3 elements | 202.2 | 103.3 | 1.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,159.5 | 3,656.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,773.0 | 2,437.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,180.0 | 2,641.0 | 1.96× faster |
| maximum | 3 elements | 238.5 | 121.5 | 1.96× faster |
| log1p | 3 elements | 242.0 | 123.2 | 1.96× faster |
| copy | 1,024 elements | 462.6 | 235.5 | 1.96× faster |
| positive | 3 elements | 188.6 | 96.0 | 1.96× faster |
| diagonal | 32 × 32 | 506.8 | 257.9 | 1.97× faster |
| var | 3 elements | 5,597.5 | 2,848.4 | 1.97× faster |
| arctan | 3 elements | 233.5 | 118.7 | 1.97× faster |
| hypot | 3 elements | 235.3 | 119.6 | 1.97× faster |
| bincount | 1,024 elements | 1,072.7 | 545.0 | 1.97× faster |
| abs | 1,024 elements | 342.6 | 173.8 | 1.97× faster |
| integer power | 3 elements, int64 | 230.7 | 116.9 | 1.97× faster |
| negative | 1,024 elements | 354.2 | 179.3 | 1.98× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,081.9 | 5,102.9 | 1.98× faster |
| integer remainder | 3 elements, int64 | 217.7 | 110.1 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 3,750.9 | 1,893.4 | 1.98× faster |
| fmin.different | 1,024 elements | 420.8 | 212.2 | 1.98× faster |
| logical or | 1,024 elements | 718.4 | 361.6 | 1.99× faster |
| integer add | 1,024 elements, int64 | 467.0 | 234.6 | 1.99× faster |
| logical and | 3 elements | 238.7 | 119.5 | 2.00× faster |
| array split | 3 elements | 3,712.0 | 1,858.2 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,199.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,399.0 | 700.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,199.0 | 599.9 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,799.0 | 900.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,031.0 | 1,016.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,453.0 | 1,727.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,828.0 | 914.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,031.0 | 1,015.5 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,828.0 | 914.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,625.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,844.0 | 1,422.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,844.0 | 1,422.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,844.0 | 1,422.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,844.0 | 1,422.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,062.0 | 2,031.0 | 2.00× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,360.0 | 5,180.0 | 2.00× faster |
| sqrt out | 8 elements | 325.0 | 162.5 | 2.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 397.2 | 198.6 | 2.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 536.1 | 268.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,698.0 | 1,848.5 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,641.0 | 1,320.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,437.0 | 1,218.0 | 2.00× faster |
| left shift | 3 elements | 232.1 | 116.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,032.0 | 1,015.5 | 2.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,032.0 | 1,015.5 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,032.0 | 1,015.5 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,031.0 | 1,015.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,031.0 | 1,015.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,930.0 | 964.5 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,930.0 | 964.5 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,930.0 | 964.5 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,599.0 | 799.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,199.0 | 599.0 | 2.00× faster |
| split | 1,024 elements | 4,775.7 | 2,384.9 | 2.00× faster |
| integer operator.negative | 1,024 elements, int64 | 389.2 | 194.3 | 2.00× faster |
| integer pow | 3 elements, int64 | 234.7 | 117.0 | 2.01× faster |
| ceil | 3 elements | 204.3 | 101.7 | 2.01× faster |
| not equal | 3 elements | 238.9 | 118.9 | 2.01× faster |
| bitwise or | 3 elements | 227.3 | 113.1 | 2.01× faster |
| bitwise and | 3 elements | 228.7 | 113.6 | 2.01× faster |
| bitwise xor | 3 elements | 227.2 | 112.8 | 2.01× faster |
| linalg.norm | 1,024 elements | 1,093.6 | 542.8 | 2.01× faster |
| integer not equal | 3 elements, int64 | 235.4 | 116.8 | 2.02× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,387.1 | 15,058.7 | 2.02× faster |
| diagonal | 1 × 3 | 502.3 | 248.9 | 2.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,534.5 | 2,742.0 | 2.02× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,539.1 | 4,229.3 | 2.02× faster |
| integer greater equal | 3 elements, int64 | 248.7 | 123.1 | 2.02× faster |
| integer equal | 3 elements, int64 | 234.6 | 116.0 | 2.02× faster |
| right shift | 3 elements | 233.4 | 115.4 | 2.02× faster |
| integer less equal | 3 elements, int64 | 246.6 | 121.8 | 2.02× faster |
| absolute | 1,024 elements | 351.8 | 173.5 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,247.5 | 1,599.0 | 2.03× faster |
| Output reuse: less equal | 512 × 3, float64 | 625.4 | 307.8 | 2.03× faster |
| Output reuse: equal | 512 × 3, float64 | 625.5 | 307.8 | 2.03× faster |
| Output reuse: less | 512 × 3, float64 | 625.5 | 307.8 | 2.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,173.0 | 5,484.5 | 2.04× faster |
| Output reuse: hypot | 8 × 3, float64 | 526.2 | 258.1 | 2.04× faster |
| integer divide | 1,024 elements, int64 | 1,160.4 | 568.6 | 2.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,594.3 | 2,740.1 | 2.04× faster |
| Output reuse: sinh | 8 × 3, float64 | 466.6 | 228.4 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,488.5 | 1,218.0 | 2.04× faster |
| Output reuse: add | 8 × 3, float64 | 466.6 | 228.3 | 2.04× faster |
| integer true divide | 1,024 elements, int64 | 1,162.7 | 567.5 | 2.05× faster |
| Output reuse: less | 8 × 3, float64 | 407.0 | 198.6 | 2.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,881.7 | 15,063.6 | 2.05× faster |
| copy | 3 elements | 299.6 | 146.1 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 387.2 | 188.7 | 2.05× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,980.5 | 964.5 | 2.05× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,848.5 | 900.0 | 2.05× faster |
| Output reuse: take | 512 × 3, float64 | 2,060.1 | 1,002.7 | 2.05× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 317.7 | 154.6 | 2.05× faster |
| equal | 3 elements | 236.8 | 115.1 | 2.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,645.0 | 6,144.5 | 2.06× faster |
| greater equal | 3 elements | 239.2 | 116.2 | 2.06× faster |
| expm1 | 1,024 elements | 3,487.4 | 1,692.3 | 2.06× faster |
| exp | 3 elements | 205.2 | 99.4 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,148.0 | 1,523.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,149.0 | 1,523.0 | 2.07× faster |
| log | 3 elements | 240.5 | 116.3 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.7 | 287.9 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,945.5 | 1,422.0 | 2.07× faster |
| greater | 3 elements | 237.8 | 114.7 | 2.07× faster |
| integer greater | 3 elements, int64 | 249.1 | 120.1 | 2.07× faster |
| less equal | 3 elements | 239.2 | 115.1 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,539.0 | 1,219.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,539.0 | 1,219.0 | 2.08× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,157.0 | 4,875.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,539.5 | 1,218.5 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,539.0 | 1,218.0 | 2.08× faster |
| unique: return counts | 512 elements | 6,850.5 | 3,282.9 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,875.0 | 2,336.0 | 2.09× faster |
| cos | 3 elements | 205.6 | 98.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,336.0 | 1,118.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,219.0 | 6,805.0 | 2.09× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,247.9 | 597.1 | 2.09× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,669.0 | 9,852.0 | 2.10× faster |
| integer operator.add | 1,024 elements, int64 | 508.1 | 242.1 | 2.10× faster |
| integer add | 3 elements, int64 | 232.8 | 110.9 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,265.0 | 2,031.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,266.0 | 2,031.0 | 2.10× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,132.5 | 1,015.0 | 2.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,133.0 | 1,015.0 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,594.0 | 5,992.0 | 2.10× faster |
| integer subtract | 3 elements, int64 | 232.9 | 110.8 | 2.10× faster |
| less | 3 elements | 240.9 | 114.6 | 2.10× faster |
| integer positive | 3 elements, int64 | 217.3 | 103.3 | 2.10× faster |
| arccos | 3 elements | 206.3 | 98.0 | 2.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,999.0 | 949.5 | 2.11× faster |
| Output reuse: fmin | 8 × 3, float64 | 397.1 | 188.6 | 2.11× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,031.0 | 964.5 | 2.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,031.0 | 964.5 | 2.11× faster |
| integer multiply | 3 elements, int64 | 236.3 | 112.1 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,929.0 | 914.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,929.0 | 914.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,929.5 | 914.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,930.0 | 914.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,930.0 | 914.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,930.0 | 914.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,930.0 | 914.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,930.0 | 914.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,930.0 | 914.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,930.0 | 914.0 | 2.11× faster |
| isnan | 3 elements | 208.2 | 98.4 | 2.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,656.0 | 1,727.0 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,656.0 | 1,727.0 | 2.12× faster |
| isfinite | 3 elements | 242.0 | 114.3 | 2.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,656.5 | 1,727.0 | 2.12× faster |
| log2 | 3 elements | 248.4 | 117.3 | 2.12× faster |
| isscalar | 3 elements | 515.7 | 243.0 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 262.1 | 123.5 | 2.12× faster |
| sin | 3 elements | 208.2 | 98.1 | 2.12× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,726.0 | 813.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,398.0 | 1,599.0 | 2.13× faster |
| logical not | 1,024 elements | 634.5 | 298.5 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,699.0 | 799.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,019.5 | 5,180.0 | 2.13× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,157.0 | 4,774.0 | 2.13× faster |
| Output reuse: multiply | 8 × 3, float64 | 402.1 | 188.7 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.0 | 1,524.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 1,524.0 | 2.13× faster |
| tan | 1,024 elements | 4,133.6 | 1,938.3 | 2.13× faster |
| Output reuse: power | 8 × 3, float64 | 625.4 | 292.9 | 2.14× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 466.1 | 218.2 | 2.14× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 466.1 | 218.2 | 2.14× faster |
| empty like | 3 elements | 199.7 | 93.4 | 2.14× faster |
| integer divmod | 3 elements, int64 | 543.4 | 254.1 | 2.14× faster |
| tan | 3 elements | 211.3 | 98.8 | 2.14× faster |
| integer negative | 3 elements, int64 | 218.8 | 102.3 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,004.5 | 4,672.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,664.0 | 4,976.0 | 2.14× faster |
| operator.floordiv | 3 elements | 248.3 | 115.8 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,707.5 | 1,727.0 | 2.15× faster |
| bitwise not | 3 elements | 199.6 | 92.9 | 2.15× faster |
| bitwise invert | 3 elements | 200.5 | 93.3 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,367.0 | 2,031.0 | 2.15× faster |
| operator.xor | 3 elements | 255.8 | 118.9 | 2.15× faster |
| in-place right shift | 1,024 elements | 1,388.0 | 645.0 | 2.15× faster |
| 3D vector component-wise division | pre-existing rows | 262.0 | 121.7 | 2.15× faster |
| sign | 3 elements | 206.1 | 95.7 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,266.0 | 1,980.0 | 2.15× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 108.3 | 2.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,164.0 | 1,930.0 | 2.16× faster |
| Output reuse: maximum | 8 × 3, float64 | 407.1 | 188.6 | 2.16× faster |
| Output reuse: left shift | 8 × 3, int64 | 536.1 | 248.2 | 2.16× faster |
| integer operator.greater equal | 3 elements, int64 | 269.8 | 124.9 | 2.16× faster |
| column stack | 1,024 elements | 1,630.2 | 754.2 | 2.16× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,059.2 | 489.6 | 2.16× faster |
| fmin.different | 3 elements | 242.0 | 111.8 | 2.16× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,299.0 | 600.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,299.5 | 600.0 | 2.17× faster |
| Output reuse: tan | 512 × 3, float64 | 5,827.7 | 2,690.5 | 2.17× faster |
| integer maximum | 3 elements, int64 | 244.6 | 112.9 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,641.0 | 1,219.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,641.0 | 1,219.0 | 2.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,980.5 | 914.0 | 2.17× faster |
| isinf | 3 elements | 243.5 | 112.3 | 2.17× faster |
| split | 3 elements | 4,215.8 | 1,943.2 | 2.17× faster |
| operator.left shift | 3 elements | 252.8 | 116.5 | 2.17× faster |
| size | 1,024 elements | 197.3 | 90.9 | 2.17× faster |
| logical not | 3 elements | 205.6 | 94.6 | 2.17× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.1 | 122.7 | 2.18× faster |
| Output reuse: invert | 512 × 3, int64 | 605.6 | 278.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 252.7 | 116.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,437.0 | 1,118.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,534.5 | 2,539.0 | 2.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,438.0 | 1,118.0 | 2.18× faster |
| signbit | 1,024 elements | 346.8 | 159.0 | 2.18× faster |
| size | 3 elements | 197.3 | 90.4 | 2.18× faster |
| integer operator.less | 3 elements, int64 | 265.5 | 121.3 | 2.19× faster |
| integer operator.greater | 3 elements, int64 | 268.2 | 122.4 | 2.19× faster |
| sqrt | 3 elements | 200.5 | 91.5 | 2.19× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,894.0 | 1,320.0 | 2.19× faster |
| integer operator.less equal | 3 elements, int64 | 268.4 | 122.4 | 2.19× faster |
| integer operator.equal | 3 elements, int64 | 267.6 | 122.0 | 2.19× faster |
| integer minimum | 3 elements, int64 | 246.9 | 112.5 | 2.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,362.5 | 3,351.5 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,234.0 | 1,016.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,235.0 | 1,016.0 | 2.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,234.0 | 1,015.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,234.0 | 1,015.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,234.5 | 1,015.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,367.0 | 1,980.5 | 2.20× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,808.5 | 1,727.0 | 2.21× faster |
| operator.right shift | 3 elements | 253.7 | 115.0 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.4 | 121.1 | 2.21× faster |
| integer operator.not equal | 3 elements, int64 | 267.9 | 121.3 | 2.21× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 877.7 | 397.1 | 2.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,099.0 | 949.5 | 2.21× faster |
| Output reuse: minimum | 8 × 3, float64 | 417.0 | 188.6 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,148.0 | 1,422.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,149.0 | 1,422.0 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,149.0 | 1,422.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,149.0 | 1,422.0 | 2.21× faster |
| invert | 3 elements | 207.1 | 93.3 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,031.0 | 914.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,031.0 | 914.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,031.0 | 914.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,031.0 | 914.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,031.5 | 914.0 | 2.22× faster |
| normalize | 1,024 elements | 1,844.4 | 829.2 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,976.0 | 2,234.5 | 2.23× faster |
| Output reuse: stack | 512 × 3, float64 | 4,755.5 | 2,134.5 | 2.23× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,899.0 | 5,789.0 | 2.23× faster |
| Output reuse: right shift | 8 × 3, int64 | 531.2 | 238.3 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,781.5 | 5,282.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,945.5 | 1,320.0 | 2.23× faster |
| integer mod | 3 elements, int64 | 241.5 | 108.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,843.5 | 1,269.5 | 2.24× faster |
| Arguments: tobytes order | 512 × 3, float64 | 823.1 | 367.4 | 2.24× faster |
| integer abs | 3 elements, int64 | 215.4 | 96.1 | 2.24× faster |
| 2D vector component-wise division | pre-existing rows | 266.6 | 118.8 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,086.5 | 5,383.0 | 2.25× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,527.5 | 5,129.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,199.5 | 1,422.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,199.5 | 1,422.0 | 2.25× faster |
| Output reuse: right shift | 512 × 3, int64 | 804.2 | 357.4 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,113.5 | 1,828.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,570.5 | 2,031.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,367.0 | 1,930.0 | 2.26× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 426.5 | 188.4 | 2.26× faster |
| integer absolute | 3 elements, int64 | 219.5 | 96.8 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,985.0 | 5,282.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,539.0 | 1,117.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,539.0 | 1,117.0 | 2.27× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,082.5 | 914.0 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 268.1 | 117.6 | 2.28× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,375.3 | 1,041.4 | 2.28× faster |
| Output reuse: greater | 8 × 3, float64 | 476.5 | 208.5 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,422.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,422.0 | 2.29× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,545.2 | 3,301.0 | 2.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,421.5 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,529.9 | 2,417.5 | 2.29× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,841.6 | 804.2 | 2.29× faster |
| copysign | 1,024 elements | 697.6 | 304.6 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,586.0 | 2,437.5 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,792.5 | 1,218.0 | 2.29× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,061.2 | 461.6 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,336.0 | 1,016.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,336.0 | 1,016.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,336.0 | 1,016.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,336.0 | 1,016.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,336.0 | 1,015.5 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,335.0 | 1,015.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,336.0 | 1,015.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,336.0 | 1,015.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,336.0 | 1,015.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,336.0 | 1,015.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,336.0 | 1,015.0 | 2.30× faster |
| negative | 3 elements | 206.5 | 89.6 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,047.0 | 1,320.5 | 2.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,047.0 | 1,320.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,234.0 | 965.0 | 2.32× faster |
| integer operator.multiply | 3 elements, int64 | 271.4 | 117.0 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 455.9 | 196.5 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,656.0 | 1,574.0 | 2.32× faster |
| 2D vector absolute value | pre-existing rows | 217.9 | 93.7 | 2.33× faster |
| integer operator.subtract | 3 elements, int64 | 270.6 | 116.3 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,410.5 | 4,469.0 | 2.33× faster |
| invert | 1,024 elements | 415.2 | 178.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,086.5 | 5,180.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,133.0 | 914.0 | 2.33× faster |
| shape | 3 elements | 166.9 | 71.5 | 2.33× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,067.2 | 456.7 | 2.34× faster |
| integer operator.add | 3 elements, int64 | 270.8 | 115.8 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,461.0 | 4,469.0 | 2.34× faster |
| arccos | 1,024 elements | 3,966.7 | 1,693.6 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,722.2 | 4,576.7 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,004.0 | 4,266.0 | 2.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,742.0 | 1,168.5 | 2.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,031.0 | 863.5 | 2.35× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,031.0 | 863.5 | 2.35× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,351.0 | 1,422.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,351.5 | 1,422.0 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 219.9 | 93.3 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,055.0 | 4,266.0 | 2.36× faster |
| bitwise not | 1,024 elements | 416.5 | 176.7 | 2.36× faster |
| integer abs | 1,024 elements, int64 | 440.3 | 186.7 | 2.36× faster |
| frombuffer | 1,024 elements | 209.7 | 88.9 | 2.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,993.0 | 2,539.0 | 2.36× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,109.1 | 469.7 | 2.36× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,081.0 | 456.7 | 2.37× faster |
| 3D vector unary plus | pre-existing rows | 235.6 | 99.4 | 2.37× faster |
| absolute | 3 elements | 205.5 | 86.7 | 2.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,370.5 | 2.37× faster |
| empty like | 1,024 elements | 237.0 | 99.9 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,930.0 | 813.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,930.0 | 813.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,930.0 | 813.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,930.0 | 813.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,930.0 | 813.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,930.0 | 812.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,930.0 | 812.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,930.0 | 812.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,930.0 | 812.0 | 2.38× faster |
| bitwise invert | 1,024 elements | 417.9 | 175.8 | 2.38× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,557.1 | 654.6 | 2.38× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,557.1 | 654.6 | 2.38× faster |
| integer absolute | 1,024 elements, int64 | 445.8 | 187.3 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,149.0 | 1,321.0 | 2.38× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,707.5 | 7,008.5 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,148.0 | 1,320.5 | 2.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,148.0 | 1,320.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,148.0 | 1,320.0 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,148.0 | 1,320.0 | 2.38× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,098.0 | 1,299.0 | 2.38× faster |
| abs | 3 elements | 206.1 | 86.4 | 2.39× faster |
| integer operator.negative | 3 elements, int64 | 238.6 | 100.0 | 2.39× faster |
| integer operator.invert | 1,024 elements, int64 | 432.5 | 181.2 | 2.39× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,183.5 | 914.0 | 2.39× faster |
| Array method: max | 3 elements | 341.0 | 142.6 | 2.39× faster |
| result type | 1,024 elements | 161.1 | 67.3 | 2.39× faster |
| result type | 3 elements | 160.4 | 66.9 | 2.40× faster |
| Output reuse: less equal | 8 × 3, float64 | 476.5 | 198.6 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,438.0 | 1,016.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,656.0 | 1,523.5 | 2.40× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,063.7 | 859.5 | 2.40× faster |
| log10 | 1,024 elements | 5,211.9 | 2,169.2 | 2.40× faster |
| Array method: min | 3 elements | 339.6 | 141.3 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,347.5 | 2,640.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,164.0 | 1,727.0 | 2.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 407.0 | 168.8 | 2.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,891.0 | 2,437.5 | 2.42× faster |
| vstack | 1,024 elements | 1,563.6 | 646.9 | 2.42× faster |
| bool | scalar 1,024 | 160.0 | 66.1 | 2.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,336.0 | 965.0 | 2.42× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,336.0 | 965.0 | 2.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,336.0 | 965.0 | 2.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 456.7 | 188.6 | 2.42× faster |
| Output reuse: divide | 8 × 3, float64 | 456.7 | 188.6 | 2.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,336.0 | 964.5 | 2.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,336.0 | 964.5 | 2.42× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,602.0 | 8,075.0 | 2.43× faster |
| 2D vector unary plus | pre-existing rows | 240.0 | 98.8 | 2.43× faster |
| Output reuse: power | 512 × 3, float64 | 10,002.5 | 4,110.2 | 2.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,688.0 | 2,336.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,980.5 | 813.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,980.5 | 813.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,980.5 | 812.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,980.5 | 812.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,097.5 | 1,269.5 | 2.44× faster |
| nanmin | 1,024 elements, finite/NaN | 1,673.9 | 685.2 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,235.0 | 914.5 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,234.0 | 914.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,234.0 | 914.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,234.0 | 914.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,234.0 | 914.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,234.0 | 914.0 | 2.44× faster |
| integer operator.positive | 3 elements, int64 | 245.2 | 100.3 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,198.0 | 899.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,235.0 | 914.0 | 2.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,235.0 | 914.0 | 2.45× faster |
| integer operator.absolute | 3 elements, int64 | 226.8 | 92.7 | 2.45× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,141.7 | 466.6 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,078.7 | 849.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,207.5 | 4,164.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,742.0 | 1,117.0 | 2.45× faster |
| integer operator.invert | 3 elements, int64 | 232.1 | 94.5 | 2.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,993.0 | 2,438.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,249.5 | 1,320.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,320.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 1,320.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,543.5 | 5,079.0 | 2.47× faster |
| Output reuse: positive | 512 × 3, float64 | 834.0 | 337.6 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,679.5 | 4,722.5 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 466.6 | 188.6 | 2.47× faster |
| integer operator.positive | 1,024 elements, int64 | 444.5 | 179.5 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,325.0 | 4,571.0 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,569.1 | 1,439.5 | 2.48× faster |
| integer operator.absolute | 1,024 elements, int64 | 442.2 | 177.9 | 2.49× faster |
| Array method: prod | 3 elements | 439.2 | 176.4 | 2.49× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,115.7 | 446.7 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,031.0 | 813.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,031.0 | 813.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,031.0 | 813.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,031.0 | 813.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,248.5 | 900.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,031.5 | 813.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,498.0 | 999.5 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,032.0 | 813.0 | 2.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,094.0 | 2,438.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,285.0 | 914.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,855.5 | 2,742.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,664.0 | 4,265.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,285.5 | 914.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,047.0 | 1,218.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,999.0 | 799.0 | 2.50× faster |
| full | 1,024 elements | 669.3 | 265.8 | 2.52× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,140.6 | 451.7 | 2.53× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,626.7 | 3,015.0 | 2.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,848.5 | 5,078.5 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,859.5 | 1,524.0 | 2.53× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,139.2 | 449.7 | 2.53× faster |
| where(condition): 2d | 512 × 2 | 4,127.3 | 1,629.0 | 2.53× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,069.0 | 4,367.0 | 2.53× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,069.5 | 4,367.0 | 2.53× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,292.5 | 3,656.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,097.5 | 1,218.5 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,777.5 | 5,789.5 | 2.55× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 255.1 | 99.9 | 2.55× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,336.0 | 914.5 | 2.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,299.0 | 900.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,335.5 | 914.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,335.5 | 914.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,336.0 | 914.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,336.0 | 914.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,336.0 | 914.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,336.0 | 914.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,336.0 | 914.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,336.0 | 914.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,336.0 | 914.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,081.5 | 813.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,082.0 | 813.0 | 2.56× faster |
| unravel index | 3 elements | 431.3 | 168.4 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,493.0 | 4,875.0 | 2.56× faster |
| repeat | 1,024 elements | 1,788.2 | 697.1 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,742.0 | 1,066.5 | 2.57× faster |
| diag | 32 elements | 931.1 | 361.2 | 2.58× faster |
| intp | scalar 3 | 183.3 | 71.1 | 2.58× faster |
| around.decimals | 3 elements | 1,509.9 | 585.3 | 2.58× faster |
| column stack | 3 elements | 1,085.6 | 420.8 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,148.0 | 1,219.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,148.5 | 1,219.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,148.5 | 1,219.0 | 2.58× faster |
| count nonzero | 3 elements | 200.2 | 77.5 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,149.0 | 1,219.0 | 2.58× faster |
| isscalar | 1,024 elements | 530.6 | 205.2 | 2.59× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,199.0 | 849.5 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,469.0 | 1,726.0 | 2.59× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,629.9 | 1,399.9 | 2.59× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,082.1 | 417.0 | 2.59× faster |
| int64 | scalar 1,024 | 188.3 | 72.5 | 2.60× faster |
| bool | scalar 3 | 160.0 | 61.6 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,524.0 | 5,586.0 | 2.60× faster |
| shape | 1,024 elements | 183.8 | 70.6 | 2.60× faster |
| array equiv | 1,024 elements | 1,262.5 | 484.9 | 2.60× faster |
| nanmax | 1,024 elements, finite/NaN | 2,000.8 | 767.1 | 2.61× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,413.5 | 2,457.2 | 2.61× faster |
| round.decimals | 3 elements | 1,545.7 | 592.2 | 2.61× faster |
| cos | 1,024 elements | 3,926.5 | 1,503.8 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.5 | 4,977.0 | 2.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,454.0 | 1,320.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,626.0 | 5,586.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,133.0 | 813.0 | 2.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,399.0 | 2,438.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,132.5 | 812.0 | 2.63× faster |
| array equal | 1,024 elements | 1,038.4 | 394.5 | 2.63× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,806.0 | 7,516.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,898.0 | 1,099.0 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,945.5 | 1,117.0 | 2.64× faster |
| sin out | 512 elements | 2,305.5 | 873.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,340.0 | 4,672.0 | 2.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,285.0 | 863.5 | 2.65× faster |
| searchsorted | 1,024 elements | 8,377.9 | 3,162.9 | 2.65× faster |
| Arguments: index range | 512 × 3, float64 | 16,805.5 | 6,344.0 | 2.65× faster |
| nonzero | 3 elements | 412.9 | 155.5 | 2.66× faster |
| 3D vector negation | pre-existing rows | 242.7 | 91.2 | 2.66× faster |
| transpose | 1 × 3 | 285.7 | 107.3 | 2.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,437.0 | 914.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,437.0 | 914.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,438.0 | 914.0 | 2.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,921.6 | 1,469.3 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,617.0 | 2,844.0 | 2.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,248.5 | 839.4 | 2.68× faster |
| arctan2 | 1,024 elements | 7,665.6 | 2,859.9 | 2.68× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,257.8 | 3,445.0 | 2.69× faster |
| 2D vector negation | pre-existing rows | 243.1 | 90.4 | 2.69× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,554.0 | 1,320.0 | 2.69× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,742.0 | 1,016.0 | 2.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,336.0 | 863.5 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,336.0 | 863.5 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,859.0 | 1,422.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,930.0 | 711.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,930.0 | 711.0 | 2.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,860.0 | 1,422.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,998.0 | 1,100.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,046.0 | 1,117.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,047.0 | 1,117.0 | 2.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,047.0 | 1,117.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,998.0 | 1,099.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,376.0 | 4,164.5 | 2.73× faster |
| reshape | 1,024 elements | 508.8 | 185.8 | 2.74× faster |
| Output reuse: sin | 512 × 3, float64 | 5,877.4 | 2,144.4 | 2.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,758.0 | 1,371.0 | 2.74× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,234.0 | 813.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,234.0 | 813.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,198.5 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,235.0 | 813.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,198.0 | 799.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,234.0 | 812.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,234.0 | 812.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,234.0 | 812.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,234.0 | 812.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,234.5 | 812.0 | 2.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,063.0 | 6,195.0 | 2.75× faster |
| sin | 1,024 elements | 3,739.4 | 1,357.1 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,727.0 | 5,332.5 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,891.0 | 2,133.0 | 2.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,313.0 | 2,641.0 | 2.77× faster |
| Arguments: interp period | 512 elements | 9,208.5 | 3,315.9 | 2.78× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,539.0 | 914.0 | 2.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,519.5 | 1,625.0 | 2.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,961.0 | 1,422.0 | 2.79× faster |
| Array method: any | 3 elements | 712.0 | 254.9 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,844.0 | 1,016.0 | 2.80× faster |
| Output reuse: argmax | 8 × 3, float64 | 695.0 | 248.2 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,688.0 | 2,031.0 | 2.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,798.0 | 999.0 | 2.80× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,611.6 | 575.2 | 2.80× faster |
| sinh | 1,024 elements | 6,148.5 | 2,191.1 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,992.0 | 2,133.0 | 2.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,285.0 | 813.0 | 2.81× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,285.0 | 813.0 | 2.81× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,248.5 | 799.5 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,098.0 | 1,099.5 | 2.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,858.7 | 659.6 | 2.82× faster |
| divmod | 3 elements | 519.8 | 184.4 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,149.0 | 1,117.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,149.0 | 1,117.0 | 2.82× faster |
| Output reuse: equal | 8 × 3, float64 | 476.5 | 168.8 | 2.82× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,159.1 | 409.7 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,770.0 | 2,742.0 | 2.83× faster |
| nonzero | 1,024 elements | 2,117.6 | 745.8 | 2.84× faster |
| vstack | 3 elements | 1,228.2 | 432.3 | 2.84× faster |
| eye | 2 × 2 | 705.5 | 247.9 | 2.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,758.0 | 1,320.0 | 2.85× faster |
| squared distance | 1,024 elements | 1,167.0 | 409.1 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,031.0 | 711.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,031.0 | 711.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,031.0 | 711.0 | 2.86× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,062.0 | 1,421.5 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,199.0 | 1,117.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,199.0 | 1,117.0 | 2.86× faster |
| Output reuse: clip | 8 × 3, float64 | 1,454.5 | 506.3 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,336.0 | 813.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,336.0 | 813.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,336.0 | 813.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,336.0 | 813.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,336.0 | 813.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,335.0 | 812.5 | 2.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,672.0 | 1,625.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,335.5 | 812.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,335.5 | 812.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,336.0 | 812.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,336.0 | 812.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,336.0 | 812.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,656.0 | 1,269.5 | 2.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,144.5 | 2,133.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,449.5 | 2,235.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,641.0 | 914.0 | 2.89× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,995.7 | 690.6 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,898.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,891.0 | 2,031.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,249.5 | 1,117.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,117.0 | 2.91× faster |
| Arguments: searchsorted right | 8 elements | 664.4 | 228.1 | 2.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,554.0 | 1,218.0 | 2.92× faster |
| Arguments: unique equal nan | 512 elements | 6,758.8 | 2,313.2 | 2.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,859.0 | 1,320.0 | 2.92× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 783.5 | 267.8 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,468.0 | 1,523.0 | 2.93× faster |
| Array protocol: iter | 3 int64 elements | 427.2 | 145.6 | 2.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,774.0 | 1,625.0 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,930.5 | 5,078.0 | 2.94× faster |
| Output reuse: std | 512 × 3, float64 | 14,266.5 | 4,844.9 | 2.94× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,844.0 | 964.5 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,398.0 | 1,149.5 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,906.0 | 2,336.0 | 2.96× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,605.5 | 1,219.0 | 2.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,214.5 | 1,422.0 | 2.96× faster |
| Arguments: reshape copy | 8 × 3, float64 | 823.1 | 277.7 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,102.0 | 4,418.0 | 2.97× faster |
| diag | 3 elements | 759.2 | 255.4 | 2.97× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,198.5 | 739.5 | 2.97× faster |
| transpose | 16 × 64 | 320.5 | 107.8 | 2.97× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 386.5 | 129.4 | 2.99× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,628.3 | 1,884.3 | 2.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,047.0 | 1,016.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,047.0 | 1,016.0 | 3.00× faster |
| Output reuse: radians | 512 × 3, float64 | 1,459.4 | 486.5 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,351.0 | 1,117.0 | 3.00× faster |
| reshape | 3 elements | 502.3 | 167.4 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,437.0 | 812.0 | 3.00× faster |
| vecdot | 3 elements | 343.3 | 114.3 | 3.00× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,178.1 | 6,717.5 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,591.0 | 5,180.0 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,031.5 | 4,977.0 | 3.02× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,157.1 | 714.1 | 3.02× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,081.0 | 357.4 | 3.02× faster |
| stack | 1,024 elements | 1,742.9 | 575.4 | 3.03× faster |
| array equiv | 3 elements | 1,022.5 | 337.4 | 3.03× faster |
| int64 | scalar 3 | 217.1 | 71.5 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,415.0 | 2,438.0 | 3.04× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,188.6 | 719.5 | 3.04× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,702.9 | 4,829.9 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,133.0 | 3.05× faster |
| ones | 1,024 elements | 742.3 | 243.5 | 3.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,858.8 | 609.6 | 3.05× faster |
| outer | 1,024 elements | 6,293.1 | 2,059.4 | 3.06× faster |
| Array protocol: iter | 1,024 int64 elements | 20,320.2 | 6,630.0 | 3.06× faster |
| random.rand | 3 elements | 396.8 | 129.3 | 3.07× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,336.0 | 4,671.1 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,062.5 | 1,320.0 | 3.08× faster |
| eye | 32 × 32 | 1,007.6 | 326.4 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,453.0 | 1,117.0 | 3.09× faster |
| Arguments: std correction | 512 × 3, float64 | 14,460.0 | 4,676.1 | 3.09× faster |
| matmul | 3 elements | 424.9 | 137.2 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,149.0 | 1,015.0 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,566.5 | 2,438.0 | 3.10× faster |
| random.randint | 1,024 elements | 8,503.8 | 2,737.8 | 3.11× faster |
| positive | 1,024 elements | 555.9 | 178.9 | 3.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,844.0 | 914.0 | 3.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,539.0 | 812.0 | 3.13× faster |
| Array method: sum | 1,024 elements | 495.7 | 158.2 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,503.5 | 1,117.0 | 3.14× faster |
| linspace: dtype=float64 | 512 samples | 3,292.8 | 1,049.3 | 3.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,788.8 | 569.6 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,234.0 | 711.0 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,469.0 | 1,422.0 | 3.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,235.0 | 711.0 | 3.14× faster |
| Arguments: index tuple | 8 × 3, float64 | 942.2 | 297.5 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,601.5 | 2,082.5 | 3.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,554.0 | 1,117.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,554.5 | 1,117.0 | 3.18× faster |
| trace | 32 × 32 | 726.9 | 228.1 | 3.19× faster |
| Output reuse: sum | 512 × 3, float64 | 4,720.8 | 1,479.3 | 3.19× faster |
| Arguments: full like shape | 8 × 3, float64 | 887.6 | 277.7 | 3.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 763.6 | 238.0 | 3.21× faster |
| all | 1,024 elements | 1,271.2 | 394.8 | 3.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,945.0 | 914.0 | 3.22× faster |
| Arguments: index range | 8 × 3, float64 | 1,343.8 | 416.5 | 3.23× faster |
| array equal | 3 elements | 840.7 | 260.3 | 3.23× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 479.0 | 148.1 | 3.23× faster |
| Output reuse: argmin | 8 × 3, float64 | 804.2 | 248.2 | 3.24× faster |
| Output reuse: stack | 8 × 3, float64 | 1,707.6 | 526.2 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,961.0 | 1,219.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,961.0 | 1,219.0 | 3.25× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 645.3 | 198.5 | 3.25× faster |
| flatnonzero | 1,024 elements | 2,509.6 | 771.1 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,617.5 | 2,336.0 | 3.26× faster |
| diff | 1,024 elements | 1,598.9 | 489.9 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 17,201.2 | 5,260.7 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,656.0 | 1,117.5 | 3.27× faster |
| stack | 3 elements | 1,263.4 | 385.6 | 3.28× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 488.4 | 148.9 | 3.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,574.0 | 479.7 | 3.28× faster |
| sort | 3 elements, non-monotonic | 479.5 | 146.1 | 3.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,671.0 | 1,422.0 | 3.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,336.0 | 711.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,011.5 | 1,219.0 | 3.29× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,278.5 | 689.6 | 3.30× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 495.1 | 149.7 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,414.5 | 2,235.0 | 3.32× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,706.5 | 1,117.0 | 3.32× faster |
| 2D vector addition | indexed row, tuple as left operand | 501.7 | 150.8 | 3.33× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 694.3 | 208.3 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,555.0 | 1,066.5 | 3.33× faster |
| frombuffer.offset | 1,024 elements | 391.0 | 116.8 | 3.35× faster |
| cumprod | 1,024 elements | 3,661.4 | 1,093.2 | 3.35× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.4 | 151.7 | 3.35× faster |
| fliplr | 1,024 elements | 281.7 | 84.0 | 3.35× faster |
| full like | 1,024 elements | 847.1 | 252.4 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,757.0 | 1,117.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,757.5 | 1,117.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,758.0 | 1,117.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,758.0 | 1,117.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,758.0 | 1,117.0 | 3.36× faster |
| Array method: any | 1,024 elements | 834.2 | 247.9 | 3.37× faster |
| Array method: sum | 3 elements | 350.0 | 103.3 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,058.5 | 2,082.5 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,922.0 | 2,336.0 | 3.39× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 502.6 | 148.1 | 3.39× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 492.8 | 145.1 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,397.0 | 999.5 | 3.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,315.5 | 1,269.5 | 3.40× faster |
| trace | 1 × 3 | 746.8 | 219.6 | 3.40× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,588.5 | 466.6 | 3.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,879.5 | 4,368.0 | 3.41× faster |
| fliplr | 3 elements | 285.2 | 83.5 | 3.42× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 507.9 | 148.7 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,164.0 | 1,219.0 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,164.0 | 1,219.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,957.5 | 2,032.0 | 3.42× faster |
| 2D vector addition | indexed row, tuple as right operand | 508.1 | 147.9 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,149.0 | 914.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,652.5 | 1,930.0 | 3.45× faster |
| 3D vector addition | indexed row, tuple as left operand | 521.6 | 151.2 | 3.45× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,426.6 | 992.8 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,859.0 | 1,117.0 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 519.8 | 150.4 | 3.46× faster |
| argmax | 1,024 elements | 893.3 | 258.4 | 3.46× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,162.1 | 624.8 | 3.46× faster |
| ones like | 1,024 elements | 970.8 | 280.2 | 3.46× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 514.5 | 148.2 | 3.47× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,848.8 | 529.7 | 3.49× faster |
| Arguments: searchsorted right | 512 elements | 833.1 | 238.3 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,555.0 | 1,016.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,821.0 | 2,235.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,266.0 | 1,219.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,977.0 | 1,422.0 | 3.50× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 529.6 | 151.3 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,555.0 | 1,015.5 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,265.0 | 1,218.0 | 3.50× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 513.9 | 146.3 | 3.51× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,965.3 | 558.6 | 3.52× faster |
| ix  | 1,024 elements | 1,636.0 | 464.8 | 3.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,046.5 | 863.5 | 3.53× faster |
| 3D vector addition | indexed row, tuple as right operand | 524.7 | 148.6 | 3.53× faster |
| flatnonzero | 3 elements | 734.3 | 207.2 | 3.54× faster |
| meshgrid | two 32-element vectors | 7,622.1 | 2,149.4 | 3.55× faster |
| where | 3 elements | 456.4 | 128.4 | 3.55× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,289.0 | 3,453.0 | 3.56× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 533.8 | 149.6 | 3.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,340.5 | 3,453.0 | 3.57× faster |
| broadcast arrays | 1,024 elements | 900.8 | 251.9 | 3.58× faster |
| isneginf | 1,024 elements | 1,085.1 | 303.1 | 3.58× faster |
| zeros like: dtype=int | 8 elements | 734.5 | 204.9 | 3.58× faster |
| intp | scalar 1,024 | 215.6 | 60.1 | 3.59× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,851.0 | 2,742.0 | 3.59× faster |
| moveaxis | 1 × 3 | 1,979.4 | 548.5 | 3.61× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,696.0 | 3,504.0 | 3.62× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,008.4 | 1,380.0 | 3.63× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,068.6 | 569.6 | 3.63× faster |
| Arguments: ones like shape | 8 × 3, float64 | 882.7 | 243.0 | 3.63× faster |
| integer operator.matmul | 3 elements, int64 | 460.0 | 126.6 | 3.63× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,279.4 | 352.1 | 3.63× faster |
| matmul | 1,024 elements | 791.4 | 217.0 | 3.65× faster |
| ix  | 3 elements | 1,624.5 | 444.4 | 3.66× faster |
| deg2rad | 1,024 elements | 1,035.0 | 282.6 | 3.66× faster |
| identity | 32 × 32 | 1,322.1 | 360.7 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,703.0 | 1,828.0 | 3.67× faster |
| 2D vector addition | existing row, tuple as left operand | 419.5 | 114.4 | 3.67× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 411.9 | 112.2 | 3.67× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,284.2 | 349.8 | 3.67× faster |
| broadcast arrays | 3 elements | 929.6 | 252.9 | 3.68× faster |
| linspace: dtype=int64 | 512 samples | 3,637.6 | 989.4 | 3.68× faster |
| 2D vector subtraction | existing row, tuple as left operand | 433.8 | 117.1 | 3.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,038.7 | 549.6 | 3.71× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,558.8 | 419.7 | 3.71× faster |
| moveaxis | 16 × 64 | 1,979.4 | 531.6 | 3.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,492.5 | 3,352.0 | 3.73× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,163.5 | 579.6 | 3.73× faster |
| 2D vector subtraction | existing row, tuple as right operand | 428.2 | 114.6 | 3.74× faster |
| broadcast shapes | 1,024 elements | 883.4 | 236.0 | 3.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 437.1 | 116.7 | 3.75× faster |
| Output reuse: mean | 512 × 3, float64 | 5,862.5 | 1,563.6 | 3.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,648.7 | 439.7 | 3.75× faster |
| 3D vector addition | existing row, tuple as right operand | 441.1 | 117.4 | 3.76× faster |
| 3D vector subtraction | existing row, tuple as left operand | 444.9 | 118.1 | 3.77× faster |
| diff | 3 elements | 1,324.1 | 350.8 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,453.0 | 914.0 | 3.78× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,950.9 | 516.3 | 3.78× faster |
| where | 1,024 elements | 1,034.2 | 272.1 | 3.80× faster |
| 3D vector addition | existing row, tuple as left operand | 437.9 | 115.2 | 3.80× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 414.8 | 108.9 | 3.81× faster |
| rollaxis | 1 × 3 | 482.9 | 126.7 | 3.81× faster |
| ravel multi index | 3 elements | 528.6 | 138.6 | 3.81× faster |
| 2D vector addition | existing row, tuple as right operand | 436.2 | 114.3 | 3.82× faster |
| integer divide | 3 elements, int64 | 506.2 | 132.2 | 3.83× faster |
| zeros like: dtype=bool | 8 elements | 844.4 | 219.9 | 3.84× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 430.5 | 112.1 | 3.84× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,735.6 | 1,231.1 | 3.85× faster |
| zeros like: dtype=int | 512 elements | 889.5 | 229.9 | 3.87× faster |
| linspace: retstep=True | 512 samples | 2,833.1 | 729.6 | 3.88× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.2 | 114.6 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,555.0 | 914.0 | 3.89× faster |
| integer true divide | 3 elements, int64 | 513.4 | 131.9 | 3.89× faster |
| hstack | 1,024 elements | 1,346.5 | 343.7 | 3.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 440.4 | 112.1 | 3.93× faster |
| rollaxis | 16 × 64 | 500.3 | 126.7 | 3.95× faster |
| zeros like: dtype=float | 8 elements | 829.5 | 209.9 | 3.95× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,127.4 | 536.1 | 3.97× faster |
| ptp | 1,024 elements | 1,434.4 | 361.2 | 3.97× faster |
| Output reuse: logical and | 8 × 3, float64 | 908.4 | 228.3 | 3.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,062.0 | 1,016.0 | 4.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 432.3 | 107.9 | 4.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,083.7 | 519.7 | 4.01× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,795.1 | 446.8 | 4.02× faster |
| linspace: endpoint=False | 512 samples | 2,713.2 | 674.5 | 4.02× faster |
| Output reuse: var | 512 × 3, float64 | 13,998.4 | 3,479.8 | 4.02× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,437.3 | 605.6 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 422.3 | 104.9 | 4.03× faster |
| integer operator.true divide | 3 elements, int64 | 548.0 | 135.7 | 4.04× faster |
| full | 3 elements | 421.3 | 104.3 | 4.04× faster |
| zeros like: dtype=bool | 512 elements | 889.4 | 219.9 | 4.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,113.0 | 1,016.0 | 4.05× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.9 | 108.9 | 4.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,877.9 | 709.4 | 4.06× faster |
| distance | 1,024 elements | 1,685.5 | 415.1 | 4.06× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,927.8 | 719.5 | 4.07× faster |
| linspace: dtype=bool | 512 samples | 3,527.7 | 864.4 | 4.08× faster |
| identity | 2 × 2 | 1,073.7 | 262.8 | 4.09× faster |
| Array method: all | 3 elements | 593.9 | 145.3 | 4.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,961.0 | 965.0 | 4.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,993.6 | 1,216.2 | 4.11× faster |
| take | 3 elements | 562.4 | 136.6 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,823.3 | 6,974.7 | 4.13× faster |
| unique: return index | 512 elements | 8,454.5 | 2,043.7 | 4.14× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,013.2 | 6,964.8 | 4.17× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,424.0 | 339.8 | 4.19× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,152.5 | 3,365.6 | 4.21× faster |
| Arguments: var correction | 512 × 3, float64 | 14,117.8 | 3,355.7 | 4.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,063.0 | 965.0 | 4.21× faster |
| frombuffer.offset | 3 elements | 414.4 | 98.4 | 4.21× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,058.3 | 3,335.8 | 4.21× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,677.8 | 397.1 | 4.23× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,666.2 | 1,102.0 | 4.23× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,947.4 | 1,633.1 | 4.25× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,952.5 | 2,336.0 | 4.26× faster |
| full like | 3 elements | 577.3 | 135.1 | 4.27× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,404.8 | 327.6 | 4.29× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,404.8 | 327.6 | 4.29× faster |
| radians | 1,024 elements | 1,083.1 | 252.4 | 4.29× faster |
| expand dims | 3 elements | 1,163.6 | 270.3 | 4.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,503.5 | 812.5 | 4.31× faster |
| around | 1,024 elements | 866.5 | 199.7 | 4.34× faster |
| rad2deg | 1,024 elements | 1,044.0 | 240.2 | 4.35× faster |
| Output reuse: prod | 512 × 3, float64 | 4,293.8 | 987.8 | 4.35× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,726.7 | 396.1 | 4.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,985.4 | 5,960.6 | 4.36× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,022.5 | 233.3 | 4.38× faster |
| round | 1,024 elements | 765.2 | 174.3 | 4.39× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,818.3 | 867.9 | 4.40× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,747.3 | 397.1 | 4.40× faster |
| Output reuse: isneginf | 8 × 3, float64 | 873.6 | 198.5 | 4.40× faster |
| dot | 1,024 elements | 680.0 | 153.7 | 4.42× faster |
| operator.matmul | 3 elements | 372.1 | 84.0 | 4.43× faster |
| broadcast shapes | 3 elements | 898.3 | 202.7 | 4.43× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,462.9 | 1,002.7 | 4.45× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,248.3 | 504.6 | 4.46× faster |
| cumsum | 1,024 elements | 3,808.8 | 854.6 | 4.46× faster |
| clip | 1,024 elements | 1,581.3 | 352.1 | 4.49× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,920.2 | 1,985.6 | 4.49× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,362.1 | 6,043.3 | 4.53× faster |
| zeros like: dtype=float | 512 elements | 999.4 | 219.9 | 4.54× faster |
| expand dims | 1,024 elements | 1,155.2 | 253.9 | 4.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,164.0 | 914.0 | 4.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,710.8 | 1,032.5 | 4.56× faster |
| broadcast to | 3 elements | 1,568.5 | 342.3 | 4.58× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,685.9 | 367.0 | 4.59× faster |
| 2D vector cross product | pre-existing rows | 335.2 | 72.8 | 4.60× faster |
| isposinf | 1,024 elements | 1,358.9 | 293.6 | 4.63× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,677.8 | 362.3 | 4.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,656.4 | 1,002.7 | 4.64× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,792.6 | 386.0 | 4.64× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,069.3 | 229.9 | 4.65× faster |
| repeat | 3 elements | 616.1 | 131.7 | 4.68× faster |
| Output reuse: any | 8 × 3, float64 | 1,161.6 | 248.2 | 4.68× faster |
| broadcast to | 1,024 elements | 1,585.9 | 337.4 | 4.70× faster |
| interp.unordered | 3 elements | 469.5 | 99.4 | 4.72× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,452.9 | 307.5 | 4.72× faster |
| 3D vector dot product | pre-existing rows | 344.0 | 72.6 | 4.74× faster |
| degrees | 1,024 elements | 1,133.1 | 239.1 | 4.74× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,222.6 | 679.5 | 4.74× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,453.2 | 514.6 | 4.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,297.0 | 1,320.0 | 4.77× faster |
| 2D vector dot product | pre-existing rows | 344.9 | 72.2 | 4.78× faster |
| squared length | 1,024 elements | 712.4 | 148.6 | 4.79× faster |
| array | 1,024 elements | 17,883.9 | 3,724.7 | 4.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,303.2 | 479.6 | 4.80× faster |
| operator.matmul | 1,024 elements | 739.8 | 154.0 | 4.80× faster |
| inner | 3 elements | 376.6 | 78.0 | 4.83× faster |
| meshgrid | two 3-element vectors | 6,751.2 | 1,383.7 | 4.88× faster |
| Output reuse: amax | 512 × 3, float64 | 8,463.6 | 1,727.5 | 4.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,108.4 | 429.7 | 4.91× faster |
| Output reuse: all | 8 × 3, float64 | 1,221.2 | 248.2 | 4.92× faster |
| dot | 3 elements | 339.4 | 68.7 | 4.94× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,710.9 | 953.1 | 4.94× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,668.0 | 539.6 | 4.94× faster |
| Array method: mean | 1,024 elements | 1,522.3 | 307.6 | 4.95× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,130.6 | 228.1 | 4.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,551.5 | 1,320.5 | 4.96× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,099.3 | 219.8 | 5.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,602.0 | 1,320.0 | 5.00× faster |
| argwhere | 1,024 elements | 3,350.0 | 669.4 | 5.00× faster |
| inner | 1,024 elements | 753.7 | 150.1 | 5.02× faster |
| interp | 3 elements | 488.4 | 96.9 | 5.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,704.0 | 1,321.0 | 5.07× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,765.3 | 347.1 | 5.09× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,777.0 | 535.6 | 5.18× faster |
| amin | 1,024 elements | 998.6 | 190.3 | 5.25× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,067.7 | 579.5 | 5.29× faster |
| Output reuse: sum | 8 × 3, float64 | 1,340.3 | 253.1 | 5.30× faster |
| amax | 1,024 elements | 1,006.7 | 189.5 | 5.31× faster |
| 3D vector squared length | pre-existing rows | 373.9 | 69.2 | 5.40× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,274.7 | 1,335.3 | 5.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,094.0 | 1,117.0 | 5.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,094.0 | 1,117.0 | 5.46× faster |
| squared length | 3 elements | 369.4 | 67.2 | 5.50× faster |
| hstack | 3 elements | 890.5 | 161.5 | 5.51× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,663.0 | 1,929.5 | 5.53× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,042.4 | 188.6 | 5.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,313.0 | 1,320.0 | 5.54× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,429.8 | 436.4 | 5.57× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,259.3 | 2,903.0 | 5.60× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,687.5 | 1,015.0 | 5.60× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,857.8 | 509.6 | 5.61× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,124.3 | 199.8 | 5.63× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,825.5 | 1,211.2 | 5.64× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,241.0 | 218.4 | 5.68× faster |
| 2D vector squared length | pre-existing rows | 390.2 | 68.5 | 5.70× faster |
| Arguments: unique options | 512 elements | 15,729.4 | 2,750.1 | 5.72× faster |
| argmin | 1,024 elements | 1,055.8 | 183.8 | 5.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,891.0 | 1,015.0 | 5.80× faster |
| linalg.det | 32 × 32 | 5,819.9 | 1,000.5 | 5.82× faster |
| Arguments: index memoryview | 8 × 3, float64 | 932.2 | 158.7 | 5.87× faster |
| Output reuse: amin | 512 × 3, float64 | 8,428.9 | 1,434.6 | 5.88× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,082.1 | 183.7 | 5.89× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,583.5 | 268.0 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,602.0 | 1,117.0 | 5.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,643.0 | 277.9 | 5.91× faster |
| determinant | 32 × 32 | 5,912.4 | 998.5 | 5.92× faster |
| ones | 3 elements | 531.4 | 89.4 | 5.94× faster |
| linspace: dtype=int64 | 8 samples | 3,272.9 | 549.7 | 5.95× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,166.3 | 2,198.5 | 5.99× faster |
| ones like | 3 elements | 687.6 | 114.8 | 5.99× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,830.9 | 1,469.4 | 6.01× faster |
| Output reuse: amin | 8 × 3, float64 | 1,315.4 | 218.4 | 6.02× faster |
| diagflat | 32 elements | 2,458.4 | 407.9 | 6.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,804.0 | 1,117.0 | 6.09× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.7 | 208.5 | 6.09× faster |
| Array method: mean | 3 elements | 1,391.7 | 227.1 | 6.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,637.0 | 914.0 | 6.17× faster |
| Output reuse: amax | 8 × 3, float64 | 1,409.8 | 228.3 | 6.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,297.5 | 1,016.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,730.6 | 277.7 | 6.23× faster |
| std | 1,024 elements | 5,910.5 | 943.0 | 6.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,008.0 | 1,117.0 | 6.27× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,728.0 | 434.6 | 6.28× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,129.3 | 179.9 | 6.28× faster |
| linspace: dtype=float64 | 8 samples | 2,888.0 | 459.7 | 6.28× faster |
| linspace: dtype=bool | 8 samples | 3,028.0 | 479.7 | 6.31× faster |
| linspace | 1,024 elements | 3,011.7 | 476.7 | 6.32× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,789.0 | 914.0 | 6.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,449.5 | 1,016.0 | 6.35× faster |
| random.uniform | 3 elements | 1,039.2 | 163.1 | 6.37× faster |
| Array protocol: contains | 1,024 int64 elements | 1,173.7 | 183.3 | 6.40× faster |
| linspace: retstep=True | 8 samples | 2,628.3 | 409.7 | 6.42× faster |
| sum | 1,024 elements | 1,078.2 | 167.2 | 6.45× faster |
| zeros like | 1,024 elements | 864.8 | 133.9 | 6.46× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,923.5 | 1,534.0 | 6.47× faster |
| unique: return index | 8 elements | 2,638.2 | 404.7 | 6.52× faster |
| isclose | 1,024 elements | 9,958.3 | 1,522.3 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,313.0 | 1,117.5 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,313.0 | 1,117.0 | 6.55× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,752.9 | 419.7 | 6.56× faster |
| round | 3 elements | 593.1 | 90.4 | 6.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,913.4 | 1,509.0 | 6.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,414.5 | 1,117.0 | 6.64× faster |
| ptp | 3 elements | 1,225.2 | 184.3 | 6.65× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,983.5 | 297.6 | 6.66× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,398.4 | 208.3 | 6.71× faster |
| tile | 1,024 elements | 2,121.5 | 315.0 | 6.73× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,083.4 | 1,479.1 | 6.82× faster |
| argmin | 3 elements | 824.3 | 120.2 | 6.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,008.0 | 1,015.0 | 6.90× faster |
| searchsorted | 3 elements | 545.5 | 79.0 | 6.91× faster |
| allclose | 1,024 elements | 11,387.8 | 1,629.7 | 6.99× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,186.9 | 739.6 | 7.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,449.5 | 914.0 | 7.06× faster |
| zeros like | 3 elements | 648.4 | 91.4 | 7.09× faster |
| outer | 3 elements | 1,079.2 | 150.5 | 7.17× faster |
| isneginf | 3 elements | 809.9 | 112.8 | 7.18× faster |
| argsort | 3 elements, non-monotonic | 769.6 | 106.8 | 7.21× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,491.0 | 1,727.0 | 7.23× faster |
| around | 3 elements | 719.4 | 99.4 | 7.24× faster |
| diagflat | 3 elements | 2,239.8 | 307.5 | 7.28× faster |
| ravel multi index | 1,024 elements | 3,933.0 | 535.6 | 7.34× faster |
| any | 3 elements | 1,175.0 | 158.0 | 7.44× faster |
| argmax | 3 elements | 771.6 | 103.3 | 7.47× faster |
| linspace: endpoint=False | 8 samples | 2,463.3 | 329.7 | 7.47× faster |
| prod | 3 elements | 927.6 | 123.2 | 7.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,140.4 | 3,467.4 | 7.54× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,350.9 | 3,362.5 | 7.54× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,725.6 | 3,402.4 | 7.56× faster |
| cumsum | 3 elements | 1,004.6 | 132.2 | 7.60× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,591.8 | 208.3 | 7.64× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,906.2 | 248.2 | 7.68× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,296.5 | 813.0 | 7.74× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,876.4 | 238.2 | 7.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,710.0 | 3,377.8 | 7.91× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,645.8 | 327.6 | 8.08× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,698.9 | 209.9 | 8.09× faster |
| nansum | 1,024 elements, finite/NaN | 4,141.7 | 509.3 | 8.13× faster |
| cumprod | 3 elements | 915.7 | 112.5 | 8.14× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,226.9 | 1,489.0 | 8.21× faster |
| Arguments: interp period | 8 elements | 5,787.0 | 704.2 | 8.22× faster |
| 2D vector squared distance | pre-existing rows | 597.2 | 72.6 | 8.23× faster |
| 3D vector squared distance | pre-existing rows | 596.8 | 72.5 | 8.23× faster |
| amax | 3 elements | 876.0 | 106.4 | 8.23× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,703.0 | 812.5 | 8.25× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,349.4 | 3,307.5 | 8.27× faster |
| squared distance | 3 elements | 589.0 | 70.7 | 8.33× faster |
| amin | 3 elements | 879.0 | 105.5 | 8.33× faster |
| any | 1,024 elements | 1,316.6 | 158.0 | 8.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,189.5 | 3,247.6 | 8.37× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,008.6 | 239.9 | 8.37× faster |
| mean | 1,024 elements | 1,817.5 | 216.1 | 8.41× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,910.5 | 3,057.7 | 8.47× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,033.7 | 239.9 | 8.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,957.5 | 813.0 | 8.56× faster |
| sum | 3 elements | 915.0 | 106.5 | 8.59× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,754.9 | 3,087.7 | 8.66× faster |
| indices | 2 × 2 | 1,411.5 | 161.5 | 8.74× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,109.0 | 812.0 | 8.75× faster |
| Output reuse: mean | 8 × 3, float64 | 2,352.9 | 268.0 | 8.78× faster |
| fabs | 1,024 elements | 1,934.2 | 220.1 | 8.79× faster |
| Output reuse: any | 512 × 3, float64 | 4,904.4 | 546.1 | 8.98× faster |
| isposinf | 3 elements | 1,026.0 | 113.3 | 9.06× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,728.9 | 189.9 | 9.10× faster |
| clip | 3 elements | 1,274.6 | 139.8 | 9.12× faster |
| interp.unordered | 1,024 elements | 42,769.7 | 4,668.4 | 9.16× faster |
| cross | 1,024 × 3 | 15,587.5 | 1,660.2 | 9.39× faster |
| 3D vector length (norm) | pre-existing rows | 741.2 | 78.4 | 9.45× faster |
| linalg.norm | 3 elements | 727.7 | 76.5 | 9.51× faster |
| 2D vector length (norm) | pre-existing rows | 751.8 | 78.7 | 9.55× faster |
| interp.periodic | 3 elements | 5,229.3 | 546.5 | 9.57× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,728.9 | 1,720.6 | 9.72× faster |
| 3D vector distance | pre-existing rows | 1,033.5 | 104.2 | 9.92× faster |
| 2D vector distance | pre-existing rows | 1,037.5 | 104.2 | 9.96× faster |
| distance | 3 elements | 1,016.7 | 102.1 | 9.96× faster |
| roll | 1,024 elements | 4,364.8 | 438.2 | 9.96× faster |
| all | 3 elements | 1,111.4 | 110.4 | 10.07× faster |
| nansum | 3 elements, finite/NaN | 2,247.2 | 210.7 | 10.67× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,774.8 | 258.1 | 10.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,194.6 | 754.5 | 10.86× faster |
| mean | 3 elements | 1,641.1 | 149.6 | 10.97× faster |
| Arguments: unique equal nan | 8 elements | 4,606.7 | 406.6 | 11.33× faster |
| nanmax | 3 elements, finite/NaN | 1,481.6 | 128.7 | 11.51× faster |
| linalg.det | 3 × 3 | 1,420.4 | 123.1 | 11.54× faster |
| determinant | 3 × 3 | 1,433.1 | 123.4 | 11.61× faster |
| linspace | 3 elements | 2,348.5 | 194.5 | 12.07× faster |
| 2D vector normalization | pre-existing rows | 1,163.0 | 92.3 | 12.60× faster |
| normalize | 3 elements | 1,147.2 | 90.5 | 12.68× faster |
| 3D vector normalization | pre-existing rows | 1,173.2 | 90.4 | 12.98× faster |
| argwhere | 3 elements | 1,472.4 | 113.0 | 13.03× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,090.7 | 1,381.2 | 13.10× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,079.7 | 2,063.5 | 13.12× faster |
| Output reuse: var | 8 × 3, float64 | 5,212.1 | 397.1 | 13.13× faster |
| Output reuse: all | 512 × 3, float64 | 5,768.1 | 436.9 | 13.20× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,644.2 | 2,093.5 | 13.20× faster |
| roll | 3 elements | 4,036.4 | 300.6 | 13.43× faster |
| unique: return counts | 8 elements | 4,986.8 | 369.8 | 13.49× faster |
| Output reuse: std | 8 × 3, float64 | 5,500.1 | 407.0 | 13.51× faster |
| Arguments: unique options | 8 elements | 8,385.3 | 605.0 | 13.86× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,654.1 | 1,983.5 | 13.94× faster |
| random.randint | 3 elements | 2,538.4 | 180.0 | 14.10× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,628.3 | 396.7 | 14.19× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,285.2 | 509.7 | 14.29× faster |
| Arguments: std correction | 8 × 3, float64 | 5,464.6 | 376.8 | 14.50× faster |
| tile | 3 elements | 1,916.8 | 131.7 | 14.55× faster |
| nanmin | 3 elements, finite/NaN | 1,581.0 | 106.8 | 14.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,294.6 | 559.7 | 14.82× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,189.6 | 1,813.7 | 14.99× faster |
| Array protocol: contains | 3 int64 elements | 957.2 | 63.7 | 15.03× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,380.3 | 337.2 | 15.96× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,595.8 | 1,543.8 | 16.58× faster |
| Arguments: var correction | 8 × 3, float64 | 5,320.8 | 317.4 | 16.76× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,568.8 | 317.4 | 17.55× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,910.2 | 1,528.6 | 17.60× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,341.0 | 1,429.0 | 17.73× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,251.4 | 292.6 | 17.95× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,502.5 | 833.9 | 18.59× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,839.1 | 1,349.0 | 19.90× faster |
| unique | 3 elements | 4,172.0 | 209.6 | 19.90× faster |
| std | 3 elements | 5,292.4 | 184.3 | 28.72× faster |
| unique: axis=0, return index | 8 × 2 | 15,509.8 | 539.6 | 28.74× faster |
| unique: axis=0, return counts | 512 × 2 | 131,488.4 | 4,287.1 | 30.67× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,131.1 | 595.1 | 32.15× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 145,194.4 | 4,267.3 | 34.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,385.9 | 619.6 | 34.52× faster |
| isclose | 3 elements | 8,020.6 | 219.6 | 36.52× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 184,081.7 | 5,023.5 | 36.64× faster |
| unique: axis=0, return index | 512 × 2 | 137,414.5 | 3,737.6 | 36.77× faster |
| unique: axis=0, return counts | 8 × 2 | 17,598.4 | 474.7 | 37.07× faster |
| allclose | 3 elements | 9,285.6 | 142.1 | 65.35× faster |
| cross | 3 elements | 10,359.2 | 92.3 | 112.23× faster |
| 3D vector cross product | pre-existing rows | 10,802.8 | 94.3 | 114.56× faster |
| Array protocol: repr | 3 int64 elements | 12,636.7 | 105.8 | 119.44× faster |
| coplanar | 4 points | 12,951.2 | 52.7 | 245.75× faster |
| coplanar | 1,024 points | 656,816.9 | 945.3 | 694.82× faster |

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

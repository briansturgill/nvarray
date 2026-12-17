# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 17:38 MST on **fred**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **2069/2125**
Median nvarray vs NumPy: **2.11× faster** · Average nvarray vs NumPy: **3.64× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,085.2 | 38,694.1 | 3.20× slower |
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 11,405.4 | 35,919.0 | 3.15× slower |
| 2D any reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,198.0 | 5,296.0 | 2.41× slower |
| 2D amax reduction **NumPy wins** | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,998.5 | 4,596.0 | 2.30× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 10,978.0 | 24,500.8 | 2.23× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 11,505.1 | 25,033.4 | 2.18× slower |
| 3D vector batch norm along axis 1 **NumPy wins** | 512 × 3, float64, reversed | 7,144.5 | 12,940.0 | 1.81× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 355.8 | 606.3 | 1.70× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,499.0 | 2,399.0 | 1.60× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 342.6 | 540.3 | 1.58× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,900.5 | 7,140.3 | 1.46× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 402.0 | 581.4 | 1.45× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,981.3 | 7,095.6 | 1.42× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,001.6 | 7,089.5 | 1.42× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 414.7 | 579.4 | 1.40× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,544.6 | 11,671.8 | 1.37× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 326.8 | 420.3 | 1.29× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 19,671.9 | 25,146.6 | 1.28× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 298.3 | 379.7 | 1.27× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 339.0 | 418.8 | 1.24× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 339.5 | 417.3 | 1.23× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 344.1 | 421.8 | 1.23× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 301.9 | 367.0 | 1.22× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 9,276.4 | 10,992.8 | 1.19× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,113.0 | 20,845.0 | 1.15× slower |
| fmin.different **NumPy wins** | 1,024 elements | 470.1 | 534.7 | 1.14× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,030.0 | 12,496.5 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 10,593.0 | 11,992.0 | 1.13× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,092.5 | 13,660.0 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 8,294.5 | 9,194.0 | 1.11× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 10,918.5 | 11,979.3 | 1.10× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,625.0 | 11,637.0 | 1.10× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,827.0 | 11,839.0 | 1.09× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,854.0 | 9,613.0 | 1.09× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,214.0 | 1,316.0 | 1.08× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,472.2 | 5,798.5 | 1.06× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,436.7 | 5,758.4 | 1.06× slower |
| fmax **NumPy wins** | 1,024 elements | 506.7 | 535.7 | 1.06× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,350.4 | 16,179.9 | 1.05× slower |
| 2D arccos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,062.5 | 1,113.0 | 1.05× slower |
| fmin **NumPy wins** | 1,024 elements | 503.7 | 526.0 | 1.04× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,594.7 | 5,837.7 | 1.04× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,357.0 | 13,913.5 | 1.04× slower |
| maximum **NumPy wins** | 1,024 elements | 419.4 | 434.2 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 58.4 | 60.4 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.4 | 60.4 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.9 | 54.7 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,467.0 | 19,074.0 | 1.03× slower |
| minimum **NumPy wins** | 1,024 elements | 416.5 | 427.9 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.4 | 60.9 | 1.03× slower |
| sqrt out **NumPy wins** | 512 elements | 445.2 | 455.3 | 1.02× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 5,690.8 | 5,785.8 | 1.02× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,149.4 | 8,273.8 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.5 | 53.0 | 1.01× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 5,783.8 | 5,825.0 | 1.01× slower |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,798.0 | 2,798.0 | same speed |
| Arguments: fmin zero out | 512 × 3, float64 | 884.8 | 884.7 | 1.00× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,050.6 | 1,042.6 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,648.0 | 12,548.0 | 1.01× faster |
| asarray | 3 elements | 60.9 | 60.4 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,220.0 | 10,119.0 | 1.01× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,767.0 | 5,709.6 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,815.4 | 9,710.9 | 1.01× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 5,526.6 | 5,461.1 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,696.5 | 16,494.0 | 1.01× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,143.9 | 7,054.4 | 1.01× faster |
| sin out | 512 elements | 2,135.0 | 2,104.8 | 1.01× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,292.0 | 12,092.0 | 1.02× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,512.0 | 8,373.3 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,798.0 | 2,747.5 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,833.0 | 19,428.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,233.4 | 9,034.4 | 1.02× faster |
| Output reuse: abs | 512 × 3, float64 | 427.4 | 417.9 | 1.02× faster |
| sinh | 1,024 elements | 6,152.3 | 6,014.2 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,571.7 | 7,397.6 | 1.02× faster |
| Array method: min | 1,024 elements | 441.4 | 431.2 | 1.02× faster |
| Array method: tolist | 3 elements | 125.9 | 122.8 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,243.5 | 8,994.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,421.9 | 6,248.4 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,208.6 | 6,039.5 | 1.03× faster |
| Array method: max | 1,024 elements | 434.7 | 422.3 | 1.03× faster |
| arcsinh | 1,024 elements | 6,436.7 | 6,249.8 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,101.0 | 16,595.0 | 1.03× faster |
| arctan2 | 1,024 elements | 7,879.8 | 7,646.2 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,360.3 | 81,724.1 | 1.03× faster |
| expm1 | 1,024 elements | 3,643.7 | 3,527.9 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,517.3 | 5,333.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,974.9 | 4,805.7 | 1.04× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,721.3 | 8,422.1 | 1.04× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 5,519.0 | 5,317.2 | 1.04× faster |
| log1p | 1,024 elements | 4,772.3 | 4,589.5 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,321.0 | 9,917.0 | 1.04× faster |
| log10 | 1,024 elements | 5,218.3 | 5,011.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,702.0 | 8,348.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,243.5 | 11,738.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,839.0 | 11,333.0 | 1.04× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,546.6 | 8,163.9 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,893.0 | 9,443.5 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,671.1 | 10,183.5 | 1.05× faster |
| Output reuse: ceil | 512 × 3, float64 | 427.9 | 408.0 | 1.05× faster |
| arccos | 1,024 elements | 4,269.4 | 4,066.0 | 1.05× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 5,647.6 | 5,371.1 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,102.5 | 69,511.2 | 1.05× faster |
| divide | 1,024 elements | 445.2 | 423.2 | 1.05× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,908.0 | 8,464.8 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,042.0 | 11,435.0 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,805.5 | 5,512.1 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,855.3 | 5,552.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 207.4 | 196.2 | 1.06× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,601.0 | 8,116.1 | 1.06× faster |
| tan | 1,024 elements | 4,286.6 | 4,043.1 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,446.5 | 11,738.0 | 1.06× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 132.2 | 124.6 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,562.5 | 9,006.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,705.5 | 14,790.8 | 1.06× faster |
| arcsin | 1,024 elements | 4,053.1 | 3,807.3 | 1.06× faster |
| sin | 1,024 elements | 3,947.3 | 3,704.9 | 1.07× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,775.8 | 5,387.8 | 1.07× faster |
| arctan | 1,024 elements | 3,397.4 | 3,167.3 | 1.07× faster |
| cos | 1,024 elements | 4,190.2 | 3,899.9 | 1.07× faster |
| Array method: transpose | 1,024 elements | 165.3 | 153.6 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,698.0 | 2,498.0 | 1.08× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,315.0 | 1,214.0 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,315.0 | 1,214.0 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,316.0 | 1,214.0 | 1.08× faster |
| true divide | 1,024 elements | 449.3 | 413.7 | 1.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,092.0 | 11,092.0 | 1.09× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,214.0 | 1,113.0 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,214.0 | 1,113.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 92.5 | 84.7 | 1.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,195.0 | 7,495.0 | 1.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,497.5 | 3,197.5 | 1.09× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,113.0 | 1,012.0 | 1.10× faster |
| in-place mod | 1,024 elements | 2,187.0 | 1,988.0 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,698.0 | 2,448.5 | 1.10× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,012.0 | 911.0 | 1.11× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,012.0 | 910.5 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,952.4 | 63,675.3 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,593.5 | 8,594.0 | 1.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,834.0 | 2,530.0 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,793.0 | 8,694.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,693.0 | 8,594.5 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,288.2 | 1,139.8 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 272.0 | 240.4 | 1.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 879.8 | 775.4 | 1.13× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,985.5 | 2,631.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 204.4 | 180.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,793.0 | 8,594.0 | 1.14× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,673.2 | 5,841.2 | 1.14× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,619.0 | 1,417.0 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 809.0 | 708.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.1 | 139.2 | 1.14× faster |
| Array method: reshape | 1,024 elements | 162.1 | 141.7 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,747.5 | 2,398.0 | 1.15× faster |
| Output reuse: trunc | 512 × 3, float64 | 427.9 | 373.1 | 1.15× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 80,062.3 | 69,639.0 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 188.9 | 164.1 | 1.15× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,630.0 | 16,999.5 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,599.4 | 49,868.5 | 1.16× faster |
| argmax | 1,024 elements | 1,073.7 | 928.5 | 1.16× faster |
| power | 1,024 elements | 6,515.5 | 5,629.0 | 1.16× faster |
| Output reuse: square | 512 × 3, float64 | 437.8 | 378.1 | 1.16× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,685.3 | 3,176.0 | 1.16× faster |
| bincount | 1,024 elements | 1,186.5 | 1,022.4 | 1.16× faster |
| Output reuse: power | 512 × 3, float64 | 9,905.0 | 8,517.0 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,893.0 | 8,494.0 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,416.0 | 1,214.0 | 1.17× faster |
| pow | 1,024 elements | 6,514.2 | 5,584.5 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,797.5 | 2,398.0 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,098.0 | 2,647.5 | 1.17× faster |
| Output reuse: sinh | 8 × 3, float64 | 407.6 | 348.3 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,698.0 | 2,298.0 | 1.17× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,978.2 | 5,939.3 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,993.0 | 8,494.0 | 1.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,993.0 | 8,494.0 | 1.18× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,841.9 | 7,514.3 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 164.1 | 139.2 | 1.18× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,178.0 | 12,851.0 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,994.8 | 4,228.6 | 1.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,043.0 | 8,444.5 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,397.0 | 3,697.0 | 1.19× faster |
| Output reuse: rint | 512 × 3, float64 | 497.5 | 417.9 | 1.19× faster |
| sqrt | 1,024 elements | 534.0 | 447.5 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,747.5 | 2,298.0 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,131.0 | 9,309.0 | 1.20× faster |
| Array method: transpose | 3 elements | 177.0 | 148.0 | 1.20× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,877.1 | 4,075.1 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,214.0 | 1,012.0 | 1.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,214.0 | 1,012.0 | 1.20× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,535.0 | 9,613.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,997.5 | 2,498.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,998.0 | 2,498.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,998.0 | 2,498.0 | 1.20× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 911.0 | 759.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,215.0 | 1,012.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,215.0 | 1,012.0 | 1.20× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,878.6 | 4,060.8 | 1.20× faster |
| Column-major output: add | 16 × 8, float64, transposed | 310.3 | 258.0 | 1.20× faster |
| log2 | 1,024 elements | 3,567.1 | 2,959.6 | 1.21× faster |
| Output reuse: expm1 | 8 × 3, float64 | 348.0 | 288.5 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,283.3 | 4,372.9 | 1.21× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 860.5 | 708.0 | 1.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,092.5 | 8,293.0 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,417.0 | 1,164.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,113.0 | 911.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,396.5 | 3,597.0 | 1.22× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 910.0 | 1.22× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,113.0 | 910.0 | 1.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 910.0 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,113.0 | 910.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 899.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 899.0 | 1.22× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,928.5 | 8,905.0 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,698.0 | 2,198.0 | 1.23× faster |
| log | 1,024 elements | 3,512.7 | 2,860.0 | 1.23× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,619.0 | 1,316.0 | 1.23× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,139.2 | 1,731.3 | 1.24× faster |
| Array method: ravel | 3 elements | 109.7 | 88.5 | 1.24× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 335.4 | 269.4 | 1.24× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,011.0 | 810.0 | 1.25× faster |
| Output reuse: log | 512 × 3, float64 | 5,278.7 | 4,228.6 | 1.25× faster |
| Arguments: asarray copy | 512 × 3, float64 | 173.9 | 139.2 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,012.0 | 809.5 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,012.0 | 809.5 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,998.0 | 2,398.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,998.0 | 2,398.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,998.0 | 2,398.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 999.0 | 799.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 999.0 | 799.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 999.0 | 799.0 | 1.25× faster |
| in-place floor divide | 3 elements | 994.0 | 795.0 | 1.25× faster |
| in-place mod | 3 elements | 994.0 | 795.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,012.0 | 809.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,012.0 | 809.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,012.0 | 809.0 | 1.25× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,917.8 | 15,034.3 | 1.26× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,992.0 | 9,493.0 | 1.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,125.0 | 1,670.0 | 1.27× faster |
| Output reuse: clip | 512 × 3, float64 | 1,671.6 | 1,313.3 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,417.0 | 1,113.0 | 1.27× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,163.5 | 910.0 | 1.28× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,149.5 | 899.0 | 1.28× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,149.5 | 899.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 911.0 | 709.0 | 1.28× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 911.0 | 709.0 | 1.28× faster |
| Arguments: array copy | 8 × 3, float64 | 178.9 | 139.2 | 1.29× faster |
| Arguments: array copy | 512 × 3, float64 | 178.9 | 139.2 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 910.5 | 708.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 910.9 | 708.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 911.0 | 708.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 911.0 | 708.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 911.0 | 708.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 911.0 | 708.0 | 1.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,934.0 | 2,277.0 | 1.29× faster |
| operator.right shift | 1,024 elements | 551.6 | 427.9 | 1.29× faster |
| Output reuse: maximum | 512 × 3, float64 | 746.2 | 577.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 113.0 | 87.3 | 1.29× faster |
| in-place power | 1,024 elements | 1,292.0 | 994.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,316.0 | 1,012.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,998.0 | 2,298.5 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,998.0 | 2,298.5 | 1.30× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,916.5 | 7,589.0 | 1.31× faster |
| zeros | 1,024 elements | 204.4 | 156.3 | 1.31× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,441.0 | 2,631.0 | 1.31× faster |
| Output reuse: left shift | 512 × 3, int64 | 706.4 | 537.9 | 1.31× faster |
| Array method: reshape | 3 elements | 161.4 | 122.6 | 1.32× faster |
| Output reuse: add | 512 × 3, float64 | 577.0 | 437.8 | 1.32× faster |
| right shift | 1,024 elements | 529.4 | 401.5 | 1.32× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 328.1 | 248.6 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 815.2 | 616.9 | 1.32× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,214.0 | 911.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,214.0 | 911.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,214.0 | 911.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,214.5 | 911.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,238.5 | 2,429.0 | 1.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,793.0 | 6,595.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,012.0 | 759.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 999.5 | 749.5 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,199.0 | 899.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 899.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,214.5 | 910.5 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,214.0 | 910.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,214.5 | 910.0 | 1.33× faster |
| iterable | 1,024 elements | 98.5 | 73.7 | 1.34× faster |
| floor | 1,024 elements | 360.6 | 268.4 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,595.0 | 4,896.0 | 1.35× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 6,273.5 | 4,655.0 | 1.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,137.5 | 2,328.0 | 1.35× faster |
| Output reuse: minimum | 512 × 3, float64 | 751.2 | 557.2 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,698.0 | 1,999.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,698.0 | 1,999.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,698.0 | 1,999.0 | 1.35× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 458.9 | 340.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,698.0 | 1,998.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,197.0 | 3,098.0 | 1.35× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,207.2 | 5,318.5 | 1.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,118.3 | 825.1 | 1.36× faster |
| in-place bitwise xor | 3 elements | 944.5 | 696.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,165.7 | 856.4 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,645.5 | 4,146.5 | 1.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,518.0 | 1,113.0 | 1.36× faster |
| logical and | 1,024 elements | 734.9 | 538.2 | 1.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,692.0 | 7,094.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 2,631.0 | 1,923.0 | 1.37× faster |
| square | 1,024 elements | 407.9 | 298.1 | 1.37× faster |
| Output reuse: exp | 512 × 3, float64 | 4,616.7 | 3,373.0 | 1.37× faster |
| Output reuse: sin | 8 × 3, float64 | 367.8 | 268.6 | 1.37× faster |
| Arguments: bincount weights | 512 elements | 954.4 | 695.9 | 1.37× faster |
| ptp | 1,024 elements | 1,524.1 | 1,111.0 | 1.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 810.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 810.0 | 1.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 810.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,113.0 | 810.0 | 1.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,113.0 | 810.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.5 | 800.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 809.5 | 1.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 809.5 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,892.0 | 7,194.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,114.0 | 810.0 | 1.38× faster |
| random.rand | 1,024 elements | 3,761.1 | 2,734.6 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 799.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 809.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 799.0 | 1.38× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,532.9 | 1,111.8 | 1.38× faster |
| abs | 1,024 elements | 357.4 | 259.2 | 1.38× faster |
| negative | 1,024 elements | 360.1 | 261.1 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,696.0 | 3,398.0 | 1.38× faster |
| ceil | 1,024 elements | 370.9 | 268.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 911.0 | 658.0 | 1.38× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,928.5 | 7,893.0 | 1.38× faster |
| in-place left shift | 3 elements | 895.0 | 646.0 | 1.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 925.9 | 667.8 | 1.39× faster |
| Output reuse: negative | 512 × 3, float64 | 497.1 | 358.2 | 1.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,265.0 | 911.0 | 1.39× faster |
| Output reuse: floor | 512 × 3, float64 | 497.5 | 358.2 | 1.39× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,550.2 | 9,723.7 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,892.5 | 7,094.5 | 1.39× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,036.0 | 2,175.5 | 1.40× faster |
| exp | 1,024 elements | 3,191.2 | 2,284.6 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,125.0 | 1,518.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,125.0 | 1,518.0 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,417.0 | 1,012.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,417.0 | 1,012.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,417.0 | 1,012.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,417.0 | 1,012.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,417.0 | 1,012.0 | 1.40× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,399.0 | 999.0 | 1.40× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,399.0 | 999.0 | 1.40× faster |
| Arguments: bincount weights | 8 elements | 348.0 | 248.5 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,417.0 | 1,011.0 | 1.40× faster |
| isnan | 1,024 elements | 343.9 | 245.3 | 1.40× faster |
| Output reuse: log10 | 8 × 3, float64 | 377.8 | 268.6 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,442.4 | 5,288.4 | 1.41× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 686.5 | 487.2 | 1.41× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,141.2 | 1,516.1 | 1.41× faster |
| hypot | 1,024 elements | 3,915.5 | 2,769.6 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 288.3 | 203.9 | 1.41× faster |
| nvarray | 3 elements | 132.3 | 93.5 | 1.41× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 342.0 | 241.4 | 1.42× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 860.0 | 607.0 | 1.42× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 805.9 | 568.4 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,698.0 | 1,899.0 | 1.42× faster |
| multiply | 1,024 elements | 400.2 | 281.3 | 1.42× faster |
| Output reuse: isfinite | 512 × 3, float64 | 467.6 | 328.3 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 999.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 999.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 999.5 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 999.0 | 699.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 999.0 | 699.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 1,012.0 | 708.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,012.0 | 708.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,012.0 | 708.0 | 1.43× faster |
| Output reuse: divmod | 8 × 3, float64 | 725.7 | 507.4 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,297.0 | 2,298.0 | 1.43× faster |
| isfinite | 1,024 elements | 341.3 | 237.2 | 1.44× faster |
| float64 | scalar 1,024 | 126.0 | 87.4 | 1.44× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 350.2 | 242.9 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,315.0 | 911.0 | 1.44× faster |
| integer negative | 1,024 elements, int64 | 363.9 | 252.1 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,299.0 | 899.5 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.0 | 899.0 | 1.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.0 | 899.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.0 | 899.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.0 | 899.0 | 1.44× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,299.5 | 899.0 | 1.45× faster |
| sqrt out | 8 elements | 278.3 | 192.3 | 1.45× faster |
| absolute | 1,024 elements | 373.9 | 258.3 | 1.45× faster |
| random.seed | seed value | 1,178.2 | 812.5 | 1.45× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 364.4 | 251.1 | 1.45× faster |
| Output reuse: right shift | 512 × 3, int64 | 810.9 | 558.3 | 1.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,857.0 | 3,340.0 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,619.0 | 1,113.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,197.5 | 2,198.0 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,599.0 | 1,099.0 | 1.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,428.7 | 17,465.1 | 1.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 3,497.0 | 2,399.0 | 1.46× faster |
| Output reuse: invert | 512 × 3, int64 | 606.9 | 416.1 | 1.46× faster |
| empty | 1,024 elements | 153.4 | 104.9 | 1.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,102.9 | 753.8 | 1.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,035.5 | 2,074.5 | 1.46× faster |
| Column-major output: less | 16 × 8, float64, transposed | 352.7 | 240.9 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,790.3 | 1,905.2 | 1.46× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,550.1 | 17,444.9 | 1.46× faster |
| unique | 1,024 elements | 7,734.9 | 5,276.1 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,297.0 | 2,248.5 | 1.47× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,216.9 | 1,511.1 | 1.47× faster |
| Output reuse: arcsin | 8 × 3, float64 | 357.9 | 243.8 | 1.47× faster |
| divmod | 1,024 elements | 4,916.6 | 3,348.6 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 715.8 | 487.1 | 1.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,608.7 | 2,455.5 | 1.47× faster |
| subtract | 1,024 elements | 417.1 | 283.8 | 1.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 2,498.0 | 1,699.0 | 1.47× faster |
| add | 1,024 elements | 426.9 | 290.3 | 1.47× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 497.1 | 338.0 | 1.47× faster |
| Output reuse: rint | 8 × 3, float64 | 278.3 | 189.0 | 1.47× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 302.4 | 205.3 | 1.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,417.0 | 961.5 | 1.47× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 302.9 | 205.3 | 1.48× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,441.0 | 2,328.0 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,441.0 | 2,328.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,397.5 | 2,298.0 | 1.48× faster |
| Arguments: empty like shape | 8 × 3, float64 | 367.8 | 248.5 | 1.48× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 362.9 | 245.0 | 1.48× faster |
| Output reuse: fmin | 512 × 3, float64 | 870.6 | 587.0 | 1.48× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 304.9 | 205.3 | 1.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,566.0 | 3,744.0 | 1.49× faster |
| 2D vector addition | pre-existing rows | 254.5 | 171.1 | 1.49× faster |
| isinf | 1,024 elements | 354.0 | 237.7 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,493.0 | 7,045.0 | 1.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,113.4 | 745.5 | 1.49× faster |
| integer operator.negative | 1,024 elements, int64 | 373.1 | 249.7 | 1.49× faster |
| empty | 3 elements | 126.4 | 84.5 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 1,809.3 | 1,209.2 | 1.50× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 477.1 | 318.4 | 1.50× faster |
| Output reuse: arccos | 8 × 3, float64 | 357.9 | 238.8 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,214.0 | 810.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,214.0 | 810.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,214.0 | 810.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,214.0 | 810.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,214.0 | 810.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,214.0 | 810.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,214.0 | 810.0 | 1.50× faster |
| Output reuse: left shift | 8 × 3, int64 | 447.4 | 298.5 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,214.5 | 810.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,214.0 | 809.5 | 1.50× faster |
| Output reuse: fmax | 512 × 3, float64 | 865.6 | 577.1 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,215.0 | 810.0 | 1.50× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,714.0 | 6,476.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,215.0 | 810.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,215.0 | 810.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,215.0 | 810.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,215.0 | 810.0 | 1.50× faster |
| in-place power | 3 elements | 894.0 | 596.0 | 1.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 626.3 | 417.5 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,499.0 | 999.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,499.0 | 999.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,499.0 | 999.0 | 1.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,214.0 | 809.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,214.0 | 809.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,214.0 | 809.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,199.0 | 799.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 799.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.0 | 799.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,199.0 | 799.0 | 1.50× faster |
| in-place left shift | 1,024 elements | 1,193.0 | 795.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,518.0 | 1,011.5 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,349.5 | 899.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,214.5 | 809.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,214.5 | 809.0 | 1.50× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,356.8 | 6,896.9 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,215.0 | 809.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,215.0 | 809.0 | 1.50× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,869.4 | 3,906.2 | 1.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,223.1 | 17,434.8 | 1.50× faster |
| integer greater | 1,024 elements, int64 | 386.3 | 256.7 | 1.50× faster |
| float64 | scalar 3 | 127.1 | 84.4 | 1.51× faster |
| zeros | 3 elements | 133.1 | 88.3 | 1.51× faster |
| integer remainder | 1,024 elements, int64 | 1,524.3 | 1,011.1 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,352.0 | 2,884.0 | 1.51× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,103.0 | 728.5 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,592.0 | 6,994.0 | 1.51× faster |
| integer floor divide | 1,024 elements, int64 | 1,118.9 | 738.8 | 1.51× faster |
| Output reuse: isinf | 512 × 3, float64 | 407.9 | 268.6 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,086.5 | 2,024.0 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,114.1 | 4,656.4 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,597.5 | 1,699.0 | 1.53× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,330.7 | 870.3 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,598.0 | 1,699.0 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 849.5 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,557.1 | 1,017.9 | 1.53× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,316.0 | 860.0 | 1.53× faster |
| nvarray | 1,024 elements | 199.7 | 130.5 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,479.0 | 1,619.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,327.5 | 1,518.0 | 1.53× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,261.7 | 1,474.4 | 1.53× faster |
| around.decimals | 1,024 elements | 1,892.8 | 1,233.2 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,292.0 | 6,695.0 | 1.54× faster |
| array | 3 elements | 207.6 | 135.0 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 368.4 | 239.5 | 1.54× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 3,036.0 | 1,973.5 | 1.54× faster |
| Column-major output: add | 16 × 8, int64, transposed | 377.1 | 245.0 | 1.54× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 319.7 | 207.4 | 1.54× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 21,737.5 | 14,100.1 | 1.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,966.8 | 17,485.4 | 1.54× faster |
| Output reuse: greater equal | 512 × 3, float64 | 537.2 | 348.2 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,793.0 | 5,695.0 | 1.54× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,573.1 | 1,018.5 | 1.54× faster |
| Output reuse: subtract | 512 × 3, float64 | 676.6 | 437.8 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,698.5 | 1,099.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,397.0 | 2,198.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,397.0 | 2,198.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,699.0 | 1,099.0 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,721.0 | 1,113.0 | 1.55× faster |
| operator.floordiv | 1,024 elements | 1,145.7 | 740.8 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,098.0 | 1,999.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,098.0 | 1,999.0 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,706.4 | 1,746.2 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,097.5 | 1,998.0 | 1.55× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 361.6 | 233.1 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,889.7 | 3,795.0 | 1.55× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.5 | 142.6 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 278.3 | 179.1 | 1.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,416.0 | 911.0 | 1.55× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 7,235.5 | 4,655.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,399.0 | 900.0 | 1.55× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,416.0 | 910.9 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,399.5 | 900.0 | 1.55× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,416.0 | 910.5 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,417.0 | 911.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,417.0 | 911.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,417.0 | 911.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,417.0 | 911.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,417.0 | 911.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,417.0 | 911.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,417.0 | 911.0 | 1.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,416.0 | 910.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,399.0 | 899.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,399.0 | 899.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,399.0 | 899.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,399.0 | 899.0 | 1.56× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,399.0 | 899.0 | 1.56× faster |
| deg2rad | 3 elements | 209.2 | 134.4 | 1.56× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,417.0 | 910.0 | 1.56× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,184.3 | 17,455.0 | 1.56× faster |
| operator.divmod | 1,024 elements | 1,785.2 | 1,146.1 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,682.0 | 1,720.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,682.0 | 1,720.0 | 1.56× faster |
| Arguments: empty like shape | 512 × 3, float64 | 387.7 | 248.5 | 1.56× faster |
| trunc | 1,024 elements | 414.5 | 265.6 | 1.56× faster |
| bitwise not | 1,024 elements | 424.6 | 272.0 | 1.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,265.0 | 810.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,265.0 | 810.0 | 1.56× faster |
| take | 1,024 elements | 1,140.6 | 730.3 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,265.5 | 810.0 | 1.56× faster |
| integer operator.greater | 1,024 elements, int64 | 400.9 | 256.6 | 1.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,280.5 | 17,455.1 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 357.8 | 228.8 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,443.0 | 5,396.0 | 1.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 591.5 | 377.8 | 1.57× faster |
| integer less | 1,024 elements, int64 | 384.3 | 245.3 | 1.57× faster |
| greater | 1,024 elements | 369.7 | 235.8 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 385.1 | 245.6 | 1.57× faster |
| remainder | 3 elements | 237.2 | 151.2 | 1.57× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,113.0 | 709.0 | 1.57× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,113.0 | 709.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 700.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,099.0 | 699.5 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,669.5 | 1,062.5 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,297.0 | 2,098.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,298.0 | 2,098.0 | 1.57× faster |
| power | 3 elements | 246.8 | 157.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 708.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 699.0 | 1.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,750.8 | 8,105.9 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,592.0 | 6,095.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,246.5 | 2,698.0 | 1.57× faster |
| Array method: copy | 1,024 elements | 299.5 | 190.1 | 1.58× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,452.5 | 17,424.7 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,499.0 | 949.5 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,499.0 | 949.5 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,499.0 | 949.5 | 1.58× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,193.9 | 756.2 | 1.58× faster |
| count nonzero | 1,024 elements | 496.7 | 314.4 | 1.58× faster |
| integer greater equal | 1,024 elements, int64 | 387.8 | 245.3 | 1.58× faster |
| radians | 3 elements | 213.6 | 135.1 | 1.58× faster |
| less | 1,024 elements | 384.6 | 243.2 | 1.58× faster |
| Array method: astype | 1,024 elements | 451.4 | 285.3 | 1.58× faster |
| Output reuse: signbit | 512 × 3, float64 | 378.1 | 238.8 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,044.4 | 4,447.5 | 1.58× faster |
| iterable | 3 elements | 115.8 | 73.1 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,394.0 | 5,296.0 | 1.58× faster |
| remainder | 1,024 elements | 4,358.5 | 2,749.7 | 1.59× faster |
| rint | 1,024 elements | 375.8 | 237.0 | 1.59× faster |
| equal | 1,024 elements | 392.2 | 247.2 | 1.59× faster |
| round.decimals | 1,024 elements | 1,923.8 | 1,212.3 | 1.59× faster |
| pow | 3 elements | 249.2 | 157.0 | 1.59× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,922.7 | 1,839.1 | 1.59× faster |
| Array method: copy | 3 elements | 162.1 | 102.0 | 1.59× faster |
| Array protocol: unpickle | 3 int64 elements | 2,453.2 | 1,543.3 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,693.0 | 6,096.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,542.0 | 5,995.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,297.0 | 2,698.0 | 1.59× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,761.1 | 17,424.7 | 1.59× faster |
| floor divide | 1,024 elements | 4,425.4 | 2,776.1 | 1.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,496.0 | 3,447.0 | 1.59× faster |
| 3D vector addition | pre-existing rows | 260.3 | 163.2 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,390.0 | 2,125.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,347.5 | 2,098.0 | 1.60× faster |
| integer add | 1,024 elements, int64 | 455.3 | 285.3 | 1.60× faster |
| mod | 3 elements | 239.4 | 149.9 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 318.1 | 199.0 | 1.60× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,214.0 | 759.0 | 1.60× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.0 | 749.5 | 1.60× faster |
| in-place bitwise xor | 1,024 elements | 1,193.0 | 745.5 | 1.60× faster |
| Arguments: astype dtype | 8 × 3, float64 | 238.6 | 149.1 | 1.60× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,199.5 | 749.5 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 459.8 | 287.2 | 1.60× faster |
| logical xor | 1,024 elements | 824.3 | 514.6 | 1.60× faster |
| multiply | 3 elements | 226.2 | 141.2 | 1.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,047.5 | 1,898.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,792.0 | 6,095.0 | 1.61× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,697.2 | 3,542.2 | 1.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,744.0 | 2,327.0 | 1.61× faster |
| Output reuse: fabs | 8 × 3, float64 | 288.3 | 179.1 | 1.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,467.0 | 911.0 | 1.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,869.0 | 3,643.0 | 1.61× faster |
| less equal | 1,024 elements | 389.8 | 241.9 | 1.61× faster |
| bitwise or | 1,024 elements | 422.8 | 262.2 | 1.61× faster |
| integer operator.less | 1,024 elements, int64 | 416.3 | 258.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,125.0 | 1,315.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,315.0 | 810.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,315.0 | 810.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,315.0 | 810.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,315.0 | 810.0 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,299.0 | 800.0 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 800.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,299.0 | 800.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,299.0 | 800.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 800.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,299.0 | 800.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 800.0 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,315.5 | 810.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,315.0 | 809.5 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,315.0 | 809.5 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,247.5 | 1,998.5 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,631.0 | 1,619.0 | 1.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,241.7 | 8,146.3 | 1.63× faster |
| add | 3 elements | 236.7 | 145.6 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,299.0 | 799.0 | 1.63× faster |
| mod | 1,024 elements | 4,750.6 | 2,921.0 | 1.63× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,316.0 | 809.0 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,316.0 | 809.0 | 1.63× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,069.7 | 8,030.0 | 1.63× faster |
| subtract | 3 elements | 230.7 | 141.4 | 1.63× faster |
| integer pow | 1,024 elements, int64 | 1,247.8 | 763.9 | 1.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 402.4 | 246.3 | 1.63× faster |
| Output reuse: not equal | 512 × 3, float64 | 577.1 | 353.2 | 1.63× faster |
| random.uniform | 1,024 elements | 4,701.8 | 2,877.4 | 1.63× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 684.6 | 418.8 | 1.63× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,145.0 | 1,923.2 | 1.64× faster |
| Output reuse: sign | 512 × 3, float64 | 985.0 | 602.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 606.0 | 369.6 | 1.64× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 407.6 | 248.5 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,327.0 | 1,416.5 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,328.0 | 1,417.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,491.5 | 2,125.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,744.0 | 2,277.0 | 1.64× faster |
| Output reuse: logical not | 512 × 3, float64 | 965.2 | 587.0 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,399.0 | 849.5 | 1.65× faster |
| 2D vector subtraction | pre-existing rows | 266.6 | 161.8 | 1.65× faster |
| bitwise invert | 1,024 elements | 425.5 | 257.9 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,298.0 | 1,998.5 | 1.65× faster |
| Array method: flatten | 3 elements | 170.5 | 103.3 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,298.0 | 1,998.0 | 1.65× faster |
| greater equal | 1,024 elements | 399.3 | 241.5 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,351.5 | 2,631.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,297.0 | 2,598.0 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 395.0 | 238.8 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 6,375.0 | 3,846.0 | 1.66× faster |
| Array method: flatten | 1,024 elements | 314.5 | 189.7 | 1.66× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,899.1 | 4,155.4 | 1.66× faster |
| Output reuse: vecdot | 8 × 3, float64 | 536.8 | 323.3 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 401.5 | 241.4 | 1.66× faster |
| Output reuse: exp | 8 × 3, float64 | 397.6 | 238.8 | 1.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,499.0 | 900.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,499.0 | 900.0 | 1.67× faster |
| sin out | 8 elements | 303.5 | 182.2 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,517.5 | 911.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,517.5 | 911.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,518.0 | 911.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,529.5 | 1,518.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,496.0 | 2,698.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,998.0 | 1,799.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,530.0 | 1,518.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,012.0 | 607.0 | 1.67× faster |
| in-place right shift | 3 elements | 994.0 | 596.0 | 1.67× faster |
| integer abs | 1,024 elements, int64 | 414.2 | 248.1 | 1.67× faster |
| invert | 1,024 elements | 428.9 | 256.9 | 1.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,344.5 | 4,397.0 | 1.67× faster |
| sinh | 3 elements | 235.2 | 140.7 | 1.67× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 805.9 | 482.1 | 1.67× faster |
| Output reuse: less equal | 512 × 3, float64 | 582.1 | 348.2 | 1.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 476.9 | 284.7 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,792.5 | 5,845.0 | 1.68× faster |
| left shift | 1,024 elements | 499.8 | 298.3 | 1.68× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 467.2 | 278.6 | 1.68× faster |
| Output reuse: log1p | 8 × 3, float64 | 417.5 | 248.8 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 612.1 | 364.5 | 1.68× faster |
| integer absolute | 1,024 elements, int64 | 416.1 | 247.7 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,697.0 | 2,199.0 | 1.68× faster |
| sign | 1,024 elements | 702.6 | 417.8 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,697.5 | 2,198.0 | 1.68× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 452.3 | 268.7 | 1.68× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,982.6 | 2,953.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,732.0 | 1,619.0 | 1.69× faster |
| operator.xor | 1,024 elements | 460.7 | 273.0 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 411.0 | 243.4 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.5 | 799.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,226.0 | 1,316.0 | 1.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,113.0 | 658.0 | 1.69× faster |
| integer maximum | 1,024 elements, int64 | 409.9 | 242.3 | 1.69× faster |
| bitwise xor | 1,024 elements | 471.0 | 278.2 | 1.69× faster |
| integer operator.add | 1,024 elements, int64 | 478.3 | 282.3 | 1.69× faster |
| Output reuse: arctan | 8 × 3, float64 | 387.7 | 228.8 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 14,774.0 | 8,702.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,720.0 | 1,012.0 | 1.70× faster |
| trunc | 3 elements | 250.4 | 147.3 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,441.0 | 2,024.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,441.0 | 2,024.0 | 1.70× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,699.0 | 999.0 | 1.70× faster |
| not equal | 1,024 elements | 414.4 | 243.5 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.0 | 272.6 | 1.70× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 457.2 | 268.6 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,482.5 | 870.3 | 1.70× faster |
| where(condition): 1d | 8 elements | 293.5 | 172.1 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,935.0 | 1,721.0 | 1.71× faster |
| bitwise and | 1,024 elements | 473.2 | 276.6 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,214.0 | 709.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,214.0 | 709.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,214.0 | 709.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.0 | 700.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 700.0 | 1.71× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 357.9 | 208.8 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,429.0 | 1,417.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,428.0 | 1,416.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,428.0 | 1,416.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,214.0 | 708.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,214.0 | 708.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,214.0 | 708.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,214.0 | 708.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,214.0 | 708.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,214.0 | 708.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,214.5 | 708.0 | 1.72× faster |
| expm1 | 3 elements | 221.5 | 129.0 | 1.72× faster |
| operator.left shift | 1,024 elements | 514.5 | 299.6 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,296.5 | 2,498.0 | 1.72× faster |
| integer operator.power | 1,024 elements, int64 | 1,322.4 | 768.6 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,137.0 | 1,821.0 | 1.72× faster |
| squeeze | 1 × 16 × 64 | 209.3 | 121.4 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,059.0 | 2,934.0 | 1.72× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 531.8 | 308.4 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,781.0 | 1,032.2 | 1.73× faster |
| logical not | 1,024 elements | 665.3 | 385.2 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,797.0 | 2,198.0 | 1.73× faster |
| integer minimum | 1,024 elements, int64 | 413.1 | 238.5 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,631.0 | 1,518.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,997.0 | 2,298.0 | 1.74× faster |
| Output reuse: logical not | 8 × 3, float64 | 338.0 | 194.0 | 1.74× faster |
| fromiter | 3 elements | 434.3 | 249.0 | 1.74× faster |
| arcsin | 3 elements | 229.6 | 131.6 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,642.0 | 6,095.0 | 1.75× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,566.0 | 3,187.5 | 1.75× faster |
| in-place bitwise or | 1,024 elements | 1,391.0 | 796.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,399.0 | 800.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,416.5 | 810.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,417.0 | 810.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,417.0 | 810.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,417.0 | 810.0 | 1.75× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 417.5 | 238.6 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,833.0 | 1,619.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,497.0 | 1,998.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,125.0 | 1,214.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,417.0 | 809.5 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,497.5 | 1,998.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 1,392.0 | 795.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,417.0 | 809.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,417.0 | 809.0 | 1.75× faster |
| fmin | 3 elements | 275.0 | 156.5 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,935.0 | 1,669.5 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,692.0 | 5,495.5 | 1.76× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 631.3 | 357.8 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,035.0 | 1,720.0 | 1.76× faster |
| Array method: all | 1,024 elements | 749.3 | 424.6 | 1.76× faster |
| fabs | 3 elements | 212.8 | 120.4 | 1.77× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,164.0 | 658.0 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,792.5 | 6,096.0 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,792.0 | 6,095.0 | 1.77× faster |
| degrees | 3 elements | 214.1 | 120.9 | 1.77× faster |
| floor divide | 3 elements | 247.6 | 139.8 | 1.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,195.0 | 3,497.0 | 1.77× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,566.0 | 3,137.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,547.5 | 1,998.5 | 1.78× faster |
| integer operator.invert | 1,024 elements, int64 | 435.4 | 245.1 | 1.78× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,598.5 | 899.5 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 289.3 | 162.6 | 1.78× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,151.2 | 8,515.6 | 1.78× faster |
| rad2deg | 3 elements | 214.6 | 120.5 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,441.0 | 7,544.5 | 1.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,441.5 | 5,845.5 | 1.79× faster |
| Output reuse: radians | 8 × 3, float64 | 338.0 | 189.1 | 1.79× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,265.5 | 708.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,397.0 | 1,899.0 | 1.79× faster |
| Output reuse: multiply | 512 × 3, float64 | 676.6 | 378.1 | 1.79× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 378.1 | 210.9 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 429.8 | 239.7 | 1.79× faster |
| Arguments: take clip | 512 × 3, float64 | 1,859.0 | 1,033.8 | 1.80× faster |
| frombuffer.writable | 3 elements | 176.5 | 98.1 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 910.5 | 506.0 | 1.80× faster |
| Output reuse: less | 512 × 3, float64 | 626.8 | 348.3 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,732.0 | 1,518.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,597.0 | 1,998.5 | 1.80× faster |
| Output reuse: equal | 512 × 3, float64 | 626.8 | 348.2 | 1.80× faster |
| Output reuse: greater | 512 × 3, float64 | 626.8 | 348.2 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,790.0 | 994.0 | 1.80× faster |
| log1p | 3 elements | 236.2 | 131.0 | 1.80× faster |
| Output reuse: abs | 8 × 3, float64 | 278.4 | 154.3 | 1.80× faster |
| integer power | 1,024 elements, int64 | 1,254.6 | 693.5 | 1.81× faster |
| divide | 3 elements | 230.7 | 127.5 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,042.5 | 4,996.0 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 288.3 | 159.2 | 1.81× faster |
| Output reuse: sign | 8 × 3, float64 | 288.3 | 159.2 | 1.81× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,467.5 | 809.0 | 1.81× faster |
| Output reuse: isnan | 512 × 3, float64 | 487.5 | 268.7 | 1.81× faster |
| Output reuse: log | 8 × 3, float64 | 397.6 | 218.9 | 1.82× faster |
| Output reuse: fmin | 8 × 3, float64 | 397.6 | 218.9 | 1.82× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,444.6 | 6,294.6 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,997.0 | 2,198.0 | 1.82× faster |
| vecdot | 1,024 elements | 802.5 | 441.2 | 1.82× faster |
| logical or | 3 elements | 230.2 | 126.3 | 1.82× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,312.1 | 2,365.4 | 1.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,098.0 | 1,699.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,098.0 | 1,699.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,098.0 | 1,699.0 | 1.82× faster |
| Output reuse: tan | 8 × 3, float64 | 417.5 | 228.8 | 1.82× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 417.5 | 228.7 | 1.83× faster |
| fmax | 3 elements | 282.1 | 154.5 | 1.83× faster |
| where(condition): 2d | 8 × 2 | 425.1 | 232.8 | 1.83× faster |
| true divide | 3 elements | 227.5 | 124.4 | 1.83× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 477.2 | 260.6 | 1.83× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 1,113.0 | 607.5 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,114.0 | 608.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,782.5 | 1,518.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,198.0 | 1,199.0 | 1.83× faster |
| in-place bitwise and | 3 elements | 1,093.0 | 596.0 | 1.83× faster |
| in-place bitwise or | 3 elements | 1,094.0 | 596.0 | 1.84× faster |
| logical xor | 3 elements | 235.2 | 128.1 | 1.84× faster |
| square | 3 elements | 249.9 | 136.1 | 1.84× faster |
| Array method: astype | 3 elements | 214.7 | 116.8 | 1.84× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 352.4 | 191.7 | 1.84× faster |
| ndim | 3 elements | 164.6 | 89.4 | 1.84× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,082.7 | 586.9 | 1.84× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,027.1 | 556.5 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,398.0 | 1,299.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,858.0 | 2,631.5 | 1.85× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,315.0 | 709.0 | 1.85× faster |
| Output reuse: divide | 8 × 3, float64 | 387.7 | 209.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,299.0 | 700.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,299.0 | 700.0 | 1.86× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 700.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,299.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,299.0 | 700.0 | 1.86× faster |
| concatenate | 1,024 elements | 704.5 | 379.6 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,316.0 | 709.0 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,093.0 | 4,896.5 | 1.86× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,631.5 | 1,417.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,315.0 | 708.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,947.0 | 2,125.0 | 1.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,598.0 | 1,398.5 | 1.86× faster |
| integer add | 3 elements, int64 | 233.7 | 125.8 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,595.0 | 3,547.0 | 1.86× faster |
| Output reuse: log2 | 8 × 3, float64 | 407.6 | 218.9 | 1.86× faster |
| integer multiply | 3 elements, int64 | 235.2 | 126.3 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,732.5 | 1,467.0 | 1.86× faster |
| Output reuse: signbit | 8 × 3, float64 | 278.3 | 149.3 | 1.86× faster |
| Output reuse: ceil | 8 × 3, float64 | 278.4 | 149.3 | 1.86× faster |
| Output reuse: invert | 8 × 3, int64 | 278.4 | 149.3 | 1.86× faster |
| arcsinh | 3 elements | 266.1 | 142.7 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,416.0 | 759.0 | 1.87× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,416.0 | 759.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 1,518.0 | 1.87× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,833.5 | 1,518.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,417.0 | 759.0 | 1.87× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,518.0 | 810.0 | 1.87× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,518.0 | 810.0 | 1.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,494.0 | 3,997.0 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 596.5 | 318.1 | 1.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,518.0 | 809.0 | 1.88× faster |
| copy | 3 elements | 280.4 | 149.3 | 1.88× faster |
| integer subtract | 3 elements, int64 | 235.9 | 125.6 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,863.3 | 4,185.2 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,696.0 | 2,498.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,238.0 | 1,720.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,796.0 | 2,547.5 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,239.0 | 1,720.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 338.0 | 179.1 | 1.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,440.0 | 1,822.0 | 1.89× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,061.0 | 4,262.4 | 1.89× faster |
| empty like | 3 elements | 186.3 | 98.5 | 1.89× faster |
| signbit | 1,024 elements | 325.1 | 171.7 | 1.89× faster |
| Output reuse: isfinite | 8 × 3, float64 | 283.3 | 149.3 | 1.90× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,079.4 | 1,094.5 | 1.90× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,898.0 | 999.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,797.0 | 1,998.5 | 1.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,848.5 | 1,499.0 | 1.90× faster |
| signbit | 3 elements | 211.8 | 111.2 | 1.90× faster |
| log2 | 3 elements | 241.3 | 126.5 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,099.0 | 1,099.0 | 1.91× faster |
| arctan2 | 3 elements | 252.2 | 132.0 | 1.91× faster |
| Output reuse: hypot | 8 × 3, float64 | 447.3 | 233.8 | 1.91× faster |
| isfinite | 3 elements | 218.9 | 114.3 | 1.92× faster |
| concatenate | 3 elements | 384.2 | 200.0 | 1.92× faster |
| Output reuse: divide | 512 × 3, float64 | 746.2 | 388.1 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,499.0 | 1,299.0 | 1.92× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,366.0 | 709.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,698.0 | 1,399.5 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,732.0 | 1,417.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,732.0 | 1,416.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,732.0 | 1,416.0 | 1.93× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,381.8 | 715.8 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 288.3 | 149.3 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,042.0 | 5,196.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,898.0 | 1,499.0 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 596.5 | 308.4 | 1.93× faster |
| Arguments: fromiter count | 8 Python integers | 596.5 | 308.2 | 1.94× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,950.3 | 2,556.5 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 924.5 | 477.2 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 308.2 | 159.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 328.0 | 169.1 | 1.94× faster |
| logical and | 3 elements | 237.2 | 122.1 | 1.94× faster |
| isinf | 3 elements | 220.4 | 113.3 | 1.95× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,720.6 | 14,227.1 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 387.7 | 198.9 | 1.95× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,304.0 | 6,311.8 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 225.2 | 115.3 | 1.95× faster |
| isnan | 3 elements | 219.4 | 112.2 | 1.96× faster |
| Arguments: transpose axes | 512 × 3, float64 | 447.3 | 228.7 | 1.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 286.2 | 146.3 | 1.96× faster |
| integer operator.absolute | 1,024 elements, int64 | 446.2 | 227.8 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,193.0 | 5,197.0 | 1.96× faster |
| floor | 3 elements | 216.1 | 110.0 | 1.96× faster |
| bitwise xor | 3 elements | 225.3 | 114.2 | 1.97× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 805.2 | 407.6 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 299.8 | 151.4 | 1.98× faster |
| bitwise and | 3 elements | 235.3 | 118.8 | 1.98× faster |
| logical or | 1,024 elements | 706.0 | 356.1 | 1.98× faster |
| ceil | 3 elements | 212.1 | 106.6 | 1.99× faster |
| column stack | 1,024 elements | 1,644.9 | 825.8 | 1.99× faster |
| right shift | 3 elements | 227.1 | 113.8 | 2.00× faster |
| exp | 3 elements | 247.3 | 123.9 | 2.00× faster |
| tan | 3 elements | 211.2 | 105.8 | 2.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 397.6 | 199.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 318.1 | 159.2 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,214.0 | 607.5 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,214.0 | 607.5 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,399.0 | 700.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,619.0 | 810.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,998.0 | 999.5 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,999.0 | 1,000.0 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,999.0 | 1,000.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,631.0 | 1,316.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,698.0 | 1,349.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,597.0 | 1,799.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,998.0 | 999.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,198.0 | 1,099.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,998.0 | 1,499.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,238.0 | 1,619.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,238.0 | 1,619.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,024.0 | 1,012.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,137.0 | 1,568.5 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,620.0 | 810.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,364.0 | 2,682.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,416.0 | 708.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,215.0 | 607.5 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,214.0 | 607.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,530.0 | 1,265.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,392.0 | 696.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,998.5 | 999.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,998.5 | 999.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,441.0 | 1,720.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,631.0 | 1,315.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,999.0 | 999.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,619.0 | 809.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,619.0 | 809.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,417.0 | 708.0 | 2.00× faster |
| copy | 1,024 elements | 490.6 | 244.8 | 2.00× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,575.7 | 14,242.4 | 2.01× faster |
| greater | 3 elements | 237.9 | 118.5 | 2.01× faster |
| isscalar | 3 elements | 509.3 | 253.1 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,226.8 | 1,103.4 | 2.02× faster |
| linalg.norm | 1,024 elements | 1,076.6 | 531.8 | 2.02× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,090.6 | 1,524.7 | 2.03× faster |
| invert | 3 elements | 204.0 | 100.6 | 2.03× faster |
| integer less | 3 elements, int64 | 232.1 | 114.4 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,491.5 | 1,720.0 | 2.03× faster |
| integer greater equal | 3 elements, int64 | 233.0 | 114.5 | 2.03× faster |
| logical not | 3 elements | 216.6 | 106.4 | 2.04× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 706.5 | 346.9 | 2.04× faster |
| fmin.different | 3 elements | 253.6 | 124.5 | 2.04× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,363.0 | 2,631.0 | 2.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,681.5 | 1,315.0 | 2.04× faster |
| less equal | 3 elements | 236.1 | 115.4 | 2.05× faster |
| isscalar | 1,024 elements | 520.4 | 254.1 | 2.05× faster |
| hypot | 3 elements | 232.8 | 113.6 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,097.0 | 1,998.0 | 2.05× faster |
| left shift | 3 elements | 229.8 | 111.9 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,697.0 | 1,798.0 | 2.06× faster |
| not equal | 3 elements | 236.0 | 114.7 | 2.06× faster |
| greater equal | 3 elements | 235.1 | 114.2 | 2.06× faster |
| integer divmod | 3 elements, int64 | 542.2 | 263.2 | 2.06× faster |
| integer mod | 3 elements, int64 | 232.2 | 112.7 | 2.06× faster |
| equal | 3 elements | 242.2 | 117.5 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,339.0 | 1,619.0 | 2.06× faster |
| integer not equal | 3 elements, int64 | 234.1 | 113.5 | 2.06× faster |
| integer greater | 3 elements, int64 | 233.8 | 113.3 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,141.0 | 5,396.0 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,098.0 | 1,499.0 | 2.07× faster |
| integer divide | 1,024 elements, int64 | 1,178.7 | 570.2 | 2.07× faster |
| sqrt | 3 elements | 208.9 | 100.8 | 2.07× faster |
| normalize | 1,024 elements | 1,747.5 | 843.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,698.0 | 1,299.0 | 2.08× faster |
| integer equal | 3 elements, int64 | 239.1 | 114.9 | 2.08× faster |
| integer operator.add | 3 elements, int64 | 254.9 | 122.4 | 2.08× faster |
| sin | 3 elements | 218.9 | 105.1 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,530.0 | 1,214.5 | 2.08× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,290.0 | 5,895.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,842.5 | 5,196.0 | 2.09× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 954.4 | 457.3 | 2.09× faster |
| integer less equal | 3 elements, int64 | 239.6 | 114.6 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,298.0 | 1,099.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,298.0 | 1,099.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,298.0 | 1,099.0 | 2.09× faster |
| integer operator.multiply | 3 elements, int64 | 259.1 | 123.8 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,389.5 | 6,395.0 | 2.09× faster |
| integer remainder | 3 elements, int64 | 231.8 | 110.6 | 2.10× faster |
| bitwise invert | 3 elements | 211.9 | 101.1 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,099.0 | 999.0 | 2.10× faster |
| arccos | 3 elements | 219.7 | 104.4 | 2.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,997.0 | 1,899.0 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 3,965.6 | 1,882.2 | 2.11× faster |
| empty like | 1,024 elements | 208.6 | 99.0 | 2.11× faster |
| cos | 3 elements | 221.7 | 105.2 | 2.11× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,194.9 | 566.9 | 2.11× faster |
| unique: return counts | 512 elements | 6,946.6 | 3,293.8 | 2.11× faster |
| Arguments: ones like shape | 512 × 3, float64 | 964.3 | 457.2 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,899.0 | 899.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,598.0 | 1,699.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,643.0 | 1,720.0 | 2.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 526.9 | 248.7 | 2.12× faster |
| integer operator.subtract | 3 elements, int64 | 258.9 | 122.2 | 2.12× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 986.6 | 465.5 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,592.0 | 4,996.5 | 2.12× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,720.0 | 810.0 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,440.0 | 1,619.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,440.0 | 1,619.0 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,440.5 | 1,619.0 | 2.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,398.0 | 1,599.0 | 2.13× faster |
| integer operator.bitwise and | 3 elements, int64 | 249.1 | 117.2 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,720.0 | 809.0 | 2.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,196.0 | 3,845.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,619.0 | 759.0 | 2.13× faster |
| integer power | 3 elements, int64 | 238.1 | 111.6 | 2.13× faster |
| Output reuse: power | 8 × 3, float64 | 606.4 | 283.6 | 2.14× faster |
| sign | 3 elements | 213.4 | 99.8 | 2.14× faster |
| integer negative | 3 elements, int64 | 210.0 | 98.2 | 2.14× faster |
| less | 3 elements | 239.3 | 111.6 | 2.14× faster |
| size | 1,024 elements | 202.7 | 94.5 | 2.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,999.1 | 14,444.7 | 2.15× faster |
| integer minimum | 3 elements, int64 | 231.3 | 107.7 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,647.5 | 1,698.0 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,842.5 | 5,047.0 | 2.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,175.5 | 1,012.0 | 2.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,148.5 | 999.0 | 2.15× faster |
| arange | 3 elements | 248.5 | 115.5 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,833.0 | 1,316.0 | 2.15× faster |
| bitwise not | 3 elements | 216.8 | 100.7 | 2.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,339.0 | 6,195.0 | 2.15× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,417.0 | 658.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,798.0 | 1,299.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,798.0 | 1,299.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,798.0 | 1,299.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,833.0 | 1,315.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,834.0 | 1,315.0 | 2.16× faster |
| size | 3 elements | 202.7 | 94.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,097.0 | 1,898.0 | 2.16× faster |
| integer abs | 3 elements, int64 | 207.6 | 96.1 | 2.16× faster |
| Output reuse: copysign | 8 × 3, float64 | 452.3 | 208.9 | 2.17× faster |
| integer operator.power | 3 elements, int64 | 251.0 | 115.9 | 2.17× faster |
| integer maximum | 3 elements, int64 | 232.4 | 107.3 | 2.17× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 418.3 | 193.1 | 2.17× faster |
| ndim | 1,024 elements | 165.1 | 76.2 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,392.0 | 4,796.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,392.0 | 4,796.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,598.0 | 1,199.0 | 2.17× faster |
| operator.floordiv | 3 elements | 252.5 | 116.5 | 2.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,948.5 | 899.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,316.0 | 607.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,316.0 | 607.0 | 2.17× faster |
| operator.divmod | 3 elements | 575.0 | 265.2 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,187.5 | 1,467.5 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 378.5 | 174.2 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,717.5 | 2,631.0 | 2.17× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 417.8 | 192.1 | 2.17× faster |
| copysign | 3 elements | 234.3 | 107.7 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,697.0 | 1,699.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,697.0 | 1,699.0 | 2.18× faster |
| Output reuse: floor divide | 8 × 3, float64 | 541.8 | 248.7 | 2.18× faster |
| operator.xor | 3 elements | 258.7 | 118.7 | 2.18× faster |
| integer absolute | 3 elements, int64 | 209.6 | 96.1 | 2.18× faster |
| bincount | 3 elements | 229.6 | 105.1 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,987.0 | 7,294.0 | 2.19× faster |
| rint | 3 elements | 206.5 | 94.1 | 2.19× faster |
| Output reuse: positive | 8 × 3, float64 | 328.0 | 149.3 | 2.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,912.6 | 870.3 | 2.20× faster |
| integer operator.equal | 3 elements, int64 | 256.7 | 116.7 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,198.0 | 999.0 | 2.20× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,963.8 | 14,070.3 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,198.5 | 999.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,199.0 | 999.0 | 2.20× faster |
| integer positive | 3 elements, int64 | 207.9 | 94.4 | 2.20× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 700.8 | 318.1 | 2.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,098.0 | 949.5 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 251.5 | 113.8 | 2.21× faster |
| minimum | 3 elements | 235.6 | 106.6 | 2.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,568.5 | 708.0 | 2.22× faster |
| Arguments: tobytes order | 512 × 3, float64 | 815.1 | 367.8 | 2.22× faster |
| shape | 3 elements | 160.0 | 72.1 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,024.0 | 911.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,998.0 | 899.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,998.0 | 899.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,998.0 | 899.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,998.0 | 899.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,998.5 | 899.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,999.0 | 899.0 | 2.22× faster |
| 2D vector component-wise division | pre-existing rows | 293.0 | 131.6 | 2.23× faster |
| where | 1,024 elements | 1,044.3 | 468.5 | 2.23× faster |
| integer true divide | 1,024 elements, int64 | 1,211.9 | 543.5 | 2.23× faster |
| integer operator.greater equal | 3 elements, int64 | 246.0 | 110.3 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,934.0 | 1,315.5 | 2.23× faster |
| integer positive | 1,024 elements, int64 | 410.5 | 184.0 | 2.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,245.5 | 2,797.5 | 2.23× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,898.0 | 849.5 | 2.23× faster |
| frombuffer.writable | 1,024 elements | 189.7 | 84.9 | 2.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,898.5 | 849.5 | 2.23× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,899.0 | 849.5 | 2.24× faster |
| Output reuse: add | 8 × 3, float64 | 467.2 | 208.9 | 2.24× faster |
| integer pow | 3 elements, int64 | 229.0 | 102.3 | 2.24× faster |
| operator.right shift | 3 elements | 258.3 | 115.3 | 2.24× faster |
| log10 | 3 elements | 254.0 | 113.3 | 2.24× faster |
| 3D vector component-wise division | pre-existing rows | 288.4 | 128.6 | 2.24× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 385.3 | 171.8 | 2.24× faster |
| 3D vector absolute value | pre-existing rows | 220.5 | 98.2 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,366.0 | 607.5 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,366.0 | 607.5 | 2.25× faster |
| atleast 1d | 1,024 elements | 210.1 | 93.4 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,732.0 | 1,214.5 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,697.5 | 1,199.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,799.0 | 799.5 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,698.0 | 1,199.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,799.0 | 799.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,799.0 | 799.0 | 2.25× faster |
| 2D vector absolute value | pre-existing rows | 212.3 | 94.2 | 2.25× faster |
| positive | 3 elements | 217.2 | 96.3 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,053.8 | 467.2 | 2.26× faster |
| abs | 3 elements | 216.7 | 96.0 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,598.0 | 1,149.5 | 2.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,296.0 | 1,898.0 | 2.26× faster |
| negative | 3 elements | 217.7 | 96.1 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,397.5 | 1,499.0 | 2.27× faster |
| absolute | 3 elements | 217.6 | 96.0 | 2.27× faster |
| integer operator.less | 3 elements, int64 | 253.1 | 111.6 | 2.27× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,791.2 | 789.3 | 2.27× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 525.0 | 231.3 | 2.27× faster |
| operator.left shift | 3 elements | 260.9 | 114.8 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,498.0 | 1,099.0 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,530.0 | 1,113.0 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 253.1 | 111.2 | 2.28× faster |
| integer operator.not equal | 3 elements, int64 | 254.9 | 111.9 | 2.28× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 435.1 | 190.6 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,238.0 | 1,417.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,428.5 | 1,062.5 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,429.0 | 1,062.5 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,748.0 | 1,199.0 | 2.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 4,696.0 | 2,048.5 | 2.29× faster |
| integer operator.greater | 3 elements, int64 | 255.6 | 111.4 | 2.29× faster |
| arctan | 3 elements | 248.4 | 108.2 | 2.30× faster |
| Output reuse: subtract | 8 × 3, float64 | 457.3 | 199.0 | 2.30× faster |
| log | 3 elements | 249.9 | 108.7 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,299.0 | 999.5 | 2.30× faster |
| integer operator.invert | 3 elements, int64 | 217.0 | 94.3 | 2.30× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 412.6 | 178.9 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,998.0 | 1,299.5 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,036.0 | 1,315.0 | 2.31× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 974.7 | 421.6 | 2.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,744.0 | 1,619.0 | 2.31× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 88,208.4 | 38,129.3 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,793.5 | 3,797.0 | 2.32× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,227.0 | 961.5 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 46,513.5 | 20,034.0 | 2.32× faster |
| atleast 2d | 3 elements | 388.3 | 166.5 | 2.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,098.0 | 899.0 | 2.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,098.0 | 899.0 | 2.33× faster |
| column stack | 3 elements | 1,122.1 | 480.1 | 2.34× faster |
| integer operator.negative | 3 elements, int64 | 225.2 | 96.3 | 2.34× faster |
| Array method: max | 3 elements | 354.1 | 151.2 | 2.34× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 481.3 | 204.8 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,348.5 | 999.0 | 2.35× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,522.9 | 647.6 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,998.5 | 849.5 | 2.35× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,999.0 | 849.5 | 2.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,047.5 | 1,720.0 | 2.35× faster |
| maximum | 3 elements | 241.7 | 102.7 | 2.35× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 418.8 | 177.9 | 2.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,596.0 | 2,798.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,598.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,598.0 | 1,099.5 | 2.36× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,631.0 | 1,113.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,631.0 | 1,113.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,598.0 | 1,099.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,598.0 | 1,099.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,598.0 | 1,099.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,598.0 | 1,099.0 | 2.36× faster |
| argmin | 1,024 elements | 1,062.0 | 448.5 | 2.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,395.0 | 2,698.0 | 2.37× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,555.8 | 656.1 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,898.0 | 800.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,898.0 | 800.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,898.5 | 800.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,922.5 | 810.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,899.0 | 800.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,899.0 | 800.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,899.0 | 800.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,899.0 | 800.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,899.0 | 800.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,899.0 | 800.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,898.5 | 799.5 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,898.5 | 799.5 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,797.0 | 1,599.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,899.0 | 799.5 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,899.0 | 799.5 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,899.0 | 799.5 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,899.0 | 799.5 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,899.0 | 799.5 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,899.0 | 799.5 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,798.0 | 1,599.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,898.0 | 799.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,898.0 | 799.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,898.5 | 799.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,899.0 | 799.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,899.0 | 799.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,899.0 | 799.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,899.0 | 799.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,899.0 | 799.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,899.0 | 799.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,899.0 | 799.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,923.0 | 809.0 | 2.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,498.0 | 1,049.5 | 2.38× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,293.0 | 3,897.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,098.0 | 1,299.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,098.0 | 1,299.0 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 429.2 | 179.9 | 2.39× faster |
| Output reuse: remainder | 8 × 3, float64 | 546.7 | 228.8 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,148.5 | 899.0 | 2.39× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,545.8 | 646.2 | 2.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,347.5 | 1,399.0 | 2.39× faster |
| result type | 1,024 elements | 161.4 | 67.4 | 2.39× faster |
| Array method: min | 3 elements | 349.4 | 145.9 | 2.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,398.0 | 1,000.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,398.0 | 999.5 | 2.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,796.0 | 1,998.5 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,398.0 | 999.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,398.0 | 999.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,398.0 | 999.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,399.0 | 999.0 | 2.40× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,547.0 | 1,476.9 | 2.40× faster |
| result type | 3 elements | 161.4 | 67.2 | 2.40× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,819.2 | 755.5 | 2.41× faster |
| Output reuse: maximum | 8 × 3, float64 | 432.4 | 179.1 | 2.41× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,298.0 | 949.5 | 2.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,328.0 | 961.5 | 2.42× faster |
| bitwise or | 3 elements | 250.3 | 103.3 | 2.42× faster |
| vstack | 1,024 elements | 1,646.4 | 678.6 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,493.0 | 3,498.0 | 2.43× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,064.6 | 437.8 | 2.43× faster |
| integer operator.less equal | 3 elements, int64 | 267.8 | 110.0 | 2.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,163.1 | 477.6 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,948.5 | 800.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,948.5 | 800.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,948.5 | 800.0 | 2.44× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,102.2 | 862.4 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,948.5 | 799.0 | 2.44× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 265.5 | 108.8 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,198.5 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,198.0 | 899.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,198.0 | 899.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,198.0 | 899.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,391.0 | 4,646.0 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,732.0 | 1,113.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,732.0 | 1,113.0 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,698.0 | 1,099.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,698.5 | 1,099.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,699.0 | 1,099.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,238.0 | 1,315.0 | 2.46× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 713.1 | 289.2 | 2.47× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,099.0 | 849.5 | 2.47× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,125.5 | 860.0 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 467.2 | 189.0 | 2.47× faster |
| Output reuse: equal | 8 × 3, float64 | 467.3 | 189.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 251.2 | 101.2 | 2.48× faster |
| frombuffer | 3 elements | 192.2 | 77.3 | 2.49× faster |
| count nonzero | 3 elements | 202.7 | 81.3 | 2.49× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 447.3 | 179.1 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,998.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,998.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,998.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,998.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,998.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,998.0 | 800.0 | 2.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 397.7 | 159.2 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,998.5 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,998.0 | 799.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,999.0 | 799.9 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,999.0 | 799.9 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,999.0 | 799.9 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,498.0 | 999.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,998.5 | 799.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,998.5 | 799.5 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,747.5 | 1,099.0 | 2.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,024.0 | 809.6 | 2.50× faster |
| 2D vector negation | pre-existing rows | 242.0 | 96.8 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,999.0 | 799.5 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,998.0 | 1,199.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,998.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,998.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,998.0 | 799.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,998.0 | 799.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,998.0 | 799.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,998.0 | 799.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,998.0 | 799.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,998.5 | 799.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,998.5 | 799.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,998.5 | 799.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,998.5 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,999.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,999.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,999.0 | 799.0 | 2.50× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 777.1 | 310.3 | 2.50× faster |
| integer operator.positive | 3 elements, int64 | 230.8 | 91.9 | 2.51× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,271.9 | 900.6 | 2.52× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,568.9 | 1,411.6 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,891.5 | 4,297.0 | 2.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,339.5 | 1,315.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,047.5 | 1,199.0 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,833.5 | 1,113.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,798.0 | 1,099.0 | 2.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,596.0 | 2,198.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,798.0 | 1,099.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,834.0 | 1,113.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,298.5 | 900.0 | 2.55× faster |
| nanmax | 1,024 elements, finite/NaN | 1,815.9 | 710.5 | 2.56× faster |
| eye | 2 × 2 | 684.1 | 267.5 | 2.56× faster |
| vstack | 3 elements | 1,211.0 | 473.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,048.5 | 800.0 | 2.56× faster |
| full | 1,024 elements | 625.8 | 244.1 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,048.5 | 799.0 | 2.56× faster |
| interp.periodic | 1,024 elements | 23,162.6 | 9,026.4 | 2.57× faster |
| transpose | 1 × 3 | 301.2 | 117.3 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,598.0 | 1,399.0 | 2.57× faster |
| unravel index | 3 elements | 476.0 | 184.6 | 2.58× faster |
| amax | 1,024 elements | 957.9 | 371.2 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,098.0 | 1,199.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,098.0 | 1,199.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,098.0 | 1,199.0 | 2.58× faster |
| Array method: prod | 3 elements | 385.0 | 149.0 | 2.58× faster |
| around.decimals | 3 elements | 1,373.0 | 530.9 | 2.59× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,227.0 | 860.0 | 2.59× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,244.8 | 480.7 | 2.59× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,112.5 | 815.2 | 2.59× faster |
| diag | 3 elements | 754.8 | 291.0 | 2.59× faster |
| eye | 32 × 32 | 901.4 | 347.1 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,598.0 | 999.5 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,631.0 | 1,012.0 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,598.5 | 999.0 | 2.60× faster |
| bool | scalar 3 | 193.1 | 74.2 | 2.60× faster |
| Output reuse: minimum | 8 × 3, float64 | 467.2 | 179.1 | 2.61× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,348.5 | 899.0 | 2.61× faster |
| 3D vector unary plus | pre-existing rows | 257.8 | 98.4 | 2.62× faster |
| diag | 32 elements | 971.1 | 370.3 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,098.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,098.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,098.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,098.5 | 800.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,125.0 | 810.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,098.0 | 799.5 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,098.0 | 799.5 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,125.0 | 809.5 | 2.63× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,147.5 | 1,199.0 | 2.63× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,147.5 | 1,199.0 | 2.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,098.0 | 799.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,099.0 | 799.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,889.5 | 4,897.0 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,845.0 | 2,598.0 | 2.63× faster |
| atleast 1d | 3 elements | 210.1 | 79.7 | 2.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,796.0 | 2,198.0 | 2.64× faster |
| copysign | 1,024 elements | 765.4 | 290.2 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,297.0 | 1,249.0 | 2.64× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,707.8 | 1,782.4 | 2.64× faster |
| Arguments: index tuple | 512 × 3, float64 | 919.5 | 347.9 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,592.0 | 3,997.0 | 2.65× faster |
| Arguments: index range | 512 × 3, float64 | 16,969.3 | 6,377.1 | 2.66× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,998.0 | 749.5 | 2.67× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 477.2 | 179.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,198.0 | 1,199.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,198.0 | 1,199.0 | 2.67× faster |
| Output reuse: positive | 512 × 3, float64 | 730.7 | 273.6 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,692.0 | 3,997.0 | 2.68× faster |
| Output reuse: round | 512 × 3, float64 | 985.0 | 368.1 | 2.68× faster |
| squared distance | 1,024 elements | 1,150.1 | 429.2 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,896.0 | 2,198.5 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,895.5 | 2,198.0 | 2.68× faster |
| round.decimals | 3 elements | 1,398.5 | 519.7 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,497.0 | 1,299.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,195.0 | 2,299.0 | 2.69× faster |
| shape | 1,024 elements | 186.4 | 69.1 | 2.70× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,375.9 | 879.8 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,698.0 | 999.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,698.0 | 999.0 | 2.70× faster |
| array equiv | 3 elements | 988.9 | 365.7 | 2.70× faster |
| unravel index | 1,024 elements | 1,816.5 | 671.3 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,293.0 | 3,797.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,899.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,899.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,797.0 | 1,399.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,899.0 | 699.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,898.5 | 699.0 | 2.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,899.0 | 699.0 | 2.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,899.0 | 699.0 | 2.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,899.0 | 699.0 | 2.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,899.0 | 699.0 | 2.72× faster |
| Arguments: searchsorted right | 512 elements | 676.0 | 248.5 | 2.72× faster |
| frombuffer | 1,024 elements | 210.5 | 77.3 | 2.72× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 48,675.0 | 17,854.0 | 2.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,995.0 | 2,198.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,998.0 | 1,099.0 | 2.73× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,907.6 | 698.3 | 2.73× faster |
| Arguments: interp period | 512 elements | 8,912.1 | 3,260.7 | 2.73× faster |
| nonzero | 3 elements | 423.1 | 154.4 | 2.74× faster |
| atleast 2d | 1,024 elements | 397.9 | 145.2 | 2.74× faster |
| amin | 1,024 elements | 978.7 | 356.3 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,198.0 | 800.0 | 2.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 710.8 | 258.7 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,495.0 | 1,998.5 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,595.0 | 2,398.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,747.5 | 999.0 | 2.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,045.5 | 2,198.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,298.0 | 1,199.0 | 2.75× faster |
| divmod | 3 elements | 528.5 | 192.1 | 2.75× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 37,797.6 | 13,731.3 | 2.75× faster |
| bool | scalar 1,024 | 191.6 | 69.6 | 2.75× faster |
| 3D vector negation | pre-existing rows | 261.7 | 95.0 | 2.75× faster |
| transpose | 16 × 64 | 319.0 | 115.8 | 2.75× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,413.5 | 875.4 | 2.76× faster |
| Arguments: unique equal nan | 512 elements | 6,456.7 | 2,336.1 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,597.5 | 1,299.0 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,598.0 | 1,299.0 | 2.77× faster |
| full like | 1,024 elements | 741.0 | 267.5 | 2.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,645.0 | 2,398.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,048.0 | 1,099.0 | 2.77× faster |
| searchsorted | 1,024 elements | 8,906.7 | 3,206.4 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,198.0 | 1,149.5 | 2.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,897.0 | 1,399.0 | 2.79× faster |
| array equiv | 1,024 elements | 1,294.7 | 464.7 | 2.79× faster |
| flip | 1,024 elements | 348.4 | 124.9 | 2.79× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 889.8 | 318.1 | 2.80× faster |
| where(condition): 1d | 512 elements | 1,189.1 | 425.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,798.0 | 999.0 | 2.80× faster |
| integer operator.absolute | 3 elements, int64 | 237.6 | 84.8 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,046.0 | 1,798.0 | 2.81× faster |
| reshape | 1,024 elements | 526.2 | 187.4 | 2.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,595.0 | 2,348.5 | 2.81× faster |
| Arguments: reshape copy | 8 × 3, float64 | 810.1 | 288.3 | 2.81× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,248.0 | 800.0 | 2.81× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,565.7 | 556.7 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 8,993.0 | 3,197.0 | 2.81× faster |
| random.randint | 1,024 elements | 8,336.1 | 2,963.1 | 2.81× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,098.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,097.5 | 1,099.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,137.0 | 1,113.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,098.0 | 1,099.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,098.0 | 1,099.0 | 2.82× faster |
| Output reuse: clip | 8 × 3, float64 | 1,431.5 | 507.4 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,991.5 | 4,247.5 | 2.82× faster |
| nanmin | 1,024 elements, finite/NaN | 1,754.4 | 620.1 | 2.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,397.0 | 1,199.0 | 2.83× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,922.5 | 678.0 | 2.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,695.0 | 1,999.0 | 2.85× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.1 | 1,383.0 | 2.85× faster |
| random.rand | 3 elements | 368.2 | 129.2 | 2.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,998.0 | 700.0 | 2.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,998.5 | 700.0 | 2.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,998.0 | 699.5 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,996.0 | 2,099.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,999.0 | 699.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,999.0 | 699.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,147.5 | 1,100.0 | 2.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,295.0 | 2,198.5 | 2.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,147.5 | 1,099.0 | 2.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,295.0 | 2,198.0 | 2.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,295.0 | 2,198.0 | 2.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,147.5 | 1,099.0 | 2.86× faster |
| clip | 1,024 elements | 1,539.9 | 536.6 | 2.87× faster |
| Array method: any | 3 elements | 617.4 | 215.1 | 2.87× faster |
| Output reuse: less equal | 8 × 3, float64 | 457.2 | 159.2 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,299.0 | 799.5 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,298.0 | 799.0 | 2.88× faster |
| flip | 3 elements | 361.1 | 125.5 | 2.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,641.5 | 3,697.0 | 2.88× faster |
| sort | 3 elements, non-monotonic | 569.6 | 197.3 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,598.0 | 899.0 | 2.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,598.0 | 899.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,598.0 | 899.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,598.0 | 899.0 | 2.89× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,846.8 | 637.6 | 2.90× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,123.3 | 387.7 | 2.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,791.0 | 617.3 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,197.0 | 1,100.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,198.0 | 1,100.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,238.0 | 1,113.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,198.0 | 1,099.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,198.0 | 1,099.0 | 2.91× faster |
| matmul | 1,024 elements | 772.7 | 265.4 | 2.91× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,008.6 | 688.1 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,797.0 | 1,299.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,289.5 | 4,546.5 | 2.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,074.5 | 708.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 467.2 | 159.2 | 2.93× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,647.5 | 899.0 | 2.94× faster |
| where(condition): 2d | 512 × 2 | 4,113.6 | 1,396.6 | 2.95× faster |
| trace | 32 × 32 | 751.2 | 255.0 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,098.0 | 1,049.5 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,495.0 | 2,198.5 | 2.95× faster |
| intp | scalar 1,024 | 218.0 | 73.7 | 2.96× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,856.9 | 627.5 | 2.96× faster |
| stack | 1,024 elements | 1,733.7 | 585.7 | 2.96× faster |
| Arguments: take wrap | 8 × 3, float64 | 825.1 | 278.3 | 2.96× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,191.0 | 738.8 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,391.0 | 4,497.0 | 2.98× faster |
| array equal | 1,024 elements | 1,070.2 | 359.1 | 2.98× faster |
| squeeze | 1 × 3 | 233.1 | 78.2 | 2.98× faster |
| fliplr | 3 elements | 276.8 | 92.4 | 3.00× faster |
| Output reuse: less | 8 × 3, float64 | 477.2 | 159.2 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 477.2 | 159.2 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,998.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,998.0 | 999.5 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,297.0 | 1,099.0 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,819.2 | 606.4 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,132.4 | 710.8 | 3.00× faster |
| intp | scalar 3 | 220.1 | 73.2 | 3.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,542.0 | 3,497.0 | 3.01× faster |
| Output reuse: argmax | 8 × 3, float64 | 690.9 | 228.9 | 3.02× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 14,188.0 | 4,696.5 | 3.02× faster |
| fliplr | 1,024 elements | 264.1 | 87.4 | 3.02× faster |
| ones | 1,024 elements | 737.0 | 243.5 | 3.03× faster |
| int64 | scalar 1,024 | 220.1 | 72.7 | 3.03× faster |
| Array method: sum | 1,024 elements | 499.9 | 164.8 | 3.03× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,097.0 | 1,348.5 | 3.04× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,464.2 | 4,756.8 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,497.0 | 1,149.5 | 3.04× faster |
| positive | 1,024 elements | 581.5 | 190.9 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,198.0 | 1,049.5 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,395.0 | 2,098.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,047.5 | 999.5 | 3.05× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 546.8 | 179.1 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,140.0 | 4,297.0 | 3.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,448.5 | 799.0 | 3.06× faster |
| Arguments: full like shape | 8 × 3, float64 | 884.8 | 288.3 | 3.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 8,293.5 | 2,698.0 | 3.07× faster |
| Arguments: std correction | 512 × 3, float64 | 14,618.3 | 4,751.8 | 3.08× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,707.8 | 4,771.7 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,697.0 | 1,199.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,698.0 | 1,199.0 | 3.08× faster |
| diagonal | 1 × 3 | 504.9 | 163.5 | 3.09× faster |
| int64 | scalar 3 | 216.5 | 70.1 | 3.09× faster |
| linspace: dtype=float64 | 512 samples | 2,939.6 | 951.2 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,397.0 | 1,099.0 | 3.09× faster |
| Output reuse: std | 512 × 3, float64 | 14,367.4 | 4,641.5 | 3.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,097.5 | 999.5 | 3.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,295.0 | 2,348.5 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,596.0 | 1,799.0 | 3.11× faster |
| Array protocol: iter | 3 int64 elements | 449.9 | 144.3 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,090.0 | 4,197.0 | 3.12× faster |
| diagonal | 32 × 32 | 514.0 | 164.1 | 3.13× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,094.8 | 667.9 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,297.0 | 1,049.5 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,198.0 | 699.5 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,397.0 | 1,399.0 | 3.14× faster |
| Output reuse: radians | 512 × 3, float64 | 1,472.6 | 467.6 | 3.15× faster |
| frombuffer.offset | 1,024 elements | 365.6 | 115.9 | 3.15× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,004.0 | 318.1 | 3.16× faster |
| moveaxis | 16 × 64 | 1,942.2 | 614.6 | 3.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 879.7 | 278.3 | 3.16× faster |
| stack | 3 elements | 1,250.4 | 395.1 | 3.16× faster |
| matmul | 3 elements | 436.2 | 137.8 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,797.0 | 1,199.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,696.0 | 1,798.5 | 3.17× faster |
| diff | 1,024 elements | 1,669.0 | 526.7 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,498.0 | 1,099.0 | 3.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 760.5 | 238.6 | 3.19× faster |
| round | 1,024 elements | 854.9 | 267.6 | 3.19× faster |
| Output reuse: sum | 512 × 3, float64 | 4,746.0 | 1,482.5 | 3.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,497.0 | 1,399.0 | 3.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,791.2 | 556.5 | 3.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,125.0 | 658.0 | 3.23× faster |
| outer | 1,024 elements | 6,459.6 | 1,995.1 | 3.24× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.1 | 512.4 | 3.24× faster |
| reshape | 3 elements | 556.7 | 171.7 | 3.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,841.7 | 566.7 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,897.0 | 1,199.0 | 3.25× faster |
| Arguments: index range | 8 × 3, float64 | 1,357.0 | 417.5 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,495.0 | 1,998.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 17,798.6 | 5,466.0 | 3.26× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,397.0 | 1,349.0 | 3.26× faster |
| zeros like: dtype=bool | 512 elements | 759.0 | 232.7 | 3.26× faster |
| ravel multi index | 3 elements | 566.0 | 173.4 | 3.26× faster |
| trace | 1 × 3 | 725.3 | 222.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,597.0 | 1,099.0 | 3.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,597.0 | 1,099.0 | 3.27× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,840.7 | 562.2 | 3.27× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,694.0 | 516.9 | 3.28× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 559.9 | 170.6 | 3.28× faster |
| all | 1,024 elements | 1,244.2 | 378.7 | 3.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,597.0 | 1,399.0 | 3.29× faster |
| 2D vector addition | existing row, tuple as left operand | 454.6 | 138.1 | 3.29× faster |
| ix  | 1,024 elements | 1,598.1 | 485.4 | 3.29× faster |
| around | 1,024 elements | 806.5 | 244.1 | 3.30× faster |
| arange | 1,024 elements | 616.2 | 185.7 | 3.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 532.4 | 160.4 | 3.32× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,997.0 | 1,199.0 | 3.33× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 540.4 | 162.1 | 3.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,998.0 | 899.0 | 3.33× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 544.6 | 163.1 | 3.34× faster |
| flatnonzero | 3 elements | 751.2 | 224.5 | 3.35× faster |
| linspace: dtype=int64 | 512 samples | 3,455.6 | 1,032.1 | 3.35× faster |
| Array method: prod | 1,024 elements | 1,467.6 | 437.8 | 3.35× faster |
| cumprod | 1,024 elements | 3,737.7 | 1,112.9 | 3.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,744.0 | 1,113.0 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,744.0 | 1,113.0 | 3.36× faster |
| moveaxis | 1 × 3 | 1,941.7 | 574.4 | 3.38× faster |
| zeros like: dtype=int | 8 elements | 718.5 | 212.5 | 3.38× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,009.0 | 298.2 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,397.0 | 1,299.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,047.5 | 899.0 | 3.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 19,484.5 | 5,745.0 | 3.39× faster |
| 2D vector addition | indexed row, tuple as right operand | 516.2 | 152.1 | 3.39× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 502.4 | 148.0 | 3.39× faster |
| Arguments: take clip | 8 × 3, float64 | 810.2 | 238.6 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,795.0 | 1,999.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,397.5 | 999.0 | 3.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 542.8 | 159.4 | 3.41× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,862.0 | 546.5 | 3.41× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,747.5 | 1,099.0 | 3.41× faster |
| array equal | 3 elements | 797.9 | 233.6 | 3.42× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 525.4 | 153.4 | 3.43× faster |
| Array method: any | 1,024 elements | 780.1 | 226.8 | 3.44× faster |
| Array method: sum | 3 elements | 348.5 | 101.1 | 3.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,337.5 | 677.9 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,447.5 | 999.5 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,895.0 | 1,999.0 | 3.45× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,687.2 | 1,356.9 | 3.45× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,028.8 | 586.9 | 3.46× faster |
| ix  | 3 elements | 1,590.6 | 457.8 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,944.5 | 1,998.0 | 3.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,647.5 | 1,049.0 | 3.48× faster |
| dot | 1,024 elements | 669.3 | 192.3 | 3.48× faster |
| broadcast arrays | 3 elements | 949.8 | 272.8 | 3.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,197.0 | 1,199.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,847.0 | 1,099.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,497.0 | 999.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,497.0 | 999.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,497.5 | 999.0 | 3.50× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,953.0 | 556.5 | 3.51× faster |
| Arguments: fromiter count | 512 Python integers | 6,958.7 | 1,978.3 | 3.52× faster |
| 3D vector addition | indexed row, tuple as left operand | 531.1 | 150.7 | 3.52× faster |
| Arguments: searchsorted right | 8 elements | 666.0 | 188.9 | 3.53× faster |
| frombuffer.offset | 3 elements | 413.9 | 117.0 | 3.54× faster |
| 2D vector addition | indexed row, tuple as left operand | 554.6 | 156.6 | 3.54× faster |
| distance | 1,024 elements | 1,609.1 | 454.2 | 3.54× faster |
| diff | 3 elements | 1,394.2 | 393.1 | 3.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,547.5 | 1,000.0 | 3.55× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,507.8 | 425.0 | 3.55× faster |
| broadcast shapes | 3 elements | 906.6 | 255.5 | 3.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,696.0 | 1,599.0 | 3.56× faster |
| 3D vector addition | indexed row, tuple as right operand | 603.1 | 167.8 | 3.59× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 402.5 | 111.9 | 3.60× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 515.6 | 143.2 | 3.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,597.0 | 999.0 | 3.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 715.8 | 198.8 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 542.7 | 150.6 | 3.60× faster |
| rollaxis | 1 × 3 | 482.5 | 133.6 | 3.61× faster |
| squared length | 1,024 elements | 690.9 | 191.1 | 3.62× faster |
| integer operator.matmul | 3 elements, int64 | 438.0 | 121.0 | 3.62× faster |
| identity | 32 × 32 | 1,354.1 | 374.0 | 3.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,898.0 | 799.5 | 3.62× faster |
| linspace: retstep=True | 512 samples | 2,691.6 | 738.7 | 3.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 12,040.0 | 3,297.0 | 3.65× faster |
| radians | 1,024 elements | 1,091.7 | 298.7 | 3.65× faster |
| integer true divide | 3 elements, int64 | 510.1 | 139.4 | 3.66× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 567.9 | 155.0 | 3.66× faster |
| where | 3 elements | 476.5 | 129.8 | 3.67× faster |
| meshgrid | two 32-element vectors | 7,775.1 | 2,113.3 | 3.68× faster |
| deg2rad | 1,024 elements | 1,084.0 | 294.5 | 3.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,947.5 | 799.5 | 3.69× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,109.7 | 1,381.8 | 3.70× faster |
| integer divide | 3 elements, int64 | 491.2 | 132.8 | 3.70× faster |
| ones like | 1,024 elements | 909.0 | 245.6 | 3.70× faster |
| identity | 2 × 2 | 1,106.4 | 298.9 | 3.70× faster |
| fromiter | 1,024 elements | 13,323.0 | 3,583.2 | 3.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,846.9 | 495.9 | 3.72× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,489.3 | 667.8 | 3.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,834.0 | 759.0 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 586.3 | 156.8 | 3.74× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,618.8 | 431.0 | 3.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,397.0 | 900.0 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,397.0 | 899.0 | 3.78× faster |
| operator.matmul | 1,024 elements | 753.2 | 198.6 | 3.79× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 823.3 | 216.9 | 3.80× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 528.6 | 138.6 | 3.81× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,699.9 | 445.2 | 3.82× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 459.5 | 119.9 | 3.83× faster |
| broadcast arrays | 1,024 elements | 911.2 | 237.7 | 3.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,601.8 | 1,456.3 | 3.85× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,641.4 | 1,985.0 | 3.85× faster |
| Output reuse: var | 512 × 3, float64 | 13,616.2 | 3,512.3 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 450.8 | 116.1 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,497.0 | 899.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,497.0 | 899.0 | 3.89× faster |
| zeros like: dtype=float | 8 elements | 708.4 | 182.1 | 3.89× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 807.1 | 206.7 | 3.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 411.0 | 105.2 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,547.5 | 899.9 | 3.94× faster |
| zeros like: dtype=bool | 8 elements | 718.5 | 182.2 | 3.94× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,452.7 | 368.2 | 3.95× faster |
| linspace: dtype=bool | 512 samples | 3,359.8 | 850.1 | 3.95× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,720.3 | 435.1 | 3.95× faster |
| Array method: all | 3 elements | 582.8 | 147.2 | 3.96× faster |
| expand dims | 1,024 elements | 1,160.6 | 292.6 | 3.97× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,362.9 | 1,097.6 | 3.97× faster |
| Output reuse: mean | 512 × 3, float64 | 5,920.1 | 1,482.5 | 3.99× faster |
| hstack | 1,024 elements | 1,325.5 | 331.7 | 4.00× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,483.6 | 371.0 | 4.00× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,557.9 | 4,140.5 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,597.0 | 899.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,597.0 | 899.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,597.0 | 899.0 | 4.00× faster |
| nonzero | 1,024 elements | 2,224.6 | 552.6 | 4.03× faster |
| expand dims | 3 elements | 1,182.9 | 293.6 | 4.03× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,282.4 | 318.1 | 4.03× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,489.2 | 617.3 | 4.03× faster |
| repeat | 3 elements | 583.1 | 143.7 | 4.06× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 452.1 | 111.2 | 4.07× faster |
| full | 3 elements | 413.1 | 101.5 | 4.07× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.1 | 115.5 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 7,344.5 | 1,799.0 | 4.08× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 778.1 | 190.5 | 4.08× faster |
| zeros like: dtype=int | 512 elements | 910.7 | 222.7 | 4.09× faster |
| 2D vector addition | existing row, tuple as right operand | 450.9 | 109.9 | 4.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,498.0 | 849.5 | 4.12× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 436.1 | 105.9 | 4.12× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,959.8 | 718.4 | 4.12× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 52,283.7 | 12,677.9 | 4.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,934.0 | 709.0 | 4.14× faster |
| full like | 3 elements | 522.2 | 125.9 | 4.15× faster |
| Arguments: var correction | 512 × 3, float64 | 14,086.5 | 3,394.8 | 4.15× faster |
| unique: return index | 512 elements | 7,432.3 | 1,791.0 | 4.15× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.4 | 516.1 | 4.16× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,384.0 | 1,053.7 | 4.16× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,060.0 | 1,212.8 | 4.17× faster |
| integer operator.true divide | 3 elements, int64 | 525.8 | 125.9 | 4.18× faster |
| Output reuse: round | 8 × 3, float64 | 666.0 | 159.2 | 4.18× faster |
| flatnonzero | 1,024 elements | 2,555.8 | 608.5 | 4.20× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,773.0 | 6,815.0 | 4.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 468.6 | 110.4 | 4.24× faster |
| inner | 1,024 elements | 844.2 | 198.8 | 4.25× faster |
| rollaxis | 16 × 64 | 500.3 | 117.3 | 4.27× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,253.7 | 6,855.5 | 4.27× faster |
| vecdot | 3 elements | 403.5 | 94.5 | 4.27× faster |
| linspace: endpoint=False | 512 samples | 2,509.5 | 586.9 | 4.28× faster |
| 3D vector addition | existing row, tuple as right operand | 472.3 | 110.4 | 4.28× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 461.4 | 107.8 | 4.28× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,384.7 | 789.3 | 4.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,433.0 | 4,996.5 | 4.29× faster |
| zeros like: dtype=float | 512 elements | 870.3 | 202.4 | 4.30× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,371.9 | 318.1 | 4.31× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,948.8 | 1,610.4 | 4.31× faster |
| Output reuse: stack | 512 × 3, float64 | 4,775.9 | 1,106.4 | 4.32× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,897.0 | 899.0 | 4.33× faster |
| broadcast to | 1,024 elements | 1,631.4 | 374.8 | 4.35× faster |
| cumsum | 1,024 elements | 3,843.4 | 879.7 | 4.37× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,491.0 | 2,598.0 | 4.42× faster |
| array split | 1,024 elements | 4,402.6 | 995.0 | 4.42× faster |
| 3D vector addition | existing row, tuple as left operand | 456.9 | 103.2 | 4.43× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,703.0 | 835.1 | 4.43× faster |
| 3D vector subtraction | existing row, tuple as left operand | 475.6 | 106.4 | 4.47× faster |
| interp | 1,024 elements | 3,221.0 | 720.1 | 4.47× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,628.4 | 5,050.6 | 4.48× faster |
| broadcast to | 3 elements | 1,672.5 | 372.8 | 4.49× faster |
| split | 1,024 elements | 4,841.4 | 1,078.8 | 4.49× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,597.0 | 800.0 | 4.50× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,824.1 | 2,622.8 | 4.51× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,236.3 | 495.9 | 4.51× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,878.8 | 637.5 | 4.52× faster |
| 2D vector cross product | pre-existing rows | 333.1 | 73.6 | 4.53× faster |
| broadcast shapes | 1,024 elements | 923.9 | 203.7 | 4.54× faster |
| Output reuse: amax | 512 × 3, float64 | 8,447.3 | 1,850.7 | 4.56× faster |
| indices | 32 × 32 | 2,411.6 | 526.5 | 4.58× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,004.1 | 218.8 | 4.59× faster |
| operator.matmul | 3 elements | 377.9 | 82.3 | 4.59× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,667.0 | 362.9 | 4.59× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 931.0 | 202.4 | 4.60× faster |
| degrees | 1,024 elements | 1,092.5 | 237.2 | 4.61× faster |
| rad2deg | 1,024 elements | 1,085.2 | 235.4 | 4.61× faster |
| repeat | 1,024 elements | 1,830.5 | 396.2 | 4.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,093.3 | 5,833.5 | 4.64× faster |
| interp | 3 elements | 552.8 | 119.0 | 4.65× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,906.9 | 840.1 | 4.65× faster |
| meshgrid | two 3-element vectors | 7,110.3 | 1,528.8 | 4.65× faster |
| Array protocol: iter | 1,024 int64 elements | 23,119.5 | 4,960.9 | 4.66× faster |
| 2D vector subtraction | existing row, tuple as left operand | 466.6 | 99.8 | 4.68× faster |
| dot | 3 elements | 318.9 | 68.1 | 4.68× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,774.4 | 377.8 | 4.70× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 476.9 | 101.4 | 4.70× faster |
| array split | 3 elements | 3,740.2 | 794.9 | 4.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,596.0 | 1,399.0 | 4.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,692.2 | 994.1 | 4.72× faster |
| split | 3 elements | 4,291.8 | 908.1 | 4.73× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,323.3 | 279.1 | 4.74× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,230.6 | 2,987.3 | 4.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,196.0 | 1,299.0 | 4.77× faster |
| Output reuse: all | 8 × 3, float64 | 1,148.2 | 238.8 | 4.81× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,026.8 | 2,912.7 | 4.82× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 29,836.1 | 6,190.9 | 4.82× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,706.2 | 974.4 | 4.83× faster |
| Output reuse: amax | 8 × 3, float64 | 1,297.3 | 268.6 | 4.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,873.8 | 592.0 | 4.85× faster |
| array | 1,024 elements | 17,769.3 | 3,655.9 | 4.86× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,452.6 | 298.5 | 4.87× faster |
| 3D vector dot product | pre-existing rows | 364.0 | 74.4 | 4.89× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,684.1 | 546.8 | 4.91× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,561.8 | 318.0 | 4.91× faster |
| argwhere | 1,024 elements | 3,152.1 | 634.1 | 4.97× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,565.2 | 5,135.3 | 4.98× faster |
| Output reuse: sum | 8 × 3, float64 | 1,342.0 | 268.6 | 5.00× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,491.0 | 2,298.0 | 5.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,357.7 | 470.6 | 5.01× faster |
| prod | 1,024 elements | 1,929.6 | 382.7 | 5.04× faster |
| Output reuse: prod | 512 × 3, float64 | 4,278.4 | 845.7 | 5.06× faster |
| Output reuse: take | 512 × 3, float64 | 2,059.6 | 406.0 | 5.07× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,116.7 | 1,204.5 | 5.08× faster |
| isneginf | 1,024 elements | 1,045.3 | 203.7 | 5.13× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,715.5 | 5,398.4 | 5.13× faster |
| 2D vector dot product | pre-existing rows | 376.8 | 73.3 | 5.14× faster |
| Array method: mean | 1,024 elements | 1,393.4 | 271.0 | 5.14× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,765.1 | 3,066.0 | 5.14× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,092.9 | 212.5 | 5.14× faster |
| Output reuse: any | 8 × 3, float64 | 1,282.4 | 248.7 | 5.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,196.0 | 1,199.0 | 5.17× faster |
| take | 3 elements | 599.6 | 115.9 | 5.17× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,651.3 | 1,477.5 | 5.18× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,785.8 | 920.3 | 5.20× faster |
| squared length | 3 elements | 320.3 | 61.4 | 5.22× faster |
| Arguments: index memoryview | 8 × 3, float64 | 934.4 | 179.0 | 5.22× faster |
| Output reuse: logical or | 8 × 3, float64 | 884.8 | 169.2 | 5.23× faster |
| cross | 1,024 × 3 | 15,413.3 | 2,940.0 | 5.24× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,469.0 | 465.5 | 5.30× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,169.4 | 974.2 | 5.31× faster |
| interp.unordered | 3 elements | 550.7 | 103.7 | 5.31× faster |
| Output reuse: take | 8 × 3, float64 | 1,113.4 | 208.9 | 5.33× faster |
| Output reuse: isneginf | 8 × 3, float64 | 795.3 | 149.2 | 5.33× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,859.0 | 348.0 | 5.34× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,277.4 | 238.6 | 5.35× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,014.8 | 189.4 | 5.36× faster |
| inner | 3 elements | 425.1 | 79.3 | 5.36× faster |
| linspace: dtype=float64 | 8 samples | 2,549.9 | 475.6 | 5.36× faster |
| Array method: mean | 3 elements | 1,198.1 | 222.7 | 5.38× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,487.5 | 274.0 | 5.43× faster |
| Output reuse: logical and | 8 × 3, float64 | 974.3 | 179.1 | 5.44× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,690.1 | 5,981.1 | 5.47× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,666.5 | 303.4 | 5.49× faster |
| diagflat | 32 elements | 2,527.9 | 459.7 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,754.6 | 318.1 | 5.52× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,386.7 | 4,963.3 | 5.52× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,331.0 | 4,938.0 | 5.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,095.5 | 1,099.0 | 5.55× faster |
| Output reuse: amin | 8 × 3, float64 | 1,227.8 | 218.9 | 5.61× faster |
| hstack | 3 elements | 866.0 | 153.7 | 5.63× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,765.9 | 845.7 | 5.64× faster |
| Arguments: unique options | 512 elements | 15,085.6 | 2,674.1 | 5.64× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,872.4 | 4,933.0 | 5.65× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,315.5 | 232.7 | 5.65× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,718.9 | 4,725.5 | 5.65× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,447.4 | 1,138.2 | 5.66× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,646.3 | 4,513.0 | 5.68× faster |
| determinant | 32 × 32 | 5,856.1 | 1,029.1 | 5.69× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,696.8 | 4,513.0 | 5.69× faster |
| linalg.det | 32 × 32 | 5,858.5 | 1,025.4 | 5.71× faster |
| argmin | 3 elements | 729.9 | 127.0 | 5.75× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 26,645.9 | 4,630.7 | 5.75× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,262.5 | 218.9 | 5.77× faster |
| ones | 3 elements | 523.4 | 90.3 | 5.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,995.0 | 1,199.0 | 5.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,846.0 | 1,000.0 | 5.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,569.8 | 437.5 | 5.87× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,476.0 | 4,492.8 | 5.89× faster |
| unique: return index | 8 elements | 2,448.7 | 414.8 | 5.90× faster |
| Output reuse: prod | 8 × 3, float64 | 1,292.4 | 218.9 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,495.0 | 1,100.0 | 5.90× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,133.3 | 189.0 | 6.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,594.5 | 1,099.0 | 6.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,694.5 | 1,099.5 | 6.09× faster |
| argmax | 3 elements | 783.7 | 128.5 | 6.10× faster |
| outer | 3 elements | 1,046.3 | 171.2 | 6.11× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,580.7 | 258.4 | 6.12× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,645.2 | 268.6 | 6.13× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,041.0 | 1,798.0 | 6.14× faster |
| linspace: dtype=int64 | 8 samples | 3,005.3 | 485.7 | 6.19× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,841.5 | 1,748.5 | 6.20× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,325.7 | 212.5 | 6.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,245.0 | 999.0 | 6.25× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,915.1 | 1,104.4 | 6.26× faster |
| sum | 1,024 elements | 1,025.3 | 163.7 | 6.26× faster |
| 3D vector squared length | pre-existing rows | 415.8 | 66.0 | 6.30× faster |
| Output reuse: amin | 512 × 3, float64 | 8,462.3 | 1,343.2 | 6.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,295.0 | 999.0 | 6.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,295.0 | 999.0 | 6.30× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,831.3 | 1,558.4 | 6.31× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,391.8 | 218.9 | 6.36× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,631.6 | 412.9 | 6.37× faster |
| diagflat | 3 elements | 2,266.8 | 355.5 | 6.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,740.2 | 1,518.0 | 6.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,095.0 | 949.5 | 6.42× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,289.6 | 200.1 | 6.44× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,031.0 | 2,326.2 | 6.46× faster |
| searchsorted | 3 elements | 657.2 | 101.1 | 6.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,846.0 | 899.0 | 6.50× faster |
| zeros like | 1,024 elements | 879.9 | 134.2 | 6.56× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,155.2 | 175.9 | 6.57× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,699.9 | 258.5 | 6.58× faster |
| linspace: retstep=True | 8 samples | 2,337.5 | 354.1 | 6.60× faster |
| ravel multi index | 1,024 elements | 3,673.1 | 554.8 | 6.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,295.0 | 949.5 | 6.63× faster |
| ones like | 3 elements | 680.1 | 102.5 | 6.64× faster |
| linspace: endpoint=False | 8 samples | 2,155.3 | 323.8 | 6.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,995.0 | 900.0 | 6.66× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,932.5 | 1,487.6 | 6.68× faster |
| isclose | 1,024 elements | 10,279.6 | 1,530.8 | 6.72× faster |
| isneginf | 3 elements | 739.5 | 108.2 | 6.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,496.0 | 800.0 | 6.87× faster |
| tile | 1,024 elements | 2,238.9 | 325.6 | 6.88× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,319.4 | 191.6 | 6.89× faster |
| isposinf | 1,024 elements | 1,401.8 | 203.2 | 6.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,894.0 | 999.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,594.0 | 1,099.5 | 6.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,545.5 | 800.0 | 6.93× faster |
| linspace | 1,024 elements | 2,950.6 | 425.3 | 6.94× faster |
| random.uniform | 3 elements | 1,073.0 | 154.3 | 6.95× faster |
| round | 3 elements | 665.9 | 95.7 | 6.96× faster |
| around | 3 elements | 718.6 | 103.2 | 6.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,995.0 | 999.0 | 7.00× faster |
| any | 3 elements | 1,159.7 | 165.5 | 7.01× faster |
| cumsum | 3 elements | 980.3 | 139.7 | 7.02× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,095.0 | 999.0 | 7.10× faster |
| fabs | 1,024 elements | 1,884.3 | 264.6 | 7.12× faster |
| linspace: dtype=bool | 8 samples | 2,889.1 | 404.8 | 7.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,447.1 | 202.4 | 7.15× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,073.6 | 149.3 | 7.19× faster |
| argsort | 3 elements, non-monotonic | 827.4 | 114.4 | 7.23× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,795.5 | 799.5 | 7.25× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,744.6 | 238.8 | 7.31× faster |
| zeros like | 3 elements | 675.4 | 92.2 | 7.33× faster |
| ptp | 3 elements | 1,312.5 | 178.7 | 7.34× faster |
| prod | 3 elements | 965.3 | 125.4 | 7.70× faster |
| cumprod | 3 elements | 910.9 | 118.0 | 7.72× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,391.7 | 179.0 | 7.77× faster |
| Array protocol: contains | 1,024 int64 elements | 1,398.2 | 178.4 | 7.84× faster |
| Output reuse: mean | 8 × 3, float64 | 2,132.4 | 268.6 | 7.94× faster |
| Arguments: interp period | 8 elements | 5,626.7 | 695.8 | 8.09× faster |
| 2D vector squared distance | pre-existing rows | 605.6 | 74.7 | 8.11× faster |
| allclose | 1,024 elements | 11,519.4 | 1,420.1 | 8.11× faster |
| mean | 1,024 elements | 1,800.2 | 221.3 | 8.13× faster |
| sum | 3 elements | 843.7 | 103.6 | 8.14× faster |
| amax | 3 elements | 860.6 | 104.5 | 8.24× faster |
| amin | 3 elements | 853.1 | 103.4 | 8.25× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,018.9 | 242.9 | 8.31× faster |
| interp.unordered | 1,024 elements | 40,111.0 | 4,821.9 | 8.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,908.6 | 228.8 | 8.34× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,786.1 | 212.5 | 8.41× faster |
| interp.periodic | 3 elements | 5,260.3 | 623.0 | 8.44× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,794.5 | 799.0 | 8.50× faster |
| squared distance | 3 elements | 595.7 | 69.2 | 8.61× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,357.9 | 273.2 | 8.63× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,299.2 | 149.8 | 8.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,327.7 | 1,533.2 | 8.69× faster |
| indices | 2 × 2 | 1,654.3 | 190.1 | 8.70× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.8 | 208.9 | 8.76× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.2 | 557.2 | 8.79× faster |
| isposinf | 3 elements | 1,002.1 | 113.3 | 8.84× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,373.3 | 152.5 | 9.01× faster |
| 3D vector squared distance | pre-existing rows | 657.4 | 72.8 | 9.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 23,631.0 | 2,598.0 | 9.10× faster |
| roll | 1,024 elements | 4,357.9 | 478.5 | 9.11× faster |
| nansum | 1,024 elements, finite/NaN | 4,174.9 | 456.8 | 9.14× faster |
| clip | 3 elements | 1,252.4 | 136.7 | 9.16× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,344.5 | 800.0 | 9.18× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,987.5 | 1,841.4 | 9.23× faster |
| linalg.norm | 3 elements | 714.6 | 76.9 | 9.29× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,305.8 | 140.2 | 9.31× faster |
| var | 1,024 elements | 5,922.4 | 635.7 | 9.32× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,804.1 | 193.5 | 9.32× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,108.6 | 1,726.2 | 9.33× faster |
| 3D vector distance | pre-existing rows | 1,082.3 | 115.9 | 9.34× faster |
| any | 1,024 elements | 1,327.2 | 142.1 | 9.34× faster |
| 3D vector length (norm) | pre-existing rows | 762.5 | 80.6 | 9.46× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,572.3 | 585.6 | 9.52× faster |
| 2D vector length (norm) | pre-existing rows | 771.6 | 80.8 | 9.55× faster |
| all | 3 elements | 1,054.7 | 107.5 | 9.81× faster |
| distance | 3 elements | 975.0 | 99.2 | 9.83× faster |
| Output reuse: all | 512 × 3, float64 | 5,004.7 | 507.4 | 9.86× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,378.0 | 240.2 | 9.90× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,852.9 | 779.2 | 10.08× faster |
| std | 1,024 elements | 6,112.0 | 566.0 | 10.80× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,514.1 | 139.2 | 10.88× faster |
| 2D vector distance | pre-existing rows | 1,138.8 | 102.8 | 11.08× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,539.5 | 1,483.9 | 11.15× faster |
| determinant | 3 × 3 | 1,412.2 | 122.0 | 11.58× faster |
| linalg.det | 3 × 3 | 1,435.6 | 123.2 | 11.65× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 1,292.6 | 110.7 | 11.68× faster |
| Arguments: unique equal nan | 8 elements | 4,766.8 | 407.6 | 11.69× faster |
| unique: return counts | 8 elements | 4,482.6 | 379.4 | 11.81× faster |
| unique: axis=0, return counts | 512 × 2 | 133,584.2 | 11,151.0 | 11.98× faster |
| linspace | 3 elements | 2,297.6 | 189.9 | 12.10× faster |
| random.randint | 3 elements | 2,523.2 | 208.4 | 12.11× faster |
| mean | 3 elements | 1,635.8 | 133.5 | 12.25× faster |
| normalize | 3 elements | 1,105.0 | 89.6 | 12.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 16,037.5 | 1,299.0 | 12.35× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,773.6 | 218.9 | 12.67× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,612.6 | 127.0 | 12.70× faster |
| argwhere | 3 elements | 1,419.9 | 111.6 | 12.72× faster |
| Output reuse: var | 8 × 3, float64 | 5,298.6 | 412.9 | 12.83× faster |
| roll | 3 elements | 4,107.4 | 319.7 | 12.85× faster |
| 2D vector normalization | pre-existing rows | 1,261.8 | 96.6 | 13.06× faster |
| 3D vector normalization | pre-existing rows | 1,251.7 | 95.8 | 13.07× faster |
| tile | 3 elements | 1,864.0 | 140.7 | 13.25× faster |
| Output reuse: std | 8 × 3, float64 | 5,537.2 | 417.9 | 13.25× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,846.0 | 506.0 | 13.53× faster |
| Arguments: var correction | 8 × 3, float64 | 4,622.6 | 338.0 | 13.68× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,764.1 | 850.1 | 13.84× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,328.4 | 377.8 | 14.10× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,887.1 | 132.1 | 14.29× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,282.3 | 566.7 | 14.61× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,276.9 | 497.1 | 14.64× faster |
| unique: axis=0, return index | 512 × 2 | 138,577.8 | 9,167.7 | 15.12× faster |
| Arguments: unique options | 8 elements | 7,972.7 | 526.8 | 15.13× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,383.1 | 9,784.9 | 15.16× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,318.5 | 347.9 | 15.29× faster |
| nanmax | 3 elements, finite/NaN | 1,673.6 | 109.3 | 15.31× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,189.2 | 338.0 | 15.35× faster |
| nanmin | 3 elements, finite/NaN | 1,667.0 | 108.3 | 15.39× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,427.8 | 348.0 | 15.60× faster |
| Arguments: std correction | 8 × 3, float64 | 5,263.8 | 318.1 | 16.55× faster |
| Array protocol: contains | 3 int64 elements | 1,023.1 | 61.5 | 16.64× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 182,557.5 | 10,925.3 | 16.71× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,753.9 | 213.5 | 17.58× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,722.6 | 152.5 | 17.85× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,506.9 | 190.1 | 18.45× faster |
| 2D vector squared length | pre-existing rows | 1,674.5 | 85.7 | 19.54× faster |
| nansum | 3 elements, finite/NaN | 2,236.7 | 110.1 | 20.32× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,386.5 | 1,066.3 | 20.99× faster |
| unique | 3 elements | 4,587.0 | 217.9 | 21.05× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,937.4 | 637.5 | 29.71× faster |
| isclose | 3 elements | 8,211.9 | 270.7 | 30.34× faster |
| unique: axis=0, return counts | 8 × 2 | 17,212.1 | 566.6 | 30.38× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,172.2 | 596.5 | 30.46× faster |
| unique: axis=0, return index | 8 × 2 | 15,239.0 | 475.6 | 32.04× faster |
| std | 3 elements | 5,396.5 | 156.1 | 34.57× faster |
| var | 3 elements | 4,595.1 | 120.0 | 38.29× faster |
| allclose | 3 elements | 9,285.1 | 147.8 | 62.82× faster |
| 3D vector cross product | pre-existing rows | 12,389.4 | 112.4 | 110.23× faster |
| cross | 3 elements | 10,388.2 | 92.4 | 112.43× faster |
| Array protocol: repr | 3 int64 elements | 13,030.2 | 106.9 | 121.89× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 20,477.0 | 142.8 | 143.40× faster |
| coplanar | 4 points | 12,678.3 | 51.6 | 245.70× faster |
| coplanar | 1,024 points | 682,304.0 | 903.2 | 755.43× faster |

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

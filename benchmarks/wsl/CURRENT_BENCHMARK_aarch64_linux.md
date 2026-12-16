# nvarray full benchmark (aarch64, linux)

**2026-12-16 00:01 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1986/1997**
Median nvarray vs NumPy: **2.16× faster** · Average nvarray vs NumPy: **3.67× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: prod **NumPy wins** | 1,024 elements | 1,414.0 | 6,805.2 | 4.81× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 960.0 | 3,743.0 | 3.90× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,351.0 | 5,211.0 | 3.86× slower |
| 2D true divide with broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 3,550.5 | 7,917.5 | 2.23× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 149.2 | 159.2 | 1.07× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 149.3 | 159.2 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.2 | 59.7 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 57.2 | 58.7 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.7 | 59.2 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 57.3 | 58.7 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.9 | 47.1 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 47.7 | 47.0 | 1.01× faster |
| Array method: tolist | 3 elements | 113.8 | 109.4 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 75,816.3 | 72,615.2 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 188.3 | 179.3 | 1.05× faster |
| Arguments: astype copy | 8 × 3, float64 | 169.1 | 159.2 | 1.06× faster |
| Array method: tolist | 1,024 elements | 14,375.1 | 13,486.5 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 149.2 | 139.3 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 65,490.2 | 60,870.5 | 1.08× faster |
| Array method: tobytes | 3 elements | 84.9 | 78.3 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,004.0 | 907.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 63,455.5 | 56,797.2 | 1.12× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 865.7 | 771.1 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 869.0 | 772.0 | 1.13× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 869.0 | 772.0 | 1.13× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 869.0 | 772.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 232.2 | 204.9 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,130.7 | 997.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 1,064.4 | 938.4 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 51,913.1 | 45,570.1 | 1.14× faster |
| in-place power | 3 elements | 697.0 | 597.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 676.0 | 579.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,591.0 | 2,208.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,591.0 | 2,207.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,591.0 | 2,207.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,591.5 | 2,207.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 159.4 | 135.5 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 706.4 | 597.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 121.5 | 102.1 | 1.19× faster |
| interp | 1,024 elements | 2,806.2 | 2,341.0 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,152.0 | 959.0 | 1.20× faster |
| Arguments: array copy | 512 × 3, float64 | 169.1 | 139.3 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 169.1 | 139.3 | 1.21× faster |
| Output reuse: sign | 512 × 3, float64 | 845.7 | 696.5 | 1.21× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 616.9 | 507.5 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,061.0 | 869.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,056.0 | 864.0 | 1.22× faster |
| in-place power | 1,024 elements | 1,094.0 | 895.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,055.5 | 863.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.0 | 863.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,056.0 | 863.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,056.0 | 863.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,056.0 | 863.0 | 1.22× faster |
| Array method: transpose | 3 elements | 165.9 | 135.5 | 1.22× faster |
| Arguments: bincount weights | 8 elements | 358.2 | 288.6 | 1.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 10,721.0 | 8,627.0 | 1.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,298.5 | 6,658.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 965.0 | 772.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 965.0 | 772.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 965.0 | 772.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,879.0 | 2,303.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,879.0 | 2,303.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 724.0 | 579.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 724.0 | 579.0 | 1.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,199.5 | 959.0 | 1.25× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 338.3 | 268.6 | 1.26× faster |
| Output reuse: isinf | 512 × 3, float64 | 417.9 | 328.3 | 1.27× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,344.0 | 1,055.0 | 1.27× faster |
| Arguments: astype dtype | 512 × 3, float64 | 507.5 | 398.0 | 1.28× faster |
| Array method: reshape | 1,024 elements | 144.5 | 113.1 | 1.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 10,928.5 | 8,525.7 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 868.0 | 676.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 868.1 | 676.0 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 869.0 | 676.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 869.0 | 676.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 868.0 | 675.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 868.0 | 675.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 868.0 | 675.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 868.0 | 675.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 868.0 | 675.0 | 1.29× faster |
| in-place mod | 3 elements | 896.0 | 696.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 869.0 | 675.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 869.0 | 675.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 869.0 | 675.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 869.0 | 675.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 869.0 | 675.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 869.0 | 675.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 2,975.0 | 2,303.0 | 1.29× faster |
| Arguments: empty like shape | 8 × 3, float64 | 308.5 | 238.8 | 1.29× faster |
| in-place mod | 1,024 elements | 2,188.5 | 1,691.0 | 1.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 10,865.8 | 8,395.4 | 1.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,056.0 | 815.5 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.0 | 815.5 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.0 | 815.5 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,056.0 | 815.5 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,247.0 | 959.5 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,248.0 | 960.0 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,248.0 | 960.0 | 1.30× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.0 | 960.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,248.0 | 960.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,254.5 | 965.0 | 1.30× faster |
| Arguments: fromiter count | 8 Python integers | 517.4 | 398.0 | 1.30× faster |
| Arguments: transpose axes | 8 × 3, float64 | 388.1 | 298.5 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,247.0 | 959.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,247.0 | 959.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,247.0 | 959.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,247.5 | 959.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,879.0 | 2,208.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,879.0 | 2,207.0 | 1.30× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.6 | 656.7 | 1.31× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 626.8 | 477.6 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,105.5 | 6,176.0 | 1.31× faster |
| Output reuse: isnan | 512 × 3, float64 | 417.9 | 318.4 | 1.31× faster |
| fromiter | 1,024 elements | 12,514.2 | 9,533.2 | 1.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,413.0 | 1,834.0 | 1.32× faster |
| hypot | 1,024 elements | 3,524.7 | 2,674.3 | 1.32× faster |
| Array method: ravel | 3 elements | 100.1 | 75.9 | 1.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 3,359.0 | 2,543.5 | 1.32× faster |
| Arguments: transpose axes | 512 × 3, float64 | 388.1 | 293.5 | 1.32× faster |
| Arguments: take clip | 512 × 3, float64 | 1,621.8 | 1,223.9 | 1.33× faster |
| concatenate | 3 elements | 337.5 | 254.4 | 1.33× faster |
| zeros | 1,024 elements | 169.4 | 127.4 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,151.0 | 864.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,139.5 | 855.3 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,158.0 | 869.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,151.5 | 864.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 965.0 | 724.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,151.0 | 863.5 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,151.0 | 863.5 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,152.0 | 864.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,152.0 | 864.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,152.0 | 864.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,152.0 | 864.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,152.0 | 864.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,158.0 | 868.5 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,158.0 | 868.5 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 772.0 | 579.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 772.0 | 579.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 772.0 | 579.0 | 1.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 278.6 | 208.9 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,151.0 | 863.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 965.0 | 723.5 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,158.0 | 868.1 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,158.0 | 868.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,152.0 | 863.5 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,151.5 | 863.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,152.0 | 863.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 3,358.5 | 2,495.0 | 1.35× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 806.0 | 597.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,591.0 | 1,919.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,591.0 | 1,919.0 | 1.35× faster |
| in-place floor divide | 3 elements | 945.5 | 696.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,543.5 | 1,871.5 | 1.36× faster |
| atleast 1d | 1,024 elements | 175.7 | 128.9 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,978.0 | 1,447.0 | 1.37× faster |
| squeeze | 1 × 3 | 237.5 | 173.7 | 1.37× faster |
| unique | 1,024 elements | 6,912.1 | 5,037.6 | 1.37× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,134.2 | 825.8 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,055.0 | 768.0 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,055.0 | 768.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,055.0 | 768.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,055.0 | 768.0 | 1.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,055.0 | 768.0 | 1.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,055.0 | 768.0 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,055.0 | 768.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,055.0 | 768.0 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,055.5 | 768.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,055.5 | 768.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,055.5 | 768.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,061.0 | 772.0 | 1.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,061.0 | 772.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,056.0 | 768.1 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.0 | 768.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,056.0 | 768.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,056.0 | 768.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.0 | 768.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,056.0 | 768.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,056.0 | 768.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.0 | 768.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,056.0 | 768.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,056.0 | 768.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,056.0 | 768.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.0 | 768.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,056.0 | 768.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,061.5 | 772.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,061.5 | 772.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,062.0 | 772.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,062.0 | 772.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,062.0 | 772.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,062.0 | 772.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,062.0 | 772.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,216.0 | 16,122.0 | 1.38× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,399.0 | 1,013.0 | 1.38× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 358.2 | 258.6 | 1.39× faster |
| atleast 1d | 3 elements | 174.2 | 124.9 | 1.39× faster |
| fmax | 1,024 elements | 384.8 | 275.3 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.0 | 960.0 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,343.0 | 960.0 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,343.0 | 960.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,343.0 | 960.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.0 | 960.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,343.0 | 960.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.0 | 960.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,344.0 | 960.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,344.0 | 960.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,702.0 | 1,930.0 | 1.40× faster |
| count nonzero | 1,024 elements | 432.1 | 308.6 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,157.0 | 5,806.0 | 1.40× faster |
| Output reuse: radians | 8 × 3, float64 | 293.5 | 208.9 | 1.40× faster |
| minimum | 1,024 elements | 397.5 | 282.2 | 1.41× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,151.0 | 815.5 | 1.41× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,151.5 | 815.5 | 1.41× faster |
| concatenate | 1,024 elements | 599.8 | 424.6 | 1.41× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,152.0 | 815.5 | 1.41× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,152.0 | 815.5 | 1.41× faster |
| maximum | 1,024 elements | 397.8 | 280.8 | 1.42× faster |
| sqrt out | 512 elements | 424.6 | 299.2 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,223.0 | 2,975.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,591.0 | 1,824.0 | 1.42× faster |
| flip | 3 elements | 353.4 | 248.4 | 1.42× faster |
| Output reuse: signbit | 512 × 3, float64 | 368.1 | 258.7 | 1.42× faster |
| nvarray | 3 elements | 110.8 | 77.6 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 298.4 | 208.9 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 960.0 | 672.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 960.0 | 672.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 960.0 | 672.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 960.0 | 672.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 960.0 | 672.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 960.0 | 672.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 960.0 | 671.9 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 960.0 | 671.0 | 1.43× faster |
| Output reuse: trunc | 512 × 3, float64 | 427.8 | 298.5 | 1.43× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,185.0 | 2,220.0 | 1.43× faster |
| arange | 1,024 elements | 537.7 | 374.7 | 1.44× faster |
| true divide | 1,024 elements | 407.8 | 284.1 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 5,374.0 | 3,743.0 | 1.44× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,103.5 | 768.1 | 1.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,207.0 | 1,535.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,110.0 | 772.0 | 1.44× faster |
| sqrt | 1,024 elements | 499.2 | 346.9 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,238.6 | 2,945.1 | 1.44× faster |
| random.seed | seed value | 1,169.0 | 810.4 | 1.44× faster |
| sign | 1,024 elements | 615.1 | 426.4 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,247.0 | 864.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,247.0 | 864.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,247.0 | 864.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,247.0 | 864.0 | 1.44× faster |
| bincount | 3 elements | 205.6 | 142.4 | 1.44× faster |
| where(condition): 1d | 8 elements | 279.8 | 193.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,174.5 | 2,879.0 | 1.45× faster |
| empty | 1,024 elements | 127.0 | 87.3 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,071.0 | 2,111.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,071.0 | 2,111.0 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,544.0 | 1,061.0 | 1.46× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,544.0 | 1,061.0 | 1.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,232.5 | 2,220.0 | 1.46× faster |
| Arguments: take clip | 8 × 3, float64 | 696.5 | 477.6 | 1.46× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 348.3 | 238.8 | 1.46× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,069.4 | 4,159.0 | 1.46× faster |
| flip | 1,024 elements | 358.9 | 245.9 | 1.46× faster |
| Output reuse: multiply | 512 × 3, float64 | 567.2 | 388.0 | 1.46× faster |
| arctan | 1,024 elements | 2,879.8 | 1,966.3 | 1.46× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,061.0 | 724.0 | 1.47× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,061.5 | 724.0 | 1.47× faster |
| Array method: reshape | 3 elements | 144.0 | 98.2 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,222.0 | 2,879.0 | 1.47× faster |
| divide | 1,024 elements | 411.7 | 280.3 | 1.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,536.0 | 3,088.0 | 1.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,536.0 | 3,088.0 | 1.47× faster |
| trunc | 1,024 elements | 339.5 | 231.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,975.0 | 2,015.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,975.0 | 2,015.0 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,992.0 | 2,026.5 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,281.0 | 2,219.0 | 1.48× faster |
| multiply | 1,024 elements | 394.8 | 266.6 | 1.48× faster |
| Output reuse: square | 512 × 3, float64 | 427.8 | 288.6 | 1.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,149.0 | 2,798.0 | 1.48× faster |
| var | 3 elements | 4,061.1 | 2,737.4 | 1.48× faster |
| Output reuse: add | 512 × 3, float64 | 577.1 | 388.0 | 1.49× faster |
| Output reuse: isfinite | 512 × 3, float64 | 407.9 | 273.6 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,069.7 | 714.4 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,278.4 | 2,855.6 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,151.0 | 768.1 | 1.50× faster |
| zeros | 3 elements | 108.8 | 72.6 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,151.0 | 768.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,151.0 | 768.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,151.0 | 768.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,151.0 | 768.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,151.0 | 768.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 868.0 | 579.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 868.0 | 579.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,151.5 | 768.0 | 1.50× faster |
| isinf | 1,024 elements | 310.6 | 207.1 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,152.0 | 768.1 | 1.50× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,074.6 | 716.4 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,152.0 | 768.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,152.0 | 768.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,152.0 | 768.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,152.0 | 768.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,152.0 | 768.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,152.0 | 768.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,152.0 | 768.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,152.0 | 768.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,152.0 | 768.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,152.0 | 768.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,158.0 | 772.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,158.0 | 772.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,158.0 | 772.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,158.0 | 772.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,158.0 | 772.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,158.0 | 772.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,158.0 | 772.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,158.0 | 772.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,158.0 | 772.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,158.0 | 772.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,158.0 | 772.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,158.0 | 772.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,316.0 | 1,544.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,158.0 | 772.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,158.0 | 772.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,158.0 | 772.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,158.0 | 772.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,158.0 | 772.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,158.0 | 772.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,026.5 | 1,351.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,158.0 | 772.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,158.0 | 772.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,158.0 | 772.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,158.0 | 772.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,158.0 | 772.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,158.0 | 772.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,158.0 | 772.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,158.0 | 772.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,158.0 | 772.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,158.0 | 772.0 | 1.50× faster |
| divmod | 1,024 elements | 4,331.0 | 2,887.1 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,461.0 | 1,640.5 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,158.0 | 771.9 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 328.4 | 218.9 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,167.0 | 2,111.0 | 1.50× faster |
| subtract | 1,024 elements | 399.7 | 266.4 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,461.0 | 1,640.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 896.0 | 597.0 | 1.50× faster |
| in-place bitwise or | 3 elements | 896.0 | 597.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 896.0 | 597.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 869.0 | 579.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 869.0 | 579.0 | 1.50× faster |
| empty | 3 elements | 110.1 | 73.2 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 696.5 | 462.7 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,457.6 | 1,631.8 | 1.51× faster |
| var | 1,024 elements | 4,739.7 | 3,138.4 | 1.51× faster |
| Output reuse: divmod | 8 × 3, float64 | 721.4 | 477.6 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 4,824.9 | 3,194.1 | 1.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 706.4 | 467.6 | 1.51× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 706.4 | 467.6 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,263.0 | 2,159.5 | 1.51× faster |
| integer less | 1,024 elements, int64 | 383.9 | 254.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,975.0 | 1,967.5 | 1.51× faster |
| nvarray | 1,024 elements | 170.0 | 112.4 | 1.51× faster |
| float64 | scalar 1,024 | 105.5 | 69.7 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,222.0 | 2,783.0 | 1.52× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.8 | 288.5 | 1.52× faster |
| float64 | scalar 3 | 106.0 | 69.7 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,215.0 | 2,111.5 | 1.52× faster |
| Array method: ravel | 1,024 elements | 111.0 | 72.9 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,071.0 | 2,015.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 4,834.6 | 3,170.0 | 1.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 577.1 | 378.1 | 1.53× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,029.6 | 3,950.1 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 273.7 | 179.1 | 1.53× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 517.3 | 338.3 | 1.53× faster |
| operator.floordiv | 1,024 elements | 1,044.1 | 682.3 | 1.53× faster |
| fabs | 3 elements | 199.6 | 130.4 | 1.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,208.0 | 1,439.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,167.0 | 2,063.5 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,150.0 | 2,702.0 | 1.54× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 965.0 | 627.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,263.0 | 2,112.0 | 1.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 3,281.0 | 2,123.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,263.0 | 2,111.0 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 1,680.0 | 1,086.0 | 1.55× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 786.0 | 507.5 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,298.4 | 1,482.5 | 1.55× faster |
| isnan | 1,024 elements | 321.1 | 207.1 | 1.55× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,930.3 | 1,243.8 | 1.55× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,890.2 | 4,437.6 | 1.55× faster |
| iterable | 1,024 elements | 95.1 | 61.2 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,351.0 | 869.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,351.0 | 869.0 | 1.55× faster |
| Arguments: tobytes order | 8 × 3, float64 | 278.5 | 179.1 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 417.9 | 268.7 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,351.0 | 868.5 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,351.0 | 868.0 | 1.56× faster |
| take | 1,024 elements | 1,186.9 | 762.1 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,374.0 | 1,524.0 | 1.56× faster |
| arcsinh | 3 elements | 217.5 | 139.4 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,412.0 | 1,544.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,206.0 | 772.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,206.0 | 772.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,206.0 | 772.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,206.0 | 772.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,206.0 | 772.0 | 1.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.7 | 159.2 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 358.2 | 228.9 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 3,329.0 | 2,123.0 | 1.57× faster |
| add | 1,024 elements | 399.6 | 254.8 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,055.0 | 672.0 | 1.57× faster |
| operator.divmod | 1,024 elements | 1,651.6 | 1,051.3 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 437.8 | 278.6 | 1.57× faster |
| Output reuse: floor | 512 × 3, float64 | 437.8 | 278.6 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,062.0 | 675.5 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,061.5 | 675.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,022.5 | 1,919.0 | 1.58× faster |
| squared distance | 1,024 elements | 1,058.3 | 671.7 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 8,974.0 | 5,693.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,869.0 | 4,990.0 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,869.0 | 4,990.0 | 1.58× faster |
| indices | 32 × 32 | 1,986.7 | 1,258.4 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,352.0 | 7,816.0 | 1.58× faster |
| Output reuse: log2 | 8 × 3, float64 | 338.3 | 213.9 | 1.58× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,054.7 | 666.6 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,106.0 | 5,114.5 | 1.58× faster |
| logical xor | 1,024 elements | 777.1 | 490.2 | 1.59× faster |
| frombuffer.writable | 1,024 elements | 160.4 | 101.1 | 1.59× faster |
| unique: return counts | 512 elements | 5,949.1 | 3,744.2 | 1.59× faster |
| Output reuse: sqrt | 8 × 3, float64 | 268.7 | 169.1 | 1.59× faster |
| integer remainder | 1,024 elements, int64 | 1,467.8 | 922.9 | 1.59× faster |
| Arguments: fromiter count | 512 Python integers | 6,552.0 | 4,119.2 | 1.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 3,377.5 | 2,123.0 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 348.3 | 218.9 | 1.59× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,472.4 | 924.4 | 1.59× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 507.5 | 318.4 | 1.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 6,429.0 | 4,030.5 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 7,965.0 | 4,990.0 | 1.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,325.0 | 6,466.0 | 1.60× faster |
| sinh | 3 elements | 218.0 | 136.4 | 1.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,158.0 | 724.0 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,158.0 | 724.0 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,088.0 | 1,930.0 | 1.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,088.0 | 1,930.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,071.0 | 1,919.0 | 1.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,303.0 | 1,439.0 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,303.0 | 1,439.0 | 1.60× faster |
| integer mod | 1,024 elements, int64 | 1,485.5 | 927.6 | 1.60× faster |
| Output reuse: round | 512 × 3, float64 | 845.7 | 527.4 | 1.60× faster |
| log10 | 3 elements | 210.1 | 130.9 | 1.61× faster |
| Output reuse: negative | 512 × 3, float64 | 447.7 | 278.6 | 1.61× faster |
| iterable | 3 elements | 96.1 | 59.7 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,119.3 | 694.8 | 1.61× faster |
| Arguments: bincount weights | 512 elements | 835.8 | 517.4 | 1.62× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 417.9 | 258.7 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,026.0 | 1,254.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,026.0 | 1,254.0 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 7,917.5 | 4,895.0 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 338.3 | 209.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,255.5 | 1,391.5 | 1.62× faster |
| sin out | 8 elements | 289.4 | 178.5 | 1.62× faster |
| arcsin | 3 elements | 206.6 | 127.4 | 1.62× faster |
| vecdot | 1,024 elements | 719.3 | 443.5 | 1.62× faster |
| Arguments: take wrap | 8 × 3, float64 | 726.3 | 447.8 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,247.0 | 768.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,247.0 | 768.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,247.5 | 768.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,254.0 | 772.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,254.0 | 772.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,254.0 | 772.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,254.0 | 772.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,254.0 | 772.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,254.0 | 772.0 | 1.62× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,254.0 | 772.0 | 1.62× faster |
| radians | 3 elements | 182.6 | 112.4 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,495.0 | 1,535.5 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,248.0 | 768.0 | 1.62× faster |
| deg2rad | 3 elements | 189.0 | 116.3 | 1.63× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,495.0 | 1,535.0 | 1.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,255.0 | 772.0 | 1.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,051.8 | 646.5 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,123.0 | 1,303.0 | 1.63× faster |
| rint | 3 elements | 199.7 | 122.5 | 1.63× faster |
| Output reuse: maximum | 512 × 3, float64 | 746.2 | 457.7 | 1.63× faster |
| Output reuse: minimum | 512 × 3, float64 | 746.2 | 457.7 | 1.63× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,392.8 | 2,079.5 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,992.0 | 1,833.0 | 1.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,677.5 | 4,702.0 | 1.63× faster |
| fromiter | 3 elements | 371.1 | 227.1 | 1.63× faster |
| integer less equal | 1,024 elements, int64 | 359.6 | 220.0 | 1.63× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,939.0 | 6,079.0 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,727.0 | 1,056.0 | 1.64× faster |
| degrees | 3 elements | 189.4 | 115.7 | 1.64× faster |
| floor divide | 1,024 elements | 4,065.9 | 2,480.5 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,071.0 | 1,871.5 | 1.64× faster |
| array | 3 elements | 189.7 | 115.6 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 636.8 | 388.0 | 1.64× faster |
| random.rand | 1,024 elements | 3,594.6 | 2,190.0 | 1.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,207.0 | 1,344.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,219.0 | 1,351.0 | 1.64× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,878.0 | 5,404.0 | 1.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,878.0 | 5,404.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,219.5 | 1,351.0 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,439.0 | 2,702.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,220.0 | 1,351.0 | 1.64× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,843.0 | 5,983.0 | 1.65× faster |
| log1p | 3 elements | 209.6 | 127.4 | 1.65× faster |
| Output reuse: trunc | 8 × 3, float64 | 278.6 | 169.2 | 1.65× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,351.0 | 820.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,166.0 | 1,920.0 | 1.65× faster |
| equal | 1,024 elements | 348.6 | 211.4 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,184.0 | 1,930.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,167.0 | 1,919.5 | 1.65× faster |
| Array method: astype | 1,024 elements | 386.1 | 234.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,167.0 | 1,919.0 | 1.65× faster |
| less | 1,024 elements | 354.5 | 214.7 | 1.65× faster |
| integer greater | 1,024 elements, int64 | 366.4 | 221.7 | 1.65× faster |
| integer equal | 1,024 elements, int64 | 363.8 | 220.0 | 1.65× faster |
| fmin | 1,024 elements | 387.8 | 234.5 | 1.65× faster |
| mod | 1,024 elements | 4,058.1 | 2,448.7 | 1.66× faster |
| round.decimals | 1,024 elements | 1,858.3 | 1,120.7 | 1.66× faster |
| Output reuse: exp | 8 × 3, float64 | 338.3 | 203.9 | 1.66× faster |
| around.decimals | 1,024 elements | 1,847.4 | 1,113.2 | 1.66× faster |
| Output reuse: logical not | 512 × 3, float64 | 825.8 | 497.5 | 1.66× faster |
| remainder | 1,024 elements | 4,073.9 | 2,452.7 | 1.66× faster |
| less equal | 1,024 elements | 357.6 | 215.2 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,238.5 | 3,751.1 | 1.66× faster |
| power | 3 elements | 227.5 | 136.7 | 1.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,206.0 | 724.0 | 1.67× faster |
| Output reuse: expm1 | 8 × 3, float64 | 348.3 | 209.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,930.0 | 1,158.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 965.0 | 579.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 965.0 | 579.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 965.0 | 579.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 965.0 | 579.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 965.0 | 579.0 | 1.67× faster |
| in-place left shift | 3 elements | 995.0 | 597.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,447.0 | 868.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,399.5 | 1,439.0 | 1.67× faster |
| in-place right shift | 3 elements | 995.0 | 596.5 | 1.67× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 7,913.0 | 4,728.0 | 1.67× faster |
| Array method: all | 1,024 elements | 681.7 | 407.3 | 1.67× faster |
| square | 1,024 elements | 326.1 | 194.6 | 1.68× faster |
| Output reuse: sign | 8 × 3, float64 | 283.5 | 169.1 | 1.68× faster |
| greater | 1,024 elements | 353.5 | 210.8 | 1.68× faster |
| log1p | 1,024 elements | 4,214.9 | 2,512.4 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 8,588.5 | 5,114.5 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,161.0 | 1,285.9 | 1.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,570.5 | 2,123.0 | 1.68× faster |
| multiply | 3 elements | 207.1 | 123.1 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 5,910.2 | 3,512.3 | 1.68× faster |
| pow | 1,024 elements | 6,067.7 | 3,605.5 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,071.0 | 1,824.0 | 1.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,507.2 | 2,676.5 | 1.68× faster |
| pow | 3 elements | 230.9 | 137.0 | 1.69× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 452.8 | 268.6 | 1.69× faster |
| Output reuse: log | 512 × 3, float64 | 4,507.3 | 2,671.5 | 1.69× faster |
| add | 3 elements | 209.4 | 124.1 | 1.69× faster |
| power | 1,024 elements | 6,025.2 | 3,569.6 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,591.0 | 1,535.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,591.0 | 1,535.0 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,591.0 | 1,535.0 | 1.69× faster |
| trunc | 3 elements | 202.6 | 120.0 | 1.69× faster |
| integer pow | 1,024 elements, int64 | 1,318.3 | 780.2 | 1.69× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,322.1 | 781.6 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,123.0 | 1,254.5 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,123.0 | 1,254.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,123.0 | 1,254.0 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,976.0 | 12,956.0 | 1.70× faster |
| Output reuse: negative | 8 × 3, float64 | 278.6 | 164.2 | 1.70× faster |
| Output reuse: ceil | 8 × 3, float64 | 278.6 | 164.2 | 1.70× faster |
| Output reuse: isnan | 8 × 3, float64 | 278.6 | 164.2 | 1.70× faster |
| Output reuse: isinf | 8 × 3, float64 | 278.6 | 164.2 | 1.70× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,687.0 | 1,583.5 | 1.70× faster |
| integer multiply | 1,024 elements, int64 | 534.4 | 314.5 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,447.5 | 1,440.0 | 1.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 457.7 | 268.7 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,219.0 | 1,302.5 | 1.70× faster |
| arcsinh | 1,024 elements | 5,868.1 | 3,439.3 | 1.71× faster |
| prod | 1,024 elements | 2,213.7 | 1,297.3 | 1.71× faster |
| rad2deg | 3 elements | 210.5 | 123.3 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,359.0 | 1,967.5 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,978.0 | 1,158.0 | 1.71× faster |
| bitwise and | 1,024 elements | 410.6 | 239.8 | 1.71× faster |
| frombuffer.writable | 3 elements | 172.3 | 100.6 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,158.0 | 676.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,158.0 | 676.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,158.0 | 676.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,158.0 | 676.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,158.0 | 676.0 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,194.0 | 697.0 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,194.0 | 697.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,194.0 | 697.0 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 370.2 | 216.1 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,303.0 | 1,344.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,303.0 | 1,344.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,152.0 | 672.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,632.0 | 2,702.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,158.0 | 675.5 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,316.0 | 1,351.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,194.0 | 696.5 | 1.71× faster |
| integer subtract | 1,024 elements, int64 | 405.3 | 236.4 | 1.71× faster |
| log2 | 1,024 elements | 3,182.0 | 1,855.8 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,194.0 | 696.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,158.0 | 675.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,158.0 | 675.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,158.0 | 675.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,158.0 | 675.0 | 1.72× faster |
| expm1 | 3 elements | 213.6 | 124.4 | 1.72× faster |
| Array method: flatten | 3 elements | 160.8 | 93.6 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,654.0 | 1,544.0 | 1.72× faster |
| Array method: flatten | 1,024 elements | 302.1 | 175.6 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,551.0 | 2,063.5 | 1.72× faster |
| square | 3 elements | 202.6 | 117.5 | 1.72× faster |
| Output reuse: log10 | 8 × 3, float64 | 378.1 | 218.9 | 1.73× faster |
| integer operator.equal | 1,024 elements, int64 | 374.7 | 216.5 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,407.0 | 1,967.5 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,698.0 | 5,597.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 517.4 | 298.5 | 1.73× faster |
| log | 1,024 elements | 3,095.3 | 1,785.1 | 1.73× faster |
| subtract | 3 elements | 225.1 | 129.8 | 1.73× faster |
| signbit | 1,024 elements | 284.2 | 163.8 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 375.6 | 216.4 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,167.0 | 1,823.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,167.0 | 1,823.0 | 1.74× faster |
| Output reuse: sinh | 8 × 3, float64 | 398.0 | 228.8 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,268.0 | 1,303.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,510.0 | 2,591.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,510.0 | 2,591.0 | 1.74× faster |
| Output reuse: equal | 512 × 3, float64 | 537.3 | 308.5 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 537.3 | 308.5 | 1.74× faster |
| integer operator.greater equal | 1,024 elements, int64 | 372.2 | 213.7 | 1.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,591.0 | 1,487.5 | 1.74× faster |
| Output reuse: less equal | 512 × 3, float64 | 537.3 | 308.4 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,548.5 | 5,470.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,343.5 | 768.0 | 1.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,687.0 | 1,536.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,359.0 | 1,920.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,026.0 | 1,158.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,026.0 | 1,158.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,344.0 | 768.1 | 1.75× faster |
| fmin.different | 1,024 elements | 358.9 | 205.1 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,359.0 | 1,919.5 | 1.75× faster |
| sqrt out | 8 elements | 270.2 | 154.4 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,351.0 | 772.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,351.0 | 772.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,351.0 | 772.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,351.0 | 772.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,702.0 | 1,544.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,351.0 | 772.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,351.0 | 772.0 | 1.75× faster |
| Output reuse: abs | 8 × 3, float64 | 278.6 | 159.2 | 1.75× faster |
| Output reuse: positive | 8 × 3, float64 | 278.6 | 159.2 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 278.6 | 159.2 | 1.75× faster |
| Output reuse: signbit | 8 × 3, float64 | 278.6 | 159.2 | 1.75× faster |
| Output reuse: invert | 8 × 3, int64 | 278.6 | 159.2 | 1.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,061.0 | 4,606.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,351.0 | 771.9 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 348.3 | 199.0 | 1.75× faster |
| integer operator.greater | 1,024 elements, int64 | 373.7 | 213.3 | 1.75× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,944.9 | 5,104.2 | 1.75× faster |
| isfinite | 1,024 elements | 309.6 | 176.2 | 1.76× faster |
| Output reuse: greater | 512 × 3, float64 | 542.3 | 308.4 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,117.0 | 5,182.0 | 1.76× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,313.4 | 746.3 | 1.76× faster |
| left shift | 1,024 elements | 448.7 | 254.8 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,551.0 | 2,016.0 | 1.76× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 368.1 | 208.9 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,894.5 | 1,641.0 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 434.2 | 246.1 | 1.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,879.0 | 1,631.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,895.0 | 1,640.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,895.0 | 1,640.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,895.0 | 1,640.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,405.0 | 5,326.5 | 1.77× faster |
| right shift | 1,024 elements | 485.3 | 274.8 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,543.5 | 1,439.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,219.0 | 1,255.0 | 1.77× faster |
| mod | 3 elements | 223.0 | 126.1 | 1.77× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,439.0 | 2,509.0 | 1.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,157.0 | 4,606.0 | 1.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,157.0 | 4,606.0 | 1.77× faster |
| remainder | 3 elements | 221.1 | 124.7 | 1.77× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 547.3 | 308.5 | 1.77× faster |
| Output reuse: greater equal | 512 × 3, float64 | 547.2 | 308.4 | 1.77× faster |
| ceil | 1,024 elements | 310.9 | 174.9 | 1.78× faster |
| bitwise or | 1,024 elements | 426.1 | 239.7 | 1.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,630.8 | 916.7 | 1.78× faster |
| Output reuse: floor | 8 × 3, float64 | 283.5 | 159.2 | 1.78× faster |
| not equal | 1,024 elements | 378.0 | 212.2 | 1.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,205.0 | 4,606.0 | 1.78× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,399.0 | 1,344.0 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,399.0 | 1,344.0 | 1.78× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,399.0 | 1,344.0 | 1.78× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,399.0 | 1,344.0 | 1.78× faster |
| integer not equal | 1,024 elements, int64 | 396.5 | 222.1 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,343.5 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,582.0 | 2,005.0 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 462.6 | 258.7 | 1.79× faster |
| bitwise xor | 1,024 elements | 423.6 | 236.6 | 1.79× faster |
| atleast 2d | 1,024 elements | 327.1 | 182.7 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 583.6 | 325.4 | 1.79× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,927.0 | 1,631.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,308.5 | 5,182.0 | 1.80× faster |
| ndim | 3 elements | 136.9 | 76.2 | 1.80× faster |
| 3D vector subtraction | existing row, tuple as right operand | 375.3 | 208.6 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,591.0 | 1,440.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,606.0 | 1,448.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,592.0 | 1,440.0 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,791.0 | 995.0 | 1.80× faster |
| Output reuse: cos | 8 × 3, float64 | 358.2 | 199.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 358.2 | 199.0 | 1.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,591.0 | 1,439.0 | 1.80× faster |
| integer maximum | 1,024 elements, int64 | 404.2 | 224.4 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,592.0 | 1,439.0 | 1.80× faster |
| ndim | 1,024 elements | 137.4 | 76.2 | 1.80× faster |
| fmin | 3 elements | 232.0 | 128.4 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,510.0 | 2,495.0 | 1.81× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 378.1 | 208.9 | 1.81× faster |
| integer minimum | 1,024 elements, int64 | 403.5 | 222.9 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,798.0 | 1,544.0 | 1.81× faster |
| Output reuse: fabs | 8 × 3, float64 | 288.5 | 159.2 | 1.81× faster |
| Output reuse: isfinite | 8 × 3, float64 | 288.6 | 159.2 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,799.0 | 1,544.0 | 1.81× faster |
| operator.xor | 1,024 elements | 423.7 | 233.5 | 1.81× faster |
| Array method: astype | 3 elements | 193.7 | 106.6 | 1.82× faster |
| diagonal | 1 × 3 | 441.5 | 242.9 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,879.0 | 1,583.5 | 1.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,975.0 | 1,632.0 | 1.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,975.0 | 1,631.0 | 1.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,975.0 | 1,631.0 | 1.82× faster |
| fmax | 3 elements | 239.9 | 131.4 | 1.83× faster |
| isscalar | 3 elements | 453.5 | 247.9 | 1.83× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 462.3 | 252.7 | 1.83× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 460.8 | 251.8 | 1.83× faster |
| rint | 1,024 elements | 324.7 | 177.3 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,061.0 | 579.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,061.0 | 579.0 | 1.83× faster |
| atleast 2d | 3 elements | 328.6 | 179.2 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,639.0 | 1,439.0 | 1.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,062.0 | 579.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,062.0 | 579.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,062.0 | 579.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,062.0 | 579.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,062.0 | 579.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,062.0 | 579.0 | 1.83× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,650.0 | 5,259.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,414.5 | 2,399.0 | 1.84× faster |
| Output reuse: sin | 8 × 3, float64 | 348.3 | 189.1 | 1.84× faster |
| empty like | 3 elements | 175.2 | 95.1 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,316.0 | 1,255.0 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 400.2 | 216.8 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,157.5 | 627.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,632.0 | 2,509.0 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,158.0 | 627.0 | 1.85× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,158.0 | 627.0 | 1.85× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,158.0 | 627.0 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,316.0 | 1,254.0 | 1.85× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,316.0 | 1,254.0 | 1.85× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,283.4 | 2,855.6 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 746.3 | 402.9 | 1.85× faster |
| diagonal | 32 × 32 | 455.0 | 245.4 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,541.0 | 4,606.0 | 1.85× faster |
| operator.left shift | 1,024 elements | 477.6 | 257.5 | 1.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,254.0 | 676.0 | 1.86× faster |
| floor | 1,024 elements | 324.9 | 175.1 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,247.0 | 672.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,495.0 | 1,344.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,495.0 | 1,344.0 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,495.0 | 1,344.0 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,495.5 | 1,344.0 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,248.0 | 672.0 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,248.0 | 672.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,495.5 | 1,343.5 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,254.0 | 675.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,254.0 | 675.0 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,706.2 | 3,601.8 | 1.86× faster |
| Output reuse: fmin | 512 × 3, float64 | 741.3 | 398.0 | 1.86× faster |
| 2D vector addition | pre-existing rows | 233.4 | 125.3 | 1.86× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 407.9 | 218.9 | 1.86× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.0 | 218.9 | 1.86× faster |
| 2D vector subtraction | pre-existing rows | 235.1 | 126.1 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,589.5 | 4,607.0 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,680.0 | 2,509.0 | 1.87× faster |
| Output reuse: take | 8 × 3, float64 | 965.1 | 517.3 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.0 | 1,439.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,036.0 | 5,901.5 | 1.87× faster |
| Output reuse: exp | 512 × 3, float64 | 4,019.8 | 2,149.2 | 1.87× faster |
| 3D vector addition | pre-existing rows | 235.5 | 125.9 | 1.87× faster |
| 3D vector component-wise multiplication | pre-existing rows | 236.1 | 126.1 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,879.0 | 1,536.0 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 746.2 | 398.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,879.0 | 1,535.5 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,879.0 | 1,535.5 | 1.87× faster |
| Output reuse: left shift | 8 × 3, int64 | 447.8 | 238.8 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,879.0 | 1,535.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,879.0 | 1,535.0 | 1.88× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,975.0 | 1,583.5 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,460.0 | 5,566.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 467.6 | 248.8 | 1.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,071.0 | 1,632.0 | 1.88× faster |
| 2D vector component-wise multiplication | pre-existing rows | 235.8 | 125.3 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,213.1 | 4,894.0 | 1.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,071.0 | 1,631.0 | 1.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,071.0 | 1,631.0 | 1.88× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,071.0 | 1,631.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,596.5 | 5,086.0 | 1.89× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 316.8 | 167.8 | 1.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 507.5 | 268.6 | 1.89× faster |
| bincount | 1,024 elements | 1,065.3 | 563.5 | 1.89× faster |
| Output reuse: invert | 512 × 3, int64 | 517.4 | 273.6 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 1,582.0 | 835.8 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,455.0 | 1,823.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,455.0 | 1,823.0 | 1.90× faster |
| copy | 1,024 elements | 398.2 | 210.1 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,925.0 | 4,703.0 | 1.90× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 756.2 | 398.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,213.0 | 4,846.5 | 1.90× faster |
| integer greater equal | 1,024 elements, int64 | 414.8 | 218.0 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 468.1 | 245.7 | 1.91× faster |
| frombuffer | 1,024 elements | 189.8 | 99.6 | 1.91× faster |
| exp | 3 elements | 205.1 | 107.5 | 1.91× faster |
| frombuffer | 3 elements | 189.3 | 99.1 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,015.5 | 1,055.0 | 1.91× faster |
| Output reuse: right shift | 8 × 3, int64 | 457.7 | 238.8 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,110.0 | 579.0 | 1.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,311.0 | 1,727.0 | 1.92× faster |
| greater equal | 1,024 elements | 395.2 | 206.1 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,228.0 | 5,854.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,117.0 | 4,750.5 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,213.0 | 4,799.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,399.0 | 1,248.0 | 1.92× faster |
| arcsin | 1,024 elements | 3,668.8 | 1,907.1 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,591.0 | 1,344.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,591.0 | 1,344.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,591.0 | 1,344.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,591.0 | 1,344.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,591.0 | 1,344.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,591.0 | 1,344.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,591.0 | 1,344.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,591.0 | 1,344.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,591.0 | 1,344.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,605.0 | 1,351.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,068.5 | 4,703.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,591.0 | 1,343.5 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,591.0 | 1,343.5 | 1.93× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,422.0 | 5,403.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,606.0 | 1,351.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.0 | 1,391.5 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,783.0 | 1,439.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,799.0 | 1,447.0 | 1.93× faster |
| arctan | 3 elements | 204.1 | 105.5 | 1.93× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,361.0 | 4,825.0 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 12,738.0 | 6,562.0 | 1.94× faster |
| logical or | 1,024 elements | 657.4 | 338.3 | 1.94× faster |
| divide | 3 elements | 205.5 | 105.7 | 1.94× faster |
| logical xor | 3 elements | 212.1 | 108.9 | 1.95× faster |
| true divide | 3 elements | 205.5 | 105.3 | 1.95× faster |
| logical and | 1,024 elements | 676.7 | 346.7 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,126.0 | 2,111.0 | 1.95× faster |
| Output reuse: remainder | 8 × 3, float64 | 467.6 | 238.8 | 1.96× faster |
| floor divide | 3 elements | 221.2 | 112.8 | 1.96× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 188.0 | 95.7 | 1.96× faster |
| Output reuse: not equal | 512 × 3, float64 | 587.0 | 298.5 | 1.97× faster |
| exp | 1,024 elements | 2,938.5 | 1,493.9 | 1.97× faster |
| integer power | 1,024 elements, int64 | 1,317.1 | 669.5 | 1.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,587.0 | 805.9 | 1.97× faster |
| Output reuse: right shift | 512 × 3, int64 | 706.4 | 358.2 | 1.97× faster |
| normalize | 1,024 elements | 1,559.2 | 790.3 | 1.97× faster |
| operator.divmod | 3 elements | 491.7 | 248.8 | 1.98× faster |
| log2 | 3 elements | 205.6 | 104.0 | 1.98× faster |
| integer operator.power | 1,024 elements, int64 | 1,328.7 | 669.8 | 1.98× faster |
| interp.periodic | 1,024 elements | 20,980.5 | 10,575.7 | 1.98× faster |
| arctan2 | 3 elements | 213.5 | 107.6 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 237.5 | 119.0 | 2.00× faster |
| log | 3 elements | 209.6 | 105.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,351.0 | 676.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,495.0 | 1,248.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.0 | 1,344.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,687.0 | 1,344.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.0 | 1,344.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.0 | 1,344.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.0 | 1,344.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.0 | 1,344.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.0 | 1,344.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,879.0 | 1,440.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,281.0 | 1,641.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,839.0 | 1,920.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,031.0 | 2,016.0 | 2.00× faster |
| Output reuse: power | 512 × 3, float64 | 8,616.5 | 4,308.3 | 2.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,344.0 | 672.0 | 2.00× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,843.0 | 4,921.5 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,544.0 | 772.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 965.0 | 482.5 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,088.0 | 1,544.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,158.0 | 579.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,158.0 | 579.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,158.0 | 579.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 577.1 | 288.5 | 2.00× faster |
| integer add | 1,024 elements, int64 | 421.1 | 210.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,839.0 | 1,919.0 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.1 | 184.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,071.0 | 1,535.0 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 25,031.7 | 12,511.1 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,111.0 | 1,055.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,112.0 | 1,055.0 | 2.00× faster |
| Array method: copy | 1,024 elements | 318.5 | 159.0 | 2.00× faster |
| abs | 1,024 elements | 302.3 | 150.6 | 2.01× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,378.0 | 1,184.1 | 2.01× faster |
| signbit | 3 elements | 202.1 | 100.6 | 2.01× faster |
| Output reuse: tan | 512 × 3, float64 | 5,382.8 | 2,676.5 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,274.0 | 8,589.0 | 2.01× faster |
| arange | 3 elements | 230.9 | 114.7 | 2.01× faster |
| logical not | 1,024 elements | 560.4 | 278.3 | 2.01× faster |
| fmin.different | 3 elements | 204.6 | 101.6 | 2.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 25,219.9 | 12,520.8 | 2.01× faster |
| random.uniform | 1,024 elements | 4,534.5 | 2,244.8 | 2.02× faster |
| logical not | 3 elements | 191.6 | 94.8 | 2.02× faster |
| column stack | 1,024 elements | 1,434.7 | 709.4 | 2.02× faster |
| Output reuse: left shift | 512 × 3, int64 | 706.4 | 348.3 | 2.03× faster |
| integer divide | 1,024 elements, int64 | 1,108.5 | 546.0 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,251.6 | 1,600.7 | 2.03× faster |
| logical or | 3 elements | 216.6 | 106.6 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,854.0 | 2,879.0 | 2.03× faster |
| integer negative | 1,024 elements, int64 | 348.6 | 171.4 | 2.03× faster |
| Array method: max | 1,024 elements | 408.3 | 200.7 | 2.03× faster |
| copysign | 3 elements | 259.4 | 127.4 | 2.04× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,042.2 | 511.4 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,114.0 | 2,509.0 | 2.04× faster |
| isnan | 3 elements | 203.1 | 99.6 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,789.0 | 4,798.0 | 2.04× faster |
| copy | 3 elements | 263.3 | 128.9 | 2.04× faster |
| integer true divide | 1,024 elements, int64 | 1,116.1 | 546.2 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,071.0 | 4,439.0 | 2.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 887.8 | 434.3 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,159.5 | 1,056.0 | 2.04× faster |
| Array method: min | 1,024 elements | 410.6 | 200.6 | 2.05× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,665.9 | 7,646.4 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,996.0 | 5,854.0 | 2.05× faster |
| Arguments: empty like shape | 512 × 3, float64 | 408.0 | 199.0 | 2.05× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 25,562.5 | 12,467.6 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,935.0 | 1,919.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,935.0 | 1,919.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,387.0 | 5,549.0 | 2.05× faster |
| Output reuse: divide | 8 × 3, float64 | 388.1 | 189.0 | 2.05× faster |
| negative | 1,024 elements | 331.7 | 161.5 | 2.05× faster |
| absolute | 1,024 elements | 319.2 | 155.4 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,076.5 | 4,894.0 | 2.06× faster |
| hypot | 3 elements | 203.3 | 98.7 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,884.5 | 4,798.0 | 2.06× faster |
| isfinite | 3 elements | 211.6 | 102.5 | 2.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,071.0 | 4,391.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,975.0 | 1,440.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,992.0 | 1,448.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,975.0 | 1,439.0 | 2.07× faster |
| isinf | 3 elements | 209.1 | 101.1 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,783.0 | 1,344.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,799.0 | 1,351.0 | 2.07× faster |
| integer divmod | 3 elements, int64 | 505.7 | 243.2 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,999.9 | 955.2 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,111.0 | 1,007.5 | 2.10× faster |
| right shift | 3 elements | 209.5 | 99.9 | 2.10× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,141.4 | 544.2 | 2.10× faster |
| expm1 | 1,024 elements | 3,283.0 | 1,565.1 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,325.0 | 4,922.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,015.0 | 960.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,015.0 | 960.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,015.0 | 960.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,015.0 | 960.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,016.0 | 960.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,016.0 | 960.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,015.0 | 959.5 | 2.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 398.0 | 189.1 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 220.4 | 104.7 | 2.11× faster |
| Output reuse: maximum | 8 × 3, float64 | 388.1 | 184.1 | 2.11× faster |
| 3D vector subtraction | pre-existing rows | 266.6 | 126.1 | 2.11× faster |
| size | 1,024 elements | 167.3 | 79.1 | 2.12× faster |
| integer equal | 3 elements, int64 | 217.9 | 102.9 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,455.0 | 1,631.0 | 2.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,455.0 | 1,631.0 | 2.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,455.0 | 1,631.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,263.0 | 1,536.0 | 2.12× faster |
| empty like | 1,024 elements | 203.1 | 95.6 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,641.0 | 772.0 | 2.13× faster |
| maximum | 3 elements | 214.7 | 101.0 | 2.13× faster |
| tan | 3 elements | 183.6 | 86.3 | 2.13× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,650.0 | 4,535.0 | 2.13× faster |
| left shift | 3 elements | 208.0 | 97.6 | 2.13× faster |
| Output reuse: take | 512 × 3, float64 | 1,761.1 | 825.8 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,071.0 | 1,439.5 | 2.13× faster |
| ceil | 3 elements | 195.3 | 91.5 | 2.13× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,974.9 | 2,328.3 | 2.14× faster |
| greater equal | 3 elements | 219.3 | 102.5 | 2.14× faster |
| equal | 3 elements | 213.1 | 99.4 | 2.14× faster |
| size | 3 elements | 168.8 | 78.6 | 2.15× faster |
| integer greater equal | 3 elements, int64 | 227.1 | 105.7 | 2.15× faster |
| 2D vector component-wise division | pre-existing rows | 221.5 | 103.0 | 2.15× faster |
| bitwise xor | 3 elements | 203.7 | 94.7 | 2.15× faster |
| logical and | 3 elements | 217.2 | 100.9 | 2.15× faster |
| integer pow | 3 elements, int64 | 213.8 | 99.3 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.0 | 1,247.0 | 2.15× faster |
| Output reuse: add | 8 × 3, float64 | 407.9 | 189.0 | 2.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 407.9 | 189.0 | 2.16× faster |
| arccos | 3 elements | 189.6 | 87.8 | 2.16× faster |
| Output reuse: power | 8 × 3, float64 | 537.3 | 248.8 | 2.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,591.0 | 1,199.5 | 2.16× faster |
| bitwise or | 3 elements | 210.5 | 97.4 | 2.16× faster |
| bitwise and | 3 elements | 207.5 | 96.0 | 2.16× faster |
| minimum | 3 elements | 218.3 | 100.9 | 2.16× faster |
| integer less | 3 elements, int64 | 224.8 | 103.9 | 2.16× faster |
| cos | 3 elements | 192.8 | 89.1 | 2.16× faster |
| floor | 3 elements | 180.5 | 83.4 | 2.16× faster |
| bitwise invert | 3 elements | 178.8 | 82.6 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,495.0 | 1,152.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,495.0 | 1,152.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,495.5 | 1,152.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,509.0 | 1,158.0 | 2.17× faster |
| Output reuse: subtract | 8 × 3, float64 | 388.1 | 179.1 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,495.0 | 1,151.0 | 2.17× faster |
| integer operator.negative | 1,024 elements, int64 | 352.0 | 162.2 | 2.17× faster |
| not equal | 3 elements | 214.4 | 98.7 | 2.17× faster |
| sin | 3 elements | 195.8 | 89.8 | 2.18× faster |
| 3D vector component-wise division | pre-existing rows | 227.7 | 104.3 | 2.18× faster |
| integer greater | 3 elements, int64 | 225.2 | 103.1 | 2.18× faster |
| isscalar | 1,024 elements | 459.0 | 210.1 | 2.18× faster |
| Output reuse: hypot | 8 × 3, float64 | 467.6 | 213.9 | 2.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,358.5 | 1,535.0 | 2.19× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,194.0 | 5,115.0 | 2.19× faster |
| operator.right shift | 1,024 elements | 568.7 | 259.7 | 2.19× faster |
| integer not equal | 3 elements, int64 | 227.1 | 103.7 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,885.0 | 4,511.0 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,996.0 | 5,470.0 | 2.19× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,353.2 | 616.9 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,263.0 | 1,487.5 | 2.19× faster |
| greater | 3 elements | 217.0 | 98.9 | 2.19× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 27,449.1 | 12,496.6 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,111.0 | 960.0 | 2.20× faster |
| Arguments: reshape copy | 8 × 3, float64 | 711.4 | 323.4 | 2.20× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,313.3 | 597.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,445.0 | 3,838.5 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,111.0 | 959.5 | 2.20× faster |
| less | 3 elements | 218.7 | 99.4 | 2.20× faster |
| less equal | 3 elements | 217.4 | 98.8 | 2.20× faster |
| integer power | 3 elements, int64 | 213.9 | 97.2 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,111.0 | 959.0 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,932.5 | 4,510.0 | 2.20× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,537.0 | 2,965.1 | 2.20× faster |
| integer operator.add | 1,024 elements, int64 | 468.7 | 212.5 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 17,563.0 | 7,961.0 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,172.5 | 4,607.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,031.0 | 1,823.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,975.0 | 1,344.0 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 5,950.0 | 2,687.0 | 2.21× faster |
| integer remainder | 3 elements, int64 | 220.8 | 99.7 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,975.0 | 1,343.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,975.0 | 1,343.0 | 2.22× faster |
| tan | 1,024 elements | 3,844.4 | 1,731.2 | 2.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 398.0 | 179.1 | 2.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,920.0 | 863.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,349.0 | 3,743.0 | 2.23× faster |
| integer mod | 3 elements, int64 | 221.5 | 99.2 | 2.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,823.0 | 815.5 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,667.0 | 1,640.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,157.0 | 3,646.0 | 2.24× faster |
| bitwise not | 3 elements | 187.5 | 83.8 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 907.0 | 405.3 | 2.24× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,420.0 | 5,086.0 | 2.25× faster |
| invert | 3 elements | 187.5 | 83.5 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,727.0 | 768.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,727.0 | 768.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,727.0 | 768.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,727.0 | 768.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,727.0 | 768.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,727.0 | 768.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,591.0 | 1,152.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,023.0 | 1,344.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,455.0 | 1,536.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,727.5 | 768.0 | 2.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,728.0 | 768.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,728.0 | 768.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,728.0 | 768.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,728.0 | 768.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,737.0 | 772.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,737.0 | 772.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,737.0 | 772.0 | 2.25× faster |
| integer operator.positive | 1,024 elements, int64 | 403.4 | 178.8 | 2.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,115.0 | 7,140.5 | 2.26× faster |
| sign | 3 elements | 193.8 | 85.8 | 2.26× faster |
| integer positive | 3 elements, int64 | 203.3 | 90.0 | 2.26× faster |
| integer minimum | 3 elements, int64 | 217.0 | 95.9 | 2.26× faster |
| Arguments: tobytes order | 512 × 3, float64 | 721.4 | 318.4 | 2.27× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 676.6 | 298.5 | 2.27× faster |
| positive | 3 elements | 191.8 | 84.6 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,061.5 | 3,551.0 | 2.27× faster |
| Output reuse: fmax | 8 × 3, float64 | 417.9 | 184.0 | 2.27× faster |
| integer multiply | 3 elements, int64 | 217.4 | 95.7 | 2.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,399.5 | 1,056.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,413.0 | 1,061.0 | 2.27× faster |
| vstack | 1,024 elements | 1,380.4 | 606.8 | 2.27× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.0 | 179.1 | 2.28× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,071.0 | 1,344.0 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,071.0 | 1,344.0 | 2.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,071.0 | 1,344.0 | 2.28× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,422.8 | 621.8 | 2.29× faster |
| integer negative | 3 elements, int64 | 206.1 | 90.0 | 2.29× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,447.5 | 2,805.9 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,207.0 | 960.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,207.0 | 960.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,207.0 | 959.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,207.0 | 959.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,207.0 | 959.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,207.0 | 959.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,207.0 | 959.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,207.5 | 959.0 | 2.30× faster |
| integer absolute | 3 elements, int64 | 200.5 | 87.0 | 2.30× faster |
| operator.floordiv | 3 elements | 221.8 | 96.2 | 2.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 868.5 | 376.3 | 2.31× faster |
| integer abs | 3 elements, int64 | 201.6 | 87.3 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,775.0 | 768.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,551.0 | 1,536.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,551.0 | 1,536.0 | 2.31× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,775.5 | 768.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,775.5 | 768.0 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,785.0 | 772.0 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 236.6 | 102.1 | 2.32× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,362.8 | 4,039.6 | 2.32× faster |
| integer maximum | 3 elements, int64 | 223.1 | 96.2 | 2.32× faster |
| integer operator.less | 3 elements, int64 | 242.7 | 104.4 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,030.0 | 1,728.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,358.5 | 1,440.0 | 2.33× faster |
| result type | 3 elements | 145.8 | 62.5 | 2.33× faster |
| integer subtract | 3 elements, int64 | 213.9 | 91.5 | 2.34× faster |
| result type | 1,024 elements | 145.2 | 62.1 | 2.34× faster |
| integer add | 3 elements, int64 | 215.6 | 92.2 | 2.34× faster |
| column stack | 3 elements | 975.2 | 416.7 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,183.0 | 2,207.0 | 2.35× faster |
| bitwise not | 1,024 elements | 381.1 | 162.2 | 2.35× faster |
| bitwise invert | 1,024 elements | 377.3 | 160.5 | 2.35× faster |
| integer less equal | 3 elements, int64 | 228.0 | 96.9 | 2.35× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,919.0 | 815.5 | 2.35× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,919.0 | 815.5 | 2.35× faster |
| Output reuse: greater equal | 8 × 3, float64 | 398.0 | 169.1 | 2.35× faster |
| operator.right shift | 3 elements | 232.8 | 98.8 | 2.36× faster |
| Output reuse: round | 8 × 3, float64 | 656.7 | 278.6 | 2.36× faster |
| operator.xor | 3 elements | 225.4 | 95.6 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,166.5 | 1,343.0 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,492.3 | 2,328.3 | 2.36× faster |
| copysign | 1,024 elements | 659.1 | 279.3 | 2.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,495.0 | 1,056.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,495.0 | 1,056.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,495.0 | 1,056.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,495.0 | 1,056.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,495.0 | 1,056.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,495.0 | 1,056.0 | 2.36× faster |
| invert | 1,024 elements | 384.7 | 162.7 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,509.0 | 1,061.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,495.0 | 1,055.0 | 2.36× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,510.0 | 5,693.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,823.0 | 768.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,823.0 | 768.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,823.0 | 768.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,823.0 | 768.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,823.0 | 768.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,823.0 | 768.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,823.0 | 768.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,823.0 | 768.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,823.0 | 768.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,823.5 | 768.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,823.5 | 768.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,823.5 | 768.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,823.5 | 768.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,823.5 | 768.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,823.5 | 768.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,823.5 | 768.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,823.5 | 768.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,823.5 | 768.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,833.0 | 772.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,833.0 | 772.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,824.0 | 768.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,824.0 | 768.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,824.0 | 768.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,824.0 | 768.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,824.0 | 768.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,824.0 | 768.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,824.0 | 768.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,824.0 | 768.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,824.0 | 768.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,823.0 | 767.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,823.0 | 767.5 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,823.0 | 767.5 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,824.0 | 767.5 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,823.0 | 767.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,823.0 | 767.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,823.0 | 767.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,824.1 | 767.0 | 2.38× faster |
| Output reuse: not equal | 8 × 3, float64 | 402.9 | 169.2 | 2.38× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,114.4 | 467.6 | 2.38× faster |
| integer operator.greater | 3 elements, int64 | 235.0 | 98.6 | 2.38× faster |
| arccos | 1,024 elements | 4,165.4 | 1,745.4 | 2.39× faster |
| integer operator.less equal | 3 elements, int64 | 237.9 | 99.6 | 2.39× faster |
| integer operator.equal | 3 elements, int64 | 238.5 | 99.8 | 2.39× faster |
| negative | 3 elements | 190.2 | 79.5 | 2.39× faster |
| integer operator.not equal | 3 elements, int64 | 238.3 | 99.6 | 2.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 18,720.0 | 7,817.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,885.0 | 4,126.0 | 2.40× faster |
| integer operator.bitwise and | 3 elements, int64 | 244.2 | 101.9 | 2.40× faster |
| integer operator.greater equal | 3 elements, int64 | 237.9 | 99.2 | 2.40× faster |
| integer operator.bitwise or | 3 elements, int64 | 246.4 | 102.7 | 2.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,364.0 | 4,319.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,062.0 | 3,359.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,062.0 | 3,359.0 | 2.40× faster |
| integer positive | 1,024 elements, int64 | 406.3 | 169.2 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 195.8 | 81.3 | 2.41× faster |
| unravel index | 3 elements | 434.3 | 180.3 | 2.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,698.4 | 704.5 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,935.0 | 1,632.0 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 196.8 | 81.6 | 2.41× faster |
| Output reuse: equal | 8 × 3, float64 | 407.9 | 169.1 | 2.41× faster |
| Output reuse: greater | 8 × 3, float64 | 407.9 | 169.1 | 2.41× faster |
| operator.left shift | 3 elements | 235.2 | 97.2 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 915.4 | 378.1 | 2.42× faster |
| random.randint | 3 elements | 2,309.6 | 952.3 | 2.43× faster |
| sqrt | 3 elements | 182.6 | 75.2 | 2.43× faster |
| integer operator.remainder | 3 elements, int64 | 240.2 | 98.7 | 2.43× faster |
| Arguments: reshape copy | 512 × 3, float64 | 920.4 | 378.1 | 2.43× faster |
| Array method: max | 3 elements | 304.3 | 124.9 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,871.5 | 768.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,871.5 | 768.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,871.5 | 768.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,871.5 | 768.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,871.5 | 768.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,871.5 | 768.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,871.5 | 768.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,871.5 | 768.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,871.5 | 768.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,871.5 | 768.0 | 2.44× faster |
| integer absolute | 1,024 elements, int64 | 410.6 | 168.4 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,871.5 | 767.5 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,871.5 | 767.5 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 412.9 | 169.2 | 2.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.9 | 169.1 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,026.5 | 829.9 | 2.44× faster |
| integer operator.invert | 1,024 elements, int64 | 398.8 | 163.3 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,445.0 | 3,455.0 | 2.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,377.9 | 1,786.0 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,591.0 | 1,056.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,365.0 | 4,223.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,183.0 | 2,111.5 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,364.0 | 4,222.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,591.0 | 1,055.0 | 2.46× faster |
| absolute | 3 elements | 182.1 | 74.1 | 2.46× faster |
| integer abs | 1,024 elements, int64 | 413.8 | 167.8 | 2.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,551.0 | 1,439.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,031.0 | 1,631.0 | 2.47× faster |
| array equiv | 1,024 elements | 1,082.2 | 435.6 | 2.48× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 936.0 | 376.4 | 2.49× faster |
| diag | 32 elements | 824.9 | 331.0 | 2.49× faster |
| repeat | 1,024 elements | 1,600.4 | 641.2 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 209.0 | 83.7 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,919.0 | 768.1 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,919.0 | 768.1 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,919.0 | 768.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,919.0 | 768.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,919.0 | 768.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,919.0 | 768.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,919.0 | 768.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,919.0 | 768.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,919.0 | 768.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,919.0 | 768.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,919.0 | 768.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,919.0 | 768.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,919.0 | 768.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,919.0 | 768.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,919.0 | 768.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,919.0 | 768.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,919.0 | 768.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,919.0 | 768.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,919.0 | 768.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,919.0 | 768.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,919.0 | 768.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 8,637.0 | 3,455.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,920.0 | 768.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 960.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,930.0 | 772.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,930.0 | 772.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,930.0 | 772.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,930.0 | 772.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,919.0 | 767.5 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,919.0 | 767.5 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,919.0 | 767.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,919.0 | 767.5 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,919.0 | 767.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,919.5 | 767.5 | 2.50× faster |
| nonzero | 3 elements | 357.4 | 142.9 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,920.0 | 767.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,919.0 | 767.0 | 2.50× faster |
| around.decimals | 3 elements | 1,331.9 | 531.9 | 2.50× faster |
| log10 | 1,024 elements | 4,664.4 | 1,862.3 | 2.50× faster |
| shape | 1,024 elements | 155.8 | 62.2 | 2.50× faster |
| integer operator.positive | 3 elements, int64 | 209.0 | 83.4 | 2.51× faster |
| searchsorted | 1,024 elements | 7,986.2 | 3,183.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,124.5 | 4,031.0 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 8,925.0 | 3,551.0 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 8,925.0 | 3,551.0 | 2.51× faster |
| Array method: min | 3 elements | 315.6 | 125.5 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,172.0 | 4,030.5 | 2.52× faster |
| Output reuse: cos | 512 × 3, float64 | 5,203.8 | 2,059.6 | 2.53× faster |
| abs | 3 elements | 182.3 | 72.1 | 2.53× faster |
| integer operator.absolute | 1,024 elements, int64 | 399.9 | 157.9 | 2.53× faster |
| integer operator.multiply | 3 elements, int64 | 248.0 | 97.9 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 212.6 | 83.9 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 213.1 | 84.0 | 2.54× faster |
| integer operator.subtract | 3 elements, int64 | 247.4 | 97.3 | 2.54× faster |
| integer operator.invert | 3 elements, int64 | 211.3 | 83.1 | 2.54× faster |
| round.decimals | 3 elements | 1,367.2 | 536.9 | 2.55× faster |
| vstack | 3 elements | 1,070.8 | 418.7 | 2.56× faster |
| integer operator.add | 3 elements, int64 | 248.1 | 96.9 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,967.5 | 768.0 | 2.56× faster |
| bool | scalar 1,024 | 158.3 | 61.7 | 2.57× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,637.0 | 3,359.0 | 2.57× faster |
| Array method: prod | 3 elements | 394.5 | 153.4 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,455.0 | 1,343.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,455.0 | 1,343.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,727.5 | 671.0 | 2.57× faster |
| bool | scalar 3 | 157.8 | 61.2 | 2.58× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,621.2 | 627.2 | 2.58× faster |
| reshape | 1,024 elements | 431.6 | 166.8 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 3,401.6 | 1,312.4 | 2.59× faster |
| full | 1,024 elements | 612.3 | 236.0 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,495.0 | 960.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,495.0 | 960.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,495.0 | 960.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,495.0 | 960.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,495.0 | 960.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,495.0 | 959.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,495.0 | 959.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,495.0 | 959.0 | 2.60× faster |
| Output reuse: positive | 512 × 3, float64 | 726.3 | 278.6 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,278.5 | 2,015.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,015.0 | 768.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,015.0 | 768.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,015.0 | 768.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,027.0 | 772.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,551.0 | 1,343.5 | 2.64× faster |
| unravel index | 1,024 elements | 1,675.0 | 632.6 | 2.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,543.0 | 959.5 | 2.65× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 241.1 | 90.6 | 2.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,142.0 | 2,303.5 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,284.0 | 4,606.0 | 2.67× faster |
| Arguments: unique equal nan | 512 elements | 5,959.9 | 2,228.8 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,846.5 | 1,061.0 | 2.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,814.1 | 675.5 | 2.69× faster |
| transpose | 1 × 3 | 275.3 | 102.5 | 2.69× faster |
| sinh | 1,024 elements | 5,483.3 | 2,037.0 | 2.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,819.0 | 675.5 | 2.69× faster |
| cos | 1,024 elements | 3,810.7 | 1,414.7 | 2.69× faster |
| sin out | 512 elements | 1,872.1 | 694.8 | 2.69× faster |
| 2D vector negation | pre-existing rows | 215.3 | 79.8 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,182.0 | 1,920.0 | 2.70× faster |
| 3D vector negation | pre-existing rows | 216.4 | 80.0 | 2.71× faster |
| Array method: any | 3 elements | 610.6 | 225.6 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,833.0 | 676.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,823.0 | 672.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,823.0 | 672.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,823.0 | 672.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,823.0 | 672.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,823.0 | 672.0 | 2.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,646.5 | 1,344.0 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,288.2 | 3,054.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,823.5 | 672.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,823.5 | 672.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,824.0 | 672.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,824.0 | 672.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,824.0 | 672.0 | 2.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,647.0 | 1,343.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,173.0 | 3,742.5 | 2.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,548.8 | 569.3 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,879.0 | 1,056.0 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 4,994.8 | 1,830.8 | 2.73× faster |
| diag | 3 elements | 674.0 | 246.9 | 2.73× faster |
| array equal | 1,024 elements | 971.7 | 355.9 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,529.5 | 559.7 | 2.73× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,855.6 | 676.6 | 2.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,064.6 | 388.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,556.0 | 3,839.0 | 2.75× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,860.7 | 676.5 | 2.75× faster |
| transpose | 16 × 64 | 267.3 | 97.1 | 2.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,397.8 | 1,233.8 | 2.75× faster |
| Output reuse: sum | 512 × 3, float64 | 4,064.5 | 1,472.6 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,077.0 | 3,647.0 | 2.76× faster |
| eye | 2 × 2 | 638.7 | 231.0 | 2.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,901.0 | 685.1 | 2.77× faster |
| arctan2 | 1,024 elements | 6,970.7 | 2,509.3 | 2.78× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,373.0 | 1,213.9 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,412.0 | 868.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,871.5 | 672.0 | 2.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,743.0 | 1,343.5 | 2.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,743.0 | 1,343.0 | 2.79× faster |
| sin | 1,024 elements | 3,843.2 | 1,378.4 | 2.79× faster |
| Arguments: index tuple | 8 × 3, float64 | 915.4 | 328.3 | 2.79× faster |
| eye | 32 × 32 | 879.1 | 314.1 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,067.0 | 5,374.5 | 2.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 4,921.5 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,380.0 | 4,414.0 | 2.80× faster |
| full like | 1,024 elements | 721.8 | 256.9 | 2.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,975.0 | 1,056.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,975.0 | 1,056.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,975.0 | 1,056.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,975.0 | 1,056.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,975.0 | 1,056.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,975.0 | 1,056.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,975.0 | 1,055.5 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,975.0 | 1,055.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,975.0 | 1,055.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,975.0 | 1,055.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,975.0 | 1,055.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,975.0 | 1,055.0 | 2.82× faster |
| array equiv | 3 elements | 886.1 | 313.6 | 2.83× faster |
| Arguments: index range | 8 × 3, float64 | 1,268.7 | 447.8 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,551.0 | 1,247.5 | 2.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,881.7 | 661.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,572.0 | 4,414.0 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,860.0 | 4,510.5 | 2.85× faster |
| count nonzero | 3 elements | 190.2 | 66.7 | 2.85× faster |
| Arguments: index range | 512 × 3, float64 | 15,357.6 | 5,382.8 | 2.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,919.0 | 672.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,919.0 | 672.0 | 2.86× faster |
| Array protocol: reversed | 1,024 int64 elements | 18,868.1 | 6,592.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,023.0 | 1,056.0 | 2.86× faster |
| Output reuse: stack | 8 × 3, float64 | 1,452.6 | 507.4 | 2.86× faster |
| Arguments: full like shape | 8 × 3, float64 | 771.1 | 268.6 | 2.87× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 716.3 | 248.7 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,910.0 | 2,399.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,509.0 | 869.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,495.0 | 864.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,669.5 | 2,304.0 | 2.89× faster |
| reshape | 3 elements | 434.1 | 149.8 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,783.0 | 960.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,566.0 | 1,919.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,566.0 | 1,919.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,799.0 | 965.0 | 2.90× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,343.3 | 462.7 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,854.0 | 2,015.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,070.0 | 1,056.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,071.0 | 1,056.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,071.0 | 1,056.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,071.0 | 1,055.5 | 2.91× faster |
| ones | 1,024 elements | 664.7 | 228.4 | 2.91× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,452.6 | 1,184.0 | 2.92× faster |
| sort | 3 elements, non-monotonic | 491.1 | 168.4 | 2.92× faster |
| Arguments: interp period | 512 elements | 8,049.4 | 2,756.1 | 2.92× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 756.2 | 258.7 | 2.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,529.3 | 522.7 | 2.93× faster |
| outer | 1,024 elements | 5,760.6 | 1,963.8 | 2.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,374.0 | 1,823.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,662.0 | 1,919.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,950.0 | 2,016.0 | 2.95× faster |
| Output reuse: clip | 8 × 3, float64 | 1,233.8 | 417.9 | 2.95× faster |
| Array protocol: iter | 1,024 int64 elements | 19,139.6 | 6,439.3 | 2.97× faster |
| nanmin | 1,024 elements, finite/NaN | 1,552.2 | 521.7 | 2.98× faster |
| Arguments: searchsorted right | 8 elements | 651.7 | 218.9 | 2.98× faster |
| int64 | scalar 3 | 181.2 | 60.7 | 2.99× faster |
| array equal | 3 elements | 721.8 | 241.4 | 2.99× faster |
| trace | 32 × 32 | 641.7 | 214.6 | 2.99× faster |
| diff | 1,024 elements | 1,422.7 | 474.9 | 3.00× faster |
| integer operator.absolute | 3 elements, int64 | 232.6 | 77.6 | 3.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,742.5 | 1,248.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,879.0 | 960.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,167.0 | 1,056.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,167.0 | 1,056.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,031.0 | 1,344.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 537.3 | 179.1 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,316.0 | 772.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,879.0 | 959.5 | 3.00× faster |
| moveaxis | 16 × 64 | 2,003.2 | 666.6 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,067.0 | 4,990.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,764.0 | 4,223.0 | 3.02× faster |
| Arguments: ones like shape | 8 × 3, float64 | 786.0 | 258.7 | 3.04× faster |
| stack | 1,024 elements | 1,562.1 | 514.1 | 3.04× faster |
| int64 | scalar 1,024 | 184.7 | 60.7 | 3.04× faster |
| intp | scalar 3 | 183.2 | 60.2 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,571.5 | 4,126.0 | 3.05× faster |
| divmod | 3 elements | 469.5 | 154.0 | 3.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,854.0 | 1,920.0 | 3.05× faster |
| fliplr | 1,024 elements | 273.8 | 89.6 | 3.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,838.0 | 1,248.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,389.0 | 2,399.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,551.0 | 1,152.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,326.5 | 1,728.0 | 3.08× faster |
| Array method: sum | 1,024 elements | 473.4 | 153.4 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,263.0 | 1,056.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,526.0 | 2,112.0 | 3.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,238.0 | 2,015.5 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,238.0 | 2,015.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,975.0 | 960.0 | 3.10× faster |
| Array protocol: iter | 3 int64 elements | 363.6 | 117.2 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,662.0 | 1,823.5 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,662.0 | 1,823.5 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,662.0 | 1,823.0 | 3.11× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,144.2 | 368.2 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,374.5 | 1,728.0 | 3.11× faster |
| matmul | 3 elements | 378.6 | 121.5 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,572.0 | 4,031.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,399.0 | 768.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,399.0 | 768.0 | 3.12× faster |
| isneginf | 1,024 elements | 937.9 | 300.2 | 3.12× faster |
| fliplr | 3 elements | 280.3 | 89.6 | 3.13× faster |
| trace | 1 × 3 | 643.7 | 205.6 | 3.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,544.0 | 492.2 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,111.0 | 672.0 | 3.14× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,061.4 | 337.7 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,758.0 | 1,823.0 | 3.16× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,164.1 | 368.2 | 3.16× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,785.8 | 1,512.3 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,646.5 | 1,152.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,238.0 | 1,967.5 | 3.17× faster |
| all | 1,024 elements | 1,301.6 | 409.2 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,359.0 | 1,056.0 | 3.18× faster |
| frombuffer.offset | 3 elements | 353.1 | 110.6 | 3.19× faster |
| shape | 3 elements | 195.6 | 61.2 | 3.20× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 318.8 | 99.7 | 3.20× faster |
| argmax | 1,024 elements | 887.1 | 277.3 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,375.0 | 1,679.0 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 354.1 | 110.6 | 3.20× faster |
| positive | 1,024 elements | 516.6 | 161.1 | 3.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,898.0 | 5,566.0 | 3.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,184.1 | 368.1 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,783.0 | 864.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,783.0 | 864.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,783.0 | 864.0 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,799.0 | 868.0 | 3.22× faster |
| flatnonzero | 3 elements | 627.7 | 194.6 | 3.23× faster |
| broadcast arrays | 3 elements | 776.1 | 240.4 | 3.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,045.5 | 1,871.5 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,278.0 | 1,631.0 | 3.24× faster |
| Output reuse: std | 512 × 3, float64 | 13,392.4 | 4,129.2 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,614.5 | 1,728.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 14,727.1 | 4,509.5 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,455.0 | 1,055.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,142.0 | 1,871.5 | 3.28× faster |
| broadcast arrays | 1,024 elements | 789.5 | 240.4 | 3.28× faster |
| Arguments: index tuple | 512 × 3, float64 | 915.4 | 278.6 | 3.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,208.4 | 4,019.7 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 2,730.9 | 829.9 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,374.0 | 1,631.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,167.0 | 960.0 | 3.30× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,119.4 | 338.3 | 3.31× faster |
| take | 3 elements | 575.8 | 173.8 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,046.0 | 1,824.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,046.0 | 1,824.0 | 3.31× faster |
| intp | scalar 1,024 | 203.6 | 61.2 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,879.0 | 864.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,879.0 | 863.5 | 3.33× faster |
| Arguments: searchsorted right | 512 elements | 696.5 | 208.9 | 3.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,417.3 | 4,009.7 | 3.35× faster |
| Array method: any | 1,024 elements | 752.1 | 224.1 | 3.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,717.7 | 511.5 | 3.36× faster |
| cumprod | 1,024 elements | 3,702.7 | 1,099.0 | 3.37× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,626.0 | 482.5 | 3.37× faster |
| random.rand | 3 elements | 376.6 | 111.6 | 3.37× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,406.5 | 1,007.5 | 3.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,794.9 | 530.8 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,263.0 | 960.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,263.0 | 960.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,263.0 | 960.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,263.0 | 960.0 | 3.40× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,510.2 | 443.9 | 3.40× faster |
| moveaxis | 1 × 3 | 1,748.8 | 509.7 | 3.43× faster |
| Output reuse: mean | 512 × 3, float64 | 5,054.5 | 1,472.6 | 3.43× faster |
| diff | 3 elements | 1,154.4 | 336.0 | 3.44× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 441.7 | 127.2 | 3.47× faster |
| Array method: sum | 3 elements | 322.0 | 92.7 | 3.47× faster |
| 2D vector addition | indexed row, tuple as right operand | 442.0 | 126.9 | 3.48× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,717.7 | 492.2 | 3.49× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,358.0 | 960.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,359.0 | 960.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,359.0 | 960.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,359.0 | 960.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,359.0 | 960.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,359.0 | 960.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,359.0 | 960.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,519.8 | 434.3 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 696.5 | 199.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 696.5 | 199.0 | 3.50× faster |
| stack | 3 elements | 1,143.5 | 324.7 | 3.52× faster |
| identity | 32 × 32 | 1,184.3 | 334.5 | 3.54× faster |
| Output reuse: radians | 512 × 3, float64 | 1,452.7 | 407.9 | 3.56× faster |
| 2D vector addition | indexed row, tuple as left operand | 459.2 | 128.8 | 3.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,399.0 | 672.0 | 3.57× faster |
| ravel multi index | 3 elements | 526.5 | 147.4 | 3.57× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,572.1 | 437.8 | 3.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,457.1 | 405.3 | 3.60× faster |
| rollaxis | 16 × 64 | 501.8 | 139.4 | 3.60× faster |
| Array method: copy | 3 elements | 351.3 | 97.5 | 3.60× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,830.7 | 507.4 | 3.61× faster |
| nonzero | 1,024 elements | 1,974.8 | 546.1 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 461.8 | 127.5 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 460.1 | 126.8 | 3.63× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 380.9 | 104.9 | 3.63× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,432.7 | 945.2 | 3.63× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 457.6 | 125.8 | 3.64× faster |
| meshgrid | two 32-element vectors | 6,673.0 | 1,829.9 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 472.5 | 129.3 | 3.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,167.0 | 864.0 | 3.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,167.0 | 864.0 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 7,430.0 | 2,026.5 | 3.67× faster |
| integer operator.matmul | 3 elements, int64 | 400.3 | 109.1 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 472.1 | 128.5 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,884.5 | 2,687.5 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,885.0 | 2,687.0 | 3.68× faster |
| 3D vector addition | indexed row, tuple as right operand | 470.7 | 127.9 | 3.68× faster |
| 2D vector addition | existing row, tuple as right operand | 364.2 | 98.9 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 456.0 | 123.6 | 3.69× faster |
| linspace: dtype=int64 | 512 samples | 3,348.5 | 907.1 | 3.69× faster |
| vecdot | 3 elements | 347.5 | 94.1 | 3.69× faster |
| Arguments: std correction | 512 × 3, float64 | 14,775.4 | 3,989.9 | 3.70× faster |
| ones like | 1,024 elements | 886.6 | 239.4 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 475.0 | 128.0 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,981.0 | 2,687.0 | 3.71× faster |
| flatnonzero | 1,024 elements | 2,240.6 | 602.8 | 3.72× faster |
| 3D vector addition | indexed row, tuple as left operand | 483.8 | 130.1 | 3.72× faster |
| broadcast shapes | 1,024 elements | 756.2 | 203.1 | 3.72× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,412.4 | 646.6 | 3.73× faster |
| distance | 1,024 elements | 1,449.0 | 388.3 | 3.73× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,765.9 | 472.8 | 3.73× faster |
| broadcast shapes | 3 elements | 760.1 | 203.1 | 3.74× faster |
| where | 3 elements | 424.5 | 113.3 | 3.75× faster |
| identity | 2 × 2 | 940.4 | 250.4 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 479.1 | 127.5 | 3.76× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,039.6 | 1,074.6 | 3.76× faster |
| rollaxis | 1 × 3 | 502.3 | 133.4 | 3.77× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,049.6 | 1,074.6 | 3.77× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,273.8 | 337.7 | 3.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,281.0 | 868.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,172.5 | 2,687.0 | 3.79× faster |
| radians | 1,024 elements | 990.5 | 260.8 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,392.9 | 1,154.2 | 3.81× faster |
| linspace: retstep=True | 512 samples | 2,576.5 | 675.5 | 3.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,402.8 | 1,154.2 | 3.81× faster |
| ix  | 1,024 elements | 1,480.2 | 387.9 | 3.82× faster |
| linspace: dtype=bool | 512 samples | 2,986.6 | 781.7 | 3.82× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,293.4 | 338.3 | 3.82× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 475.7 | 124.2 | 3.83× faster |
| 3D vector addition | existing row, tuple as right operand | 384.0 | 99.8 | 3.85× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,676.2 | 1,980.0 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,358.0 | 864.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,358.0 | 864.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,359.0 | 864.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,359.0 | 863.5 | 3.89× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 365.3 | 93.9 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as left operand | 374.5 | 96.2 | 3.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,742.5 | 960.0 | 3.90× faster |
| zeros like: dtype=bool | 8 elements | 680.3 | 173.7 | 3.92× faster |
| isposinf | 1,024 elements | 1,178.3 | 300.2 | 3.93× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,486.0 | 376.4 | 3.95× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,179.0 | 298.5 | 3.95× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,194.0 | 298.5 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 401.5 | 100.3 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 511.3 | 127.7 | 4.00× faster |
| 2D vector addition | existing row, tuple as left operand | 386.6 | 95.8 | 4.04× faster |
| ix  | 3 elements | 1,485.0 | 366.8 | 4.05× faster |
| Array method: all | 3 elements | 534.1 | 131.4 | 4.06× faster |
| hstack | 1,024 elements | 1,234.2 | 303.0 | 4.07× faster |
| deg2rad | 1,024 elements | 1,003.1 | 245.1 | 4.09× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,079.5 | 507.5 | 4.10× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,428.2 | 347.4 | 4.11× faster |
| 2D vector dot product | pre-existing rows | 313.7 | 76.1 | 4.12× faster |
| expand dims | 1,024 elements | 1,186.8 | 287.7 | 4.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 403.5 | 97.7 | 4.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,783.0 | 671.0 | 4.15× faster |
| Output reuse: var | 512 × 3, float64 | 12,422.2 | 2,989.8 | 4.15× faster |
| 3D vector dot product | pre-existing rows | 315.4 | 75.7 | 4.17× faster |
| Output reuse: amax | 512 × 3, float64 | 7,223.5 | 1,731.2 | 4.17× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,159.1 | 517.4 | 4.17× faster |
| zeros like: dtype=int | 8 elements | 685.1 | 164.1 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 397.3 | 95.1 | 4.18× faster |
| ptp | 1,024 elements | 1,576.5 | 377.3 | 4.18× faster |
| full | 3 elements | 404.2 | 96.6 | 4.18× faster |
| where | 1,024 elements | 941.9 | 224.9 | 4.19× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,901.1 | 453.5 | 4.19× faster |
| broadcast to | 1,024 elements | 1,370.4 | 326.6 | 4.20× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,462.6 | 348.2 | 4.20× faster |
| broadcast to | 3 elements | 1,363.5 | 323.6 | 4.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,831.0 | 671.5 | 4.22× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 5,969.9 | 1,412.9 | 4.23× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,432.7 | 810.9 | 4.23× faster |
| zeros like: dtype=float | 8 elements | 694.7 | 164.0 | 4.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,356.5 | 2,207.0 | 4.24× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,442.7 | 338.3 | 4.26× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,104.5 | 258.7 | 4.27× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,859.1 | 6,508.8 | 4.28× faster |
| integer divide | 3 elements, int64 | 480.0 | 112.0 | 4.29× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,317.8 | 2,870.6 | 4.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 370.5 | 85.8 | 4.32× faster |
| operator.matmul | 3 elements | 371.9 | 86.1 | 4.32× faster |
| full like | 3 elements | 524.2 | 121.0 | 4.33× faster |
| 3D vector addition | existing row, tuple as left operand | 419.7 | 96.8 | 4.34× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,740.5 | 632.0 | 4.34× faster |
| integer true divide | 3 elements, int64 | 488.2 | 112.5 | 4.34× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,517.4 | 348.3 | 4.36× faster |
| array split | 1,024 elements | 3,749.4 | 857.7 | 4.37× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 373.6 | 85.4 | 4.37× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,798.4 | 636.9 | 4.39× faster |
| expand dims | 3 elements | 1,270.9 | 289.2 | 4.39× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,537.2 | 348.3 | 4.41× faster |
| unique: return index | 512 elements | 7,121.6 | 1,611.5 | 4.42× faster |
| around | 1,024 elements | 766.0 | 173.3 | 4.42× faster |
| linspace: endpoint=False | 512 samples | 2,412.5 | 545.2 | 4.42× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,029.2 | 2,940.2 | 4.43× faster |
| Output reuse: prod | 512 × 3, float64 | 3,706.3 | 835.8 | 4.43× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,405.0 | 2,111.0 | 4.46× faster |
| 2D vector subtraction | existing row, tuple as right operand | 377.2 | 84.6 | 4.46× faster |
| zeros like: dtype=bool | 512 elements | 733.4 | 164.1 | 4.47× faster |
| cumsum | 1,024 elements | 3,827.6 | 856.2 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 295.8 | 66.1 | 4.48× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,515.0 | 337.7 | 4.49× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,547.1 | 567.2 | 4.49× faster |
| interp | 3 elements | 463.7 | 102.6 | 4.52× faster |
| Output reuse: isneginf | 8 × 3, float64 | 766.1 | 169.1 | 4.53× faster |
| array split | 3 elements | 3,277.5 | 722.3 | 4.54× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 878.1 | 193.0 | 4.55× faster |
| split | 1,024 elements | 4,162.1 | 914.0 | 4.55× faster |
| zeros like: dtype=int | 512 elements | 839.5 | 183.3 | 4.58× faster |
| zeros like: dtype=float | 512 elements | 839.5 | 183.3 | 4.58× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 26,397.2 | 5,751.3 | 4.59× faster |
| integer operator.true divide | 3 elements, int64 | 510.3 | 110.9 | 4.60× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,442.6 | 965.1 | 4.60× faster |
| clip | 1,024 elements | 1,439.5 | 312.6 | 4.60× faster |
| repeat | 3 elements | 541.1 | 117.5 | 4.61× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 400.7 | 86.9 | 4.61× faster |
| Output reuse: logical xor | 8 × 3, float64 | 895.4 | 194.0 | 4.62× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 399.4 | 86.0 | 4.64× faster |
| meshgrid | two 3-element vectors | 6,186.2 | 1,329.1 | 4.65× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,223.8 | 900.4 | 4.69× faster |
| round | 1,024 elements | 750.7 | 159.8 | 4.70× faster |
| dot | 1,024 elements | 664.1 | 141.1 | 4.71× faster |
| dot | 3 elements | 311.7 | 66.1 | 4.72× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 23,188.6 | 4,906.9 | 4.73× faster |
| argwhere | 1,024 elements | 2,908.9 | 614.0 | 4.74× faster |
| linalg.norm | 1,024 elements | 2,822.8 | 593.8 | 4.75× faster |
| array | 1,024 elements | 16,327.5 | 3,433.6 | 4.76× faster |
| split | 3 elements | 3,800.7 | 798.5 | 4.76× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 23,454.0 | 4,921.4 | 4.77× faster |
| degrees | 1,024 elements | 1,085.7 | 227.6 | 4.77× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,039.7 | 845.7 | 4.78× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,036.1 | 424.6 | 4.80× faster |
| mean method: out | 8 × 4 × 3, float64 | 1,949.3 | 405.3 | 4.81× faster |
| interp.unordered | 3 elements | 501.6 | 104.1 | 4.82× faster |
| inner | 1,024 elements | 754.6 | 156.4 | 4.82× faster |
| operator.matmul | 1,024 elements | 742.2 | 153.8 | 4.83× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,188.9 | 865.6 | 4.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,636.8 | 338.2 | 4.84× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,263.5 | 467.6 | 4.84× faster |
| Output reuse: logical and | 8 × 3, float64 | 915.4 | 189.1 | 4.84× faster |
| rad2deg | 1,024 elements | 985.2 | 203.4 | 4.84× faster |
| inner | 3 elements | 389.0 | 79.2 | 4.91× faster |
| Array method: mean | 1,024 elements | 1,347.8 | 272.9 | 4.94× faster |
| Arguments: index memoryview | 8 × 3, float64 | 935.3 | 189.0 | 4.95× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,024.7 | 806.0 | 4.99× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,691.4 | 338.3 | 5.00× faster |
| Arguments: var correction | 512 × 3, float64 | 14,457.0 | 2,890.4 | 5.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,472.5 | 288.6 | 5.10× faster |
| Output reuse: logical or | 8 × 3, float64 | 915.4 | 179.1 | 5.11× faster |
| vector norm: ord=1, axis=0 | 8 elements | 907.1 | 173.7 | 5.22× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,701.1 | 1,472.6 | 5.23× faster |
| Output reuse: prod | 8 × 3, float64 | 1,099.4 | 208.9 | 5.26× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,238.8 | 424.6 | 5.27× faster |
| Output reuse: sum | 8 × 3, float64 | 1,154.2 | 218.9 | 5.27× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,702.0 | 511.5 | 5.28× faster |
| std | 1,024 elements | 5,144.6 | 973.2 | 5.29× faster |
| Output reuse: amax | 8 × 3, float64 | 1,213.9 | 228.8 | 5.31× faster |
| squared length | 1,024 elements | 691.8 | 130.1 | 5.32× faster |
| amin | 1,024 elements | 861.7 | 159.1 | 5.42× faster |
| 3D vector squared length | pre-existing rows | 343.0 | 62.4 | 5.50× faster |
| Output reuse: amin | 8 × 3, float64 | 1,203.9 | 218.8 | 5.50× faster |
| squared length | 3 elements | 321.5 | 58.2 | 5.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,854.0 | 1,055.0 | 5.55× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,071.2 | 193.0 | 5.55× faster |
| argmin | 1,024 elements | 887.1 | 159.8 | 5.55× faster |
| 2D vector squared length | pre-existing rows | 345.7 | 62.0 | 5.58× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,104.2 | 1,094.5 | 5.58× faster |
| diagflat | 32 elements | 2,154.5 | 385.3 | 5.59× faster |
| Array method: mean | 3 elements | 1,227.3 | 218.2 | 5.62× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,218.6 | 1,104.4 | 5.63× faster |
| Output reuse: all | 8 × 3, float64 | 1,134.2 | 199.0 | 5.70× faster |
| Output reuse: any | 8 × 3, float64 | 1,144.2 | 199.0 | 5.75× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,248.4 | 390.8 | 5.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,909.0 | 1,199.5 | 5.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,910.0 | 1,199.5 | 5.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,198.0 | 1,248.0 | 5.77× faster |
| Arguments: unique options | 512 elements | 14,034.1 | 2,397.9 | 5.85× faster |
| Array protocol: contains | 1,024 int64 elements | 987.4 | 168.2 | 5.87× faster |
| Output reuse: isposinf | 8 × 3, float64 | 935.3 | 159.2 | 5.88× faster |
| isclose | 1,024 elements | 8,985.8 | 1,528.7 | 5.88× faster |
| Output reuse: amin | 512 × 3, float64 | 7,223.5 | 1,223.8 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,238.0 | 1,055.0 | 5.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,055.0 | 2,373.9 | 5.92× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,347.2 | 1,408.9 | 5.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,389.0 | 1,247.0 | 5.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,540.1 | 1,437.8 | 5.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,354.6 | 395.7 | 5.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,347.2 | 1,394.4 | 5.99× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,267.7 | 376.3 | 6.03× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,203.9 | 199.0 | 6.05× faster |
| argmax | 3 elements | 654.6 | 108.0 | 6.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,224.3 | 366.7 | 6.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,854.0 | 960.0 | 6.10× faster |
| ones | 3 elements | 470.1 | 76.4 | 6.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,238.0 | 1,007.5 | 6.19× faster |
| hstack | 3 elements | 813.9 | 131.3 | 6.20× faster |
| around | 3 elements | 630.1 | 101.6 | 6.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,010.5 | 1,765.9 | 6.24× faster |
| ravel multi index | 1,024 elements | 3,420.8 | 547.9 | 6.24× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,269.0 | 1,631.0 | 6.30× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.3 | 173.7 | 6.31× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,795.4 | 3,927.5 | 6.31× faster |
| argmin | 3 elements | 660.1 | 104.5 | 6.32× faster |
| random.uniform | 3 elements | 961.3 | 151.9 | 6.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,470.0 | 864.0 | 6.33× faster |
| amax | 1,024 elements | 999.8 | 157.6 | 6.34× faster |
| linalg.det | 32 × 32 | 6,781.1 | 1,060.8 | 6.39× faster |
| sum | 1,024 elements | 1,002.3 | 156.6 | 6.40× faster |
| Arguments: interp period | 8 elements | 4,994.8 | 776.1 | 6.44× faster |
| outer | 3 elements | 943.3 | 145.4 | 6.49× faster |
| unique: return index | 8 elements | 2,325.6 | 357.0 | 6.51× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,592.0 | 243.8 | 6.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,662.0 | 864.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,662.0 | 864.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,662.0 | 864.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,662.0 | 864.0 | 6.55× faster |
| determinant | 32 × 32 | 6,770.4 | 1,031.8 | 6.56× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,179.1 | 179.1 | 6.58× faster |
| linspace: dtype=int64 | 8 samples | 2,735.7 | 414.9 | 6.59× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,173.0 | 1,535.5 | 6.63× faster |
| diagflat | 3 elements | 1,962.3 | 294.2 | 6.67× faster |
| linspace | 1,024 elements | 2,661.1 | 397.4 | 6.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,532.2 | 228.8 | 6.70× faster |
| argsort | 3 elements, non-monotonic | 770.0 | 114.6 | 6.72× faster |
| ptp | 3 elements | 1,395.3 | 207.6 | 6.72× faster |
| linspace: dtype=float64 | 8 samples | 2,402.8 | 357.0 | 6.73× faster |
| ones like | 3 elements | 673.0 | 99.6 | 6.76× faster |
| any | 1,024 elements | 1,168.8 | 172.7 | 6.77× faster |
| searchsorted | 3 elements | 553.1 | 81.6 | 6.78× faster |
| any | 3 elements | 1,003.6 | 147.8 | 6.79× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 856.5 | 125.8 | 6.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,278.0 | 768.0 | 6.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,278.5 | 768.0 | 6.87× faster |
| zeros like | 1,024 elements | 786.3 | 114.2 | 6.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,950.0 | 864.0 | 6.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,950.0 | 864.0 | 6.89× faster |
| isneginf | 3 elements | 694.9 | 100.6 | 6.91× faster |
| round | 3 elements | 566.9 | 82.0 | 6.91× faster |
| linspace: retstep=True | 8 samples | 2,219.5 | 318.4 | 6.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,046.0 | 864.0 | 7.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,046.0 | 864.0 | 7.00× faster |
| linspace: dtype=bool | 8 samples | 2,566.8 | 366.7 | 7.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,374.5 | 767.0 | 7.01× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,552.2 | 218.9 | 7.09× faster |
| tile | 1,024 elements | 1,920.5 | 270.3 | 7.11× faster |
| linspace: endpoint=False | 8 samples | 2,060.2 | 289.5 | 7.12× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,470.5 | 768.0 | 7.12× faster |
| allclose | 1,024 elements | 10,024.3 | 1,397.8 | 7.17× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,113.1 | 1,399.3 | 7.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,566.0 | 768.0 | 7.25× faster |
| prod | 3 elements | 947.8 | 129.4 | 7.32× faster |
| amin | 3 elements | 761.8 | 103.4 | 7.37× faster |
| zeros like | 3 elements | 588.9 | 79.3 | 7.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,526.0 | 864.0 | 7.55× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,806.0 | 768.0 | 7.56× faster |
| cumsum | 3 elements | 875.6 | 114.5 | 7.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 21,750.8 | 2,837.1 | 7.67× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,611.9 | 208.9 | 7.72× faster |
| interp.unordered | 1,024 elements | 35,737.5 | 4,624.6 | 7.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 21,784.6 | 2,808.1 | 7.76× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,358.7 | 2,866.0 | 7.80× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 22,397.3 | 2,846.8 | 7.87× faster |
| nansum | 1,024 elements, finite/NaN | 3,797.2 | 480.4 | 7.90× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 22,551.7 | 2,846.7 | 7.92× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,094.0 | 768.0 | 7.93× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,582.0 | 199.0 | 7.95× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,087.3 | 2,885.3 | 8.00× faster |
| indices | 2 × 2 | 1,422.7 | 175.7 | 8.10× faster |
| squared distance | 3 elements | 540.5 | 65.1 | 8.30× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,929.9 | 231.6 | 8.33× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 1,939.6 | 231.6 | 8.37× faster |
| 3D vector squared distance | pre-existing rows | 550.6 | 65.7 | 8.38× faster |
| 2D vector length (norm) | pre-existing rows | 683.0 | 80.9 | 8.44× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,389.6 | 164.1 | 8.47× faster |
| mean | 1,024 elements | 1,895.1 | 221.5 | 8.56× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 24,308.0 | 2,837.0 | 8.57× faster |
| cumprod | 3 elements | 833.4 | 96.3 | 8.65× faster |
| 2D vector squared distance | pre-existing rows | 549.6 | 63.5 | 8.66× faster |
| isposinf | 3 elements | 880.6 | 101.1 | 8.71× faster |
| sum | 3 elements | 846.2 | 96.2 | 8.80× faster |
| roll | 1,024 elements | 3,852.5 | 435.1 | 8.85× faster |
| interp.periodic | 3 elements | 4,841.3 | 544.4 | 8.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 9,405.0 | 1,056.0 | 8.91× faster |
| random.randint | 1,024 elements | 21,000.4 | 2,345.0 | 8.96× faster |
| fabs | 1,024 elements | 1,796.1 | 200.1 | 8.98× faster |
| clip | 3 elements | 1,148.7 | 125.3 | 9.17× faster |
| Output reuse: any | 512 × 3, float64 | 4,198.8 | 457.7 | 9.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,039.7 | 218.9 | 9.32× faster |
| matmul | 1,024 elements | 1,808.2 | 193.5 | 9.34× faster |
| linalg.norm | 3 elements | 668.3 | 71.3 | 9.37× faster |
| cross | 1,024 × 3 | 14,312.1 | 1,504.5 | 9.51× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,679.0 | 173.7 | 9.67× faster |
| amax | 3 elements | 886.2 | 90.8 | 9.76× faster |
| distance | 3 elements | 909.0 | 92.9 | 9.78× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,636.7 | 268.7 | 9.81× faster |
| 3D vector length (norm) | pre-existing rows | 677.5 | 68.5 | 9.89× faster |
| 3D vector distance | pre-existing rows | 924.9 | 92.8 | 9.97× faster |
| 2D vector distance | pre-existing rows | 930.2 | 93.3 | 9.97× faster |
| all | 3 elements | 985.8 | 98.3 | 10.03× faster |
| Output reuse: all | 512 × 3, float64 | 4,348.1 | 427.8 | 10.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,656.7 | 1,595.3 | 10.44× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,000.9 | 665.8 | 10.52× faster |
| mean | 3 elements | 1,676.1 | 157.8 | 10.62× faster |
| nansum | 3 elements, finite/NaN | 2,374.5 | 223.0 | 10.65× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,368.0 | 218.9 | 10.82× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,943.5 | 1,425.0 | 11.19× faster |
| Arguments: unique equal nan | 8 elements | 4,248.6 | 378.1 | 11.24× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,561.9 | 388.0 | 11.76× faster |
| Output reuse: std | 8 × 3, float64 | 4,741.1 | 398.0 | 11.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 10,365.0 | 864.0 | 12.00× faster |
| linalg.det | 3 × 3 | 1,416.9 | 117.2 | 12.09× faster |
| Output reuse: var | 8 × 3, float64 | 4,502.3 | 368.2 | 12.23× faster |
| normalize | 3 elements | 957.5 | 77.8 | 12.31× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,766.0 | 378.1 | 12.61× faster |
| determinant | 3 × 3 | 1,304.5 | 102.7 | 12.70× faster |
| Arguments: var correction | 8 × 3, float64 | 4,557.0 | 358.2 | 12.72× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,840.6 | 378.1 | 12.80× faster |
| unique: return counts | 8 elements | 4,221.9 | 328.1 | 12.87× faster |
| mean method: out | 512 × 4 × 3, float64 | 22,590.3 | 1,741.8 | 12.97× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 22,580.7 | 1,717.7 | 13.15× faster |
| Arguments: unique options | 8 elements | 7,576.8 | 572.1 | 13.24× faster |
| Arguments: std correction | 8 × 3, float64 | 4,775.9 | 358.2 | 13.33× faster |
| 3D vector normalization | pre-existing rows | 1,061.2 | 79.5 | 13.35× faster |
| roll | 3 elements | 3,619.0 | 269.3 | 13.44× faster |
| nanmin | 3 elements, finite/NaN | 1,459.1 | 108.5 | 13.45× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,571.9 | 338.3 | 13.51× faster |
| 2D vector normalization | pre-existing rows | 1,055.2 | 77.8 | 13.56× faster |
| argwhere | 3 elements | 1,304.4 | 95.4 | 13.67× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,484.7 | 463.2 | 14.00× faster |
| tile | 3 elements | 1,669.1 | 118.5 | 14.09× faster |
| mean function: out | 512 × 4 × 3, float64 | 24,718.1 | 1,717.6 | 14.39× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 24,452.8 | 1,698.4 | 14.40× faster |
| nanmax | 3 elements, finite/NaN | 1,433.2 | 98.6 | 14.54× faster |
| Array protocol: contains | 3 int64 elements | 831.4 | 56.1 | 14.82× faster |
| linspace | 3 elements | 2,394.1 | 153.4 | 15.61× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 22,551.7 | 1,331.7 | 16.93× faster |
| sum method: out | 512 × 4 × 3, float64 | 22,469.7 | 1,322.1 | 17.00× faster |
| sum function: out | 512 × 4 × 3, float64 | 22,725.4 | 1,312.4 | 17.32× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,660.7 | 482.5 | 17.95× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 23,362.3 | 1,283.5 | 18.20× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,760.6 | 706.5 | 19.48× faster |
| std | 3 elements | 4,381.6 | 188.8 | 23.21× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,770.4 | 696.5 | 24.08× faster |
| unique | 3 elements | 4,457.0 | 175.1 | 25.45× faster |
| isclose | 3 elements | 7,195.7 | 237.0 | 30.36× faster |
| unique: axis=0, return index | 8 × 2 | 13,056.2 | 424.6 | 30.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 122,447.1 | 3,715.2 | 32.96× faster |
| unique: axis=0, return counts | 512 × 2 | 141,385.1 | 4,178.4 | 33.84× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,557.9 | 636.8 | 33.85× faster |
| unique: axis=0, return counts | 8 × 2 | 14,846.3 | 424.6 | 34.97× faster |
| unique: axis=0, return index | 512 × 2 | 122,722.2 | 3,208.6 | 38.25× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 175,146.0 | 4,507.3 | 38.86× faster |
| allclose | 3 elements | 8,124.6 | 137.9 | 58.92× faster |
| 3D vector cross product | pre-existing rows | 9,704.1 | 84.1 | 115.39× faster |
| cross | 3 elements | 9,615.3 | 82.5 | 116.55× faster |
| Array protocol: repr | 3 int64 elements | 10,584.9 | 87.4 | 121.11× faster |
| coplanar | 4 points | 11,471.2 | 45.8 | 250.46× faster |
| coplanar | 1,024 points | 602,025.9 | 830.7 | 724.72× faster |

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

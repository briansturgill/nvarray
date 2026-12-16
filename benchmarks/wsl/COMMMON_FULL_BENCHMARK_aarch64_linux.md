# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 18:25 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1957/1997**
Median nvarray vs NumPy: **2.00× faster** · Average nvarray vs NumPy: **3.44× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: max **NumPy wins** | 1,024 elements | 429.3 | 760.4 | 1.77× slower |
| Array method: min **NumPy wins** | 1,024 elements | 425.8 | 747.8 | 1.76× slower |
| Array method: ravel **NumPy wins** | 3 elements | 106.6 | 183.9 | 1.73× slower |
| greater equal **NumPy wins** | 3 elements | 238.8 | 375.7 | 1.57× slower |
| divide **NumPy wins** | 1,024 elements | 426.2 | 575.7 | 1.35× slower |
| true divide **NumPy wins** | 1,024 elements | 444.4 | 591.0 | 1.33× slower |
| ptp **NumPy wins** | 1,024 elements | 1,389.9 | 1,826.5 | 1.31× slower |
| fmax **NumPy wins** | 1,024 elements | 403.2 | 490.3 | 1.22× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,407.4 | 1,680.5 | 1.19× slower |
| fmin **NumPy wins** | 1,024 elements | 403.7 | 472.1 | 1.17× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,847.0 | 11,268.0 | 1.14× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,979.0 | 13,501.5 | 1.13× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,014.5 | 12,384.5 | 1.12× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,152.0 | 11,370.0 | 1.12× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,761.0 | 11,877.0 | 1.10× slower |
| integer operator.true divide **NumPy wins** | 1,024 elements, int64 | 1,196.6 | 1,315.7 | 1.10× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,227.0 | 1,340.5 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 10,456.0 | 11,369.0 | 1.09× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 425.5 | 460.9 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,324.0 | 8,933.0 | 1.07× slower |
| maximum **NumPy wins** | 1,024 elements | 413.1 | 441.5 | 1.07× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,928.0 | 12,690.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.2 | 61.8 | 1.06× slower |
| minimum **NumPy wins** | 1,024 elements | 417.5 | 441.9 | 1.06× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,527.5 | 8,984.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.8 | 61.3 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,741.0 | 2,842.0 | 1.04× slower |
| fmin.different **NumPy wins** | 1,024 elements | 429.0 | 444.7 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 58.8 | 60.8 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 7,248.3 | 7,450.9 | 1.03× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,572.5 | 11,877.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 59.3 | 60.8 | 1.03× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,121.0 | 8,324.0 | 1.02× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,055.0 | 17,460.5 | 1.02× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 769.9 | 785.2 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.7 | 51.5 | 1.02× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,994.0 | 13,095.0 | 1.01× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,842.0 | 2,843.0 | 1.00× slower |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,842.5 | 2,842.5 | same speed |
| Arguments: array copy | 512 × 3, float64 | 141.8 | 141.8 | same speed |
| Output reuse: sinh | 512 × 3, float64 | 8,438.6 | 8,387.9 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,112.2 | 9,031.2 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 68,404.1 | 67,713.7 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,171.0 | 17,968.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,648.0 | 16,446.0 | 1.01× faster |
| Output reuse: cos | 512 × 3, float64 | 5,556.5 | 5,470.4 | 1.02× faster |
| arccos | 1,024 elements | 4,114.5 | 4,043.5 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,953.0 | 16,649.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,527.5 | 8,374.5 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,851.5 | 16,547.0 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,065.2 | 4,969.0 | 1.02× faster |
| Array method: transpose | 1,024 elements | 160.6 | 157.5 | 1.02× faster |
| Output reuse: tan | 512 × 3, float64 | 5,779.4 | 5,662.9 | 1.02× faster |
| log1p | 1,024 elements | 4,469.0 | 4,363.1 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,542.8 | 9,314.8 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,506.5 | 10,253.5 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,426.0 | 8,223.0 | 1.02× faster |
| sinh | 1,024 elements | 5,764.2 | 5,621.3 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,577.0 | 18,070.0 | 1.03× faster |
| Array method: tolist | 3 elements | 122.0 | 118.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,892.0 | 12,486.0 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,442.9 | 6,235.2 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,412.6 | 6,199.8 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,405.5 | 10,050.0 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,324.5 | 8,020.0 | 1.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,741.0 | 2,639.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 196.3 | 188.9 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,141.0 | 15,532.0 | 1.04× faster |
| arctan2 | 1,024 elements | 7,614.4 | 7,322.2 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,456.0 | 10,050.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 80,293.6 | 77,101.5 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,151.0 | 9,745.0 | 1.04× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,408.9 | 63,612.0 | 1.04× faster |
| arcsinh | 1,024 elements | 5,995.1 | 5,740.9 | 1.04× faster |
| Output reuse: sin | 512 × 3, float64 | 5,966.7 | 5,703.4 | 1.05× faster |
| sqrt | 1,024 elements | 501.5 | 477.6 | 1.05× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,159.2 | 5,850.2 | 1.05× faster |
| arcsin | 1,024 elements | 3,816.1 | 3,624.6 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,543.0 | 9,034.0 | 1.06× faster |
| log10 | 1,024 elements | 5,054.5 | 4,776.5 | 1.06× faster |
| sin | 1,024 elements | 3,901.8 | 3,681.9 | 1.06× faster |
| arctan | 1,024 elements | 3,188.5 | 3,006.7 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,298.7 | 14,343.6 | 1.07× faster |
| cos | 1,024 elements | 4,192.1 | 3,925.6 | 1.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,857.5 | 4,543.4 | 1.07× faster |
| tan | 1,024 elements | 4,244.5 | 3,964.3 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 152.0 | 141.9 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,045.9 | 2,843.0 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,046.0 | 2,843.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 152.0 | 141.8 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,456.0 | 9,746.0 | 1.07× faster |
| Array method: transpose | 3 elements | 164.1 | 152.5 | 1.08× faster |
| Array protocol: len | 3 int64 elements | 54.4 | 50.5 | 1.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 764.9 | 709.2 | 1.08× faster |
| expm1 | 1,024 elements | 3,420.5 | 3,163.2 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,320.0 | 1,218.0 | 1.08× faster |
| sin out | 512 elements | 1,959.2 | 1,807.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,375.0 | 7,715.0 | 1.09× faster |
| Output reuse: sqrt | 512 × 3, float64 | 825.6 | 759.8 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,218.0 | 1,116.9 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,325.0 | 7,613.5 | 1.09× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.1 | 359.6 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 257.5 | 234.3 | 1.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 1,015.0 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,117.0 | 1,015.0 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,117.0 | 1,015.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 90.6 | 82.3 | 1.10× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,933.5 | 4,477.6 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,425.5 | 7,613.5 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,147.0 | 2,842.0 | 1.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,015.0 | 914.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,015.5 | 914.0 | 1.11× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,015.0 | 913.0 | 1.11× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,015.0 | 913.0 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,015.0 | 913.0 | 1.11× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,928.5 | 10,659.5 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 914.0 | 813.0 | 1.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,741.0 | 2,437.0 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 914.0 | 812.0 | 1.13× faster |
| interp | 1,024 elements | 2,981.9 | 2,634.9 | 1.13× faster |
| Output reuse: rint | 512 × 3, float64 | 425.5 | 374.8 | 1.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,269.0 | 1,117.0 | 1.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,853.8 | 1,631.0 | 1.14× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,486.5 | 10,963.5 | 1.14× faster |
| Output reuse: isnan | 512 × 3, float64 | 415.4 | 364.7 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,527.5 | 7,461.5 | 1.14× faster |
| Output reuse: power | 512 × 3, float64 | 8,762.8 | 7,648.4 | 1.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,629.0 | 7,512.0 | 1.15× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,316.3 | 5,490.6 | 1.15× faster |
| Arguments: bincount weights | 512 elements | 840.8 | 729.4 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 193.5 | 167.7 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,046.0 | 2,639.5 | 1.15× faster |
| Output reuse: abs | 512 × 3, float64 | 435.6 | 374.8 | 1.16× faster |
| Output reuse: floor | 512 × 3, float64 | 435.6 | 374.8 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,629.0 | 7,411.0 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,629.1 | 7,411.0 | 1.16× faster |
| power | 1,024 elements | 6,461.7 | 5,548.4 | 1.16× faster |
| in-place power | 3 elements | 709.0 | 608.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,842.0 | 2,436.5 | 1.17× faster |
| Output reuse: square | 512 × 3, float64 | 460.9 | 395.1 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,842.0 | 2,436.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,842.0 | 2,436.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,842.5 | 2,436.0 | 1.17× faster |
| Output reuse: log | 512 × 3, float64 | 5,070.2 | 4,325.6 | 1.17× faster |
| Arguments: astype copy | 512 × 3, float64 | 172.2 | 146.9 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,741.0 | 2,335.0 | 1.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,628.6 | 9,887.5 | 1.18× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,471.1 | 9,735.3 | 1.18× faster |
| log2 | 1,024 elements | 3,392.1 | 2,874.0 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,639.0 | 2,233.0 | 1.18× faster |
| right shift | 1,024 elements | 529.3 | 447.3 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 126.6 | 106.9 | 1.18× faster |
| bincount | 1,024 elements | 1,128.5 | 952.8 | 1.18× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,964.0 | 9,238.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,466.5 | 3,756.0 | 1.19× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 374.8 | 1.19× faster |
| sqrt out | 512 elements | 436.6 | 365.5 | 1.19× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,080.0 | 10,100.5 | 1.20× faster |
| Output reuse: isinf | 512 × 3, float64 | 425.5 | 354.6 | 1.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,050.0 | 8,375.0 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.0 | 1,015.0 | 1.20× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.0 | 1,015.0 | 1.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,746.0 | 8,121.0 | 1.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.5 | 1,015.0 | 1.20× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.0 | 1,015.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,088.9 | 48,243.7 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,268.0 | 9,339.0 | 1.21× faster |
| square | 1,024 elements | 347.5 | 287.2 | 1.21× faster |
| concatenate | 3 elements | 332.3 | 274.5 | 1.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,847.0 | 8,121.5 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 172.2 | 141.8 | 1.21× faster |
| Arguments: asarray copy | 512 × 3, float64 | 172.2 | 141.8 | 1.21× faster |
| operator.right shift | 1,024 elements | 535.9 | 440.7 | 1.22× faster |
| in-place power | 1,024 elements | 1,114.0 | 912.0 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,116.5 | 914.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.0 | 913.5 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 914.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,117.0 | 914.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,117.0 | 914.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,117.0 | 914.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,117.0 | 914.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 914.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 914.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,467.0 | 3,655.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.0 | 913.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.0 | 913.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 913.5 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.5 | 913.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,117.0 | 913.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 913.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 913.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 913.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,117.0 | 913.0 | 1.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 913.0 | 1.22× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,339.5 | 7,614.0 | 1.23× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,370.5 | 1,117.0 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,741.0 | 2,233.0 | 1.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.6 | 182.1 | 1.23× faster |
| log | 1,024 elements | 3,400.2 | 2,766.6 | 1.23× faster |
| Output reuse: sinh | 8 × 3, float64 | 405.2 | 329.3 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,132.0 | 1,726.0 | 1.24× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 425.5 | 344.4 | 1.24× faster |
| Array method: reshape | 1,024 elements | 154.3 | 124.8 | 1.24× faster |
| Output reuse: right shift | 512 × 3, int64 | 688.9 | 557.1 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,424.3 | 1,151.8 | 1.24× faster |
| Output reuse: subtract | 512 × 3, float64 | 577.4 | 466.0 | 1.24× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,015.0 | 812.5 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,015.0 | 812.0 | 1.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.0 | 1,015.0 | 1.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,269.0 | 1,015.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,523.0 | 1,218.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 761.5 | 609.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 761.5 | 609.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 761.5 | 609.0 | 1.25× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,593.0 | 7,614.0 | 1.26× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.0 | 964.5 | 1.26× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.1 | 964.5 | 1.26× faster |
| in-place mod | 1,024 elements | 2,178.0 | 1,722.0 | 1.26× faster |
| Output reuse: log10 | 8 × 3, float64 | 384.9 | 303.9 | 1.27× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,929.0 | 1,522.5 | 1.27× faster |
| Arguments: astype dtype | 512 × 3, float64 | 526.8 | 415.3 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,771.0 | 3,756.0 | 1.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,332.1 | 1,048.5 | 1.27× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 617.9 | 486.3 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,421.0 | 1,117.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,422.0 | 1,117.0 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,421.0 | 1,116.0 | 1.27× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.5 | 914.0 | 1.28× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.5 | 913.5 | 1.28× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.5 | 913.0 | 1.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.5 | 913.0 | 1.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.5 | 913.0 | 1.28× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,167.5 | 913.0 | 1.28× faster |
| float64 | scalar 1,024 | 107.4 | 83.6 | 1.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 914.0 | 711.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 914.0 | 711.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,741.0 | 2,132.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 913.0 | 710.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 913.0 | 710.0 | 1.29× faster |
| in-place mod | 3 elements | 912.0 | 709.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 913.5 | 710.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 913.5 | 710.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 914.0 | 710.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 914.0 | 710.0 | 1.29× faster |
| pow | 1,024 elements | 6,904.4 | 5,354.9 | 1.29× faster |
| amax | 1,024 elements | 906.8 | 702.6 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,147.0 | 2,436.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,147.0 | 2,436.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,147.0 | 2,436.0 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,527.0 | 6,598.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 862.5 | 1.29× faster |
| zeros | 1,024 elements | 178.4 | 137.6 | 1.30× faster |
| logical and | 1,024 elements | 726.5 | 559.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,639.0 | 2,030.0 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.0 | 1,015.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.0 | 1,015.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,320.0 | 1,015.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,320.0 | 1,015.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 1,015.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,320.0 | 1,015.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,320.0 | 1,015.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 1,015.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,320.0 | 1,015.0 | 1.30× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,320.0 | 1,015.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,320.0 | 1,015.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,045.0 | 2,335.0 | 1.30× faster |
| float64 | scalar 3 | 108.4 | 83.1 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,771.0 | 3,654.0 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,452.0 | 2,640.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,760.0 | 8,223.0 | 1.31× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,726.0 | 1,319.0 | 1.31× faster |
| atleast 1d | 3 elements | 178.8 | 136.3 | 1.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,527.0 | 6,497.0 | 1.31× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.9 | 638.2 | 1.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,831.5 | 6,700.0 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,157.6 | 875.5 | 1.32× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.0 | 914.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 914.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 914.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 914.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 914.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.0 | 914.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.0 | 914.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.0 | 914.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.0 | 914.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.0 | 914.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,218.0 | 914.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,218.0 | 914.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,218.0 | 914.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,218.0 | 914.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,421.0 | 1,066.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 812.5 | 609.5 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,218.5 | 914.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,218.0 | 913.5 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 812.0 | 609.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 812.0 | 609.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 812.0 | 609.0 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 364.7 | 273.5 | 1.33× faster |
| Output reuse: expm1 | 8 × 3, float64 | 364.7 | 273.5 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,219.0 | 914.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,249.0 | 2,436.0 | 1.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 283.7 | 212.7 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.0 | 913.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 913.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,218.0 | 913.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.0 | 913.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.0 | 913.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.0 | 913.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.0 | 913.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.0 | 913.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.0 | 913.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,218.0 | 913.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,218.5 | 913.0 | 1.33× faster |
| arange | 1,024 elements | 544.3 | 405.5 | 1.34× faster |
| amin | 1,024 elements | 930.1 | 692.0 | 1.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,847.0 | 7,309.5 | 1.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,847.0 | 7,309.0 | 1.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,147.0 | 2,335.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,741.0 | 2,030.5 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,741.0 | 2,030.5 | 1.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,741.0 | 2,030.5 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,741.0 | 2,030.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,741.0 | 2,030.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,741.0 | 2,030.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,741.0 | 2,030.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,741.0 | 2,030.0 | 1.35× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,370.5 | 1,015.0 | 1.35× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,370.5 | 1,015.0 | 1.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 506.5 | 374.8 | 1.35× faster |
| Output reuse: left shift | 512 × 3, int64 | 719.2 | 531.8 | 1.35× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,167.5 | 863.0 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,335.0 | 1,726.0 | 1.35× faster |
| Output reuse: exp | 512 × 3, float64 | 4,690.4 | 3,464.5 | 1.35× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 618.0 | 455.9 | 1.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 964.5 | 711.0 | 1.36× faster |
| multiply | 1,024 elements | 416.1 | 306.6 | 1.36× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,329.3 | 5,394.4 | 1.36× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,451.0 | 2,538.0 | 1.36× faster |
| Output reuse: arctan | 8 × 3, float64 | 344.4 | 253.2 | 1.36× faster |
| rint | 1,024 elements | 328.7 | 241.6 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 303.9 | 222.9 | 1.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,046.0 | 2,233.0 | 1.36× faster |
| Output reuse: divmod | 8 × 3, float64 | 719.3 | 526.8 | 1.37× faster |
| Output reuse: arcsin | 8 × 3, float64 | 359.7 | 263.4 | 1.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,175.4 | 20,582.2 | 1.37× faster |
| atleast 1d | 1,024 elements | 188.4 | 137.3 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,117.0 | 813.0 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 812.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.0 | 812.0 | 1.37× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,350.0 | 2,437.0 | 1.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,350.0 | 2,436.5 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.5 | 812.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.5 | 812.0 | 1.38× faster |
| unique | 1,024 elements | 7,334.5 | 5,333.7 | 1.38× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 334.3 | 243.1 | 1.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,350.0 | 2,436.0 | 1.38× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,059.0 | 17,491.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 812.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 812.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 812.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 812.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 812.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 812.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 812.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,117.0 | 812.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,117.0 | 812.0 | 1.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,234.0 | 1,624.0 | 1.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,099.6 | 17,511.3 | 1.38× faster |
| Output reuse: clip | 512 × 3, float64 | 1,600.6 | 1,160.0 | 1.38× faster |
| Output reuse: radians | 8 × 3, float64 | 293.8 | 212.8 | 1.38× faster |
| where(condition): 1d | 8 elements | 294.4 | 213.1 | 1.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,385.5 | 1,726.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 913.0 | 660.0 | 1.38× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,827.0 | 1,320.0 | 1.38× faster |
| iterable | 1,024 elements | 102.3 | 73.9 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 913.0 | 659.5 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 913.5 | 659.5 | 1.39× faster |
| empty | 1,024 elements | 141.7 | 102.3 | 1.39× faster |
| flip | 1,024 elements | 324.2 | 234.0 | 1.39× faster |
| exp | 1,024 elements | 3,091.3 | 2,230.2 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,248.0 | 2,335.0 | 1.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,248.5 | 2,335.0 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,400.5 | 2,436.5 | 1.40× faster |
| integer less | 1,024 elements, int64 | 367.3 | 263.0 | 1.40× faster |
| isfinite | 1,024 elements | 306.9 | 219.3 | 1.40× faster |
| Arguments: bincount weights | 8 elements | 354.6 | 253.3 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,421.0 | 1,015.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,421.0 | 1,015.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,421.0 | 1,015.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,421.0 | 1,015.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,421.0 | 1,015.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,421.0 | 1,015.0 | 1.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,421.0 | 1,015.0 | 1.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,421.0 | 1,015.0 | 1.40× faster |
| Array method: reshape | 3 elements | 147.7 | 105.5 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,421.5 | 1,015.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,132.0 | 1,522.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,422.0 | 1,015.0 | 1.40× faster |
| count nonzero | 1,024 elements | 440.7 | 314.5 | 1.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,147.1 | 817.2 | 1.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 944.0 | 670.0 | 1.41× faster |
| Arguments: fromiter count | 512 Python integers | 7,076.0 | 5,019.5 | 1.41× faster |
| subtract | 1,024 elements | 424.8 | 301.2 | 1.41× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.0 | 863.0 | 1.41× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 863.0 | 1.41× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.0 | 863.0 | 1.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 863.0 | 1.41× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.0 | 863.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,218.0 | 863.0 | 1.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,218.0 | 863.0 | 1.41× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,945.0 | 1,377.8 | 1.41× faster |
| hypot | 1,024 elements | 3,842.7 | 2,721.5 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,218.0 | 862.5 | 1.41× faster |
| empty | 3 elements | 116.4 | 82.3 | 1.41× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,451.0 | 2,436.0 | 1.42× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,550.7 | 2,502.2 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,741.0 | 1,929.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,253.0 | 7,208.0 | 1.42× faster |
| isnan | 1,024 elements | 317.1 | 222.9 | 1.42× faster |
| ceil | 1,024 elements | 363.4 | 255.4 | 1.42× faster |
| Output reuse: arccos | 8 × 3, float64 | 374.8 | 263.4 | 1.42× faster |
| Output reuse: signbit | 512 × 3, float64 | 374.8 | 263.4 | 1.42× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,756.0 | 2,639.0 | 1.42× faster |
| isinf | 1,024 elements | 320.1 | 224.9 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,015.0 | 711.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,015.0 | 711.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,015.0 | 711.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,015.0 | 711.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,015.0 | 711.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,015.0 | 710.5 | 1.43× faster |
| in-place floor divide | 3 elements | 1,013.0 | 709.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,015.0 | 710.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,015.0 | 710.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,015.5 | 710.0 | 1.43× faster |
| nvarray | 1,024 elements | 179.2 | 124.8 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 1,624.0 | 1.44× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,155.4 | 17,501.2 | 1.44× faster |
| Output reuse: log2 | 8 × 3, float64 | 349.5 | 243.1 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,167.5 | 812.0 | 1.44× faster |
| divmod | 1,024 elements | 4,694.1 | 3,261.7 | 1.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,655.0 | 2,537.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,319.0 | 913.5 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,320.0 | 914.0 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 526.8 | 364.7 | 1.44× faster |
| Arguments: transpose axes | 8 × 3, float64 | 395.1 | 273.5 | 1.44× faster |
| Arguments: transpose axes | 512 × 3, float64 | 395.1 | 273.5 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,319.0 | 913.0 | 1.44× faster |
| floor | 1,024 elements | 368.0 | 254.7 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,319.5 | 913.0 | 1.45× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 913.0 | 1.45× faster |
| Output reuse: greater | 512 × 3, float64 | 542.0 | 374.8 | 1.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,772.0 | 3,299.5 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,620.9 | 1,810.5 | 1.45× faster |
| add | 1,024 elements | 442.1 | 304.4 | 1.45× faster |
| abs | 1,024 elements | 354.2 | 243.8 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,248.0 | 2,233.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,248.0 | 2,233.0 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,249.0 | 2,233.0 | 1.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,515.8 | 17,531.7 | 1.46× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,553.0 | 2,436.0 | 1.46× faster |
| Output reuse: tan | 8 × 3, float64 | 354.6 | 243.1 | 1.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 949.2 | 649.7 | 1.46× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,515.8 | 17,460.6 | 1.46× faster |
| Output reuse: add | 512 × 3, float64 | 577.4 | 395.1 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,045.0 | 2,081.5 | 1.46× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,038.3 | 709.1 | 1.46× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 18,079.8 | 12,339.2 | 1.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,117.0 | 761.5 | 1.47× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 699.0 | 476.1 | 1.47× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 699.0 | 476.1 | 1.47× faster |
| pow | 3 elements | 245.4 | 167.1 | 1.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,771.0 | 3,248.5 | 1.47× faster |
| Output reuse: maximum | 512 × 3, float64 | 759.7 | 516.7 | 1.47× faster |
| bincount | 3 elements | 210.7 | 143.3 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,538.0 | 1,726.0 | 1.47× faster |
| Output reuse: minimum | 512 × 3, float64 | 759.8 | 516.6 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 820.5 | 557.2 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 283.6 | 192.5 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,842.0 | 1,929.0 | 1.47× faster |
| Output reuse: trunc | 8 × 3, float64 | 283.7 | 192.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,147.0 | 2,132.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,147.0 | 2,132.0 | 1.48× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,736.7 | 4,563.7 | 1.48× faster |
| Arguments: empty like shape | 8 × 3, float64 | 314.0 | 212.7 | 1.48× faster |
| Array method: ravel | 1,024 elements | 114.5 | 77.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,451.0 | 2,335.0 | 1.48× faster |
| Output reuse: log | 8 × 3, float64 | 344.4 | 233.0 | 1.48× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,532.6 | 1,712.0 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,233.4 | 833.0 | 1.48× faster |
| fromiter | 1,024 elements | 13,696.2 | 9,231.8 | 1.48× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,669.0 | 3,147.0 | 1.48× faster |
| negative | 1,024 elements | 366.2 | 246.8 | 1.48× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,345.9 | 2,927.7 | 1.48× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,076.0 | 4,766.3 | 1.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,822.0 | 3,248.0 | 1.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 587.5 | 395.1 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,537.0 | 8,426.0 | 1.49× faster |
| integer negative | 1,024 elements, int64 | 359.5 | 240.8 | 1.49× faster |
| fabs | 3 elements | 203.1 | 135.7 | 1.50× faster |
| array | 3 elements | 216.8 | 144.8 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.0 | 813.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.0 | 813.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,218.0 | 813.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,065.5 | 711.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.0 | 812.5 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 812.5 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 913.0 | 609.0 | 1.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,096.3 | 731.2 | 1.50× faster |
| Output reuse: sin | 8 × 3, float64 | 364.7 | 243.2 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,045.0 | 2,030.5 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,046.0 | 2,031.0 | 1.50× faster |
| Output reuse: exp | 8 × 3, float64 | 334.3 | 222.9 | 1.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,655.0 | 2,437.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.0 | 812.1 | 1.50× faster |
| Output reuse: fmin | 512 × 3, float64 | 759.7 | 506.5 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,218.0 | 812.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,218.0 | 812.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,218.0 | 812.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,218.0 | 812.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,218.0 | 812.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,218.0 | 812.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,218.0 | 812.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,218.0 | 812.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,218.0 | 812.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,218.0 | 812.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,218.0 | 812.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,436.0 | 1,624.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,218.0 | 812.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 912.0 | 608.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,215.0 | 810.0 | 1.50× faster |
| in-place left shift | 3 elements | 912.0 | 608.0 | 1.50× faster |
| in-place right shift | 1,024 elements | 1,215.0 | 810.0 | 1.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,964.0 | 7,309.0 | 1.50× faster |
| Output reuse: fmax | 512 × 3, float64 | 759.8 | 506.5 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,654.5 | 2,436.0 | 1.50× faster |
| Output reuse: cos | 8 × 3, float64 | 364.7 | 243.1 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,350.0 | 2,233.0 | 1.50× faster |
| Output reuse: sqrt | 8 × 3, float64 | 273.5 | 182.3 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,132.0 | 1,421.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,132.0 | 1,421.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,132.0 | 1,421.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,437.0 | 1,624.1 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,218.5 | 812.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,218.5 | 812.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,218.5 | 812.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,218.5 | 812.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 914.0 | 609.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 914.0 | 609.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,370.5 | 913.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,219.0 | 812.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.0 | 812.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,219.0 | 812.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,219.0 | 812.0 | 1.50× faster |
| in-place bitwise xor | 1,024 elements | 1,216.0 | 810.0 | 1.50× faster |
| absolute | 1,024 elements | 367.5 | 244.2 | 1.50× faster |
| mod | 1,024 elements | 4,227.9 | 2,807.4 | 1.51× faster |
| random.rand | 1,024 elements | 4,016.7 | 2,658.7 | 1.51× faster |
| integer operator.less | 1,024 elements, int64 | 390.9 | 258.6 | 1.51× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,843.0 | 1,878.0 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,456.0 | 6,903.0 | 1.51× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,551.3 | 17,516.4 | 1.52× faster |
| integer remainder | 1,024 elements, int64 | 1,496.4 | 987.2 | 1.52× faster |
| degrees | 3 elements | 207.7 | 136.8 | 1.52× faster |
| concatenate | 1,024 elements | 610.4 | 401.2 | 1.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,659.0 | 7,004.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,944.0 | 1,929.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,583.0 | 3,654.0 | 1.53× faster |
| Arguments: take clip | 512 × 3, float64 | 1,641.1 | 1,073.8 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,390.0 | 6,141.5 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,639.0 | 1,726.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,639.0 | 1,726.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,639.5 | 1,726.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,557.5 | 6,903.0 | 1.53× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,320.0 | 863.0 | 1.53× faster |
| trunc | 1,024 elements | 401.2 | 261.9 | 1.53× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,794.8 | 17,491.0 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,335.0 | 1,523.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,335.0 | 1,523.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,334.5 | 1,522.5 | 1.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,335.0 | 1,522.5 | 1.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,335.0 | 1,522.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,035.0 | 5,888.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,365.0 | 2,843.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,365.0 | 2,843.0 | 1.54× faster |
| where(condition): 2d | 8 × 2 | 436.5 | 284.2 | 1.54× faster |
| integer mod | 1,024 elements, int64 | 1,508.4 | 980.1 | 1.54× faster |
| greater equal | 1,024 elements | 347.6 | 225.4 | 1.54× faster |
| argmax | 1,024 elements | 963.4 | 624.5 | 1.54× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,096.4 | 710.7 | 1.54× faster |
| nvarray | 3 elements | 130.4 | 84.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,451.5 | 2,234.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,452.0 | 2,234.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,726.0 | 1,116.5 | 1.55× faster |
| deg2rad | 3 elements | 206.0 | 133.1 | 1.55× faster |
| subtract | 3 elements | 213.9 | 138.2 | 1.55× faster |
| var | 1,024 elements | 5,032.7 | 3,248.3 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,147.0 | 2,031.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,147.0 | 2,031.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,147.0 | 2,031.0 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,441.0 | 6,091.0 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,832.0 | 5,685.0 | 1.55× faster |
| rad2deg | 3 elements | 207.8 | 133.7 | 1.55× faster |
| less equal | 1,024 elements | 372.0 | 239.3 | 1.55× faster |
| squeeze | 1 × 3 | 212.7 | 136.8 | 1.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,421.0 | 913.5 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,421.0 | 913.5 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,528.0 | 5,482.0 | 1.56× faster |
| fmin | 3 elements | 234.0 | 150.4 | 1.56× faster |
| radians | 3 elements | 206.9 | 132.9 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 368.0 | 236.2 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,690.5 | 1,726.0 | 1.56× faster |
| power | 3 elements | 242.1 | 155.3 | 1.56× faster |
| remainder | 1,024 elements | 4,230.0 | 2,713.3 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,035.0 | 5,787.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,538.0 | 1,625.0 | 1.56× faster |
| less | 1,024 elements | 348.5 | 223.1 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 371.9 | 238.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.0 | 812.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,116.0 | 7,106.0 | 1.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,433.4 | 915.3 | 1.57× faster |
| mod | 3 elements | 236.2 | 150.8 | 1.57× faster |
| integer operator.negative | 1,024 elements, int64 | 372.2 | 237.5 | 1.57× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 349.5 | 222.8 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,258.5 | 3,350.0 | 1.57× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,116.9 | 711.0 | 1.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,117.0 | 711.0 | 1.57× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,117.0 | 711.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,350.0 | 2,132.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,350.0 | 2,132.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,584.0 | 3,553.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,467.0 | 2,842.0 | 1.57× faster |
| ndim | 1,024 elements | 139.3 | 88.6 | 1.57× faster |
| Array method: copy | 3 elements | 159.9 | 101.7 | 1.57× faster |
| remainder | 3 elements | 234.6 | 149.2 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,117.0 | 710.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,117.0 | 710.0 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 372.9 | 236.5 | 1.58× faster |
| var | 3 elements | 4,322.1 | 2,740.3 | 1.58× faster |
| sin out | 8 elements | 304.5 | 192.8 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,046.0 | 1,928.5 | 1.58× faster |
| flip | 3 elements | 323.2 | 204.6 | 1.58× faster |
| Output reuse: round | 512 × 3, float64 | 992.8 | 628.1 | 1.58× faster |
| greater | 1,024 elements | 381.8 | 241.5 | 1.58× faster |
| fmax | 3 elements | 234.0 | 147.9 | 1.58× faster |
| in-place right shift | 3 elements | 962.5 | 608.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,263.0 | 2,690.0 | 1.58× faster |
| Output reuse: invert | 8 × 3, int64 | 273.6 | 172.2 | 1.59× faster |
| Output reuse: sign | 512 × 3, float64 | 997.8 | 628.0 | 1.59× faster |
| ndim | 3 elements | 139.3 | 87.6 | 1.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,776.5 | 1,117.0 | 1.59× faster |
| around.decimals | 1,024 elements | 1,872.6 | 1,174.6 | 1.59× faster |
| add | 3 elements | 228.6 | 143.3 | 1.60× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,084.0 | 678.7 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,436.0 | 1,523.0 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 372.4 | 232.8 | 1.60× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,842.0 | 1,776.5 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,248.5 | 2,030.5 | 1.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,437.0 | 1,523.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,249.0 | 2,030.0 | 1.60× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,436.5 | 1,522.0 | 1.60× faster |
| fromiter | 3 elements | 388.0 | 242.1 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,185.3 | 739.5 | 1.60× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 374.8 | 233.0 | 1.61× faster |
| Output reuse: divide | 512 × 3, float64 | 749.6 | 466.0 | 1.61× faster |
| multiply | 3 elements | 228.2 | 141.8 | 1.61× faster |
| Output reuse: not equal | 512 × 3, float64 | 587.6 | 364.7 | 1.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,538.0 | 1,573.5 | 1.61× faster |
| operator.divmod | 1,024 elements | 1,772.6 | 1,098.8 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,217.5 | 6,953.5 | 1.61× faster |
| sign | 1,024 elements | 643.9 | 398.7 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 2,392.6 | 1,479.9 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,451.0 | 2,131.0 | 1.62× faster |
| logical xor | 1,024 elements | 867.5 | 534.2 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,319.0 | 812.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,319.0 | 812.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,319.0 | 812.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,319.0 | 812.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,639.0 | 1,624.0 | 1.62× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 460.9 | 283.6 | 1.63× faster |
| take | 1,024 elements | 1,261.2 | 776.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,320.0 | 812.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,320.0 | 812.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,320.0 | 812.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,320.0 | 812.0 | 1.63× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,320.0 | 812.0 | 1.63× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,320.0 | 812.0 | 1.63× faster |
| round.decimals | 1,024 elements | 1,901.5 | 1,169.5 | 1.63× faster |
| Array method: flatten | 3 elements | 166.8 | 102.5 | 1.63× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 511.5 | 314.1 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,467.0 | 2,741.0 | 1.63× faster |
| Array method: astype | 1,024 elements | 434.3 | 266.4 | 1.63× faster |
| Arguments: take clip | 8 × 3, float64 | 719.2 | 440.6 | 1.63× faster |
| integer multiply | 1,024 elements, int64 | 545.3 | 333.4 | 1.64× faster |
| Array method: copy | 1,024 elements | 305.1 | 186.5 | 1.64× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 364.7 | 222.9 | 1.64× faster |
| Output reuse: rint | 8 × 3, float64 | 273.5 | 167.1 | 1.64× faster |
| equal | 1,024 elements | 392.4 | 239.1 | 1.64× faster |
| random.seed | seed value | 1,350.9 | 822.6 | 1.64× faster |
| integer operator.equal | 1,024 elements, int64 | 379.4 | 230.9 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,335.0 | 1,421.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,335.0 | 1,421.0 | 1.64× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,167.5 | 710.0 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 516.6 | 314.1 | 1.64× faster |
| integer add | 1,024 elements, int64 | 430.9 | 261.7 | 1.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,842.0 | 1,726.0 | 1.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,842.5 | 1,726.0 | 1.65× faster |
| Output reuse: signbit | 8 × 3, float64 | 283.6 | 172.2 | 1.65× faster |
| not equal | 1,024 elements | 394.8 | 239.7 | 1.65× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,843.0 | 1,726.0 | 1.65× faster |
| Output reuse: abs | 8 × 3, float64 | 283.7 | 172.2 | 1.65× faster |
| Output reuse: negative | 8 × 3, float64 | 283.7 | 172.2 | 1.65× faster |
| Output reuse: isnan | 8 × 3, float64 | 283.7 | 172.2 | 1.65× faster |
| Output reuse: isfinite | 8 × 3, float64 | 283.7 | 172.2 | 1.65× faster |
| sqrt out | 8 elements | 284.2 | 172.5 | 1.65× faster |
| Output reuse: invert | 512 × 3, int64 | 617.9 | 374.9 | 1.65× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,355.3 | 822.3 | 1.65× faster |
| zeros | 3 elements | 130.8 | 79.3 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 2,031.0 | 1.65× faster |
| integer operator.subtract | 1,024 elements, int64 | 469.3 | 284.5 | 1.65× faster |
| atleast 2d | 1,024 elements | 330.8 | 200.1 | 1.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,365.0 | 2,639.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,365.0 | 2,639.0 | 1.65× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,547.8 | 1,539.8 | 1.65× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 537.0 | 324.2 | 1.66× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,015.0 | 610.0 | 1.66× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,578.2 | 3,350.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,015.0 | 609.5 | 1.67× faster |
| in-place bitwise or | 3 elements | 1,013.0 | 608.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 1,013.0 | 608.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,015.0 | 609.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,015.0 | 609.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,015.0 | 609.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,015.0 | 609.0 | 1.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 253.2 | 151.9 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 455.9 | 273.5 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 455.9 | 273.5 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,046.0 | 1,827.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,046.0 | 1,827.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,847.0 | 5,888.0 | 1.67× faster |
| floor divide | 1,024 elements | 4,357.3 | 2,603.6 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,060.8 | 4,214.2 | 1.68× faster |
| Output reuse: positive | 8 × 3, float64 | 288.7 | 172.2 | 1.68× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 13,356.9 | 7,952.4 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,756.0 | 2,233.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,756.0 | 2,233.0 | 1.68× faster |
| random.uniform | 1,024 elements | 4,668.6 | 2,771.7 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 400.8 | 237.6 | 1.69× faster |
| indices | 32 × 32 | 2,175.5 | 1,289.6 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,370.5 | 812.0 | 1.69× faster |
| prod | 1,024 elements | 1,894.9 | 1,120.9 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,350.0 | 1,979.5 | 1.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,192.5 | 3,655.0 | 1.69× faster |
| operator.xor | 1,024 elements | 444.3 | 261.9 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 344.4 | 202.6 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,451.5 | 2,030.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,452.0 | 2,030.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,452.0 | 2,030.0 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,726.0 | 1,015.0 | 1.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,710.5 | 1,005.0 | 1.70× faster |
| Output reuse: take | 8 × 3, float64 | 967.5 | 567.3 | 1.71× faster |
| Output reuse: sign | 8 × 3, float64 | 293.7 | 172.2 | 1.71× faster |
| Output reuse: isinf | 8 × 3, float64 | 293.7 | 172.2 | 1.71× faster |
| Output reuse: fabs | 8 × 3, float64 | 293.8 | 172.2 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,944.0 | 1,725.0 | 1.71× faster |
| bitwise or | 1,024 elements | 497.5 | 291.3 | 1.71× faster |
| integer subtract | 1,024 elements, int64 | 446.9 | 261.5 | 1.71× faster |
| operator.left shift | 1,024 elements | 507.1 | 296.7 | 1.71× faster |
| Output reuse: greater equal | 512 × 3, float64 | 536.9 | 314.1 | 1.71× faster |
| Output reuse: equal | 512 × 3, float64 | 536.9 | 314.0 | 1.71× faster |
| Output reuse: less equal | 512 × 3, float64 | 536.9 | 314.0 | 1.71× faster |
| integer abs | 1,024 elements, int64 | 407.4 | 238.2 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 393.7 | 230.1 | 1.71× faster |
| invert | 1,024 elements | 417.8 | 244.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,215.0 | 709.5 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,216.0 | 710.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,218.0 | 711.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,872.0 | 2,843.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,436.0 | 1,421.5 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,218.5 | 711.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,436.0 | 1,421.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,436.0 | 1,421.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,655.0 | 2,132.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,219.0 | 711.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,436.5 | 1,421.0 | 1.71× faster |
| logical not | 1,024 elements | 667.6 | 389.1 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 452.5 | 263.5 | 1.72× faster |
| 2D vector subtraction | pre-existing rows | 236.4 | 137.6 | 1.72× faster |
| bitwise and | 1,024 elements | 464.0 | 269.9 | 1.72× faster |
| log1p | 3 elements | 216.8 | 126.1 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,147.0 | 1,827.0 | 1.72× faster |
| bitwise not | 1,024 elements | 418.9 | 242.9 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,857.0 | 2,233.5 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,857.0 | 2,233.0 | 1.73× faster |
| integer operator.add | 1,024 elements, int64 | 448.1 | 258.7 | 1.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,604.0 | 2,080.5 | 1.73× faster |
| bitwise invert | 1,024 elements | 422.9 | 244.1 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,639.0 | 1,523.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,639.0 | 1,523.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,640.0 | 1,523.0 | 1.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,639.0 | 1,522.0 | 1.73× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 825.6 | 476.1 | 1.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,640.0 | 1,522.0 | 1.73× faster |
| log10 | 3 elements | 217.3 | 125.1 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,705.5 | 2,132.0 | 1.74× faster |
| 2D vector addition | pre-existing rows | 239.3 | 137.6 | 1.74× faster |
| Arguments: tobytes order | 8 × 3, float64 | 273.5 | 157.0 | 1.74× faster |
| Array method: all | 1,024 elements | 731.1 | 419.4 | 1.74× faster |
| bitwise xor | 1,024 elements | 433.6 | 248.0 | 1.75× faster |
| Output reuse: floor | 8 × 3, float64 | 283.6 | 162.1 | 1.75× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,619.0 | 2,640.0 | 1.75× faster |
| Output reuse: power | 8 × 3, float64 | 531.8 | 303.9 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,421.0 | 812.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,421.0 | 812.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,421.0 | 812.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,421.0 | 812.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,421.0 | 812.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,421.0 | 812.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,421.0 | 812.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,421.0 | 812.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,421.0 | 812.0 | 1.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,421.0 | 812.0 | 1.75× faster |
| Output reuse: ceil | 8 × 3, float64 | 283.7 | 162.1 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,553.0 | 2,030.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,553.0 | 2,030.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,132.0 | 1,218.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,132.0 | 1,218.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,132.0 | 1,218.0 | 1.75× faster |
| 2D vector component-wise multiplication | pre-existing rows | 243.5 | 139.1 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,421.5 | 812.0 | 1.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,421.5 | 812.0 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 450.1 | 257.1 | 1.75× faster |
| vecdot | 1,024 elements | 744.1 | 425.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,422.0 | 812.0 | 1.75× faster |
| Output reuse: vecdot | 8 × 3, float64 | 506.5 | 288.7 | 1.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 729.3 | 415.4 | 1.76× faster |
| integer divmod | 3 elements, int64 | 505.7 | 287.7 | 1.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,233.0 | 1,269.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,233.5 | 1,269.0 | 1.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,501.0 | 7,664.5 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,557.0 | 5,990.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.5 | 1,929.0 | 1.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,603.0 | 7,715.0 | 1.76× faster |
| 3D vector addition | pre-existing rows | 243.9 | 138.3 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,045.0 | 1,726.0 | 1.76× faster |
| integer divmod | 1,024 elements, int64 | 1,919.5 | 1,086.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,334.0 | 1,320.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,335.0 | 1,320.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,335.0 | 1,319.5 | 1.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,335.0 | 1,319.5 | 1.77× faster |
| floor divide | 3 elements | 236.9 | 133.8 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,963.5 | 6,192.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,147.0 | 1,776.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,771.0 | 2,690.5 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,987.6 | 2,243.2 | 1.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,537.0 | 1,421.5 | 1.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,269.5 | 711.0 | 1.79× faster |
| 3D vector component-wise multiplication | pre-existing rows | 250.7 | 139.9 | 1.79× faster |
| arcsin | 3 elements | 219.8 | 122.6 | 1.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,640.0 | 1,472.0 | 1.79× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,096.0 | 1,726.0 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 800.3 | 445.7 | 1.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,294.0 | 3,502.5 | 1.80× faster |
| Output reuse: take | 512 × 3, float64 | 1,838.7 | 1,023.2 | 1.80× faster |
| iterable | 3 elements | 113.0 | 62.8 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,741.0 | 1,523.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,741.0 | 1,523.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,963.0 | 6,091.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,655.0 | 2,030.0 | 1.80× faster |
| Output reuse: right shift | 8 × 3, int64 | 455.9 | 253.2 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,824.0 | 1,013.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,741.0 | 1,522.0 | 1.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,741.0 | 1,522.0 | 1.80× faster |
| Output reuse: floor divide | 8 × 3, float64 | 476.1 | 263.4 | 1.81× faster |
| integer minimum | 1,024 elements, int64 | 423.3 | 234.0 | 1.81× faster |
| arcsinh | 3 elements | 224.9 | 124.1 | 1.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,472.0 | 812.0 | 1.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,349.5 | 7,360.0 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,974.0 | 2,741.0 | 1.81× faster |
| integer operator.less equal | 1,024 elements, int64 | 422.9 | 232.6 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,147.0 | 1,726.0 | 1.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,761.0 | 5,888.0 | 1.83× faster |
| integer operator.absolute | 1,024 elements, int64 | 423.8 | 231.5 | 1.83× faster |
| rint | 3 elements | 219.8 | 120.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,116.0 | 609.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,025.0 | 2,741.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,233.0 | 1,218.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,117.0 | 609.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,117.0 | 609.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,117.0 | 609.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,117.0 | 609.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,117.0 | 609.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,117.0 | 609.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,117.0 | 609.0 | 1.83× faster |
| squeeze | 1 × 16 × 64 | 203.6 | 110.9 | 1.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,451.5 | 1,878.0 | 1.84× faster |
| Output reuse: remainder | 8 × 3, float64 | 466.0 | 253.3 | 1.84× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.0 | 253.3 | 1.84× faster |
| logical xor | 3 elements | 229.6 | 124.5 | 1.84× faster |
| arctan2 | 3 elements | 244.6 | 132.5 | 1.85× faster |
| unique: return counts | 512 elements | 6,222.9 | 3,370.3 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,873.0 | 2,639.0 | 1.85× faster |
| integer absolute | 1,024 elements, int64 | 421.4 | 228.1 | 1.85× faster |
| logical or | 3 elements | 229.9 | 124.4 | 1.85× faster |
| array split | 1,024 elements | 4,092.2 | 2,207.4 | 1.85× faster |
| integer operator.greater | 1,024 elements, int64 | 418.7 | 225.7 | 1.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,319.0 | 711.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,319.0 | 711.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,319.5 | 710.9 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,320.0 | 711.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,639.5 | 1,421.0 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,320.0 | 710.5 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,640.0 | 1,421.0 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,002.9 | 4,305.4 | 1.86× faster |
| signbit | 1,024 elements | 290.7 | 156.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,842.0 | 1,523.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,842.0 | 1,523.0 | 1.87× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,842.5 | 1,522.5 | 1.87× faster |
| arange | 3 elements | 244.9 | 131.1 | 1.87× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,833.6 | 977.6 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,046.0 | 1,624.0 | 1.88× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,086.2 | 578.6 | 1.88× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,469.9 | 14,613.1 | 1.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,248.0 | 1,726.0 | 1.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,248.0 | 1,726.0 | 1.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,497.0 | 3,451.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,248.5 | 1,725.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,050.0 | 5,329.5 | 1.89× faster |
| true divide | 3 elements | 224.3 | 118.9 | 1.89× faster |
| frombuffer.writable | 3 elements | 172.7 | 91.2 | 1.89× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,117.2 | 1,114.3 | 1.90× faster |
| square | 3 elements | 211.2 | 110.9 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,263.0 | 2,234.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,264.0 | 2,233.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,132.0 | 1,116.5 | 1.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 353.7 | 185.2 | 1.91× faster |
| expm1 | 3 elements | 233.5 | 122.1 | 1.91× faster |
| where(condition): 1d | 512 elements | 1,010.1 | 527.9 | 1.91× faster |
| integer power | 1,024 elements, int64 | 1,277.3 | 667.3 | 1.91× faster |
| hypot | 3 elements | 219.8 | 114.7 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,167.5 | 609.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,152.0 | 5,278.5 | 1.92× faster |
| empty like | 3 elements | 182.4 | 94.7 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,741.0 | 1,421.5 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,741.0 | 1,421.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,741.0 | 1,421.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,741.0 | 1,421.0 | 1.93× faster |
| Array method: astype | 3 elements | 213.2 | 110.4 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 1,287.2 | 666.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,944.0 | 1,523.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,944.0 | 1,523.0 | 1.93× faster |
| isscalar | 3 elements | 483.7 | 250.2 | 1.93× faster |
| isscalar | 1,024 elements | 485.2 | 250.2 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,847.0 | 5,076.0 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,350.0 | 1,726.0 | 1.94× faster |
| integer operator.multiply | 1,024 elements, int64 | 620.1 | 319.0 | 1.94× faster |
| integer less equal | 3 elements, int64 | 210.0 | 108.0 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,553.0 | 1,827.0 | 1.94× faster |
| argmin | 1,024 elements | 981.6 | 504.0 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 1,298.5 | 666.6 | 1.95× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 374.9 | 192.4 | 1.95× faster |
| sum method: out | 8 × 4 × 3, float64 | 913.6 | 467.0 | 1.96× faster |
| maximum | 3 elements | 227.8 | 116.4 | 1.96× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 25,800.1 | 13,176.6 | 1.96× faster |
| logical or | 1,024 elements | 705.8 | 360.4 | 1.96× faster |
| copysign | 3 elements | 255.3 | 130.2 | 1.96× faster |
| minimum | 3 elements | 232.7 | 118.6 | 1.96× faster |
| sinh | 3 elements | 224.9 | 114.5 | 1.96× faster |
| 3D vector subtraction | pre-existing rows | 273.3 | 139.0 | 1.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 638.2 | 324.1 | 1.97× faster |
| integer maximum | 1,024 elements, int64 | 450.1 | 227.8 | 1.98× faster |
| right shift | 3 elements | 227.0 | 114.4 | 1.98× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,327.1 | 668.6 | 1.98× faster |
| integer operator.invert | 1,024 elements, int64 | 466.6 | 234.5 | 1.99× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,015.9 | 1,013.0 | 1.99× faster |
| ceil | 3 elements | 208.7 | 104.8 | 1.99× faster |
| integer true divide | 1,024 elements, int64 | 1,093.4 | 548.8 | 1.99× faster |
| integer multiply | 3 elements, int64 | 226.8 | 113.8 | 1.99× faster |
| logical and | 3 elements | 231.4 | 116.1 | 1.99× faster |
| integer power | 3 elements, int64 | 223.6 | 111.9 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,639.0 | 1,320.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,436.0 | 1,218.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,929.0 | 964.5 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,218.0 | 609.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,218.0 | 609.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,218.0 | 609.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,218.0 | 609.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,218.0 | 609.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,761.0 | 5,380.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,436.5 | 1,218.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,264.0 | 2,131.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,061.0 | 2,030.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,655.0 | 1,827.0 | 2.00× faster |
| integer floor divide | 3 elements, int64 | 224.7 | 112.3 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,233.0 | 1,116.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,828.0 | 913.0 | 2.00× faster |
| floor | 3 elements | 210.8 | 105.2 | 2.00× faster |
| integer pow | 3 elements, int64 | 225.3 | 112.4 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,634.0 | 1,807.9 | 2.01× faster |
| linalg.norm | 1,024 elements | 1,042.2 | 518.0 | 2.01× faster |
| interp.periodic | 1,024 elements | 21,650.6 | 10,755.4 | 2.01× faster |
| integer operator.not equal | 1,024 elements, int64 | 454.8 | 225.8 | 2.01× faster |
| less | 3 elements | 224.8 | 111.5 | 2.02× faster |
| split | 1,024 elements | 4,532.8 | 2,245.9 | 2.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 376.3 | 185.9 | 2.02× faster |
| integer not equal | 3 elements, int64 | 225.7 | 111.1 | 2.03× faster |
| integer equal | 3 elements, int64 | 223.7 | 110.1 | 2.03× faster |
| integer greater equal | 3 elements, int64 | 228.9 | 112.6 | 2.03× faster |
| left shift | 3 elements | 230.4 | 113.2 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,893.5 | 1,421.0 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,380.0 | 2,639.0 | 2.04× faster |
| bitwise and | 3 elements | 229.6 | 112.6 | 2.04× faster |
| cos | 3 elements | 212.7 | 103.9 | 2.05× faster |
| greater | 3 elements | 227.8 | 111.1 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 405.2 | 197.6 | 2.05× faster |
| integer greater | 3 elements, int64 | 226.7 | 110.5 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 395.0 | 192.5 | 2.05× faster |
| Output reuse: multiply | 8 × 3, float64 | 395.1 | 192.5 | 2.05× faster |
| Output reuse: divide | 8 × 3, float64 | 395.1 | 192.5 | 2.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,165.2 | 14,202.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,756.0 | 1,827.0 | 2.06× faster |
| integer less | 3 elements, int64 | 228.1 | 110.9 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,553.0 | 1,726.0 | 2.06× faster |
| sin | 3 elements | 206.7 | 100.4 | 2.06× faster |
| Output reuse: less | 512 × 3, float64 | 648.3 | 314.1 | 2.06× faster |
| array split | 3 elements | 3,619.6 | 1,753.1 | 2.06× faster |
| tan | 3 elements | 211.0 | 102.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,944.0 | 1,421.0 | 2.07× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,701.9 | 820.6 | 2.07× faster |
| integer maximum | 3 elements, int64 | 225.8 | 108.8 | 2.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,740.5 | 1,320.0 | 2.08× faster |
| equal | 3 elements | 231.7 | 111.6 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,741.0 | 1,320.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,741.0 | 1,319.5 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,741.0 | 1,319.0 | 2.08× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.2 | 192.5 | 2.08× faster |
| bitwise or | 3 elements | 247.7 | 119.1 | 2.08× faster |
| log | 3 elements | 209.7 | 100.8 | 2.08× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,640.0 | 1,269.0 | 2.08× faster |
| empty like | 1,024 elements | 193.0 | 92.7 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,537.0 | 1,218.5 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,538.0 | 1,218.1 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,538.0 | 1,218.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,538.0 | 1,218.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,335.0 | 1,117.0 | 2.09× faster |
| bitwise invert | 3 elements | 200.9 | 96.1 | 2.09× faster |
| Output reuse: hypot | 8 × 3, float64 | 466.0 | 222.9 | 2.09× faster |
| isnan | 3 elements | 207.7 | 99.3 | 2.09× faster |
| arccos | 3 elements | 212.6 | 101.6 | 2.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,327.6 | 14,460.8 | 2.10× faster |
| integer divide | 1,024 elements, int64 | 1,150.5 | 548.4 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,131.5 | 1,015.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,132.0 | 1,015.0 | 2.10× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,575.3 | 749.7 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,162.0 | 1,979.5 | 2.10× faster |
| bitwise xor | 3 elements | 212.2 | 100.9 | 2.10× faster |
| not equal | 3 elements | 251.4 | 119.5 | 2.10× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 405.2 | 192.5 | 2.10× faster |
| Output reuse: maximum | 8 × 3, float64 | 405.2 | 192.5 | 2.10× faster |
| Output reuse: minimum | 8 × 3, float64 | 405.2 | 192.5 | 2.10× faster |
| Output reuse: subtract | 8 × 3, float64 | 405.2 | 192.4 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,929.0 | 914.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,929.0 | 913.5 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,929.0 | 913.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,929.0 | 913.0 | 2.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,791.5 | 1,320.0 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,791.5 | 1,319.5 | 2.12× faster |
| integer add | 3 elements, int64 | 226.2 | 106.9 | 2.12× faster |
| integer remainder | 3 elements, int64 | 229.7 | 108.2 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,451.0 | 1,624.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,451.0 | 1,624.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,452.0 | 1,624.1 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,452.0 | 1,624.0 | 2.13× faster |
| frombuffer | 1,024 elements | 195.0 | 91.7 | 2.13× faster |
| isinf | 3 elements | 211.2 | 99.3 | 2.13× faster |
| frombuffer | 3 elements | 194.0 | 91.2 | 2.13× faster |
| copy | 1,024 elements | 431.0 | 202.6 | 2.13× faster |
| copy | 3 elements | 260.9 | 122.6 | 2.13× faster |
| integer positive | 3 elements, int64 | 203.6 | 95.6 | 2.13× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,316.9 | 618.0 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,197.0 | 6,192.0 | 2.13× faster |
| integer mod | 3 elements, int64 | 230.2 | 108.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,249.0 | 1,523.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,249.0 | 1,523.0 | 2.13× faster |
| sign | 3 elements | 201.1 | 94.2 | 2.13× faster |
| trunc | 3 elements | 246.7 | 115.5 | 2.14× faster |
| split | 3 elements | 3,898.7 | 1,823.5 | 2.14× faster |
| operator.divmod | 3 elements | 576.5 | 269.3 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,045.0 | 1,421.5 | 2.14× faster |
| sqrt | 3 elements | 192.8 | 90.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,045.0 | 1,421.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,046.0 | 1,421.0 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,705.5 | 1,726.0 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,182.5 | 1,016.0 | 2.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,182.5 | 1,015.0 | 2.15× faster |
| where | 1,024 elements | 942.8 | 438.3 | 2.15× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,005.0 | 467.0 | 2.15× faster |
| signbit | 3 elements | 212.7 | 98.8 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 237.7 | 110.4 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,842.0 | 1,319.0 | 2.15× faster |
| logical not | 3 elements | 209.2 | 96.9 | 2.16× faster |
| bitwise not | 3 elements | 207.5 | 96.1 | 2.16× faster |
| positive | 3 elements | 208.5 | 96.5 | 2.16× faster |
| integer minimum | 3 elements, int64 | 227.3 | 105.2 | 2.16× faster |
| integer subtract | 3 elements, int64 | 232.2 | 107.2 | 2.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 395.1 | 182.4 | 2.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 395.1 | 182.4 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,639.0 | 1,218.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,639.0 | 1,218.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,639.5 | 1,218.0 | 2.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,640.0 | 1,218.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,640.0 | 1,218.0 | 2.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,979.5 | 913.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,756.0 | 1,726.0 | 2.18× faster |
| frombuffer.writable | 1,024 elements | 199.6 | 91.7 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,756.0 | 1,725.5 | 2.18× faster |
| invert | 3 elements | 207.5 | 95.3 | 2.18× faster |
| integer abs | 3 elements, int64 | 200.8 | 91.9 | 2.18× faster |
| integer negative | 3 elements, int64 | 203.8 | 93.2 | 2.19× faster |
| isfinite | 3 elements | 216.3 | 98.8 | 2.19× faster |
| size | 3 elements | 184.4 | 84.1 | 2.19× faster |
| integer operator.greater equal | 3 elements, int64 | 244.1 | 111.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,233.0 | 1,015.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,233.0 | 1,015.0 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,963.0 | 4,974.0 | 2.20× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,690.0 | 1,218.1 | 2.21× faster |
| bool | scalar 1,024 | 162.1 | 73.4 | 2.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,690.0 | 1,218.0 | 2.21× faster |
| integer operator.less | 3 elements, int64 | 248.2 | 112.3 | 2.21× faster |
| 2D vector unary plus | pre-existing rows | 204.6 | 92.5 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,147.0 | 1,422.0 | 2.21× faster |
| 2D vector absolute value | pre-existing rows | 193.8 | 87.3 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,030.0 | 914.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,030.0 | 914.0 | 2.22× faster |
| integer operator.not equal | 3 elements, int64 | 244.9 | 110.2 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,030.0 | 913.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,030.0 | 913.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,030.0 | 913.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,030.0 | 913.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,030.0 | 913.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,030.0 | 913.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,030.0 | 913.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,030.0 | 913.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,030.5 | 913.0 | 2.22× faster |
| bool | scalar 3 | 164.6 | 73.9 | 2.23× faster |
| integer operator.invert | 3 elements, int64 | 220.9 | 99.1 | 2.23× faster |
| operator.floordiv | 3 elements | 266.6 | 119.6 | 2.23× faster |
| Output reuse: round | 8 × 3, float64 | 678.7 | 303.9 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 247.6 | 110.8 | 2.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,929.0 | 863.0 | 2.24× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,929.0 | 863.0 | 2.24× faster |
| shape | 1,024 elements | 158.5 | 70.9 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 246.6 | 110.3 | 2.24× faster |
| integer operator.equal | 3 elements, int64 | 229.2 | 102.3 | 2.24× faster |
| integer operator.add | 3 elements, int64 | 230.2 | 102.5 | 2.25× faster |
| diagonal | 32 × 32 | 490.3 | 218.3 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,741.0 | 1,219.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,741.0 | 1,218.5 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,827.0 | 812.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,827.0 | 812.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,827.0 | 812.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,741.0 | 1,218.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,741.0 | 1,218.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,741.0 | 1,218.0 | 2.25× faster |
| exp | 3 elements | 226.9 | 100.8 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,828.0 | 812.0 | 2.25× faster |
| log2 | 3 elements | 235.0 | 104.3 | 2.25× faster |
| operator.left shift | 3 elements | 250.5 | 111.0 | 2.26× faster |
| 3D vector unary plus | pre-existing rows | 208.3 | 92.3 | 2.26× faster |
| integer absolute | 3 elements, int64 | 207.4 | 91.8 | 2.26× faster |
| integer operator.multiply | 3 elements, int64 | 242.5 | 107.3 | 2.26× faster |
| operator.right shift | 3 elements | 250.2 | 110.5 | 2.26× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,411.0 | 1,063.6 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 436.1 | 192.2 | 2.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,989.0 | 2,639.0 | 2.27× faster |
| atleast 2d | 3 elements | 385.5 | 169.7 | 2.27× faster |
| 3D vector absolute value | pre-existing rows | 199.0 | 87.6 | 2.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,538.0 | 1,116.0 | 2.27× faster |
| Output reuse: fmax | 8 × 3, float64 | 415.3 | 182.4 | 2.28× faster |
| negative | 3 elements | 206.8 | 90.6 | 2.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,249.0 | 1,421.5 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,248.0 | 1,421.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,832.0 | 3,857.5 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,791.5 | 1,218.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,335.0 | 1,015.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,335.0 | 1,015.0 | 2.30× faster |
| diagonal | 1 × 3 | 504.5 | 218.8 | 2.31× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,144.7 | 496.4 | 2.31× faster |
| result type | 3 elements | 154.2 | 66.8 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,756.0 | 1,625.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,878.0 | 812.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,878.0 | 812.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,878.5 | 812.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,878.5 | 812.0 | 2.31× faster |
| result type | 1,024 elements | 154.8 | 66.8 | 2.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,888.0 | 2,538.0 | 2.32× faster |
| absolute | 3 elements | 210.7 | 90.8 | 2.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,598.0 | 2,843.0 | 2.32× faster |
| Output reuse: equal | 8 × 3, float64 | 400.1 | 172.2 | 2.32× faster |
| integer operator.greater | 3 elements, int64 | 244.9 | 105.3 | 2.33× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,367.6 | 587.6 | 2.33× faster |
| abs | 3 elements | 210.3 | 90.2 | 2.33× faster |
| column stack | 1,024 elements | 1,573.8 | 674.7 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,842.0 | 1,218.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,527.0 | 3,654.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,527.5 | 3,654.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,131.0 | 913.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,843.0 | 1,218.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,843.0 | 1,218.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,132.0 | 913.0 | 2.34× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,132.0 | 913.0 | 2.34× faster |
| normalize | 1,024 elements | 1,879.2 | 802.6 | 2.34× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,741.0 | 741.1 | 2.35× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,030.0 | 863.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,030.0 | 863.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,030.0 | 863.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,030.0 | 863.0 | 2.35× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,030.0 | 863.0 | 2.35× faster |
| Output reuse: greater | 8 × 3, float64 | 405.3 | 172.3 | 2.35× faster |
| Output reuse: less equal | 8 × 3, float64 | 405.2 | 172.2 | 2.35× faster |
| Output reuse: greater equal | 8 × 3, float64 | 405.2 | 172.2 | 2.35× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,030.0 | 862.5 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,030.5 | 862.5 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,350.0 | 1,421.5 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,350.0 | 1,421.0 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,350.0 | 1,421.0 | 2.36× faster |
| Output reuse: copysign | 512 × 3, float64 | 932.0 | 395.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,639.0 | 1,117.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,640.0 | 1,117.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,640.0 | 1,117.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,640.0 | 1,117.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,640.0 | 1,117.0 | 2.36× faster |
| integer operator.absolute | 3 elements, int64 | 213.0 | 90.1 | 2.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,640.0 | 1,116.5 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,639.5 | 1,116.0 | 2.37× faster |
| 3D vector negation | pre-existing rows | 207.1 | 87.5 | 2.37× faster |
| arctan | 3 elements | 241.1 | 101.8 | 2.37× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,527.8 | 644.6 | 2.37× faster |
| Arguments: reshape copy | 512 × 3, float64 | 937.1 | 395.1 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,929.0 | 813.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,928.0 | 812.5 | 2.37× faster |
| integer operator.negative | 3 elements, int64 | 218.8 | 92.2 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,929.0 | 812.5 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,929.0 | 812.5 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,929.0 | 812.5 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,928.0 | 812.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,928.5 | 812.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,928.5 | 812.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,928.5 | 812.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,928.5 | 812.0 | 2.38× faster |
| Array method: max | 3 elements | 335.9 | 141.4 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,929.0 | 812.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,929.0 | 812.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,929.0 | 812.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,929.0 | 812.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,929.0 | 812.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,929.0 | 812.0 | 2.38× faster |
| integer operator.subtract | 3 elements, int64 | 252.0 | 106.0 | 2.38× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,605.0 | 2,775.7 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,147.0 | 1,320.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,147.0 | 1,320.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,147.0 | 1,320.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,147.0 | 1,320.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,147.0 | 1,319.0 | 2.39× faster |
| integer operator.positive | 3 elements, int64 | 219.7 | 91.9 | 2.39× faster |
| 3D vector component-wise division | pre-existing rows | 266.6 | 111.3 | 2.40× faster |
| ones | 1,024 elements | 703.3 | 293.4 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,436.0 | 1,016.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,436.0 | 1,015.5 | 2.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,091.0 | 2,538.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,437.0 | 1,015.0 | 2.40× faster |
| Array method: min | 3 elements | 335.7 | 139.4 | 2.41× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,690.0 | 1,117.0 | 2.41× faster |
| Output reuse: less | 8 × 3, float64 | 415.3 | 172.3 | 2.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 415.4 | 172.2 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,106.4 | 873.0 | 2.41× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,522.7 | 629.4 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,452.0 | 1,421.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,979.5 | 812.5 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,979.5 | 812.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,979.5 | 812.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,979.5 | 812.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,979.5 | 812.0 | 2.44× faster |
| less equal | 3 elements | 251.1 | 102.9 | 2.44× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,441.0 | 3,857.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,741.0 | 1,117.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,741.0 | 1,117.0 | 2.45× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,695.3 | 690.3 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,264.0 | 1,726.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,552.5 | 5,481.0 | 2.47× faster |
| fmin.different | 3 elements | 243.1 | 98.3 | 2.47× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,636.8 | 1,468.9 | 2.48× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 678.7 | 273.6 | 2.48× faster |
| unravel index | 1,024 elements | 1,727.7 | 695.4 | 2.48× faster |
| diag | 3 elements | 705.1 | 283.7 | 2.49× faster |
| Arguments: full like shape | 512 × 3, float64 | 982.7 | 395.0 | 2.49× faster |
| integer operator.less equal | 3 elements, int64 | 267.3 | 107.4 | 2.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,030.0 | 812.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,030.0 | 812.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,030.0 | 812.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,030.0 | 812.5 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,030.0 | 812.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,806.5 | 1,523.0 | 2.50× faster |
| Arguments: reshape copy | 8 × 3, float64 | 709.1 | 283.7 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,537.0 | 1,015.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,030.0 | 812.1 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,031.0 | 812.5 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,136.0 | 3,654.5 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,136.0 | 3,654.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,030.0 | 812.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,030.0 | 812.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,030.0 | 812.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,030.0 | 812.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,030.0 | 812.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,030.0 | 812.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,030.0 | 812.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,030.0 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,030.0 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,030.0 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,030.0 | 812.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,030.0 | 812.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,030.0 | 812.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,030.0 | 812.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,030.0 | 812.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,030.0 | 812.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,030.1 | 812.0 | 2.50× faster |
| 2D vector component-wise division | pre-existing rows | 265.3 | 106.1 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,538.0 | 1,015.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,030.5 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,030.5 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,030.5 | 812.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,030.5 | 812.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,030.5 | 812.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,031.0 | 812.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,031.0 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,031.0 | 812.0 | 2.50× faster |
| Output reuse: stack | 512 × 3, float64 | 4,827.1 | 1,929.8 | 2.50× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,441.0 | 3,756.0 | 2.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,283.0 | 4,873.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,014.5 | 4,365.0 | 2.52× faster |
| squared distance | 1,024 elements | 1,106.7 | 438.5 | 2.52× faster |
| transpose | 16 × 64 | 272.5 | 107.9 | 2.53× faster |
| Arguments: unique equal nan | 512 elements | 6,007.2 | 2,365.5 | 2.54× faster |
| copysign | 1,024 elements | 685.3 | 269.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,349.5 | 5,227.5 | 2.55× faster |
| size | 1,024 elements | 203.1 | 79.5 | 2.55× faster |
| operator.xor | 3 elements | 261.1 | 102.1 | 2.56× faster |
| column stack | 3 elements | 1,053.6 | 411.8 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,080.5 | 812.5 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,081.0 | 812.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,081.5 | 812.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,081.5 | 812.0 | 2.56× faster |
| divide | 3 elements | 355.8 | 138.2 | 2.57× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 992.8 | 385.0 | 2.58× faster |
| 2D vector negation | pre-existing rows | 223.7 | 86.7 | 2.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,624.2 | 629.4 | 2.58× faster |
| intp | scalar 1,024 | 186.9 | 72.4 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,147.0 | 1,218.0 | 2.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,918.6 | 741.1 | 2.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,989.7 | 766.4 | 2.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,609.0 | 619.2 | 2.60× faster |
| int64 | scalar 3 | 186.9 | 71.9 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,639.0 | 1,015.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,639.5 | 1,015.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,640.0 | 1,015.0 | 2.60× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 287.2 | 110.4 | 2.60× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,002.9 | 385.0 | 2.60× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,083.9 | 415.4 | 2.61× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,908.4 | 730.9 | 2.61× faster |
| searchsorted | 1,024 elements | 8,491.8 | 3,247.8 | 2.61× faster |
| repeat | 1,024 elements | 1,689.7 | 645.3 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,131.0 | 812.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,131.5 | 812.0 | 2.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,197.5 | 1,218.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,132.0 | 812.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,132.0 | 812.0 | 2.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,396.0 | 2,436.0 | 2.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,132.0 | 812.0 | 2.63× faster |
| full | 1,024 elements | 602.8 | 229.4 | 2.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,944.0 | 1,117.0 | 2.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,888.0 | 2,234.0 | 2.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,888.0 | 2,233.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,709.5 | 4,060.0 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,294.0 | 2,385.5 | 2.64× faster |
| array equiv | 1,024 elements | 1,224.3 | 464.0 | 2.64× faster |
| integer operator.remainder | 3 elements, int64 | 274.9 | 104.1 | 2.64× faster |
| unravel index | 3 elements | 494.9 | 187.4 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,756.0 | 1,421.0 | 2.64× faster |
| around.decimals | 3 elements | 1,373.2 | 519.2 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,761.0 | 4,061.0 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,193.0 | 2,335.0 | 2.65× faster |
| random.rand | 3 elements | 341.9 | 128.7 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,532.5 | 2,080.5 | 2.66× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,187.7 | 446.6 | 2.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,248.0 | 1,218.5 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,685.0 | 2,132.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,248.0 | 1,218.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,248.0 | 1,218.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,248.0 | 1,218.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,248.0 | 1,218.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,437.0 | 913.0 | 2.67× faster |
| Array method: prod | 3 elements | 425.5 | 159.0 | 2.68× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.8 | 314.1 | 2.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.5 | 1,269.0 | 2.68× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,621.6 | 1,347.3 | 2.69× faster |
| round.decimals | 3 elements | 1,655.3 | 615.4 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,294.0 | 2,335.0 | 2.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,598.0 | 2,436.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,456.0 | 3,858.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,929.0 | 711.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,929.0 | 711.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,929.0 | 711.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,929.0 | 711.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,929.0 | 710.9 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,857.0 | 1,421.0 | 2.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,858.0 | 1,421.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,929.0 | 710.0 | 2.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,045.0 | 1,116.0 | 2.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,685.0 | 2,080.5 | 2.73× faster |
| vstack | 1,024 elements | 1,537.3 | 560.7 | 2.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,989.0 | 2,182.5 | 2.74× faster |
| Arguments: index range | 512 × 3, float64 | 17,312.8 | 6,301.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,233.0 | 812.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 2,436.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,233.5 | 812.0 | 2.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,584.0 | 2,030.0 | 2.75× faster |
| divmod | 3 elements | 501.7 | 181.8 | 2.76× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,944.0 | 1,065.5 | 2.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,654.0 | 1,319.5 | 2.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,959.0 | 1,421.0 | 2.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,959.0 | 1,421.0 | 2.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,959.0 | 1,421.0 | 2.79× faster |
| Arguments: interp period | 512 elements | 8,256.3 | 2,963.1 | 2.79× faster |
| array equal | 1,024 elements | 952.8 | 341.9 | 2.79× faster |
| nonzero | 3 elements | 374.3 | 134.2 | 2.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,091.0 | 2,182.5 | 2.79× faster |
| full like | 1,024 elements | 714.2 | 255.8 | 2.79× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,387.9 | 496.4 | 2.80× faster |
| shape | 3 elements | 180.3 | 64.3 | 2.80× faster |
| Output reuse: clip | 8 × 3, float64 | 1,251.1 | 445.7 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,147.0 | 1,117.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,147.0 | 1,117.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,147.0 | 1,117.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,147.0 | 1,117.0 | 2.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,294.0 | 2,233.0 | 2.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,974.5 | 700.4 | 2.82× faster |
| diag | 32 elements | 886.4 | 314.0 | 2.82× faster |
| integer operator.positive | 1,024 elements, int64 | 476.9 | 168.4 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,040.0 | 2,132.0 | 2.83× faster |
| sort | 3 elements, non-monotonic | 500.9 | 176.3 | 2.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,344.5 | 2,233.0 | 2.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 547.0 | 192.5 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,756.0 | 1,319.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,030.0 | 711.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,030.0 | 711.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,030.0 | 711.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,030.0 | 711.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,030.0 | 711.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,030.0 | 711.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,030.0 | 711.0 | 2.86× faster |
| fliplr | 3 elements | 243.1 | 85.1 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,197.5 | 1,117.0 | 2.86× faster |
| nanmin | 1,024 elements, finite/NaN | 1,622.4 | 565.8 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,699.5 | 2,335.0 | 2.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,685.0 | 1,979.5 | 2.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,685.0 | 1,979.5 | 2.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,837.0 | 2,031.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,334.5 | 812.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,334.5 | 812.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,335.0 | 812.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,335.0 | 812.0 | 2.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,989.7 | 690.3 | 2.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,639.5 | 914.0 | 2.89× faster |
| stack | 1,024 elements | 1,659.8 | 574.3 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,502.0 | 4,670.0 | 2.89× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,656.3 | 572.4 | 2.89× faster |
| count nonzero | 3 elements | 225.9 | 78.0 | 2.90× faster |
| Output reuse: stack | 8 × 3, float64 | 1,555.0 | 536.9 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,944.0 | 1,015.0 | 2.90× faster |
| Array protocol: iter | 3 int64 elements | 417.3 | 143.8 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,248.0 | 1,117.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,248.0 | 1,117.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,248.0 | 1,117.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,248.5 | 1,117.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,248.5 | 1,117.0 | 2.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,497.0 | 2,233.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,249.0 | 1,116.5 | 2.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,553.0 | 1,219.0 | 2.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,553.0 | 1,218.5 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,553.0 | 1,218.0 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,553.0 | 1,218.0 | 2.92× faster |
| where(condition): 2d | 512 × 2 | 4,116.4 | 1,411.1 | 2.92× faster |
| array equiv | 3 elements | 963.9 | 329.2 | 2.93× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,661.4 | 567.3 | 2.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,538.0 | 862.5 | 2.94× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,614.1 | 548.2 | 2.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,989.0 | 2,031.0 | 2.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,994.5 | 1,015.0 | 2.95× faster |
| matmul | 1,024 elements | 771.6 | 259.3 | 2.98× faster |
| linspace: dtype=float64 | 512 samples | 2,872.9 | 964.4 | 2.98× faster |
| Output reuse: positive | 512 × 3, float64 | 845.9 | 283.6 | 2.98× faster |
| Arguments: index range | 8 × 3, float64 | 1,271.3 | 425.5 | 2.99× faster |
| Array method: sum | 1,024 elements | 481.0 | 160.8 | 2.99× faster |
| int64 | scalar 1,024 | 184.9 | 61.8 | 2.99× faster |
| clip | 1,024 elements | 1,526.2 | 509.7 | 2.99× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,250.1 | 7,090.3 | 3.00× faster |
| nanmax | 1,024 elements, finite/NaN | 1,653.8 | 551.6 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 1,117.0 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,853.8 | 618.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,396.0 | 2,132.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,046.0 | 1,015.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,437.0 | 812.0 | 3.00× faster |
| Array method: any | 3 elements | 636.2 | 211.2 | 3.01× faster |
| random.randint | 1,024 elements | 9,028.7 | 2,992.0 | 3.02× faster |
| isneginf | 1,024 elements | 955.8 | 316.6 | 3.02× faster |
| intp | scalar 3 | 217.3 | 71.9 | 3.02× faster |
| vstack | 3 elements | 1,195.9 | 395.1 | 3.03× faster |
| fliplr | 1,024 elements | 254.8 | 84.1 | 3.03× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,864.0 | 612.9 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,553.0 | 1,167.5 | 3.04× faster |
| Output reuse: argmax | 8 × 3, float64 | 709.1 | 233.0 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,298.0 | 4,365.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,584.0 | 1,827.0 | 3.06× faster |
| reshape | 1,024 elements | 497.4 | 162.6 | 3.06× faster |
| Array protocol: iter | 1,024 int64 elements | 21,365.8 | 6,982.1 | 3.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,487.5 | 812.0 | 3.06× faster |
| Arguments: index tuple | 8 × 3, float64 | 932.0 | 303.9 | 3.07× faster |
| eye | 32 × 32 | 885.9 | 288.7 | 3.07× faster |
| nonzero | 1,024 elements | 2,069.1 | 674.2 | 3.07× faster |
| trace | 1 × 3 | 704.6 | 229.4 | 3.07× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 458.3 | 149.0 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,061.0 | 1,320.0 | 3.08× faster |
| matmul | 3 elements | 423.5 | 137.5 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,756.0 | 1,219.0 | 3.08× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,996.4 | 1,296.7 | 3.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,756.0 | 1,218.0 | 3.08× faster |
| eye | 2 × 2 | 657.5 | 213.2 | 3.08× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,094.0 | 354.6 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,451.0 | 1,116.0 | 3.09× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,695.3 | 548.2 | 3.09× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,319.7 | 426.4 | 3.09× faster |
| outer | 1,024 elements | 6,216.5 | 2,003.3 | 3.10× faster |
| Arguments: std correction | 512 × 3, float64 | 12,749.1 | 4,102.8 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,684.5 | 1,828.0 | 3.11× faster |
| Arguments: full like shape | 8 × 3, float64 | 759.8 | 243.1 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,538.0 | 812.0 | 3.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,233.0 | 711.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,233.0 | 710.9 | 3.14× faster |
| positive | 1,024 elements | 569.5 | 181.3 | 3.14× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,111.5 | 670.0 | 3.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,888.2 | 593.8 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,553.0 | 1,116.5 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,553.0 | 1,116.0 | 3.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,583.7 | 497.4 | 3.18× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,588.0 | 812.0 | 3.19× faster |
| Output reuse: sum | 512 × 3, float64 | 4,786.5 | 1,499.3 | 3.19× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 458.9 | 143.3 | 3.20× faster |
| all | 1,024 elements | 1,232.6 | 384.9 | 3.20× faster |
| flatnonzero | 1,024 elements | 2,327.4 | 722.3 | 3.22× faster |
| left shift | 1,024 elements | 1,036.9 | 321.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,452.0 | 1,066.0 | 3.24× faster |
| 3D vector addition | indexed row, tuple as right operand | 493.3 | 152.2 | 3.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,583.6 | 487.2 | 3.25× faster |
| round | 1,024 elements | 741.8 | 228.0 | 3.25× faster |
| stack | 3 elements | 1,227.7 | 377.2 | 3.25× faster |
| Output reuse: std | 512 × 3, float64 | 14,228.0 | 4,356.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,655.0 | 1,117.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,655.0 | 1,117.0 | 3.27× faster |
| Output reuse: argmin | 8 × 3, float64 | 729.4 | 222.8 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,655.0 | 1,116.0 | 3.28× faster |
| around | 1,024 elements | 916.3 | 279.6 | 3.28× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 466.4 | 142.3 | 3.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,335.0 | 710.5 | 3.29× faster |
| diff | 1,024 elements | 1,560.1 | 474.6 | 3.29× faster |
| reshape | 3 elements | 481.7 | 146.4 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,350.0 | 1,016.0 | 3.30× faster |
| Arguments: searchsorted right | 8 elements | 668.6 | 202.6 | 3.30× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 769.9 | 233.0 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 16,421.0 | 4,959.3 | 3.31× faster |
| array equal | 3 elements | 756.7 | 228.4 | 3.31× faster |
| trace | 32 × 32 | 700.0 | 210.2 | 3.33× faster |
| flatnonzero | 3 elements | 707.1 | 212.2 | 3.33× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 709.2 | 212.7 | 3.33× faster |
| transpose | 1 × 3 | 308.0 | 92.2 | 3.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,832.3 | 548.2 | 3.34× faster |
| Arguments: ones like shape | 8 × 3, float64 | 780.0 | 233.0 | 3.35× faster |
| 2D vector addition | indexed row, tuple as left operand | 475.4 | 142.0 | 3.35× faster |
| distance | 1,024 elements | 1,580.8 | 471.5 | 3.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 5,278.5 | 1,573.5 | 3.35× faster |
| 2D vector addition | indexed row, tuple as right operand | 477.2 | 142.2 | 3.36× faster |
| cumprod | 1,024 elements | 3,794.9 | 1,128.5 | 3.36× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 359.8 | 106.2 | 3.39× faster |
| Array method: sum | 3 elements | 335.5 | 99.0 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,451.0 | 1,016.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,451.5 | 1,015.0 | 3.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 489.4 | 143.9 | 3.40× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 467.9 | 136.9 | 3.42× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 469.0 | 137.0 | 3.42× faster |
| linspace: dtype=int64 | 512 samples | 3,512.5 | 1,025.3 | 3.43× faster |
| Array method: any | 1,024 elements | 755.2 | 220.3 | 3.43× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 473.5 | 137.7 | 3.44× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,502.4 | 436.5 | 3.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,187.5 | 4,102.8 | 3.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,568.5 | 1,320.0 | 3.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,553.0 | 1,015.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,553.0 | 1,015.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,264.0 | 1,218.0 | 3.50× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,537.9 | 720.7 | 3.52× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,324.7 | 659.9 | 3.52× faster |
| ravel multi index | 3 elements | 584.0 | 165.6 | 3.53× faster |
| integer operator.matmul | 3 elements, int64 | 422.5 | 119.8 | 3.53× faster |
| where | 3 elements | 421.0 | 119.2 | 3.53× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,867.9 | 527.9 | 3.54× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 486.9 | 137.6 | 3.54× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 509.0 | 143.4 | 3.55× faster |
| Output reuse: radians | 512 × 3, float64 | 1,479.1 | 415.3 | 3.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,786.0 | 1,624.0 | 3.56× faster |
| diff | 3 elements | 1,260.7 | 353.0 | 3.57× faster |
| ones like | 1,024 elements | 871.7 | 243.6 | 3.58× faster |
| broadcast arrays | 3 elements | 841.3 | 234.5 | 3.59× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,235.9 | 344.4 | 3.59× faster |
| linspace: retstep=True | 512 samples | 2,659.7 | 741.1 | 3.59× faster |
| ix  | 1,024 elements | 1,585.0 | 440.4 | 3.60× faster |
| 2D vector subtraction | existing row, tuple as left operand | 379.6 | 105.3 | 3.60× faster |
| deg2rad | 1,024 elements | 1,029.4 | 285.2 | 3.61× faster |
| radians | 1,024 elements | 1,027.7 | 284.7 | 3.61× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,903.1 | 1,357.5 | 3.61× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 493.1 | 136.3 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 477.0 | 131.5 | 3.63× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.0 | 456.9 | 3.66× faster |
| rollaxis | 1 × 3 | 463.0 | 126.1 | 3.67× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,068.8 | 4,102.8 | 3.67× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 386.0 | 104.7 | 3.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 393.6 | 106.7 | 3.69× faster |
| broadcast arrays | 1,024 elements | 858.5 | 232.5 | 3.69× faster |
| dot | 1,024 elements | 680.5 | 184.2 | 3.69× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,235.9 | 334.3 | 3.70× faster |
| vecdot | 3 elements | 361.7 | 97.8 | 3.70× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,124.4 | 303.9 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,157.2 | 852.7 | 3.70× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,147.1 | 578.7 | 3.71× faster |
| 3D vector addition | indexed row, tuple as left operand | 529.4 | 142.6 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 494.1 | 132.4 | 3.73× faster |
| squared length | 1,024 elements | 699.8 | 187.5 | 3.73× faster |
| 2D vector subtraction | existing row, tuple as right operand | 396.4 | 106.2 | 3.73× faster |
| 2D vector addition | existing row, tuple as right operand | 396.5 | 106.2 | 3.73× faster |
| zeros like: dtype=bool | 8 elements | 720.7 | 192.9 | 3.74× faster |
| ix  | 3 elements | 1,582.1 | 422.0 | 3.75× faster |
| 2D vector addition | existing row, tuple as left operand | 394.5 | 104.8 | 3.76× faster |
| identity | 32 × 32 | 1,252.6 | 332.3 | 3.77× faster |
| frombuffer.offset | 1,024 elements | 383.9 | 101.8 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,451.0 | 914.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,452.0 | 914.0 | 3.78× faster |
| operator.matmul | 1,024 elements | 757.2 | 200.1 | 3.78× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 404.7 | 106.8 | 3.79× faster |
| hstack | 1,024 elements | 1,293.1 | 338.8 | 3.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 408.2 | 106.9 | 3.82× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 401.9 | 104.6 | 3.84× faster |
| meshgrid | two 32-element vectors | 7,308.0 | 1,898.9 | 3.85× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,461.8 | 639.6 | 3.85× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 392.0 | 101.8 | 3.85× faster |
| Array method: all | 3 elements | 566.1 | 146.6 | 3.86× faster |
| inner | 1,024 elements | 767.4 | 198.6 | 3.86× faster |
| moveaxis | 16 × 64 | 1,913.1 | 493.9 | 3.87× faster |
| 3D vector addition | existing row, tuple as left operand | 411.1 | 105.8 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,553.0 | 914.0 | 3.89× faster |
| 3D vector addition | existing row, tuple as right operand | 416.7 | 107.0 | 3.89× faster |
| 3D vector subtraction | existing row, tuple as left operand | 412.2 | 105.7 | 3.90× faster |
| Arguments: searchsorted right | 512 elements | 810.4 | 207.7 | 3.90× faster |
| Output reuse: amax | 512 × 3, float64 | 7,369.8 | 1,884.3 | 3.91× faster |
| identity | 2 × 2 | 975.6 | 248.2 | 3.93× faster |
| isposinf | 1,024 elements | 1,245.0 | 316.6 | 3.93× faster |
| 3D vector subtraction | existing row, tuple as right operand | 416.0 | 105.4 | 3.95× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,452.3 | 1,124.5 | 3.96× faster |
| frombuffer.offset | 3 elements | 401.2 | 101.3 | 3.96× faster |
| broadcast shapes | 3 elements | 836.8 | 211.2 | 3.96× faster |
| zeros like: dtype=bool | 512 elements | 746.2 | 187.8 | 3.97× faster |
| Array method: flatten | 1,024 elements | 678.3 | 170.5 | 3.98× faster |
| integer divide | 3 elements, int64 | 499.2 | 125.4 | 3.98× faster |
| Output reuse: mean | 512 × 3, float64 | 5,976.8 | 1,499.3 | 3.99× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,923.7 | 730.9 | 4.00× faster |
| zeros like: dtype=int | 8 elements | 730.9 | 182.7 | 4.00× faster |
| zeros like: dtype=float | 8 elements | 710.6 | 177.6 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 407.7 | 101.8 | 4.00× faster |
| expand dims | 1,024 elements | 1,094.1 | 273.0 | 4.01× faster |
| interp | 3 elements | 471.1 | 117.0 | 4.03× faster |
| moveaxis | 1 × 3 | 1,969.8 | 488.8 | 4.03× faster |
| integer true divide | 3 elements, int64 | 504.1 | 125.0 | 4.03× faster |
| broadcast shapes | 1,024 elements | 838.8 | 207.7 | 4.04× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,010.0 | 497.4 | 4.04× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 24,916.8 | 6,111.2 | 4.08× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,491.4 | 3,545.7 | 4.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,162.0 | 1,015.0 | 4.10× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,040.4 | 497.4 | 4.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,156.3 | 1,251.1 | 4.12× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,136.0 | 1,246.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,944.0 | 711.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,944.0 | 710.5 | 4.14× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,306.8 | 314.0 | 4.16× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,393.0 | 2,016.0 | 4.16× faster |
| degrees | 1,024 elements | 1,022.7 | 245.0 | 4.17× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,883.1 | 690.3 | 4.18× faster |
| unique: return index | 512 elements | 7,380.1 | 1,766.4 | 4.18× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,484.1 | 354.6 | 4.19× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,720.7 | 1,124.5 | 4.20× faster |
| rollaxis | 16 × 64 | 451.3 | 107.4 | 4.20× faster |
| rad2deg | 1,024 elements | 1,024.4 | 243.4 | 4.21× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,847.0 | 2,335.0 | 4.22× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,791.6 | 1,129.5 | 4.24× faster |
| take | 3 elements | 605.3 | 142.3 | 4.25× faster |
| Output reuse: var | 512 × 3, float64 | 13,336.6 | 3,125.2 | 4.27× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,479.0 | 344.4 | 4.29× faster |
| linspace: endpoint=False | 512 samples | 2,487.1 | 578.6 | 4.30× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,847.0 | 2,284.5 | 4.31× faster |
| 2D vector cross product | pre-existing rows | 292.1 | 67.3 | 4.34× faster |
| cumsum | 1,024 elements | 3,809.5 | 873.7 | 4.36× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,462.4 | 1,023.1 | 4.36× faster |
| Output reuse: isneginf | 8 × 3, float64 | 759.8 | 172.2 | 4.41× faster |
| integer operator.true divide | 3 elements, int64 | 540.0 | 122.3 | 4.42× faster |
| broadcast to | 1,024 elements | 1,487.6 | 335.8 | 4.43× faster |
| operator.matmul | 3 elements | 376.8 | 84.6 | 4.45× faster |
| dot | 3 elements | 330.8 | 73.9 | 4.48× faster |
| zeros like: dtype=float | 512 elements | 867.9 | 192.9 | 4.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 913.6 | 203.0 | 4.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 911.8 | 202.6 | 4.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 23,500.7 | 5,202.7 | 4.52× faster |
| zeros like: dtype=int | 512 elements | 873.1 | 192.9 | 4.53× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 23,795.0 | 5,253.4 | 4.53× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 23,287.5 | 5,131.6 | 4.54× faster |
| full like | 3 elements | 531.8 | 117.0 | 4.55× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 27,794.8 | 6,111.2 | 4.55× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,483.5 | 2,958.0 | 4.56× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,042.0 | 881.3 | 4.59× faster |
| Output reuse: logical xor | 8 × 3, float64 | 891.5 | 192.5 | 4.63× faster |
| argwhere | 1,024 elements | 2,968.1 | 636.7 | 4.66× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,126.7 | 1,519.5 | 4.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,192.5 | 1,320.0 | 4.69× faster |
| interp.unordered | 3 elements | 470.6 | 100.3 | 4.69× faster |
| 3D vector dot product | pre-existing rows | 317.2 | 67.6 | 4.69× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,529.7 | 324.2 | 4.72× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,112.9 | 871.2 | 4.72× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,583.2 | 547.0 | 4.72× faster |
| 2D vector dot product | pre-existing rows | 316.0 | 66.9 | 4.72× faster |
| expand dims | 3 elements | 1,112.3 | 234.0 | 4.75× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,550.0 | 324.1 | 4.78× faster |
| full | 3 elements | 422.4 | 88.1 | 4.79× faster |
| meshgrid | two 3-element vectors | 6,462.1 | 1,345.8 | 4.80× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,661.4 | 344.4 | 4.82× faster |
| std | 1,024 elements | 5,419.2 | 1,114.8 | 4.86× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,134.6 | 233.0 | 4.87× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,832.3 | 578.7 | 4.89× faster |
| Arguments: var correction | 512 × 3, float64 | 14,486.4 | 2,953.0 | 4.91× faster |
| Output reuse: logical or | 8 × 3, float64 | 901.6 | 182.3 | 4.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,506.7 | 2,922.6 | 4.96× faster |
| Output reuse: prod | 8 × 3, float64 | 1,109.2 | 222.8 | 4.98× faster |
| array | 1,024 elements | 18,633.4 | 3,732.3 | 4.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,598.5 | 1,320.0 | 5.00× faster |
| broadcast to | 3 elements | 1,503.3 | 300.4 | 5.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,254.0 | 445.7 | 5.06× faster |
| Output reuse: prod | 512 × 3, float64 | 4,366.2 | 861.1 | 5.07× faster |
| inner | 3 elements | 401.7 | 79.0 | 5.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,390.6 | 466.9 | 5.12× faster |
| vector norm: ord=1, axis=0 | 8 elements | 944.1 | 182.7 | 5.17× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,365.3 | 456.8 | 5.18× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,810.6 | 1,504.3 | 5.19× faster |
| linalg.det | 32 × 32 | 5,379.3 | 1,030.4 | 5.22× faster |
| Output reuse: amax | 8 × 3, float64 | 1,225.8 | 233.0 | 5.26× faster |
| Output reuse: sum | 8 × 3, float64 | 1,175.1 | 222.9 | 5.27× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,495.5 | 4,821.9 | 5.29× faster |
| cross | 1,024 × 3 | 15,276.4 | 2,868.7 | 5.33× faster |
| determinant | 32 × 32 | 5,529.8 | 1,034.1 | 5.35× faster |
| Array method: mean | 3 elements | 1,339.7 | 250.2 | 5.35× faster |
| 2D vector squared length | pre-existing rows | 347.9 | 64.4 | 5.40× faster |
| Output reuse: amin | 8 × 3, float64 | 1,235.9 | 227.9 | 5.42× faster |
| 3D vector squared length | pre-existing rows | 351.1 | 64.7 | 5.43× faster |
| Output reuse: all | 8 × 3, float64 | 1,154.9 | 212.8 | 5.43× faster |
| argmin | 3 elements | 680.8 | 125.1 | 5.44× faster |
| repeat | 3 elements | 620.5 | 114.0 | 5.44× faster |
| squared length | 3 elements | 359.4 | 65.7 | 5.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,218.0 | 5.50× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,509.4 | 273.5 | 5.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 952.2 | 172.2 | 5.53× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,845.6 | 4,821.9 | 5.57× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,480.3 | 4,385.5 | 5.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,243.5 | 1,116.9 | 5.59× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,137.0 | 203.0 | 5.60× faster |
| Output reuse: any | 8 × 3, float64 | 1,195.4 | 212.8 | 5.62× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,926.8 | 4,791.5 | 5.62× faster |
| Arguments: unique options | 512 elements | 14,182.5 | 2,522.5 | 5.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,294.0 | 1,117.0 | 5.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,294.0 | 1,117.0 | 5.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,294.0 | 1,117.0 | 5.63× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,023.3 | 4,791.5 | 5.64× faster |
| hstack | 3 elements | 865.9 | 153.2 | 5.65× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,691.8 | 298.8 | 5.66× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,831.8 | 1,548.1 | 5.70× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,099.5 | 4,385.5 | 5.72× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,104.6 | 4,360.0 | 5.76× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,791.6 | 830.7 | 5.77× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,811.5 | 1,522.7 | 5.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,994.2 | 1,553.2 | 5.79× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,114.3 | 192.4 | 5.79× faster |
| Output reuse: amin | 512 × 3, float64 | 7,957.4 | 1,372.7 | 5.80× faster |
| Array method: mean | 1,024 elements | 1,512.5 | 260.4 | 5.81× faster |
| Arguments: index memoryview | 8 × 3, float64 | 942.1 | 162.1 | 5.81× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,694.3 | 2,527.8 | 5.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,497.0 | 1,117.0 | 5.82× faster |
| ones | 3 elements | 510.4 | 87.2 | 5.85× faster |
| argmax | 3 elements | 699.0 | 119.0 | 5.87× faster |
| diagflat | 32 elements | 2,348.7 | 396.6 | 5.92× faster |
| unique: return index | 8 elements | 2,410.9 | 406.1 | 5.94× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,147.1 | 192.8 | 5.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,040.0 | 1,015.0 | 5.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,117.0 | 6.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,090.0 | 1,015.0 | 6.00× faster |
| around | 3 elements | 699.5 | 116.5 | 6.00× faster |
| linspace: dtype=int64 | 8 samples | 2,888.1 | 477.1 | 6.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,593.0 | 2,050.6 | 6.14× faster |
| Array protocol: contains | 1,024 int64 elements | 1,085.7 | 176.4 | 6.15× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,659.0 | 1,726.0 | 6.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,964.6 | 1,124.5 | 6.19× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,761.0 | 1,726.0 | 6.23× faster |
| linspace: dtype=float64 | 8 samples | 2,543.0 | 406.1 | 6.26× faster |
| isclose | 1,024 elements | 9,484.0 | 1,505.9 | 6.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,396.0 | 1,015.0 | 6.30× faster |
| nansum | 1,024 elements, finite/NaN | 3,890.6 | 614.9 | 6.33× faster |
| sum | 1,024 elements | 1,094.7 | 171.5 | 6.38× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,235.9 | 192.5 | 6.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,989.0 | 914.0 | 6.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,989.0 | 913.0 | 6.56× faster |
| ravel multi index | 1,024 elements | 3,610.0 | 549.1 | 6.57× faster |
| linspace: retstep=True | 8 samples | 2,314.5 | 350.3 | 6.61× faster |
| prod | 3 elements | 837.8 | 126.1 | 6.64× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,625.9 | 243.1 | 6.69× faster |
| linspace: dtype=bool | 8 samples | 2,725.6 | 406.0 | 6.71× faster |
| zeros like | 1,024 elements | 834.6 | 124.3 | 6.71× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,898.0 | 729.4 | 6.72× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,565.2 | 233.0 | 6.72× faster |
| linspace: endpoint=False | 8 samples | 2,121.7 | 314.7 | 6.74× faster |
| isneginf | 3 elements | 732.9 | 107.4 | 6.82× faster |
| random.uniform | 3 elements | 986.2 | 144.4 | 6.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,584.0 | 812.0 | 6.88× faster |
| searchsorted | 3 elements | 561.7 | 81.5 | 6.89× faster |
| ones like | 3 elements | 669.1 | 96.7 | 6.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,634.0 | 812.0 | 6.94× faster |
| argsort | 3 elements, non-monotonic | 756.7 | 108.4 | 6.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,395.0 | 914.0 | 7.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,396.0 | 914.0 | 7.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,685.0 | 812.0 | 7.00× faster |
| linspace | 1,024 elements | 2,870.3 | 408.1 | 7.03× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 5,014.5 | 709.1 | 7.07× faster |
| fabs | 1,024 elements | 1,824.0 | 256.8 | 7.10× faster |
| Arguments: interp period | 8 elements | 5,039.8 | 709.1 | 7.11× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,786.0 | 812.0 | 7.13× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,684.5 | 374.8 | 7.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,547.5 | 914.0 | 7.16× faster |
| zeros like | 3 elements | 639.0 | 89.0 | 7.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,888.0 | 813.0 | 7.24× faster |
| outer | 3 elements | 1,033.8 | 142.3 | 7.26× faster |
| diagflat | 3 elements | 2,134.5 | 288.7 | 7.39× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,263.1 | 1,512.6 | 7.45× faster |
| allclose | 1,024 elements | 10,612.0 | 1,417.2 | 7.49× faster |
| tile | 1,024 elements | 2,054.9 | 271.5 | 7.57× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,620.9 | 212.7 | 7.62× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,192.0 | 812.0 | 7.63× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,396.0 | 812.0 | 7.88× faster |
| any | 3 elements | 1,071.8 | 135.7 | 7.90× faster |
| interp.unordered | 1,024 elements | 36,657.1 | 4,623.0 | 7.93× faster |
| round | 3 elements | 663.4 | 82.6 | 8.03× faster |
| 2D vector squared distance | pre-existing rows | 549.9 | 68.4 | 8.04× faster |
| 3D vector squared distance | pre-existing rows | 552.1 | 68.6 | 8.05× faster |
| squared distance | 3 elements | 567.9 | 69.1 | 8.22× faster |
| cumprod | 3 elements | 903.0 | 109.8 | 8.22× faster |
| indices | 2 × 2 | 1,569.7 | 189.9 | 8.27× faster |
| ptp | 3 elements | 1,185.8 | 142.8 | 8.30× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,701.9 | 202.6 | 8.40× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,050.6 | 243.7 | 8.41× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,050.6 | 243.7 | 8.41× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,472.0 | 172.6 | 8.53× faster |
| sum | 3 elements | 932.5 | 108.2 | 8.62× faster |
| amin | 3 elements | 821.6 | 94.4 | 8.70× faster |
| cumsum | 3 elements | 972.5 | 110.4 | 8.81× faster |
| clip | 3 elements | 1,206.6 | 136.6 | 8.83× faster |
| Output reuse: any | 512 × 3, float64 | 4,264.8 | 476.1 | 8.96× faster |
| Output reuse: mean | 8 × 3, float64 | 2,117.3 | 233.0 | 9.09× faster |
| mean | 1,024 elements | 1,706.5 | 186.9 | 9.13× faster |
| 3D vector length (norm) | pre-existing rows | 687.7 | 73.8 | 9.32× faster |
| any | 1,024 elements | 1,256.7 | 134.7 | 9.33× faster |
| 2D vector length (norm) | pre-existing rows | 685.0 | 73.3 | 9.35× faster |
| isposinf | 3 elements | 920.3 | 98.3 | 9.36× faster |
| amax | 3 elements | 898.1 | 95.2 | 9.43× faster |
| linalg.norm | 3 elements | 705.0 | 74.7 | 9.44× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,746.0 | 182.7 | 9.56× faster |
| 3D vector distance | pre-existing rows | 933.6 | 97.0 | 9.62× faster |
| interp.periodic | 3 elements | 4,868.6 | 505.0 | 9.64× faster |
| 2D vector distance | pre-existing rows | 939.9 | 97.4 | 9.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,400.5 | 761.3 | 9.72× faster |
| distance | 3 elements | 968.6 | 99.5 | 9.73× faster |
| all | 3 elements | 1,058.4 | 108.7 | 9.74× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 2,861.8 | 293.8 | 9.74× faster |
| roll | 1,024 elements | 4,049.1 | 406.2 | 9.97× faster |
| Output reuse: all | 512 × 3, float64 | 4,563.7 | 445.7 | 10.24× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,159.3 | 1,610.2 | 10.66× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,431.3 | 222.9 | 10.91× faster |
| Output reuse: std | 8 × 3, float64 | 4,786.6 | 425.5 | 11.25× faster |
| nansum | 3 elements, finite/NaN | 2,003.3 | 177.8 | 11.27× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,179.2 | 1,435.0 | 11.27× faster |
| Output reuse: var | 8 × 3, float64 | 4,533.3 | 395.1 | 11.47× faster |
| 3D vector normalization | pre-existing rows | 1,005.7 | 87.1 | 11.55× faster |
| linalg.det | 3 × 3 | 1,284.6 | 111.2 | 11.55× faster |
| determinant | 3 × 3 | 1,361.5 | 116.9 | 11.65× faster |
| mean | 3 elements | 1,548.9 | 132.7 | 11.67× faster |
| unique: return counts | 8 elements | 4,405.7 | 375.6 | 11.73× faster |
| linspace | 3 elements | 2,223.5 | 186.0 | 11.95× faster |
| Arguments: unique equal nan | 8 elements | 4,310.4 | 354.6 | 12.16× faster |
| normalize | 3 elements | 1,076.5 | 87.4 | 12.32× faster |
| unique: axis=0, return counts | 512 × 2 | 129,898.4 | 10,486.5 | 12.39× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,882.6 | 527.9 | 13.04× faster |
| unique: axis=0, return index | 512 × 2 | 135,035.0 | 10,141.4 | 13.32× faster |
| argwhere | 3 elements | 1,563.2 | 117.1 | 13.35× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,227.2 | 10,740.3 | 13.43× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,659.9 | 344.4 | 13.53× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,659.3 | 558.4 | 13.72× faster |
| 2D vector normalization | pre-existing rows | 1,193.4 | 86.5 | 13.80× faster |
| Arguments: var correction | 8 × 3, float64 | 4,614.3 | 324.2 | 14.23× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,933.5 | 344.4 | 14.32× faster |
| roll | 3 elements | 3,738.6 | 258.3 | 14.47× faster |
| Arguments: unique options | 8 elements | 7,653.4 | 526.8 | 14.53× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,842.3 | 329.3 | 14.70× faster |
| Arguments: std correction | 8 × 3, float64 | 4,847.4 | 329.2 | 14.72× faster |
| Array protocol: contains | 3 int64 elements | 916.6 | 61.2 | 14.98× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,599.1 | 303.9 | 15.13× faster |
| tile | 3 elements | 1,807.3 | 114.0 | 15.85× faster |
| nanmax | 3 elements, finite/NaN | 1,558.0 | 94.7 | 16.45× faster |
| nanmin | 3 elements, finite/NaN | 1,583.9 | 94.2 | 16.81× faster |
| random.randint | 3 elements | 3,447.9 | 203.1 | 16.98× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 182,898.2 | 9,887.2 | 18.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 19,764.3 | 881.4 | 22.42× faster |
| unique | 3 elements | 4,462.0 | 193.6 | 23.05× faster |
| std | 3 elements | 4,750.6 | 188.9 | 25.15× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,882.2 | 607.9 | 27.77× faster |
| unique: axis=0, return index | 8 × 2 | 13,811.1 | 472.0 | 29.26× faster |
| isclose | 3 elements | 7,661.6 | 249.2 | 30.74× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,089.9 | 619.2 | 30.83× faster |
| unique: axis=0, return counts | 8 × 2 | 15,613.0 | 487.3 | 32.04× faster |
| allclose | 3 elements | 8,764.3 | 134.2 | 65.31× faster |
| 3D vector cross product | pre-existing rows | 9,793.0 | 90.2 | 108.57× faster |
| cross | 3 elements | 10,161.3 | 90.4 | 112.40× faster |
| Array protocol: repr | 3 int64 elements | 11,983.8 | 100.0 | 119.84× faster |
| coplanar | 4 points | 14,950.9 | 45.1 | 331.51× faster |
| coplanar | 1,024 points | 626,473.0 | 899.1 | 696.78× faster |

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

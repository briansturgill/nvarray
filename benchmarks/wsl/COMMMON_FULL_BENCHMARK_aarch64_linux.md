# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 16:57 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1947/1997**
Median nvarray vs NumPy: **2.00× faster** · Average nvarray vs NumPy: **3.45× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| not equal **NumPy wins** | 1,024 elements | 408.7 | 1,202.8 | 2.94× slower |
| fmin.different **NumPy wins** | 1,024 elements | 435.8 | 808.7 | 1.86× slower |
| fmax **NumPy wins** | 1,024 elements | 461.7 | 848.3 | 1.84× slower |
| Array method: max **NumPy wins** | 1,024 elements | 481.2 | 858.3 | 1.78× slower |
| fmin **NumPy wins** | 1,024 elements | 485.5 | 842.7 | 1.74× slower |
| Array method: min **NumPy wins** | 1,024 elements | 493.2 | 807.2 | 1.64× slower |
| maximum **NumPy wins** | 1,024 elements | 452.7 | 612.9 | 1.35× slower |
| minimum **NumPy wins** | 1,024 elements | 454.0 | 612.0 | 1.35× slower |
| divide **NumPy wins** | 1,024 elements | 475.7 | 627.2 | 1.32× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,323.9 | 1,638.5 | 1.24× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,059.7 | 1,289.3 | 1.22× slower |
| ptp **NumPy wins** | 1,024 elements | 1,551.0 | 1,877.8 | 1.21× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 725.5 | 877.8 | 1.21× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 791.4 | 913.3 | 1.15× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 872.6 | 1,004.6 | 1.15× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,247.0 | 11,768.0 | 1.15× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 5,428.8 | 6,179.7 | 1.14× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 4,322.8 | 4,911.3 | 1.14× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 5,631.8 | 6,382.7 | 1.13× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 5,114.2 | 5,794.1 | 1.13× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 8,472.9 | 9,543.5 | 1.13× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,840.2 | 5,449.1 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 8,521.5 | 9,586.5 | 1.12× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 5,109.1 | 5,672.4 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,420.0 | 9,333.0 | 1.11× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,137.7 | 10,056.0 | 1.10× slower |
| Array method: transpose **NumPy wins** | 1,024 elements | 160.8 | 172.5 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,420.0 | 9,029.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,420.0 | 9,029.0 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,522.0 | 9,130.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.8 | 61.9 | 1.07× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 933.5 | 994.4 | 1.07× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 9,969.7 | 10,563.3 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.8 | 60.9 | 1.05× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 923.4 | 964.0 | 1.04× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 923.4 | 964.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,739.5 | 2,841.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 57.8 | 59.9 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 58.4 | 59.9 | 1.03× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,021.0 | 19,478.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.2 | 54.2 | 1.02× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 7,153.8 | 7,275.6 | 1.02× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,811.5 | 15,014.0 | 1.01× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 8,797.7 | 8,818.0 | 1.00× slower |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,841.0 | 2,841.0 | same speed |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,478.0 | 12,478.0 | same speed |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 1,116.0 | same speed |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,015.0 | 1,015.0 | same speed |
| Output reuse: log10 | 512 × 3, float64 | 7,569.8 | 7,569.8 | same speed |
| Output reuse: rint | 512 × 3, float64 | 436.3 | 436.3 | same speed |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 812.0 | 811.0 | 1.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,775.5 | 8,724.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,586.5 | 16,435.0 | 1.01× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,754.0 | 10,652.0 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,840.0 | 9,739.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,253.0 | 20,999.5 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,630.0 | 12,478.0 | 1.01× faster |
| arcsinh | 1,024 elements | 6,515.6 | 6,431.9 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,579.5 | 19,325.5 | 1.01× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,565.0 | 11,362.0 | 1.02× faster |
| sinh | 1,024 elements | 6,230.4 | 6,113.7 | 1.02× faster |
| arctan2 | 1,024 elements | 7,821.4 | 7,665.7 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,992.5 | 9,739.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,449.0 | 10,145.0 | 1.03× faster |
| Array protocol: len | 1,024 int64 elements | 54.6 | 53.0 | 1.03× faster |
| arctan | 1,024 elements | 3,371.9 | 3,268.4 | 1.03× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,392.8 | 6,179.7 | 1.03× faster |
| log1p | 1,024 elements | 4,823.0 | 4,654.6 | 1.04× faster |
| log10 | 1,024 elements | 5,252.7 | 5,067.0 | 1.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,840.0 | 2,739.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,101.0 | 13,594.0 | 1.04× faster |
| Output reuse: maximum | 512 × 3, float64 | 791.4 | 761.1 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,094.0 | 16,434.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,818.5 | 11,362.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,054.4 | 3,897.6 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,145.0 | 9,739.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,275.0 | 11,768.0 | 1.04× faster |
| Array method: transpose | 3 elements | 187.2 | 179.1 | 1.05× faster |
| Output reuse: ceil | 512 × 3, float64 | 446.4 | 426.2 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,382.4 | 82,291.0 | 1.05× faster |
| arccos | 1,024 elements | 4,279.3 | 4,075.3 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,174.0 | 11,565.0 | 1.05× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,015.0 | 963.5 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,623.1 | 68,701.2 | 1.06× faster |
| expm1 | 1,024 elements | 3,670.3 | 3,470.4 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,033.0 | 15,156.2 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 213.8 | 202.0 | 1.06× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 19,224.0 | 18,159.0 | 1.06× faster |
| Array method: tolist | 3 elements | 132.0 | 124.6 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,580.0 | 11,869.5 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,478.0 | 11,768.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,884.0 | 12,122.5 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,268.0 | 14,355.0 | 1.06× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,623.0 | 1,522.0 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,275.0 | 11,464.0 | 1.07× faster |
| Output reuse: log | 512 × 3, float64 | 4,647.5 | 4,332.9 | 1.07× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,420.0 | 1,319.0 | 1.08× faster |
| cos | 1,024 elements | 4,271.4 | 3,966.9 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,500.0 | 9,739.0 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,739.0 | 2,536.0 | 1.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,739.0 | 2,536.0 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,319.0 | 1,217.0 | 1.08× faster |
| sin | 1,024 elements | 4,003.9 | 3,685.5 | 1.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,145.0 | 2,891.5 | 1.09× faster |
| Array method: tolist.rows | 3 × 3 float64 | 193.3 | 177.6 | 1.09× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.0 | 1,116.0 | 1.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,217.5 | 1,116.0 | 1.09× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.5 | 1,116.0 | 1.09× faster |
| sin out | 512 elements | 2,323.2 | 2,120.3 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,790.0 | 8,927.0 | 1.10× faster |
| unique: return index | 8 elements | 2,561.6 | 2,333.3 | 1.10× faster |
| Array method: tobytes | 3 elements | 95.3 | 86.7 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,276.1 | 64,839.2 | 1.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.0 | 1,015.0 | 1.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,116.0 | 1,015.0 | 1.10× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 1,015.0 | 1.10× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,116.0 | 1,015.0 | 1.10× faster |
| in-place power | 1,024 elements | 1,116.5 | 1,015.0 | 1.10× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,942.0 | 9,029.0 | 1.10× faster |
| bincount | 1,024 elements | 1,204.5 | 1,088.8 | 1.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,015.0 | 913.0 | 1.11× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,015.0 | 913.0 | 1.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,898.0 | 12,377.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 913.0 | 812.0 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 913.0 | 811.5 | 1.13× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 913.0 | 811.5 | 1.13× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,740.0 | 2,434.0 | 1.13× faster |
| tan | 1,024 elements | 4,464.5 | 3,952.3 | 1.13× faster |
| sqrt | 1,024 elements | 547.9 | 482.5 | 1.14× faster |
| pow | 1,024 elements | 6,433.2 | 5,662.7 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 812.0 | 710.5 | 1.14× faster |
| in-place power | 3 elements | 812.0 | 710.0 | 1.14× faster |
| power | 1,024 elements | 6,584.6 | 5,750.8 | 1.14× faster |
| Output reuse: isfinite | 512 × 3, float64 | 477.0 | 416.0 | 1.15× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,887.4 | 1,643.9 | 1.15× faster |
| Output reuse: exp | 512 × 3, float64 | 4,028.5 | 3,485.6 | 1.16× faster |
| Arguments: astype copy | 8 × 3, float64 | 187.7 | 162.3 | 1.16× faster |
| Output reuse: trunc | 512 × 3, float64 | 446.5 | 385.6 | 1.16× faster |
| in-place mod | 1,024 elements | 2,233.0 | 1,928.0 | 1.16× faster |
| Arguments: bincount weights | 512 elements | 999.6 | 862.5 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,145.0 | 8,725.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,247.0 | 2,790.0 | 1.16× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,225.8 | 4,485.1 | 1.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,840.0 | 2,435.0 | 1.17× faster |
| Output reuse: isinf | 512 × 3, float64 | 426.1 | 365.3 | 1.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,840.0 | 2,434.5 | 1.17× faster |
| Output reuse: minimum | 512 × 3, float64 | 781.4 | 669.7 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,840.5 | 2,434.0 | 1.17× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,421.0 | 1,217.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,018.7 | 50,482.3 | 1.17× faster |
| Output reuse: isnan | 512 × 3, float64 | 487.1 | 416.0 | 1.17× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,956.0 | 9,333.9 | 1.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,739.0 | 2,333.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 149.2 | 126.8 | 1.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,015.0 | 862.5 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,347.5 | 2,841.0 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,348.0 | 2,841.0 | 1.18× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,318.5 | 1,116.0 | 1.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.0 | 1,116.0 | 1.18× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,319.0 | 1,116.0 | 1.18× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,319.0 | 1,116.0 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,319.0 | 1,116.0 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,319.0 | 1,116.0 | 1.18× faster |
| Output reuse: abs | 512 × 3, float64 | 446.5 | 375.5 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,464.0 | 3,754.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,108.5 | 9,333.0 | 1.19× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,818.0 | 10,758.6 | 1.19× faster |
| Output reuse: floor | 512 × 3, float64 | 441.4 | 370.4 | 1.19× faster |
| interp | 1,024 elements | 3,315.6 | 2,781.4 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,145.0 | 2,638.0 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,145.0 | 2,637.0 | 1.19× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,217.0 | 1,015.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,217.5 | 1,015.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,217.0 | 1,014.5 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,217.0 | 1,014.5 | 1.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,218.0 | 1,015.0 | 1.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,218.0 | 1,015.0 | 1.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,218.0 | 1,015.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,218.0 | 1,015.0 | 1.20× faster |
| Output reuse: arcsin | 8 × 3, float64 | 365.3 | 304.4 | 1.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,217.0 | 1,014.0 | 1.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,217.0 | 1,014.0 | 1.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.0 | 1,014.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,044.0 | 2,536.0 | 1.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,218.0 | 1,014.0 | 1.20× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,894.1 | 10,728.2 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,754.0 | 8,928.0 | 1.20× faster |
| log2 | 1,024 elements | 3,569.3 | 2,959.5 | 1.21× faster |
| Output reuse: divmod | 8 × 3, float64 | 750.9 | 619.0 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 172.5 | 142.1 | 1.21× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,421.0 | 1,166.5 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,652.5 | 2,992.5 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 913.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 913.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 913.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.0 | 913.0 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,116.0 | 913.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,116.0 | 913.0 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,623.0 | 1,318.5 | 1.23× faster |
| log | 1,024 elements | 3,492.7 | 2,834.6 | 1.23× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.1 | 284.1 | 1.23× faster |
| Output reuse: arccos | 8 × 3, float64 | 375.5 | 304.4 | 1.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,168.0 | 10,662.2 | 1.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,043.5 | 8,116.0 | 1.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,638.0 | 2,130.0 | 1.24× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.0 | 1,065.0 | 1.24× faster |
| Output reuse: logical not | 8 × 3, float64 | 314.6 | 253.7 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,209.5 | 9,029.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,043.5 | 2,435.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,551.0 | 2,841.0 | 1.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,043.0 | 2,434.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,522.0 | 1,217.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,015.0 | 811.5 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,015.0 | 811.5 | 1.25× faster |
| Output reuse: tan | 512 × 3, float64 | 7,047.3 | 5,631.8 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,015.0 | 811.0 | 1.25× faster |
| fromiter | 1,024 elements | 13,544.6 | 10,797.7 | 1.25× faster |
| Output reuse: negative | 512 × 3, float64 | 466.8 | 370.3 | 1.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,536.0 | 7,558.5 | 1.26× faster |
| Array protocol: reversed | 3 int64 elements | 312.6 | 247.6 | 1.26× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,739.0 | 7,710.0 | 1.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,362.5 | 3,449.0 | 1.26× faster |
| Array method: ravel | 3 elements | 110.3 | 87.2 | 1.26× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 436.4 | 345.0 | 1.26× faster |
| Output reuse: cos | 8 × 3, float64 | 360.3 | 284.1 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,674.0 | 1,319.0 | 1.27× faster |
| Array method: reshape | 1,024 elements | 165.2 | 129.9 | 1.27× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,420.0 | 1,116.0 | 1.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,420.0 | 1,116.0 | 1.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,420.0 | 1,116.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,420.0 | 1,116.0 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,420.0 | 1,116.0 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,491.1 | 1,171.5 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,420.5 | 1,116.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,421.0 | 1,116.0 | 1.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,166.5 | 913.0 | 1.28× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,166.5 | 913.0 | 1.28× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,065.5 | 832.1 | 1.28× faster |
| Arguments: array copy | 8 × 3, float64 | 182.6 | 142.1 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,652.0 | 2,841.0 | 1.29× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,383.6 | 3,409.5 | 1.29× faster |
| sign | 1,024 elements | 714.5 | 555.7 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,653.0 | 2,841.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 913.0 | 710.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 913.0 | 710.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 913.0 | 710.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 913.0 | 710.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,942.0 | 2,282.5 | 1.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,145.0 | 2,435.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,145.0 | 2,434.5 | 1.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,116.0 | 862.5 | 1.29× faster |
| frombuffer.writable | 1,024 elements | 161.3 | 124.3 | 1.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,318.0 | 1,015.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.0 | 1,015.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,319.0 | 1,015.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,319.0 | 1,015.0 | 1.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,319.0 | 1,015.0 | 1.30× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,319.0 | 1,015.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,319.0 | 1,015.0 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.0 | 1,014.5 | 1.30× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,638.0 | 2,029.0 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,319.0 | 1,014.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,319.0 | 1,014.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.0 | 1,014.0 | 1.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,319.0 | 1,014.0 | 1.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.0 | 1,014.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,319.0 | 1,014.0 | 1.30× faster |
| amin | 1,024 elements | 1,052.5 | 808.1 | 1.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,789.5 | 7,508.0 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,521.0 | 1,166.5 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,521.0 | 1,166.5 | 1.30× faster |
| concatenate | 3 elements | 391.2 | 299.9 | 1.30× faster |
| Output reuse: square | 512 × 3, float64 | 517.5 | 395.7 | 1.31× faster |
| float64 | scalar 3 | 109.6 | 83.7 | 1.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,195.5 | 2,435.0 | 1.31× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,065.0 | 811.0 | 1.31× faster |
| exp | 1,024 elements | 3,174.6 | 2,413.0 | 1.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,412.5 | 3,348.0 | 1.32× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,942.0 | 2,232.0 | 1.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,942.0 | 2,231.5 | 1.32× faster |
| square | 1,024 elements | 399.3 | 302.4 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,855.0 | 8,217.0 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 7,661.2 | 5,794.1 | 1.32× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,840.0 | 7,406.0 | 1.33× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 756.0 | 568.2 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 811.0 | 609.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 811.0 | 609.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,420.0 | 1,065.5 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,217.0 | 913.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,217.0 | 913.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,217.0 | 913.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,217.0 | 913.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,217.0 | 913.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.0 | 1,065.0 | 1.33× faster |
| Output reuse: logical not | 512 × 3, float64 | 852.4 | 639.3 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.5 | 913.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,217.5 | 913.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,246.5 | 2,434.5 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,623.0 | 1,217.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.0 | 913.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 913.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.0 | 913.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,218.0 | 913.0 | 1.33× faster |
| in-place bitwise and | 1,024 elements | 1,218.0 | 913.0 | 1.33× faster |
| in-place bitwise or | 1,024 elements | 1,218.0 | 913.0 | 1.33× faster |
| true divide | 1,024 elements | 811.5 | 607.4 | 1.34× faster |
| isfinite | 1,024 elements | 357.2 | 266.9 | 1.34× faster |
| trunc | 1,024 elements | 392.7 | 293.3 | 1.34× faster |
| squeeze | 1 × 3 | 237.5 | 177.1 | 1.34× faster |
| sqrt out | 512 elements | 497.1 | 370.3 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,768.0 | 3,551.0 | 1.34× faster |
| Output reuse: round | 512 × 3, float64 | 872.7 | 649.5 | 1.34× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 750.9 | 558.1 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.5 | 2,638.0 | 1.35× faster |
| right shift | 1,024 elements | 557.9 | 414.5 | 1.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,775.5 | 1,318.5 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,145.0 | 2,334.0 | 1.35× faster |
| amax | 1,024 elements | 1,029.9 | 763.3 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,739.0 | 2,029.0 | 1.35× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,369.5 | 1,014.5 | 1.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,333.0 | 1,725.0 | 1.35× faster |
| Output reuse: expm1 | 8 × 3, float64 | 426.2 | 314.6 | 1.35× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,189.9 | 4,566.3 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,043.0 | 7,406.0 | 1.36× faster |
| bincount | 3 elements | 218.2 | 160.8 | 1.36× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,729.1 | 2,744.9 | 1.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,449.5 | 2,536.0 | 1.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.1 | 168.8 | 1.36× faster |
| zeros | 1,024 elements | 206.0 | 151.1 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,521.5 | 1,116.0 | 1.36× faster |
| where(condition): 2d | 8 × 2 | 456.5 | 334.8 | 1.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,522.0 | 1,116.0 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 304.5 | 223.2 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,753.0 | 2,739.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,869.0 | 3,551.0 | 1.37× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,855.0 | 7,913.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.0 | 812.0 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 812.0 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 812.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.0 | 812.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.0 | 812.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 812.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.0 | 812.0 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,116.0 | 812.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 811.5 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,116.0 | 811.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,116.0 | 811.0 | 1.38× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,116.0 | 811.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,116.0 | 811.0 | 1.38× faster |
| atleast 1d | 1,024 elements | 198.4 | 143.6 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,384.5 | 1,725.0 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,384.0 | 1,724.5 | 1.38× faster |
| concatenate | 1,024 elements | 676.8 | 488.6 | 1.39× faster |
| logical and | 1,024 elements | 771.6 | 556.9 | 1.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,094.0 | 2,232.0 | 1.39× faster |
| multiply | 1,024 elements | 452.8 | 326.3 | 1.39× faster |
| flip | 1,024 elements | 353.1 | 254.2 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,247.0 | 2,333.0 | 1.39× faster |
| Arguments: fromiter count | 8 Python integers | 558.1 | 400.9 | 1.39× faster |
| Array method: ravel | 1,024 elements | 111.3 | 79.7 | 1.40× faster |
| operator.right shift | 1,024 elements | 579.9 | 415.1 | 1.40× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,176.8 | 842.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,420.0 | 1,015.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.0 | 1,015.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,420.0 | 1,015.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.0 | 1,015.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,420.0 | 1,015.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,420.0 | 1,015.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,420.0 | 1,015.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,420.0 | 1,015.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,420.5 | 1,015.0 | 1.40× faster |
| Arguments: empty like shape | 8 × 3, float64 | 355.1 | 253.7 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,420.0 | 1,014.5 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,421.0 | 1,015.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,421.0 | 1,015.0 | 1.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,421.0 | 1,015.0 | 1.40× faster |
| Output reuse: radians | 8 × 3, float64 | 355.2 | 253.7 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,420.5 | 1,014.5 | 1.40× faster |
| Output reuse: signbit | 8 × 3, float64 | 284.1 | 202.9 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,420.0 | 1,014.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,420.0 | 1,014.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,420.0 | 1,014.0 | 1.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,420.0 | 1,014.0 | 1.40× faster |
| Output reuse: arctan | 8 × 3, float64 | 355.2 | 253.6 | 1.40× faster |
| Output reuse: rint | 8 × 3, float64 | 284.2 | 202.9 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,420.5 | 1,014.0 | 1.40× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,421.0 | 1,014.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,421.0 | 1,014.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,703.0 | 2,637.5 | 1.40× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,703.0 | 2,637.0 | 1.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 669.7 | 476.9 | 1.40× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,585.1 | 5,398.4 | 1.41× faster |
| subtract | 1,024 elements | 449.6 | 319.7 | 1.41× faster |
| random.rand | 1,024 elements | 3,970.1 | 2,818.9 | 1.41× faster |
| sin out | 8 elements | 314.5 | 223.2 | 1.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,145.0 | 2,231.5 | 1.41× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,116.2 | 791.5 | 1.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,434.5 | 1,725.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,435.0 | 1,725.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,435.0 | 1,725.0 | 1.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,029.0 | 6,391.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,297.0 | 2,333.0 | 1.41× faster |
| hypot | 1,024 elements | 4,120.3 | 2,912.1 | 1.41× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,725.0 | 1,218.0 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,449.0 | 2,435.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,449.0 | 2,435.0 | 1.42× faster |
| flip | 3 elements | 356.7 | 251.7 | 1.42× faster |
| Output reuse: log1p | 8 × 3, float64 | 446.4 | 314.6 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,876.5 | 1,319.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,754.0 | 2,637.0 | 1.42× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 953.7 | 669.6 | 1.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,768.5 | 3,347.5 | 1.42× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,249.5 | 876.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,015.0 | 711.0 | 1.43× faster |
| add | 1,024 elements | 449.4 | 314.7 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,015.0 | 710.5 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,044.0 | 2,130.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,015.0 | 710.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,015.0 | 710.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 1,015.0 | 710.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,015.0 | 710.0 | 1.43× faster |
| in-place bitwise and | 3 elements | 1,015.0 | 710.0 | 1.43× faster |
| in-place left shift | 3 elements | 1,015.0 | 710.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,297.5 | 7,203.0 | 1.43× faster |
| var | 3 elements | 4,336.4 | 3,028.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,348.0 | 2,334.0 | 1.43× faster |
| nvarray | 3 elements | 134.3 | 93.6 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,166.5 | 811.5 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 1,623.0 | 1.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,166.5 | 811.0 | 1.44× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,166.5 | 811.0 | 1.44× faster |
| Arguments: empty like shape | 512 × 3, float64 | 365.3 | 253.7 | 1.44× faster |
| arange | 1,024 elements | 574.2 | 398.3 | 1.44× faster |
| Output reuse: invert | 512 × 3, int64 | 629.1 | 436.3 | 1.44× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,318.0 | 913.0 | 1.44× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,319.0 | 913.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.0 | 913.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,319.0 | 913.0 | 1.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,319.0 | 913.0 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.0 | 913.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,319.0 | 913.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,319.0 | 913.0 | 1.44× faster |
| in-place left shift | 1,024 elements | 1,319.0 | 913.0 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,470.5 | 1,015.0 | 1.45× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,471.5 | 1,015.0 | 1.45× faster |
| Output reuse: isfinite | 8 × 3, float64 | 294.2 | 202.9 | 1.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,471.0 | 1,014.0 | 1.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,471.0 | 1,014.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,156.0 | 795.8 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,246.0 | 2,232.0 | 1.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,623.0 | 1,116.0 | 1.45× faster |
| logical not | 1,024 elements | 651.6 | 447.4 | 1.46× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,551.0 | 2,435.0 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 355.1 | 243.5 | 1.46× faster |
| Output reuse: concatenate | 8 × 3, float64 | 547.9 | 375.4 | 1.46× faster |
| floor | 1,024 elements | 388.3 | 265.8 | 1.46× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,620.8 | 17,504.9 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,044.0 | 2,079.5 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,055.3 | 720.4 | 1.46× faster |
| unique | 1,024 elements | 8,007.4 | 5,460.2 | 1.47× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,676.6 | 17,489.7 | 1.47× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,207.2 | 821.7 | 1.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,536.0 | 1,725.0 | 1.47× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,268.0 | 862.5 | 1.47× faster |
| Output reuse: floor | 8 × 3, float64 | 299.3 | 202.9 | 1.48× faster |
| ceil | 1,024 elements | 392.1 | 265.7 | 1.48× faster |
| Output reuse: clip | 512 × 3, float64 | 1,730.1 | 1,172.0 | 1.48× faster |
| divmod | 1,024 elements | 5,061.2 | 3,427.6 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,297.5 | 2,232.0 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,449.0 | 2,334.0 | 1.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,601.5 | 2,434.0 | 1.48× faster |
| count nonzero | 1,024 elements | 509.4 | 344.0 | 1.48× faster |
| fromiter | 3 elements | 404.4 | 273.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,181.0 | 1,471.0 | 1.48× faster |
| Arguments: astype dtype | 512 × 3, float64 | 619.0 | 416.0 | 1.49× faster |
| Array method: reshape | 3 elements | 169.4 | 113.8 | 1.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,384.7 | 1,598.2 | 1.49× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 984.1 | 659.4 | 1.49× faster |
| float64 | scalar 1,024 | 125.8 | 84.2 | 1.49× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,173.7 | 17,484.7 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,217.0 | 812.0 | 1.50× faster |
| in-place floor divide | 3 elements | 1,217.0 | 812.0 | 1.50× faster |
| in-place mod | 3 elements | 1,217.0 | 812.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 913.0 | 609.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 913.0 | 609.0 | 1.50× faster |
| Arguments: array copy | 512 × 3, float64 | 243.5 | 162.4 | 1.50× faster |
| Output reuse: log | 8 × 3, float64 | 410.9 | 274.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,131.0 | 1,421.0 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 426.2 | 284.2 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,434.0 | 1,623.0 | 1.50× faster |
| Output reuse: square | 8 × 3, float64 | 334.9 | 223.3 | 1.50× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 395.8 | 263.9 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,435.0 | 1,623.5 | 1.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 608.8 | 405.9 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,369.5 | 913.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.0 | 812.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.0 | 812.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.0 | 812.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,434.5 | 1,623.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,369.5 | 913.0 | 1.50× faster |
| Arguments: transpose axes | 512 × 3, float64 | 487.1 | 324.7 | 1.50× faster |
| Output reuse: sinh | 8 × 3, float64 | 487.1 | 324.7 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,044.0 | 2,029.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,522.0 | 1,014.5 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,044.0 | 2,029.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,522.0 | 1,014.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,435.0 | 1,623.0 | 1.50× faster |
| Arguments: asarray copy | 512 × 3, float64 | 243.5 | 162.3 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,130.5 | 1,420.0 | 1.50× faster |
| Output reuse: signbit | 512 × 3, float64 | 395.8 | 263.8 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,521.5 | 1,014.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,957.0 | 2,637.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,217.0 | 811.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,217.0 | 811.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,217.0 | 811.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,217.0 | 811.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,522.0 | 1,014.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,522.0 | 1,014.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,218.0 | 811.0 | 1.50× faster |
| var | 1,024 elements | 5,341.0 | 3,551.6 | 1.50× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,259.9 | 17,459.3 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 1,924.0 | 1,275.1 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,058.0 | 2,688.5 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,449.0 | 2,282.5 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,681.0 | 3,754.0 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,681.0 | 3,753.5 | 1.51× faster |
| frombuffer.writable | 3 elements | 188.2 | 124.3 | 1.51× faster |
| rint | 1,024 elements | 401.3 | 264.8 | 1.52× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 438.5 | 289.2 | 1.52× faster |
| abs | 1,024 elements | 385.7 | 254.3 | 1.52× faster |
| Output reuse: log10 | 8 × 3, float64 | 446.4 | 294.2 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,270.5 | 4,789.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,855.0 | 2,536.0 | 1.52× faster |
| Output reuse: add | 512 × 3, float64 | 710.3 | 466.8 | 1.52× faster |
| empty | 1,024 elements | 165.1 | 108.5 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,413.0 | 7,456.5 | 1.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,034.0 | 1,978.7 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,521.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,334.0 | 1,521.5 | 1.53× faster |
| integer operator.equal | 1,024 elements, int64 | 442.7 | 288.5 | 1.53× faster |
| Output reuse: power | 8 × 3, float64 | 553.0 | 360.3 | 1.53× faster |
| round.decimals | 1,024 elements | 2,120.3 | 1,381.1 | 1.54× faster |
| positive | 1,024 elements | 604.8 | 393.9 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,801.0 | 1,821.1 | 1.54× faster |
| Output reuse: multiply | 512 × 3, float64 | 710.3 | 461.7 | 1.54× faster |
| absolute | 1,024 elements | 394.2 | 255.6 | 1.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,046.1 | 17,520.1 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,724.0 | 1,116.0 | 1.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,449.0 | 2,232.0 | 1.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 2,232.0 | 1.55× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 761.1 | 492.2 | 1.55× faster |
| isnan | 1,024 elements | 350.1 | 226.3 | 1.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,160.0 | 7,203.0 | 1.55× faster |
| operator.divmod | 1,024 elements | 1,886.9 | 1,216.3 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,127.5 | 3,946.4 | 1.55× faster |
| empty | 3 elements | 135.0 | 86.9 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,421.0 | 914.0 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.0 | 913.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,420.0 | 913.0 | 1.56× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,420.0 | 913.0 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,420.0 | 913.0 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,420.0 | 913.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,420.0 | 913.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,420.0 | 913.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,420.0 | 913.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,420.0 | 913.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,420.0 | 913.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,420.0 | 913.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,840.0 | 1,826.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,551.0 | 2,282.5 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.5 | 913.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,420.5 | 913.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,420.5 | 913.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,421.0 | 913.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,421.0 | 913.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,421.0 | 913.0 | 1.56× faster |
| nvarray | 1,024 elements | 206.9 | 132.7 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,957.0 | 2,536.0 | 1.56× faster |
| integer operator.negative | 1,024 elements, int64 | 399.4 | 255.8 | 1.56× faster |
| zeros | 3 elements | 138.9 | 88.9 | 1.56× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 507.4 | 324.7 | 1.56× faster |
| Arguments: take wrap | 8 × 3, float64 | 761.1 | 487.0 | 1.56× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 872.6 | 558.1 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,725.0 | 5,579.5 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,377.0 | 7,913.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,652.0 | 2,334.0 | 1.56× faster |
| iterable | 1,024 elements | 113.6 | 72.6 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,652.0 | 2,333.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,652.0 | 2,333.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,652.0 | 2,333.0 | 1.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,780.4 | 1,775.8 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,117.4 | 3,905.8 | 1.57× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,436.7 | 17,504.9 | 1.57× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,203.2 | 10,337.0 | 1.57× faster |
| negative | 1,024 elements | 391.6 | 249.7 | 1.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,348.0 | 2,130.5 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,116.0 | 710.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,116.0 | 710.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,464.0 | 2,840.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,116.0 | 710.0 | 1.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,502.7 | 17,489.7 | 1.57× faster |
| in-place right shift | 3 elements | 1,117.0 | 710.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,311.5 | 2,739.0 | 1.57× faster |
| around.decimals | 1,024 elements | 2,113.2 | 1,340.0 | 1.58× faster |
| Output reuse: exp | 8 × 3, float64 | 416.1 | 263.8 | 1.58× faster |
| integer less | 1,024 elements, int64 | 388.7 | 246.3 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,044.0 | 1,928.0 | 1.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,522.0 | 963.5 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,971.0 | 3,145.0 | 1.58× faster |
| Output reuse: right shift | 512 × 3, int64 | 882.8 | 558.1 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,855.0 | 2,435.0 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,855.0 | 2,435.0 | 1.58× faster |
| vecdot | 1,024 elements | 813.8 | 514.0 | 1.58× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,626.4 | 1,026.6 | 1.58× faster |
| operator.floordiv | 1,024 elements | 1,200.5 | 757.2 | 1.59× faster |
| Arguments: take clip | 512 × 3, float64 | 1,948.2 | 1,227.8 | 1.59× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,739.0 | 1,725.0 | 1.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,739.5 | 1,725.0 | 1.59× faster |
| frombuffer | 1,024 elements | 194.3 | 122.3 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 395.0 | 248.6 | 1.59× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,776.6 | 17,469.4 | 1.59× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,551.0 | 2,232.0 | 1.59× faster |
| take | 1,024 elements | 1,286.7 | 808.7 | 1.59× faster |
| integer negative | 1,024 elements, int64 | 402.0 | 252.5 | 1.59× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 816.8 | 512.4 | 1.59× faster |
| integer mod | 1,024 elements, int64 | 1,592.3 | 998.0 | 1.60× faster |
| integer remainder | 1,024 elements, int64 | 1,598.0 | 999.7 | 1.60× faster |
| mod | 1,024 elements | 4,581.0 | 2,863.7 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,246.0 | 2,029.0 | 1.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,435.0 | 1,522.0 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,435.0 | 1,522.0 | 1.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,217.0 | 760.5 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,247.0 | 2,029.0 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,247.0 | 2,029.0 | 1.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,434.5 | 1,521.0 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,623.0 | 1,014.0 | 1.60× faster |
| floor divide | 1,024 elements | 4,634.6 | 2,893.4 | 1.60× faster |
| Output reuse: less | 512 × 3, float64 | 578.4 | 360.3 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,283.0 | 1,420.5 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,282.5 | 1,420.0 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,753.5 | 2,334.0 | 1.61× faster |
| sinh | 3 elements | 226.8 | 141.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,768.0 | 7,304.0 | 1.61× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,471.0 | 913.0 | 1.61× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 588.6 | 365.3 | 1.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,471.5 | 913.0 | 1.61× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 507.4 | 314.6 | 1.61× faster |
| isinf | 1,024 elements | 365.3 | 226.3 | 1.61× faster |
| Array method: copy | 1,024 elements | 325.6 | 201.6 | 1.62× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,065.5 | 659.5 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,855.0 | 2,384.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 345.0 | 213.1 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,449.0 | 2,130.0 | 1.62× faster |
| array | 3 elements | 231.1 | 142.7 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,536.0 | 5,884.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,790.0 | 6,036.5 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,318.0 | 812.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,318.0 | 812.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,318.5 | 812.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,319.0 | 812.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,319.0 | 812.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,319.0 | 812.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,319.0 | 812.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,319.0 | 812.0 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,956.0 | 2,435.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,637.0 | 1,623.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,637.0 | 1,623.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,637.5 | 1,623.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,318.0 | 811.0 | 1.63× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,319.0 | 811.5 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 19,630.5 | 12,072.0 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,319.0 | 811.0 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,319.0 | 811.0 | 1.63× faster |
| Arguments: transpose axes | 8 × 3, float64 | 487.1 | 299.3 | 1.63× faster |
| arcsinh | 3 elements | 232.9 | 143.1 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,464.0 | 2,740.0 | 1.63× faster |
| random.seed | seed value | 1,342.0 | 822.9 | 1.63× faster |
| integer less equal | 1,024 elements, int64 | 410.5 | 251.0 | 1.64× faster |
| integer greater | 1,024 elements, int64 | 413.5 | 252.8 | 1.64× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,826.0 | 1,116.0 | 1.64× faster |
| ndim | 1,024 elements | 145.6 | 88.8 | 1.64× faster |
| integer operator.less | 1,024 elements, int64 | 434.0 | 264.1 | 1.64× faster |
| integer equal | 1,024 elements, int64 | 408.4 | 248.3 | 1.64× faster |
| Array method: astype | 1,024 elements | 462.7 | 281.2 | 1.65× faster |
| power | 3 elements | 272.9 | 165.8 | 1.65× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,840.0 | 1,725.0 | 1.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,840.0 | 1,725.0 | 1.65× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.0 | 862.5 | 1.65× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,421.0 | 862.5 | 1.65× faster |
| in-place right shift | 1,024 elements | 1,421.0 | 862.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,348.0 | 2,029.0 | 1.65× faster |
| Output reuse: vecdot | 8 × 3, float64 | 527.7 | 319.6 | 1.65× faster |
| frombuffer | 3 elements | 202.9 | 122.8 | 1.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,290.0 | 3,804.5 | 1.65× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,011.8 | 4,221.3 | 1.66× faster |
| logical xor | 1,024 elements | 895.3 | 538.9 | 1.66× faster |
| equal | 1,024 elements | 414.6 | 249.4 | 1.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,014.0 | 609.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,521.0 | 913.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,521.0 | 913.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,536.0 | 1,522.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 1,015.0 | 609.0 | 1.67× faster |
| Arguments: take clip | 8 × 3, float64 | 862.5 | 517.5 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,891.0 | 5,934.5 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,044.0 | 1,826.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,522.0 | 913.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,522.0 | 913.0 | 1.67× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,536.0 | 1,521.0 | 1.67× faster |
| Array method: copy | 3 elements | 181.1 | 108.3 | 1.67× faster |
| radians | 3 elements | 226.5 | 135.4 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,906.0 | 2,333.0 | 1.67× faster |
| argmax | 1,024 elements | 1,055.3 | 628.6 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,130.0 | 1,268.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,398.5 | 6,188.0 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,246.0 | 1,927.0 | 1.68× faster |
| add | 3 elements | 250.9 | 148.9 | 1.69× faster |
| greater equal | 1,024 elements | 426.4 | 253.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,971.0 | 7,102.0 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,496.3 | 1,480.9 | 1.69× faster |
| degrees | 3 elements | 231.5 | 137.3 | 1.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,369.5 | 812.0 | 1.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,739.0 | 1,623.0 | 1.69× faster |
| deg2rad | 3 elements | 226.6 | 134.2 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 669.7 | 395.7 | 1.69× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 507.4 | 299.3 | 1.70× faster |
| subtract | 3 elements | 254.5 | 150.1 | 1.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,224.5 | 7,203.0 | 1.70× faster |
| atleast 2d | 1,024 elements | 381.0 | 224.3 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,587.0 | 1,522.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,725.0 | 1,014.5 | 1.70× faster |
| Output reuse: ceil | 8 × 3, float64 | 345.0 | 202.9 | 1.70× faster |
| random.uniform | 1,024 elements | 4,918.9 | 2,890.5 | 1.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,058.0 | 2,384.0 | 1.70× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,880.2 | 2,279.4 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,804.5 | 2,232.0 | 1.70× faster |
| multiply | 3 elements | 257.3 | 150.9 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,942.0 | 1,725.0 | 1.71× faster |
| Output reuse: negative | 8 × 3, float64 | 294.3 | 172.5 | 1.71× faster |
| Output reuse: positive | 8 × 3, float64 | 294.3 | 172.5 | 1.71× faster |
| Output reuse: invert | 8 × 3, int64 | 294.3 | 172.5 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,942.0 | 1,724.0 | 1.71× faster |
| pow | 3 elements | 251.1 | 147.1 | 1.71× faster |
| signbit | 1,024 elements | 326.7 | 191.3 | 1.71× faster |
| greater | 1,024 elements | 428.1 | 250.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,217.0 | 710.5 | 1.71× faster |
| prod | 1,024 elements | 1,923.9 | 1,122.8 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,217.0 | 710.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,217.0 | 710.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,261.0 | 2,485.5 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,652.0 | 2,130.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,652.0 | 2,130.0 | 1.71× faster |
| Array method: flatten | 3 elements | 183.5 | 107.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,218.0 | 710.0 | 1.72× faster |
| array split | 1,024 elements | 4,378.6 | 2,552.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,232.0 | 5,376.5 | 1.72× faster |
| trunc | 3 elements | 245.1 | 142.6 | 1.72× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,717.5 | 2,739.0 | 1.72× faster |
| left shift | 1,024 elements | 535.1 | 310.3 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 433.9 | 251.4 | 1.73× faster |
| integer operator.greater | 1,024 elements, int64 | 437.1 | 253.2 | 1.73× faster |
| less equal | 1,024 elements | 440.9 | 255.3 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,855.0 | 2,232.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,855.0 | 2,232.0 | 1.73× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 578.3 | 334.8 | 1.73× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 456.6 | 263.8 | 1.73× faster |
| fabs | 3 elements | 241.5 | 139.5 | 1.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,638.0 | 1,522.0 | 1.73× faster |
| mod | 3 elements | 271.2 | 156.4 | 1.73× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,248.9 | 9,944.8 | 1.73× faster |
| atleast 1d | 3 elements | 211.6 | 121.8 | 1.74× faster |
| integer multiply | 1,024 elements, int64 | 610.8 | 351.5 | 1.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,703.0 | 2,130.0 | 1.74× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,657.2 | 9,005.7 | 1.74× faster |
| Output reuse: take | 8 × 3, float64 | 1,024.9 | 588.6 | 1.74× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 548.0 | 314.6 | 1.74× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,420.0 | 812.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,420.0 | 812.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,420.0 | 812.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,420.0 | 812.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,420.0 | 812.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,420.0 | 812.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,420.0 | 812.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,420.0 | 812.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,420.0 | 812.0 | 1.75× faster |
| remainder | 3 elements | 269.7 | 154.2 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,840.0 | 1,623.5 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,420.5 | 812.0 | 1.75× faster |
| less | 1,024 elements | 425.3 | 243.1 | 1.75× faster |
| Output reuse: sin | 8 × 3, float64 | 426.2 | 243.6 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,840.5 | 1,623.5 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,421.0 | 812.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,421.0 | 812.0 | 1.75× faster |
| in-place bitwise xor | 1,024 elements | 1,421.0 | 812.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,551.0 | 2,029.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 284.1 | 162.3 | 1.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,420.0 | 811.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,421.0 | 811.5 | 1.75× faster |
| integer operator.absolute | 1,024 elements, int64 | 462.2 | 263.8 | 1.75× faster |
| 3D vector subtraction | pre-existing rows | 254.5 | 145.2 | 1.75× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,547.1 | 882.6 | 1.75× faster |
| atleast 2d | 3 elements | 386.1 | 220.2 | 1.75× faster |
| square | 3 elements | 245.1 | 139.5 | 1.76× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,529.0 | 3,144.0 | 1.76× faster |
| copysign | 3 elements | 266.9 | 151.7 | 1.76× faster |
| Arguments: bincount weights | 8 elements | 446.5 | 253.7 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,754.0 | 2,130.0 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 339.9 | 192.8 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,043.0 | 1,724.5 | 1.76× faster |
| diagonal | 1 × 3 | 508.9 | 287.7 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,334.0 | 1,319.0 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 490.2 | 276.9 | 1.77× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 395.7 | 223.2 | 1.77× faster |
| fmax | 3 elements | 274.0 | 154.2 | 1.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,623.0 | 913.0 | 1.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,246.0 | 1,826.0 | 1.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,247.0 | 1,826.0 | 1.78× faster |
| bitwise and | 1,024 elements | 495.8 | 278.6 | 1.78× faster |
| integer add | 1,024 elements, int64 | 486.6 | 273.1 | 1.78× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 994.5 | 558.1 | 1.78× faster |
| integer abs | 1,024 elements, int64 | 447.1 | 250.8 | 1.78× faster |
| Output reuse: isinf | 8 × 3, float64 | 334.8 | 187.8 | 1.78× faster |
| integer absolute | 1,024 elements, int64 | 448.5 | 251.3 | 1.78× faster |
| integer subtract | 1,024 elements, int64 | 485.1 | 271.8 | 1.78× faster |
| operator.xor | 1,024 elements | 501.2 | 280.8 | 1.78× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,268.5 | 710.0 | 1.79× faster |
| rad2deg | 3 elements | 237.9 | 132.9 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 654.4 | 365.3 | 1.79× faster |
| integer not equal | 1,024 elements, int64 | 447.6 | 249.6 | 1.79× faster |
| Array method: all | 1,024 elements | 793.4 | 442.3 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,196.0 | 5,681.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,739.0 | 1,522.0 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,739.0 | 1,522.0 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,739.0 | 1,522.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,739.0 | 1,522.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,652.0 | 2,029.0 | 1.80× faster |
| where(condition): 1d | 8 elements | 365.2 | 202.9 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,652.0 | 2,029.0 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,827.0 | 1,015.0 | 1.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,304.5 | 4,058.0 | 1.80× faster |
| bitwise invert | 1,024 elements | 459.4 | 255.2 | 1.80× faster |
| Output reuse: fabs | 8 × 3, float64 | 365.3 | 202.9 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,739.0 | 1,521.0 | 1.80× faster |
| integer operator.invert | 1,024 elements, int64 | 451.1 | 250.0 | 1.80× faster |
| bitwise xor | 1,024 elements | 500.3 | 277.2 | 1.80× faster |
| integer operator.multiply | 1,024 elements, int64 | 649.2 | 359.7 | 1.80× faster |
| Output reuse: greater | 512 × 3, float64 | 659.6 | 365.3 | 1.81× faster |
| Output reuse: equal | 512 × 3, float64 | 568.3 | 314.5 | 1.81× faster |
| diagonal | 32 × 32 | 519.0 | 287.2 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,450.0 | 5,782.0 | 1.81× faster |
| bitwise not | 1,024 elements | 462.7 | 255.7 | 1.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,681.0 | 7,000.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,681.0 | 7,000.0 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,942.0 | 1,623.5 | 1.81× faster |
| ndim | 3 elements | 163.9 | 90.3 | 1.82× faster |
| empty like | 3 elements | 178.1 | 97.9 | 1.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,587.0 | 1,420.0 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,145.0 | 1,725.0 | 1.82× faster |
| indices | 32 × 32 | 2,312.6 | 1,268.4 | 1.82× faster |
| fmin | 3 elements | 278.0 | 152.2 | 1.83× faster |
| bitwise or | 1,024 elements | 524.9 | 286.8 | 1.83× faster |
| empty like | 1,024 elements | 210.1 | 114.7 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,232.0 | 1,218.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,232.0 | 1,218.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,116.0 | 609.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,116.0 | 609.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,116.0 | 609.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,116.0 | 609.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,232.0 | 1,217.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,579.0 | 3,043.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,674.0 | 913.0 | 1.83× faster |
| Output reuse: sign | 8 × 3, float64 | 334.9 | 182.6 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,681.0 | 3,094.0 | 1.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,449.0 | 1,877.0 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,681.0 | 6,899.0 | 1.84× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,141.1 | 1,161.9 | 1.84× faster |
| log2 | 3 elements | 231.9 | 125.8 | 1.84× faster |
| integer divide | 1,024 elements, int64 | 1,238.3 | 671.7 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,869.0 | 2,638.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,869.0 | 2,637.5 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,870.0 | 2,638.0 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,753.0 | 2,029.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,753.5 | 2,029.0 | 1.85× faster |
| integer minimum | 1,024 elements, int64 | 441.6 | 237.9 | 1.86× faster |
| Arguments: astype copy | 512 × 3, float64 | 263.9 | 142.1 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 447.9 | 240.7 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 273.9 | 147.1 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,159.0 | 2,232.0 | 1.86× faster |
| integer operator.power | 1,024 elements, int64 | 1,326.4 | 711.6 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,840.0 | 1,522.0 | 1.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,420.0 | 761.0 | 1.87× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,420.0 | 761.0 | 1.87× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,840.5 | 1,522.0 | 1.87× faster |
| integer operator.add | 1,024 elements, int64 | 511.5 | 274.0 | 1.87× faster |
| argmin | 1,024 elements | 1,056.3 | 565.7 | 1.87× faster |
| iterable | 3 elements | 115.7 | 61.9 | 1.87× faster |
| Output reuse: divide | 8 × 3, float64 | 436.3 | 233.4 | 1.87× faster |
| Output reuse: greater equal | 512 × 3, float64 | 588.5 | 314.6 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,108.5 | 5,934.5 | 1.87× faster |
| unique: return counts | 512 elements | 6,365.9 | 3,398.5 | 1.87× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 322.2 | 172.0 | 1.87× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,522.0 | 812.0 | 1.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,522.0 | 812.0 | 1.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,522.0 | 812.0 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,522.0 | 812.0 | 1.87× faster |
| Array method: flatten | 1,024 elements | 338.6 | 180.6 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,652.0 | 5,681.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,043.5 | 1,623.0 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,996.0 | 4,256.8 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,145.0 | 1,674.0 | 1.88× faster |
| rint | 3 elements | 237.4 | 126.3 | 1.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,246.0 | 1,725.0 | 1.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,246.0 | 1,725.0 | 1.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,246.0 | 1,725.0 | 1.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,247.0 | 1,725.0 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,246.0 | 1,724.0 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,485.5 | 1,319.0 | 1.88× faster |
| Output reuse: minimum | 8 × 3, float64 | 421.1 | 223.3 | 1.89× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 421.1 | 223.2 | 1.89× faster |
| integer power | 1,024 elements, int64 | 1,351.3 | 716.1 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,725.0 | 913.0 | 1.89× faster |
| arctan2 | 3 elements | 272.5 | 144.2 | 1.89× faster |
| integer operator.subtract | 1,024 elements, int64 | 518.2 | 273.5 | 1.89× faster |
| 2D vector addition | pre-existing rows | 281.2 | 148.3 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,855.0 | 2,029.0 | 1.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,927.0 | 1,014.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,768.0 | 6,189.0 | 1.90× faster |
| arcsin | 3 elements | 247.1 | 129.9 | 1.90× faster |
| array split | 3 elements | 3,792.5 | 1,992.9 | 1.90× faster |
| split | 1,024 elements | 4,878.3 | 2,563.2 | 1.90× faster |
| log1p | 3 elements | 250.1 | 131.4 | 1.90× faster |
| floor divide | 3 elements | 268.8 | 141.2 | 1.90× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,613.5 | 15,019.5 | 1.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 426.1 | 223.3 | 1.91× faster |
| integer pow | 1,024 elements, int64 | 1,356.9 | 711.0 | 1.91× faster |
| Output reuse: fmin | 8 × 3, float64 | 426.2 | 223.3 | 1.91× faster |
| Output reuse: maximum | 8 × 3, float64 | 426.2 | 223.2 | 1.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,297.0 | 1,725.0 | 1.91× faster |
| 2D vector component-wise multiplication | pre-existing rows | 283.5 | 148.2 | 1.91× faster |
| Output reuse: isnan | 8 × 3, float64 | 339.9 | 177.6 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,464.0 | 5,985.0 | 1.92× faster |
| 2D vector subtraction | pre-existing rows | 292.4 | 152.6 | 1.92× faster |
| 3D vector addition | pre-existing rows | 283.3 | 147.8 | 1.92× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,007.0 | 5,732.0 | 1.92× faster |
| expm1 | 3 elements | 247.6 | 128.9 | 1.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,536.0 | 1,318.0 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,034.7 | 537.7 | 1.92× faster |
| operator.left shift | 1,024 elements | 559.1 | 290.1 | 1.93× faster |
| interp.periodic | 1,024 elements | 22,797.4 | 11,824.1 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,739.5 | 1,420.5 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,739.0 | 1,420.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,739.0 | 1,420.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,840.0 | 1,471.0 | 1.93× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,988.9 | 15,014.4 | 1.93× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 431.2 | 223.3 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,942.0 | 1,522.0 | 1.93× faster |
| exp | 3 elements | 240.5 | 124.3 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,043.0 | 1,572.5 | 1.94× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,572.5 | 812.0 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 236.9 | 122.3 | 1.94× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,145.0 | 1,623.0 | 1.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,572.5 | 811.0 | 1.94× faster |
| log | 3 elements | 206.5 | 106.5 | 1.94× faster |
| copy | 1,024 elements | 467.3 | 241.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,413.5 | 5,884.0 | 1.94× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,085.5 | 557.9 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,058.0 | 5,681.0 | 1.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,126.0 | 578.3 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,754.0 | 1,928.0 | 1.95× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,957.0 | 2,029.0 | 1.95× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,978.5 | 1,014.0 | 1.95× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,445.5 | 1,253.2 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,362.0 | 2,232.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,108.5 | 5,681.0 | 1.96× faster |
| Output reuse: left shift | 512 × 3, int64 | 892.9 | 456.6 | 1.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 292.2 | 149.2 | 1.96× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.8 | 229.5 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,565.0 | 5,884.0 | 1.97× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,398.5 | 1,725.0 | 1.97× faster |
| Output reuse: sqrt | 8 × 3, float64 | 340.0 | 172.5 | 1.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,014.5 | 7,608.0 | 1.97× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,413.0 | 5,783.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,174.0 | 6,137.5 | 1.98× faster |
| isnan | 3 elements | 207.5 | 104.5 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,466.3 | 1,739.2 | 1.99× faster |
| integer operator.not equal | 1,024 elements, int64 | 488.8 | 245.0 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,115.4 | 558.5 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,420.0 | 711.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 1,217.0 | 609.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,420.0 | 710.5 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,623.0 | 812.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,623.0 | 812.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,623.0 | 812.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,623.0 | 812.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,841.0 | 1,421.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,826.5 | 913.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,261.0 | 2,131.0 | 2.00× faster |
| Output reuse: copysign | 8 × 3, float64 | 426.1 | 213.1 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,260.5 | 2,130.5 | 2.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,927.0 | 963.5 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,464.0 | 2,232.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,232.0 | 1,116.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,232.0 | 1,116.0 | 2.00× faster |
| sqrt out | 8 elements | 334.8 | 167.4 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,029.0 | 1,014.5 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,290.0 | 3,145.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,319.0 | 659.5 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,420.0 | 710.0 | 2.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 507.4 | 253.7 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,029.0 | 1,014.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,029.0 | 1,014.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,029.0 | 1,014.0 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,029.0 | 1,014.0 | 2.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,029.0 | 1,014.0 | 2.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,029.0 | 1,014.0 | 2.00× faster |
| copy | 3 elements | 308.5 | 153.7 | 2.01× faster |
| signbit | 3 elements | 243.5 | 121.3 | 2.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,485.2 | 15,171.6 | 2.01× faster |
| divide | 3 elements | 250.2 | 124.2 | 2.01× faster |
| operator.divmod | 3 elements | 600.0 | 295.6 | 2.03× faster |
| integer divmod | 3 elements, int64 | 571.7 | 281.6 | 2.03× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,958.5 | 964.0 | 2.03× faster |
| Array method: astype | 3 elements | 230.9 | 113.6 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,790.0 | 1,369.5 | 2.04× faster |
| fmin.different | 3 elements | 244.0 | 119.7 | 2.04× faster |
| right shift | 3 elements | 231.6 | 113.5 | 2.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,485.5 | 1,217.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,768.0 | 2,334.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,768.5 | 2,333.0 | 2.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,166.5 | 7,405.5 | 2.05× faster |
| column stack | 1,024 elements | 1,710.3 | 835.1 | 2.05× faster |
| Output reuse: take | 512 × 3, float64 | 2,120.8 | 1,035.0 | 2.05× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,197.3 | 583.5 | 2.05× faster |
| split | 3 elements | 4,236.0 | 2,061.4 | 2.05× faster |
| isfinite | 3 elements | 251.7 | 122.3 | 2.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,074.6 | 1,004.3 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,144.5 | 1,522.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,232.0 | 4,464.0 | 2.07× faster |
| logical or | 1,024 elements | 767.2 | 370.8 | 2.07× faster |
| maximum | 3 elements | 252.6 | 122.0 | 2.07× faster |
| logical xor | 3 elements | 263.8 | 127.2 | 2.07× faster |
| isinf | 3 elements | 250.6 | 120.8 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,739.0 | 1,319.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,739.0 | 1,319.0 | 2.08× faster |
| normalize | 1,024 elements | 1,815.4 | 872.1 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,536.5 | 1,218.0 | 2.08× faster |
| Output reuse: right shift | 8 × 3, int64 | 507.4 | 243.6 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,877.0 | 4,260.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,536.0 | 1,217.0 | 2.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,537.0 | 1,217.0 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,405.0 | 3,550.5 | 2.09× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 466.8 | 223.2 | 2.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,398.5 | 1,623.0 | 2.09× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,339.5 | 639.3 | 2.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,521.0 | 7,405.0 | 2.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,438.9 | 14,994.1 | 2.10× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,725.0 | 821.9 | 2.10× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,130.5 | 1,015.0 | 2.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,130.5 | 1,015.0 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 241.0 | 114.8 | 2.10× faster |
| true divide | 3 elements | 256.4 | 122.1 | 2.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,195.5 | 1,521.5 | 2.10× faster |
| Output reuse: greater equal | 8 × 3, float64 | 426.2 | 202.9 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,130.0 | 1,014.0 | 2.10× faster |
| logical or | 3 elements | 266.8 | 127.0 | 2.10× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,131.0 | 1,014.0 | 2.10× faster |
| isscalar | 1,024 elements | 536.8 | 255.2 | 2.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,029.0 | 964.0 | 2.10× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,029.0 | 963.5 | 2.11× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,029.0 | 963.5 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,029.0 | 963.5 | 2.11× faster |
| minimum | 3 elements | 258.2 | 122.6 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,029.0 | 7,609.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,927.0 | 913.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,927.0 | 913.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,927.0 | 913.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,927.5 | 913.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,928.0 | 913.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,928.0 | 913.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,928.0 | 913.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,928.0 | 913.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,928.0 | 913.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,928.0 | 913.0 | 2.11× faster |
| isscalar | 3 elements | 541.4 | 255.7 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,724.0 | 812.0 | 2.12× faster |
| integer true divide | 1,024 elements, int64 | 1,180.1 | 555.6 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,449.0 | 1,623.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,587.0 | 1,217.0 | 2.13× faster |
| bitwise xor | 3 elements | 245.5 | 115.3 | 2.13× faster |
| integer operator.not equal | 3 elements, int64 | 252.6 | 118.5 | 2.13× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,623.0 | 761.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,246.0 | 1,522.0 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,246.0 | 1,522.0 | 2.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,246.0 | 1,522.0 | 2.13× faster |
| integer operator.greater equal | 3 elements, int64 | 245.0 | 114.8 | 2.13× faster |
| invert | 1,024 elements | 508.7 | 238.3 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,261.0 | 5,275.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,384.0 | 1,116.0 | 2.14× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 629.1 | 294.3 | 2.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,522.0 | 711.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,043.0 | 1,420.5 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,043.0 | 1,420.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,043.0 | 1,420.0 | 2.14× faster |
| integer power | 3 elements, int64 | 251.5 | 117.1 | 2.15× faster |
| hypot | 3 elements | 261.7 | 121.8 | 2.15× faster |
| 2D vector component-wise division | pre-existing rows | 265.3 | 122.8 | 2.16× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,254.1 | 580.2 | 2.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,638.0 | 1,218.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,638.0 | 1,218.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,319.0 | 609.0 | 2.17× faster |
| floor | 3 elements | 229.2 | 105.8 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,637.5 | 1,217.0 | 2.17× faster |
| integer pow | 3 elements, int64 | 253.0 | 116.6 | 2.17× faster |
| left shift | 3 elements | 255.2 | 117.6 | 2.17× faster |
| size | 1,024 elements | 200.9 | 92.3 | 2.18× faster |
| bitwise or | 3 elements | 253.4 | 116.3 | 2.18× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,106.1 | 507.3 | 2.18× faster |
| integer greater equal | 3 elements, int64 | 259.3 | 118.6 | 2.19× faster |
| bitwise and | 3 elements | 252.2 | 115.3 | 2.19× faster |
| integer less equal | 3 elements, int64 | 254.4 | 116.1 | 2.19× faster |
| size | 3 elements | 202.4 | 92.3 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,449.0 | 1,572.5 | 2.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,034.8 | 471.7 | 2.19× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,891.5 | 1,318.0 | 2.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,232.0 | 1,015.0 | 2.20× faster |
| ceil | 3 elements | 233.1 | 106.0 | 2.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,231.0 | 1,014.0 | 2.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,231.5 | 1,014.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,232.0 | 1,014.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,232.0 | 1,014.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,232.0 | 1,014.0 | 2.20× faster |
| 3D vector component-wise division | pre-existing rows | 268.1 | 121.5 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,246.0 | 1,471.0 | 2.21× faster |
| arctan | 3 elements | 242.0 | 109.6 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,261.0 | 1,928.0 | 2.21× faster |
| Output reuse: add | 8 × 3, float64 | 426.2 | 192.8 | 2.21× faster |
| Output reuse: subtract | 8 × 3, float64 | 426.2 | 192.8 | 2.21× faster |
| integer greater | 3 elements, int64 | 257.2 | 116.1 | 2.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,348.0 | 4,667.0 | 2.22× faster |
| integer mod | 3 elements, int64 | 248.6 | 112.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,029.0 | 913.5 | 2.22× faster |
| integer not equal | 3 elements, int64 | 255.7 | 115.1 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,029.0 | 913.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,029.0 | 913.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,029.0 | 913.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,029.0 | 913.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,029.0 | 913.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,029.0 | 913.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,029.0 | 913.0 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,044.0 | 1,369.5 | 2.22× faster |
| less | 3 elements | 269.4 | 121.2 | 2.22× faster |
| integer subtract | 3 elements, int64 | 253.0 | 113.7 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,971.0 | 2,232.0 | 2.23× faster |
| Output reuse: stack | 512 × 3, float64 | 4,865.7 | 2,181.7 | 2.23× faster |
| Output reuse: floor divide | 8 × 3, float64 | 588.6 | 263.9 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,942.0 | 1,319.0 | 2.23× faster |
| integer add | 3 elements, int64 | 248.8 | 111.4 | 2.23× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,927.0 | 862.5 | 2.23× faster |
| integer multiply | 3 elements, int64 | 252.7 | 113.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,992.5 | 4,464.0 | 2.24× faster |
| tan | 3 elements | 236.0 | 105.1 | 2.25× faster |
| not equal | 3 elements | 266.0 | 118.4 | 2.25× faster |
| vstack | 1,024 elements | 1,598.7 | 711.3 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,739.0 | 1,217.5 | 2.25× faster |
| Output reuse: round | 8 × 3, float64 | 821.9 | 365.3 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,652.0 | 1,623.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,739.0 | 1,217.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,739.5 | 1,217.0 | 2.25× faster |
| integer remainder | 3 elements, int64 | 251.2 | 111.5 | 2.25× faster |
| copysign | 1,024 elements | 719.4 | 319.1 | 2.25× faster |
| Output reuse: positive | 512 × 3, float64 | 756.0 | 334.8 | 2.26× faster |
| column stack | 3 elements | 1,121.8 | 496.2 | 2.26× faster |
| Output reuse: equal | 8 × 3, float64 | 436.3 | 192.8 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,363.0 | 1,928.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,261.0 | 4,971.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,536.0 | 1,116.0 | 2.27× faster |
| greater | 3 elements | 265.1 | 116.5 | 2.28× faster |
| arccos | 3 elements | 236.5 | 103.9 | 2.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,079.5 | 913.0 | 2.28× faster |
| Output reuse: remainder | 8 × 3, float64 | 578.4 | 253.7 | 2.28× faster |
| sin | 3 elements | 238.6 | 104.5 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,247.0 | 1,420.0 | 2.29× faster |
| Output reuse: not equal | 512 × 3, float64 | 720.5 | 314.6 | 2.29× faster |
| where | 1,024 elements | 1,113.3 | 484.6 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,333.5 | 1,015.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 1,014.5 | 2.30× faster |
| logical not | 3 elements | 230.5 | 100.2 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,333.0 | 1,014.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,333.0 | 1,014.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,333.0 | 1,014.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,333.0 | 1,014.0 | 2.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 852.3 | 370.4 | 2.30× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,519.1 | 3,267.5 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,333.5 | 1,014.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,333.5 | 1,014.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,334.0 | 1,014.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,334.0 | 1,014.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,334.0 | 1,014.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,334.0 | 1,014.0 | 2.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 405.6 | 175.9 | 2.31× faster |
| integer operator.less | 3 elements, int64 | 268.8 | 116.3 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,877.0 | 812.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,876.5 | 811.0 | 2.31× faster |
| cos | 3 elements | 241.8 | 104.4 | 2.32× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,587.5 | 1,116.0 | 2.32× faster |
| integer minimum | 3 elements, int64 | 252.8 | 108.9 | 2.32× faster |
| integer equal | 3 elements, int64 | 263.7 | 113.5 | 2.32× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,144.5 | 4,363.0 | 2.33× faster |
| unravel index | 3 elements | 501.3 | 215.6 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,840.0 | 1,218.1 | 2.33× faster |
| integer negative | 3 elements, int64 | 229.9 | 98.6 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,130.0 | 913.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,840.0 | 1,217.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,841.0 | 1,217.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,841.0 | 1,217.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,841.0 | 1,217.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,841.0 | 1,217.0 | 2.33× faster |
| integer positive | 3 elements, int64 | 228.9 | 97.8 | 2.34× faster |
| integer positive | 1,024 elements, int64 | 442.3 | 188.7 | 2.34× faster |
| greater equal | 3 elements | 272.2 | 116.1 | 2.34× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,689.5 | 720.5 | 2.34× faster |
| positive | 3 elements | 228.4 | 97.4 | 2.34× faster |
| integer maximum | 3 elements, int64 | 255.5 | 108.8 | 2.35× faster |
| operator.floordiv | 3 elements | 275.0 | 117.1 | 2.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,383.5 | 1,014.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,384.0 | 1,014.0 | 2.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,058.0 | 1,724.5 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,348.0 | 1,420.0 | 2.36× faster |
| sign | 3 elements | 234.8 | 99.5 | 2.36× faster |
| bitwise invert | 3 elements | 228.2 | 96.6 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,638.0 | 1,116.0 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,638.0 | 1,116.0 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,638.0 | 1,116.0 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,638.0 | 1,116.0 | 2.36× faster |
| invert | 3 elements | 229.2 | 96.9 | 2.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,493.0 | 2,740.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,927.0 | 812.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,927.0 | 812.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,927.0 | 812.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,927.5 | 812.0 | 2.37× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,891.5 | 1,218.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,928.0 | 812.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,928.0 | 812.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,928.0 | 812.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,928.0 | 812.0 | 2.37× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,542.0 | 649.2 | 2.38× faster |
| bitwise not | 3 elements | 230.2 | 96.9 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,928.0 | 811.5 | 2.38× faster |
| operator.right shift | 3 elements | 275.2 | 115.5 | 2.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,145.0 | 1,319.0 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,145.0 | 1,319.0 | 2.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,145.0 | 1,319.0 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,869.0 | 4,971.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,362.0 | 1,826.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,362.5 | 1,826.0 | 2.39× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,434.5 | 1,015.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,434.5 | 1,015.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,435.0 | 1,015.0 | 2.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,087.0 | 2,537.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,652.0 | 1,522.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,652.0 | 1,522.0 | 2.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,435.0 | 1,014.5 | 2.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,435.0 | 1,014.5 | 2.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,435.0 | 1,014.5 | 2.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,434.5 | 1,014.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,434.5 | 1,014.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,434.5 | 1,014.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,435.0 | 1,014.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,435.0 | 1,014.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,435.0 | 1,014.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,435.0 | 1,014.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,435.0 | 1,014.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,435.0 | 1,014.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,435.0 | 1,014.0 | 2.40× faster |
| negative | 3 elements | 218.8 | 91.1 | 2.40× faster |
| diag | 32 elements | 916.3 | 381.0 | 2.40× faster |
| integer operator.greater | 3 elements, int64 | 279.0 | 116.0 | 2.41× faster |
| operator.xor | 3 elements | 281.3 | 116.7 | 2.41× faster |
| Array method: prod | 3 elements | 438.4 | 181.6 | 2.41× faster |
| sqrt | 3 elements | 223.1 | 92.4 | 2.41× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,942.0 | 1,217.5 | 2.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,333.0 | 964.0 | 2.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,333.0 | 964.0 | 2.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,333.0 | 964.0 | 2.42× faster |
| equal | 3 elements | 270.1 | 111.6 | 2.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,334.0 | 964.0 | 2.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,333.0 | 963.5 | 2.42× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,058.0 | 4,565.0 | 2.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,334.0 | 963.5 | 2.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,334.0 | 963.5 | 2.42× faster |
| integer operator.equal | 3 elements, int64 | 281.6 | 116.2 | 2.42× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,882.3 | 776.3 | 2.42× faster |
| operator.left shift | 3 elements | 285.2 | 117.6 | 2.43× faster |
| less equal | 3 elements | 265.6 | 109.4 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,449.0 | 1,420.0 | 2.43× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,108.5 | 4,565.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,840.5 | 1,166.5 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,978.0 | 812.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,978.5 | 812.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,978.5 | 812.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,978.5 | 812.0 | 2.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,188.0 | 2,536.0 | 2.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,189.0 | 2,536.0 | 2.44× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.4 | 115.7 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,232.0 | 913.5 | 2.44× faster |
| integer operator.bitwise or | 3 elements, int64 | 285.2 | 116.7 | 2.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,116.2 | 456.6 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,232.0 | 913.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,232.0 | 913.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,232.0 | 913.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,232.0 | 913.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,232.0 | 913.0 | 2.44× faster |
| logical and | 3 elements | 272.4 | 111.2 | 2.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,485.5 | 1,014.5 | 2.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,485.5 | 1,014.0 | 2.45× faster |
| integer abs | 3 elements, int64 | 232.7 | 94.9 | 2.45× faster |
| nonzero | 3 elements | 417.1 | 170.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,739.0 | 1,116.0 | 2.45× faster |
| round.decimals | 3 elements | 1,544.4 | 629.1 | 2.45× faster |
| integer operator.less equal | 3 elements, int64 | 293.2 | 119.3 | 2.46× faster |
| integer absolute | 3 elements, int64 | 232.8 | 94.6 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,246.0 | 1,318.5 | 2.46× faster |
| integer operator.remainder | 3 elements, int64 | 276.1 | 111.5 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,638.0 | 1,065.0 | 2.48× faster |
| vstack | 3 elements | 1,248.6 | 503.3 | 2.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,797.0 | 2,739.0 | 2.48× faster |
| result type | 3 elements | 171.0 | 68.9 | 2.48× faster |
| array equiv | 1,024 elements | 1,300.9 | 524.1 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,663.2 | 1,471.3 | 2.49× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 471.4 | 189.3 | 2.49× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,029.0 | 812.1 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,536.0 | 1,015.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,029.0 | 812.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,029.0 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,029.0 | 812.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,029.0 | 812.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,029.0 | 812.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,789.5 | 1,116.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,297.0 | 1,319.0 | 2.50× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 710.3 | 284.1 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,296.5 | 1,318.5 | 2.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,340.5 | 2,536.0 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,058.0 | 1,623.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,536.0 | 1,014.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,029.0 | 811.0 | 2.50× faster |
| repeat | 1,024 elements | 1,847.3 | 737.7 | 2.50× faster |
| shape | 3 elements | 182.1 | 72.6 | 2.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,492.5 | 2,587.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,449.0 | 4,160.0 | 2.51× faster |
| abs | 3 elements | 231.3 | 91.9 | 2.52× faster |
| 3D vector absolute value | pre-existing rows | 233.8 | 92.8 | 2.52× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,435.0 | 964.0 | 2.53× faster |
| result type | 1,024 elements | 172.0 | 68.0 | 2.53× faster |
| 2D vector absolute value | pre-existing rows | 232.4 | 91.8 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 248.1 | 98.0 | 2.53× faster |
| integer operator.positive | 1,024 elements, int64 | 469.7 | 185.5 | 2.53× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,725.1 | 679.8 | 2.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,348.0 | 1,319.0 | 2.54× faster |
| integer operator.add | 3 elements, int64 | 284.6 | 112.0 | 2.54× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,688.5 | 1,451.1 | 2.54× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,562.3 | 613.8 | 2.55× faster |
| Output reuse: less equal | 8 × 3, float64 | 517.5 | 203.0 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 492.1 | 192.8 | 2.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,087.0 | 2,384.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,333.0 | 913.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.0 | 913.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,334.0 | 913.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,334.0 | 913.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,797.0 | 5,377.0 | 2.57× faster |
| unravel index | 1,024 elements | 1,790.5 | 697.6 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,035.5 | 5,072.0 | 2.57× faster |
| diag | 3 elements | 760.0 | 295.3 | 2.57× faster |
| integer operator.positive | 3 elements, int64 | 250.3 | 97.2 | 2.58× faster |
| around.decimals | 3 elements | 1,597.2 | 620.0 | 2.58× faster |
| absolute | 3 elements | 235.8 | 91.5 | 2.58× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 497.2 | 192.8 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,145.0 | 1,218.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,145.0 | 1,217.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,145.0 | 1,217.0 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,145.0 | 1,216.9 | 2.58× faster |
| Output reuse: hypot | 8 × 3, float64 | 578.4 | 223.3 | 2.59× faster |
| integer operator.multiply | 3 elements, int64 | 283.7 | 109.5 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,551.0 | 1,369.5 | 2.59× faster |
| integer operator.power | 3 elements, int64 | 270.2 | 104.2 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,376.5 | 4,768.0 | 2.60× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,344.1 | 517.4 | 2.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,594.0 | 2,536.5 | 2.60× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,187.2 | 456.6 | 2.60× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,187.2 | 456.6 | 2.60× faster |
| integer operator.negative | 3 elements, int64 | 250.9 | 96.4 | 2.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,021.5 | 1,928.0 | 2.60× faster |
| Arguments: reshape copy | 8 × 3, float64 | 872.7 | 334.8 | 2.61× faster |
| Output reuse: std | 512 × 3, float64 | 12,932.7 | 4,956.9 | 2.61× faster |
| Array method: min | 3 elements | 382.8 | 146.7 | 2.61× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,384.0 | 913.0 | 2.61× faster |
| integer operator.subtract | 3 elements, int64 | 294.5 | 112.6 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,580.0 | 2,131.0 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,855.0 | 1,471.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,130.1 | 812.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,130.5 | 812.0 | 2.62× faster |
| squared distance | 1,024 elements | 1,216.4 | 463.4 | 2.62× faster |
| shape | 1,024 elements | 187.7 | 71.5 | 2.63× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,195.5 | 1,217.0 | 2.63× faster |
| Arguments: index range | 512 × 3, float64 | 17,083.0 | 6,504.4 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,594.0 | 5,174.0 | 2.63× faster |
| reshape | 1,024 elements | 519.0 | 197.4 | 2.63× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,963.0 | 745.7 | 2.63× faster |
| transpose | 1 × 3 | 315.6 | 119.7 | 2.64× faster |
| 2D vector negation | pre-existing rows | 241.7 | 91.5 | 2.64× faster |
| bool | scalar 3 | 194.8 | 73.6 | 2.65× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,565.0 | 1,724.0 | 2.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,311.5 | 1,623.0 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,681.0 | 4,768.0 | 2.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,323.1 | 872.4 | 2.66× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,435.0 | 914.0 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,246.0 | 1,218.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,681.0 | 2,131.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,434.0 | 913.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,434.0 | 913.0 | 2.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,217.7 | 456.6 | 2.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,435.0 | 913.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,435.0 | 913.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,435.0 | 913.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,435.0 | 913.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,435.0 | 913.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,246.0 | 1,217.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,246.0 | 1,217.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,246.5 | 1,217.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,246.5 | 1,217.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,247.0 | 1,217.0 | 2.67× faster |
| array equal | 1,024 elements | 1,125.3 | 421.1 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,804.5 | 1,421.0 | 2.68× faster |
| bool | scalar 1,024 | 198.4 | 74.1 | 2.68× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,616.0 | 1,724.0 | 2.68× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,181.0 | 812.0 | 2.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,101.0 | 2,638.0 | 2.69× faster |
| ones | 1,024 elements | 768.1 | 285.2 | 2.69× faster |
| Output reuse: greater | 8 × 3, float64 | 492.1 | 182.6 | 2.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,659.5 | 2,841.0 | 2.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,145.0 | 1,166.5 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,739.0 | 1,015.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,739.0 | 1,015.0 | 2.70× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,998.6 | 740.6 | 2.70× faster |
| transpose | 16 × 64 | 322.2 | 119.2 | 2.70× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,333.0 | 862.5 | 2.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,003.6 | 740.6 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,297.0 | 1,218.0 | 2.71× faster |
| eye | 32 × 32 | 1,002.6 | 369.4 | 2.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,710.0 | 2,840.5 | 2.71× faster |
| count nonzero | 3 elements | 223.2 | 82.2 | 2.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,928.0 | 710.0 | 2.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,928.0 | 710.0 | 2.72× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,195.5 | 3,754.0 | 2.72× faster |
| Array method: any | 3 elements | 725.0 | 266.4 | 2.72× faster |
| Output reuse: not equal | 8 × 3, float64 | 497.3 | 182.6 | 2.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,043.0 | 1,116.0 | 2.73× faster |
| 3D vector negation | pre-existing rows | 250.3 | 91.7 | 2.73× faster |
| full like | 1,024 elements | 814.8 | 297.3 | 2.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,232.0 | 812.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,232.0 | 812.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,348.0 | 1,217.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,232.0 | 811.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,232.0 | 811.0 | 2.75× faster |
| array equiv | 3 elements | 1,046.2 | 379.0 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,652.0 | 1,319.0 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,652.0 | 1,319.0 | 2.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,652.0 | 1,319.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,652.0 | 1,319.0 | 2.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,094.0 | 1,116.0 | 2.77× faster |
| eye | 2 × 2 | 736.2 | 265.4 | 2.77× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,633.7 | 588.6 | 2.78× faster |
| Output reuse: stack | 8 × 3, float64 | 1,522.1 | 548.0 | 2.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,536.0 | 913.0 | 2.78× faster |
| log10 | 3 elements | 311.5 | 112.1 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 255.2 | 91.8 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,956.0 | 1,420.5 | 2.78× faster |
| full | 1,024 elements | 677.8 | 241.5 | 2.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,985.5 | 2,130.0 | 2.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,282.5 | 812.0 | 2.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,565.0 | 1,623.0 | 2.81× faster |
| sort | 3 elements, non-monotonic | 542.4 | 192.8 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,145.0 | 1,116.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,145.0 | 1,116.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,145.0 | 1,116.0 | 2.82× faster |
| searchsorted | 1,024 elements | 9,027.0 | 3,202.5 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,152.5 | 2,537.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,166.5 | 5,377.0 | 2.82× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,435.0 | 862.5 | 2.82× faster |
| integer operator.invert | 3 elements, int64 | 256.6 | 90.6 | 2.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,449.0 | 1,217.0 | 2.83× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,674.3 | 588.6 | 2.84× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,768.0 | 1,673.5 | 2.85× faster |
| integer operator.absolute | 3 elements, int64 | 258.7 | 90.5 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,195.5 | 1,116.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,195.5 | 1,116.0 | 2.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,181.1 | 760.9 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,333.0 | 812.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,333.0 | 812.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,333.0 | 812.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,333.0 | 812.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,333.0 | 812.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 812.0 | 2.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,333.0 | 812.0 | 2.87× faster |
| Output reuse: sum | 512 × 3, float64 | 4,840.3 | 1,684.5 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,333.0 | 811.5 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,333.0 | 811.5 | 2.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,304.0 | 2,536.0 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 497.2 | 172.5 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,746.5 | 2,333.0 | 2.89× faster |
| Arguments: full like shape | 8 × 3, float64 | 822.0 | 284.1 | 2.89× faster |
| arange | 3 elements | 374.2 | 129.3 | 2.89× faster |
| stack | 1,024 elements | 1,779.0 | 613.8 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,884.0 | 2,029.0 | 2.90× faster |
| diff | 1,024 elements | 1,602.8 | 552.0 | 2.90× faster |
| Arguments: interp period | 512 elements | 9,848.0 | 3,389.2 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,246.0 | 1,116.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,246.0 | 1,116.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,246.0 | 1,116.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,246.0 | 1,116.0 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,539.8 | 528.2 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,101.0 | 2,434.5 | 2.92× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,576.8 | 882.6 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,855.0 | 1,319.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,855.0 | 1,319.0 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,934.5 | 2,029.0 | 2.92× faster |
| nonzero | 1,024 elements | 2,179.6 | 744.8 | 2.93× faster |
| random.randint | 1,024 elements | 8,702.8 | 2,970.1 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,384.0 | 812.0 | 2.94× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 568.2 | 192.8 | 2.95× faster |
| remainder | 1,024 elements | 8,788.7 | 2,978.9 | 2.95× faster |
| divmod | 3 elements | 573.0 | 194.2 | 2.95× faster |
| where(condition): 2d | 512 × 2 | 4,179.7 | 1,410.2 | 2.96× faster |
| intp | scalar 1,024 | 216.1 | 72.6 | 2.98× faster |
| flatnonzero | 1,024 elements | 2,520.6 | 846.3 | 2.98× faster |
| matmul | 1,024 elements | 805.7 | 269.9 | 2.99× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,302.6 | 4,789.5 | 2.99× faster |
| Array method: max | 3 elements | 400.1 | 133.9 | 2.99× faster |
| fliplr | 1,024 elements | 283.6 | 94.9 | 2.99× faster |
| reshape | 3 elements | 539.3 | 180.1 | 2.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,043.0 | 1,015.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,043.5 | 1,015.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,435.0 | 812.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,435.0 | 812.0 | 3.00× faster |
| frombuffer.offset | 1,024 elements | 409.4 | 136.5 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,043.0 | 1,014.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,043.0 | 1,014.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,434.0 | 811.0 | 3.00× faster |
| clip | 1,024 elements | 1,677.2 | 558.3 | 3.00× faster |
| outer | 1,024 elements | 5,925.5 | 1,968.6 | 3.01× faster |
| int64 | scalar 3 | 218.7 | 72.6 | 3.01× faster |
| fliplr | 3 elements | 286.1 | 94.9 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,622.5 | 5,174.0 | 3.02× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,084.7 | 689.9 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,746.5 | 2,232.0 | 3.02× faster |
| intp | scalar 3 | 219.7 | 72.6 | 3.03× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,247.6 | 740.7 | 3.03× faster |
| Output reuse: argmax | 8 × 3, float64 | 832.1 | 274.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,710.0 | 2,536.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,710.0 | 2,536.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,102.0 | 2,333.0 | 3.04× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,947.8 | 639.1 | 3.05× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,485.5 | 812.0 | 3.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,237.0 | 1,055.3 | 3.07× faster |
| trace | 1 × 3 | 768.7 | 250.6 | 3.07× faster |
| frombuffer.offset | 3 elements | 415.0 | 135.0 | 3.07× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,058.0 | 1,319.0 | 3.08× faster |
| Array protocol: iter | 3 int64 elements | 464.4 | 150.9 | 3.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,811.0 | 2,536.0 | 3.08× faster |
| array equal | 3 elements | 859.5 | 279.0 | 3.08× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,126.4 | 365.3 | 3.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,145.0 | 1,015.0 | 3.10× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,028.5 | 1,298.9 | 3.10× faster |
| int64 | scalar 1,024 | 227.3 | 73.1 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,101.0 | 2,283.0 | 3.11× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,958.0 | 629.0 | 3.11× faster |
| linspace: dtype=float64 | 512 samples | 3,008.0 | 963.8 | 3.12× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,195.5 | 4,860.5 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,536.0 | 811.0 | 3.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,744.9 | 557.9 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,652.0 | 1,166.5 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.5 | 1,116.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,231.0 | 710.5 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,463.0 | 1,421.0 | 3.14× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,562.7 | 497.2 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,551.0 | 1,116.0 | 3.18× faster |
| operator.matmul | 1,024 elements | 758.5 | 238.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 15,175.3 | 4,733.7 | 3.21× faster |
| stack | 3 elements | 1,309.8 | 408.1 | 3.21× faster |
| broadcast arrays | 3 elements | 923.9 | 286.2 | 3.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 1,065.5 | 3.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,898.5 | 2,130.0 | 3.24× faster |
| trace | 32 × 32 | 765.6 | 235.9 | 3.25× faster |
| vecdot | 3 elements | 372.4 | 114.7 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 989.3 | 304.4 | 3.25× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,389.8 | 426.1 | 3.26× faster |
| all | 1,024 elements | 1,303.1 | 398.4 | 3.27× faster |
| Array method: any | 1,024 elements | 869.1 | 265.4 | 3.27× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 710.5 | 3.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 710.0 | 3.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,333.5 | 710.0 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,014.0 | 2,435.0 | 3.29× faster |
| flatnonzero | 3 elements | 766.6 | 232.4 | 3.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,362.5 | 1,319.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 17,470.9 | 5,268.6 | 3.32× faster |
| Arguments: searchsorted right | 512 elements | 842.2 | 253.7 | 3.32× faster |
| Arguments: index range | 8 × 3, float64 | 1,451.1 | 436.3 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,551.0 | 1,065.0 | 3.33× faster |
| integer less | 3 elements, int64 | 352.1 | 105.6 | 3.33× faster |
| Array method: sum | 1,024 elements | 545.9 | 163.4 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,797.0 | 2,029.0 | 3.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,871.7 | 558.0 | 3.35× faster |
| Output reuse: argmin | 8 × 3, float64 | 852.4 | 253.7 | 3.36× faster |
| round | 1,024 elements | 860.7 | 256.0 | 3.36× faster |
| Array method: sum | 3 elements | 332.9 | 99.0 | 3.36× faster |
| matmul | 3 elements | 475.6 | 141.4 | 3.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,754.0 | 1,116.0 | 3.36× faster |
| distance | 1,024 elements | 1,695.4 | 502.1 | 3.38× faster |
| cumprod | 1,024 elements | 3,821.0 | 1,131.4 | 3.38× faster |
| diff | 3 elements | 1,372.9 | 405.9 | 3.38× faster |
| broadcast arrays | 1,024 elements | 950.8 | 281.1 | 3.38× faster |
| nanmin | 1,024 elements, finite/NaN | 1,809.8 | 530.7 | 3.41× faster |
| isneginf | 1,024 elements | 1,100.5 | 322.2 | 3.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,159.0 | 1,217.0 | 3.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,159.0 | 1,217.0 | 3.42× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,881.2 | 842.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,435.0 | 710.0 | 3.43× faster |
| moveaxis | 16 × 64 | 2,044.2 | 595.6 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,015.0 | 2,334.0 | 3.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,404.3 | 700.0 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,014.0 | 2,333.0 | 3.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,855.0 | 1,116.0 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,855.0 | 1,116.0 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,566.0 | 1,319.0 | 3.46× faster |
| Output reuse: clip | 8 × 3, float64 | 1,547.5 | 446.5 | 3.47× faster |
| ix  | 1,024 elements | 1,687.9 | 486.0 | 3.47× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,196.9 | 629.1 | 3.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,551.0 | 1,015.0 | 3.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,491.6 | 426.2 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,749.9 | 497.1 | 3.52× faster |
| linspace: dtype=int64 | 512 samples | 4,250.7 | 1,207.2 | 3.52× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 821.9 | 233.4 | 3.52× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.2 | 497.1 | 3.54× faster |
| moveaxis | 1 × 3 | 2,025.9 | 571.8 | 3.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,956.5 | 1,116.0 | 3.55× faster |
| identity | 32 × 32 | 1,335.4 | 376.0 | 3.55× faster |
| around | 1,024 elements | 895.0 | 251.7 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,159.5 | 1,166.5 | 3.57× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,648.5 | 461.7 | 3.57× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,713.4 | 1,319.1 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,898.5 | 1,928.0 | 3.58× faster |
| Arguments: searchsorted right | 8 elements | 690.1 | 192.8 | 3.58× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,856.5 | 517.4 | 3.59× faster |
| meshgrid | two 32-element vectors | 7,647.0 | 2,126.4 | 3.60× faster |
| dot | 1,024 elements | 727.8 | 202.2 | 3.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,565.5 | 1,267.5 | 3.60× faster |
| Array protocol: iter | 1,024 int64 elements | 25,498.1 | 7,073.9 | 3.60× faster |
| identity | 2 × 2 | 1,085.3 | 300.9 | 3.61× faster |
| ravel multi index | 3 elements | 623.0 | 172.5 | 3.61× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,983.3 | 547.8 | 3.62× faster |
| inner | 1,024 elements | 841.2 | 231.9 | 3.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,191.3 | 603.6 | 3.63× faster |
| rollaxis | 1 × 3 | 503.3 | 138.5 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,058.0 | 1,116.0 | 3.64× faster |
| rollaxis | 16 × 64 | 501.8 | 138.0 | 3.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,804.2 | 1,593.1 | 3.64× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,160.4 | 1,136.5 | 3.66× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,414.4 | 659.4 | 3.66× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,542.1 | 3,394.2 | 3.70× faster |
| 2D vector addition | indexed row, tuple as left operand | 540.4 | 146.2 | 3.70× faster |
| Array protocol: reversed | 1,024 int64 elements | 24,923.9 | 6,735.9 | 3.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,638.0 | 710.0 | 3.72× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,186.2 | 588.4 | 3.72× faster |
| 2D vector addition | indexed row, tuple as right operand | 537.8 | 144.4 | 3.72× faster |
| radians | 1,024 elements | 1,090.5 | 292.8 | 3.72× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,248.1 | 334.9 | 3.73× faster |
| take | 3 elements | 664.6 | 178.1 | 3.73× faster |
| broadcast shapes | 1,024 elements | 892.5 | 239.0 | 3.73× faster |
| squared length | 1,024 elements | 742.8 | 198.9 | 3.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,246.0 | 2,739.0 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 546.6 | 146.1 | 3.74× faster |
| isposinf | 1,024 elements | 1,415.0 | 378.0 | 3.74× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 540.2 | 144.3 | 3.74× faster |
| linspace: dtype=bool | 512 samples | 3,266.6 | 872.4 | 3.74× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 549.2 | 146.4 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 545.6 | 145.1 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 553.3 | 147.1 | 3.76× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,527.2 | 405.9 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 547.2 | 145.3 | 3.77× faster |
| deg2rad | 1,024 elements | 1,112.8 | 295.3 | 3.77× faster |
| 3D vector addition | indexed row, tuple as left operand | 560.0 | 148.1 | 3.78× faster |
| linspace: retstep=True | 512 samples | 3,302.2 | 872.4 | 3.79× faster |
| 3D vector addition | indexed row, tuple as right operand | 556.6 | 146.6 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 531.9 | 140.0 | 3.80× faster |
| broadcast shapes | 3 elements | 913.3 | 239.5 | 3.81× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,161.8 | 304.5 | 3.82× faster |
| 3D vector unary plus | pre-existing rows | 370.2 | 96.8 | 3.82× faster |
| ix  | 3 elements | 1,676.3 | 437.7 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 563.2 | 146.7 | 3.84× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,145.0 | 2,638.0 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 564.5 | 146.6 | 3.85× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 563.4 | 146.3 | 3.85× faster |
| integer true divide | 3 elements, int64 | 480.1 | 124.6 | 3.85× faster |
| random.rand | 3 elements | 431.8 | 111.6 | 3.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,084.8 | 537.7 | 3.88× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,059.0 | 1,045.1 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 550.5 | 141.7 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,956.0 | 1,015.0 | 3.90× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,592.0 | 664.4 | 3.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,391.5 | 1,624.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,007.0 | 1,015.0 | 3.95× faster |
| integer operator.matmul | 3 elements, int64 | 488.0 | 123.6 | 3.95× faster |
| zeros like: dtype=bool | 8 elements | 760.9 | 192.7 | 3.95× faster |
| where | 3 elements | 515.7 | 129.8 | 3.97× faster |
| hstack | 1,024 elements | 1,388.3 | 349.2 | 3.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 583.5 | 146.5 | 3.98× faster |
| ones like | 1,024 elements | 988.3 | 245.1 | 4.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,920.0 | 1,217.0 | 4.04× faster |
| Output reuse: mean | 512 × 3, float64 | 6,078.2 | 1,501.8 | 4.05× faster |
| expand dims | 1,024 elements | 1,195.9 | 295.3 | 4.05× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,481.5 | 365.3 | 4.06× faster |
| integer divide | 3 elements, int64 | 541.9 | 133.5 | 4.06× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,185.2 | 1,263.4 | 4.10× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,957.4 | 958.9 | 4.13× faster |
| Arguments: ones like shape | 8 × 3, float64 | 964.0 | 233.4 | 4.13× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,138.6 | 1,725.0 | 4.14× faster |
| integer operator.true divide | 3 elements, int64 | 527.9 | 127.5 | 4.14× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,384.1 | 573.2 | 4.16× faster |
| broadcast to | 1,024 elements | 1,595.2 | 383.1 | 4.16× faster |
| zeros like: dtype=int | 8 elements | 760.9 | 182.6 | 4.17× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,581.9 | 618.8 | 4.17× faster |
| zeros like: dtype=int | 512 elements | 933.3 | 223.2 | 4.18× faster |
| Array method: all | 3 elements | 624.1 | 149.2 | 4.18× faster |
| broadcast to | 3 elements | 1,666.2 | 397.8 | 4.19× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 892.9 | 213.1 | 4.19× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,085.3 | 6,913.8 | 4.21× faster |
| zeros like: dtype=bool | 512 elements | 811.6 | 192.7 | 4.21× faster |
| 2D vector subtraction | existing row, tuple as left operand | 464.8 | 110.2 | 4.22× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,723.8 | 3,475.5 | 4.24× faster |
| 2D vector addition | existing row, tuple as left operand | 466.4 | 109.9 | 4.24× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,491.6 | 350.1 | 4.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,730.1 | 405.9 | 4.26× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,459.4 | 811.6 | 4.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,043.0 | 710.5 | 4.28× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,130.4 | 497.1 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,043.5 | 710.0 | 4.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 468.5 | 109.0 | 4.30× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,205.5 | 1,207.5 | 4.31× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,182.2 | 273.9 | 4.32× faster |
| cumsum | 1,024 elements | 3,791.5 | 878.2 | 4.32× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,491.7 | 345.0 | 4.32× faster |
| expand dims | 3 elements | 1,179.6 | 272.5 | 4.33× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,496.7 | 345.0 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.5 | 106.7 | 4.34× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,145.0 | 2,333.0 | 4.35× faster |
| Arguments: var correction | 512 × 3, float64 | 14,870.9 | 3,414.6 | 4.36× faster |
| 3D vector addition | existing row, tuple as left operand | 485.2 | 111.3 | 4.36× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,420.1 | 6,746.4 | 4.36× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 445.7 | 101.9 | 4.37× faster |
| 2D vector addition | existing row, tuple as right operand | 463.3 | 105.9 | 4.37× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 486.9 | 110.7 | 4.40× faster |
| zeros like: dtype=float | 8 elements | 760.8 | 172.5 | 4.41× faster |
| rad2deg | 1,024 elements | 1,087.5 | 246.1 | 4.42× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 461.6 | 104.2 | 4.43× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,975.3 | 2,019.4 | 4.44× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 486.0 | 109.2 | 4.45× faster |
| linspace: endpoint=False | 512 samples | 3,084.1 | 689.8 | 4.47× faster |
| 3D vector addition | existing row, tuple as right operand | 480.2 | 107.2 | 4.48× faster |
| 3D vector subtraction | existing row, tuple as right operand | 482.5 | 107.3 | 4.50× faster |
| meshgrid | two 3-element vectors | 7,070.1 | 1,569.3 | 4.51× faster |
| Output reuse: amax | 512 × 3, float64 | 8,564.3 | 1,897.5 | 4.51× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,059.0 | 898.1 | 4.52× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,447.6 | 5,848.5 | 4.52× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,068.2 | 3,551.6 | 4.52× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,370.8 | 6,010.8 | 4.55× faster |
| Output reuse: prod | 8 × 3, float64 | 1,156.8 | 253.7 | 4.56× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 482.3 | 105.6 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,885.9 | 1,065.5 | 4.59× faster |
| 2D vector subtraction | existing row, tuple as right operand | 463.2 | 100.2 | 4.62× faster |
| operator.matmul | 3 elements | 404.9 | 87.3 | 4.64× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,014.7 | 218.1 | 4.65× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,987.6 | 639.2 | 4.67× faster |
| array | 1,024 elements | 18,375.0 | 3,926.5 | 4.68× faster |
| interp.unordered | 3 elements | 484.5 | 103.5 | 4.68× faster |
| zeros like: dtype=float | 512 elements | 928.2 | 197.9 | 4.69× faster |
| interp | 3 elements | 550.5 | 117.2 | 4.70× faster |
| full like | 3 elements | 580.9 | 123.3 | 4.71× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,774.8 | 796.6 | 4.74× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 963.8 | 202.9 | 4.75× faster |
| Output reuse: any | 8 × 3, float64 | 1,207.5 | 253.7 | 4.76× faster |
| Output reuse: isneginf | 8 × 3, float64 | 822.0 | 172.5 | 4.77× faster |
| Array method: mean | 1,024 elements | 1,600.2 | 334.9 | 4.78× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,851.9 | 385.6 | 4.80× faster |
| Output reuse: logical or | 8 × 3, float64 | 903.1 | 187.8 | 4.81× faster |
| inner | 3 elements | 450.5 | 93.4 | 4.82× faster |
| full | 3 elements | 477.9 | 98.9 | 4.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,392.0 | 1,319.0 | 4.85× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,911.6 | 588.4 | 4.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,543.5 | 1,319.0 | 4.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,543.5 | 1,319.0 | 4.96× faster |
| 2D vector cross product | pre-existing rows | 374.1 | 74.2 | 5.04× faster |
| std | 1,024 elements | 5,831.6 | 1,156.3 | 5.04× faster |
| degrees | 1,024 elements | 1,223.0 | 242.3 | 5.05× faster |
| argwhere | 1,024 elements | 3,347.9 | 661.2 | 5.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,936.6 | 974.2 | 5.07× faster |
| Output reuse: prod | 512 × 3, float64 | 4,403.9 | 862.5 | 5.11× faster |
| dot | 3 elements | 372.8 | 73.0 | 5.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,797.0 | 1,319.0 | 5.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,797.0 | 1,319.0 | 5.15× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,401.2 | 5,315.9 | 5.15× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,004.6 | 192.8 | 5.21× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,004.6 | 192.8 | 5.21× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,444.9 | 466.7 | 5.24× faster |
| cross | 1,024 × 3 | 16,049.2 | 3,062.9 | 5.24× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,689.0 | 512.4 | 5.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,517.8 | 5,239.8 | 5.25× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,146.3 | 218.1 | 5.26× faster |
| Array method: mean | 3 elements | 1,415.0 | 268.9 | 5.26× faster |
| Output reuse: sum | 8 × 3, float64 | 1,400.4 | 263.9 | 5.31× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,918.6 | 5,219.5 | 5.35× faster |
| Arguments: unique options | 512 elements | 15,718.1 | 2,922.4 | 5.38× faster |
| Output reuse: all | 8 × 3, float64 | 1,151.7 | 213.1 | 5.40× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,969.4 | 5,163.8 | 5.42× faster |
| repeat | 3 elements | 651.5 | 120.2 | 5.42× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,925.1 | 4,732.5 | 5.48× faster |
| 3D vector dot product | pre-existing rows | 371.4 | 67.5 | 5.50× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,183.3 | 1,659.0 | 5.54× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,840.2 | 872.7 | 5.55× faster |
| 2D vector dot product | pre-existing rows | 374.5 | 67.5 | 5.55× faster |
| diagflat | 32 elements | 2,451.1 | 439.9 | 5.57× faster |
| Output reuse: amin | 8 × 3, float64 | 1,248.1 | 223.2 | 5.59× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,836.6 | 324.7 | 5.66× faster |
| hstack | 3 elements | 934.6 | 164.6 | 5.68× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,130.4 | 548.0 | 5.71× faster |
| linalg.det | 32 × 32 | 5,881.1 | 1,023.8 | 5.74× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,583.0 | 274.0 | 5.78× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,944.7 | 4,651.4 | 5.79× faster |
| ones like | 3 elements | 694.1 | 119.7 | 5.80× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,019.4 | 2,566.6 | 5.85× faster |
| ravel multi index | 1,024 elements | 3,713.9 | 634.2 | 5.86× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,014.8 | 172.5 | 5.88× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,021.4 | 4,418.0 | 5.89× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,197.1 | 202.9 | 5.90× faster |
| 3D vector squared length | pre-existing rows | 407.8 | 69.1 | 5.90× faster |
| Output reuse: amin | 512 × 3, float64 | 8,467.9 | 1,430.8 | 5.92× faster |
| Output reuse: amax | 8 × 3, float64 | 1,385.1 | 233.4 | 5.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,036.5 | 1,015.0 | 5.95× faster |
| 2D vector squared length | pre-existing rows | 408.1 | 68.6 | 5.95× faster |
| 3D vector subtraction | existing row, tuple as left operand | 661.1 | 110.6 | 5.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,695.5 | 1,116.0 | 6.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,963.5 | 1,319.0 | 6.04× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,528.7 | 4,362.3 | 6.08× faster |
| argmin | 3 elements | 765.6 | 125.8 | 6.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,797.0 | 1,116.0 | 6.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,884.0 | 963.5 | 6.11× faster |
| argmax | 3 elements | 771.7 | 126.3 | 6.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,065.5 | 1,319.0 | 6.11× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,860.8 | 466.7 | 6.13× faster |
| nansum | 1,024 elements, finite/NaN | 4,198.4 | 684.9 | 6.13× faster |
| determinant | 32 × 32 | 6,414.2 | 1,030.0 | 6.23× faster |
| linspace: dtype=int64 | 8 samples | 3,571.0 | 568.1 | 6.29× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,087.9 | 1,126.4 | 6.29× faster |
| squared length | 3 elements | 427.0 | 67.7 | 6.31× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,689.0 | 426.2 | 6.31× faster |
| outer | 3 elements | 1,095.4 | 173.5 | 6.31× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,783.0 | 913.0 | 6.33× faster |
| around | 3 elements | 751.9 | 118.7 | 6.33× faster |
| diagflat | 3 elements | 2,250.7 | 355.2 | 6.34× faster |
| ones | 3 elements | 600.0 | 94.4 | 6.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,102.0 | 1,116.0 | 6.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,129.6 | 1,577.5 | 6.42× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,176.8 | 182.6 | 6.44× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,980.4 | 2,013.8 | 6.45× faster |
| Array protocol: contains | 1,024 int64 elements | 1,221.7 | 188.0 | 6.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,921.6 | 1,521.7 | 6.52× faster |
| zeros like | 1,024 elements | 892.4 | 136.4 | 6.54× faster |
| sum | 1,024 elements | 1,140.9 | 172.9 | 6.60× faster |
| searchsorted | 3 elements | 636.2 | 96.4 | 6.60× faster |
| argsort | 3 elements, non-monotonic | 892.0 | 135.0 | 6.61× faster |
| isclose | 1,024 elements | 10,067.1 | 1,523.6 | 6.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,149.9 | 1,531.9 | 6.63× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,019.3 | 304.4 | 6.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,456.5 | 1,116.0 | 6.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,457.0 | 1,116.0 | 6.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,847.5 | 1,014.5 | 6.75× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,238.0 | 182.7 | 6.78× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,314.1 | 192.8 | 6.82× faster |
| linspace: dtype=bool | 8 samples | 2,835.4 | 415.9 | 6.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,609.0 | 1,116.0 | 6.82× faster |
| isneginf | 3 elements | 828.0 | 120.2 | 6.89× faster |
| tile | 1,024 elements | 2,243.6 | 324.2 | 6.92× faster |
| linspace: retstep=True | 8 samples | 2,881.2 | 415.9 | 6.93× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,633.7 | 233.4 | 7.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,391.0 | 913.0 | 7.00× faster |
| fabs | 1,024 elements | 2,152.2 | 306.4 | 7.02× faster |
| random.uniform | 3 elements | 1,109.1 | 157.3 | 7.05× faster |
| ptp | 3 elements | 1,266.4 | 179.1 | 7.07× faster |
| any | 3 elements | 1,194.8 | 168.4 | 7.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,202.5 | 1,014.0 | 7.10× faster |
| linspace: endpoint=False | 8 samples | 2,678.2 | 375.4 | 7.13× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,829.6 | 1,511.6 | 7.16× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,897.6 | 263.8 | 7.19× faster |
| linspace | 1,024 elements | 3,171.5 | 438.1 | 7.24× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,884.0 | 812.0 | 7.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,347.6 | 730.6 | 7.32× faster |
| prod | 3 elements | 948.8 | 128.9 | 7.36× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,985.0 | 812.0 | 7.37× faster |
| interp.unordered | 1,024 elements | 40,440.0 | 5,485.1 | 7.37× faster |
| cumsum | 3 elements | 1,044.7 | 141.0 | 7.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,202.5 | 964.0 | 7.47× faster |
| round | 3 elements | 700.6 | 93.3 | 7.51× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,493.0 | 862.5 | 7.53× faster |
| zeros like | 3 elements | 699.3 | 92.4 | 7.57× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,938.1 | 253.7 | 7.64× faster |
| linspace: dtype=float64 | 8 samples | 3,144.8 | 405.8 | 7.75× faster |
| allclose | 1,024 elements | 11,347.7 | 1,444.0 | 7.86× faster |
| any | 1,024 elements | 1,348.1 | 167.9 | 8.03× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,755.1 | 213.1 | 8.24× faster |
| Arguments: interp period | 8 elements | 5,966.6 | 720.5 | 8.28× faster |
| mean | 1,024 elements | 1,857.5 | 223.7 | 8.30× faster |
| interp.periodic | 3 elements | 5,419.2 | 651.5 | 8.32× faster |
| Output reuse: mean | 8 × 3, float64 | 2,283.1 | 274.0 | 8.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,659.5 | 913.0 | 8.39× faster |
| cumprod | 3 elements | 971.7 | 115.3 | 8.43× faster |
| isposinf | 3 elements | 1,047.7 | 121.8 | 8.60× faster |
| Arguments: unique equal nan | 512 elements | 21,004.9 | 2,435.3 | 8.63× faster |
| amin | 3 elements | 927.1 | 106.9 | 8.67× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,551.4 | 289.1 | 8.83× faster |
| squared distance | 3 elements | 639.6 | 72.2 | 8.86× faster |
| sum | 3 elements | 968.8 | 109.2 | 8.87× faster |
| 2D vector squared distance | pre-existing rows | 644.8 | 72.6 | 8.88× faster |
| 3D vector squared distance | pre-existing rows | 649.7 | 72.6 | 8.95× faster |
| indices | 2 × 2 | 1,640.8 | 180.1 | 9.11× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,862.0 | 202.9 | 9.18× faster |
| roll | 1,024 elements | 4,394.3 | 472.4 | 9.30× faster |
| amax | 3 elements | 960.5 | 102.9 | 9.33× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,302.9 | 243.5 | 9.46× faster |
| clip | 3 elements | 1,344.1 | 141.6 | 9.49× faster |
| 3D vector length (norm) | pre-existing rows | 760.8 | 78.2 | 9.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,588.3 | 776.1 | 9.78× faster |
| linalg.norm | 3 elements | 774.0 | 78.1 | 9.91× faster |
| nansum | 3 elements, finite/NaN | 2,212.6 | 222.7 | 9.94× faster |
| all | 3 elements | 1,110.1 | 111.5 | 9.96× faster |
| mean | 3 elements | 1,603.8 | 158.3 | 10.13× faster |
| 2D vector length (norm) | pre-existing rows | 764.4 | 75.3 | 10.15× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,171.0 | 213.1 | 10.19× faster |
| distance | 3 elements | 1,055.2 | 102.9 | 10.25× faster |
| Output reuse: any | 512 × 3, float64 | 4,901.1 | 476.9 | 10.28× faster |
| 2D vector distance | pre-existing rows | 1,043.5 | 101.5 | 10.28× faster |
| 3D vector distance | pre-existing rows | 1,042.6 | 95.5 | 10.92× faster |
| Output reuse: var | 8 × 3, float64 | 5,154.8 | 466.8 | 11.04× faster |
| Output reuse: all | 512 × 3, float64 | 4,951.9 | 446.5 | 11.09× faster |
| Output reuse: std | 8 × 3, float64 | 5,875.3 | 507.3 | 11.58× faster |
| Arguments: unique equal nan | 8 elements | 4,946.8 | 426.2 | 11.61× faster |
| unique: return counts | 8 elements | 4,524.6 | 385.5 | 11.74× faster |
| linalg.det | 3 × 3 | 1,432.0 | 121.9 | 11.75× faster |
| determinant | 3 × 3 | 1,490.7 | 126.6 | 11.77× faster |
| linspace | 3 elements | 2,471.2 | 195.7 | 12.63× faster |
| roll | 3 elements | 4,126.9 | 321.7 | 12.83× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,515.4 | 11,483.9 | 12.93× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,963.0 | 228.3 | 12.98× faster |
| normalize | 3 elements | 1,179.9 | 90.5 | 13.04× faster |
| 3D vector normalization | pre-existing rows | 1,196.2 | 91.5 | 13.07× faster |
| random.randint | 3 elements | 2,593.6 | 196.3 | 13.21× faster |
| 2D vector normalization | pre-existing rows | 1,205.8 | 90.9 | 13.27× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,040.5 | 527.5 | 13.35× faster |
| argwhere | 3 elements | 1,537.0 | 114.5 | 13.42× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,872.4 | 568.1 | 13.86× faster |
| Arguments: unique options | 8 elements | 8,904.2 | 639.3 | 13.93× faster |
| Arguments: var correction | 8 × 3, float64 | 5,291.8 | 375.4 | 14.10× faster |
| unique: axis=0, return counts | 512 × 2 | 136,676.4 | 9,515.8 | 14.36× faster |
| nanmin | 3 elements, finite/NaN | 1,678.4 | 111.1 | 15.11× faster |
| unique: axis=0, return index | 512 × 2 | 139,948.1 | 9,171.0 | 15.26× faster |
| nanmax | 3 elements, finite/NaN | 1,458.2 | 94.4 | 15.45× faster |
| tile | 3 elements | 1,941.7 | 122.3 | 15.88× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,672.4 | 355.1 | 15.97× faster |
| Array protocol: contains | 3 int64 elements | 1,038.4 | 64.2 | 16.17× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,318.5 | 11,283.8 | 16.69× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,037.7 | 345.0 | 17.50× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,560.7 | 314.5 | 17.68× faster |
| Arguments: std correction | 8 × 3, float64 | 6,083.3 | 334.8 | 18.17× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,961.5 | 324.7 | 18.36× faster |
| Output reuse: var | 512 × 3, float64 | 74,191.9 | 3,561.7 | 20.83× faster |
| unique | 3 elements | 4,617.0 | 216.5 | 21.33× faster |
| Arguments: index memoryview | 512 × 3, float64 | 21,791.3 | 1,014.7 | 21.48× faster |
| std | 3 elements | 5,136.1 | 221.2 | 23.22× faster |
| unique: return index | 512 elements | 43,029.3 | 1,755.1 | 24.52× faster |
| unique: axis=0, return index | 8 × 2 | 14,704.9 | 558.0 | 26.35× faster |
| isclose | 3 elements | 8,219.8 | 275.5 | 29.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,193.6 | 619.0 | 31.01× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,405.7 | 629.0 | 34.03× faster |
| unique: axis=0, return counts | 8 × 2 | 17,591.1 | 487.0 | 36.12× faster |
| allclose | 3 elements | 9,389.8 | 152.7 | 61.49× faster |
| 3D vector cross product | pre-existing rows | 10,848.8 | 93.7 | 115.78× faster |
| cross | 3 elements | 11,056.6 | 93.0 | 118.89× faster |
| Array protocol: repr | 3 int64 elements | 12,855.6 | 105.0 | 122.43× faster |
| coplanar | 4 points | 13,161.0 | 54.3 | 242.38× faster |
| coplanar | 1,024 points | 674,190.5 | 965.0 | 698.64× faster |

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

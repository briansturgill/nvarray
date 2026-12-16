# nvarray common-path full benchmark (aarch64, linux)

**2026-12-16 00:04 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1967/1997**
Median nvarray vs NumPy: **2.07× faster** · Average nvarray vs NumPy: **3.42× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin.different **NumPy wins** | 1,024 elements | 396.0 | 494.1 | 1.25× slower |
| fmax **NumPy wins** | 1,024 elements | 427.1 | 509.4 | 1.19× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,262.5 | 16,300.0 | 1.14× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 5,331.9 | 6,079.9 | 1.14× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,828.0 | 13,418.0 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,051.0 | 9,094.5 | 1.13× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,847.0 | 18,983.5 | 1.13× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,940.0 | 11,132.0 | 1.12× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 894.0 | 994.0 | 1.11× slower |
| fmin **NumPy wins** | 1,024 elements | 445.8 | 487.9 | 1.09× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,517.0 | 14,709.5 | 1.09× slower |
| maximum **NumPy wins** | 1,024 elements | 441.0 | 472.1 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,150.0 | 8,647.0 | 1.06× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,037.0 | 9,503.9 | 1.05× slower |
| Output reuse: square **NumPy wins** | 512 × 3, float64 | 431.8 | 451.9 | 1.05× slower |
| minimum **NumPy wins** | 1,024 elements | 441.1 | 457.0 | 1.04× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,827.5 | 12,225.0 | 1.03× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,025.8 | 1,057.1 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 56.0 | 57.4 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 56.0 | 57.4 | 1.02× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,429.5 | 11,629.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 56.0 | 56.9 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 56.0 | 56.9 | 1.02× slower |
| arcsin **NumPy wins** | 1,024 elements | 3,335.1 | 3,368.1 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.1 | 52.6 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,200.5 | 16,300.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.9 | 52.1 | 1.00× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 993.5 | 994.0 | 1.00× slower |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,780.0 | 2,780.0 | same speed |
| Output reuse: rint | 512 × 3, float64 | 431.8 | 431.8 | same speed |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,548.0 | 8,448.5 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,915.1 | 4,854.9 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,156.5 | 14,958.5 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,872.0 | 20,574.0 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,038.0 | 9,889.5 | 1.02× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 121.0 | 119.1 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,730.5 | 2,681.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,740.0 | 9,542.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,631.3 | 7,470.6 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,331.0 | 11,082.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,270.0 | 20,773.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,424.0 | 12,126.0 | 1.02× faster |
| arctan2 | 1,024 elements | 7,776.8 | 7,587.5 | 1.02× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,476.6 | 6,315.8 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,580.0 | 19,083.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,629.0 | 11,330.0 | 1.03× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,430.0 | 11,132.0 | 1.03× faster |
| sinh | 1,024 elements | 5,736.1 | 5,573.0 | 1.03× faster |
| log10 | 1,024 elements | 4,720.7 | 4,584.4 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,562.8 | 5,397.1 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,353.3 | 9,072.2 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,827.0 | 11,430.0 | 1.03× faster |
| Output reuse: abs | 512 × 3, float64 | 446.8 | 431.8 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,249.0 | 7,951.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,976.5 | 11,529.5 | 1.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,582.0 | 2,483.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 203.3 | 195.3 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,939.0 | 9,541.1 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 81,962.6 | 78,525.6 | 1.04× faster |
| log1p | 1,024 elements | 4,380.7 | 4,194.1 | 1.04× faster |
| arccos | 1,024 elements | 4,140.1 | 3,957.2 | 1.05× faster |
| arctan | 1,024 elements | 3,062.5 | 2,924.7 | 1.05× faster |
| expm1 | 1,024 elements | 3,370.5 | 3,217.4 | 1.05× faster |
| Array method: tolist | 3 elements | 125.8 | 119.8 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,914.2 | 5,623.0 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,864.0 | 5,572.8 | 1.05× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,410.3 | 7,023.7 | 1.06× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,636.0 | 2,487.0 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,733.9 | 10,121.4 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,013.7 | 15,075.0 | 1.06× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 898.6 | 843.3 | 1.07× faster |
| sin | 1,024 elements | 3,921.9 | 3,677.3 | 1.07× faster |
| cos | 1,024 elements | 4,196.1 | 3,932.5 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,442.0 | 8,846.0 | 1.07× faster |
| Array method: min | 1,024 elements | 442.2 | 414.1 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,225.0 | 11,430.0 | 1.07× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 746.0 | 697.0 | 1.07× faster |
| tan | 1,024 elements | 4,273.8 | 3,988.1 | 1.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 893.5 | 833.3 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,673.4 | 64,900.5 | 1.07× faster |
| in-place mod | 1,024 elements | 2,158.5 | 2,008.0 | 1.07× faster |
| arcsinh | 1,024 elements | 5,833.7 | 5,423.8 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,026.0 | 11,132.0 | 1.08× faster |
| sin out | 512 elements | 2,261.2 | 2,087.2 | 1.08× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,292.0 | 1,192.5 | 1.08× faster |
| Array method: transpose | 1,024 elements | 152.1 | 140.1 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,392.5 | 8,647.0 | 1.09× faster |
| divide | 1,024 elements | 446.4 | 410.5 | 1.09× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,193.0 | 1,093.0 | 1.09× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,193.0 | 1,093.0 | 1.09× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,193.0 | 1,093.0 | 1.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,517.0 | 12,374.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 93.3 | 85.4 | 1.09× faster |
| Arguments: asarray copy | 512 × 3, float64 | 175.7 | 160.6 | 1.09× faster |
| Array method: max | 1,024 elements | 449.0 | 408.7 | 1.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,094.0 | 995.0 | 1.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.0 | 994.0 | 1.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.0 | 994.0 | 1.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.0 | 993.5 | 1.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,894.2 | 5,357.0 | 1.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,094.0 | 994.0 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,094.0 | 994.0 | 1.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,094.0 | 994.0 | 1.10× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,093.0 | 993.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,262.4 | 61,993.7 | 1.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,424.0 | 11,231.5 | 1.11× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 994.0 | 895.0 | 1.11× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 994.0 | 894.0 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 994.0 | 894.0 | 1.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 993.0 | 893.0 | 1.11× faster |
| true divide | 1,024 elements | 446.3 | 400.5 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,641.0 | 8,647.0 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,780.0 | 2,483.0 | 1.12× faster |
| isnan | 1,024 elements | 300.4 | 267.4 | 1.12× faster |
| bincount | 1,024 elements | 1,112.0 | 989.1 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 895.0 | 796.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 895.0 | 796.0 | 1.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,686.0 | 2,387.0 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,682.0 | 2,383.0 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 895.0 | 795.0 | 1.13× faster |
| Output reuse: sqrt | 512 × 3, float64 | 712.9 | 632.6 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,587.0 | 2,288.0 | 1.13× faster |
| interp | 1,024 elements | 3,034.7 | 2,675.1 | 1.13× faster |
| log2 | 1,024 elements | 3,161.5 | 2,786.5 | 1.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,837.5 | 1,616.6 | 1.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,193.0 | 1,043.5 | 1.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,193.0 | 1,043.5 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 257.8 | 225.4 | 1.14× faster |
| Output reuse: log10 | 8 × 3, float64 | 391.6 | 341.4 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,078.0 | 2,681.0 | 1.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,084.0 | 2,685.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 183.7 | 159.8 | 1.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,398.5 | 7,305.5 | 1.15× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,143.0 | 994.0 | 1.15× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,143.0 | 994.0 | 1.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,839.5 | 8,547.0 | 1.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,468.0 | 3,873.0 | 1.15× faster |
| sqrt out | 512 elements | 437.3 | 377.7 | 1.16× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,094.8 | 11,309.4 | 1.16× faster |
| Output reuse: degrees | 8 × 3, float64 | 291.2 | 251.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,022.0 | 48,255.2 | 1.16× faster |
| Output reuse: arccos | 8 × 3, float64 | 361.5 | 311.2 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,548.0 | 7,354.5 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,128.0 | 2,682.0 | 1.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,175.5 | 10,436.0 | 1.17× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,392.0 | 1,193.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 697.0 | 597.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,279.9 | 1,091.1 | 1.17× faster |
| power | 1,024 elements | 7,015.4 | 5,978.1 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,681.5 | 2,284.0 | 1.17× faster |
| pow | 1,024 elements | 6,997.5 | 5,957.7 | 1.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,668.0 | 3,972.0 | 1.18× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,488.1 | 10,623.1 | 1.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,263.0 | 4,469.0 | 1.18× faster |
| Output reuse: radians | 8 × 3, float64 | 296.2 | 251.0 | 1.18× faster |
| Output reuse: sign | 512 × 3, float64 | 853.5 | 723.0 | 1.18× faster |
| Output reuse: arcsin | 8 × 3, float64 | 356.5 | 301.2 | 1.18× faster |
| argmax | 1,024 elements | 1,013.0 | 854.2 | 1.19× faster |
| Output reuse: floor | 512 × 3, float64 | 512.1 | 431.8 | 1.19× faster |
| Output reuse: ceil | 512 × 3, float64 | 512.1 | 431.8 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,734.5 | 9,045.0 | 1.19× faster |
| Output reuse: log1p | 8 × 3, float64 | 371.5 | 311.3 | 1.19× faster |
| count nonzero | 1,024 elements | 491.2 | 410.9 | 1.20× faster |
| Output reuse: power | 512 × 3, float64 | 10,151.6 | 8,469.7 | 1.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,192.0 | 994.0 | 1.20× faster |
| Output reuse: expm1 | 8 × 3, float64 | 361.4 | 301.3 | 1.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,192.5 | 994.0 | 1.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,192.5 | 994.0 | 1.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,193.0 | 994.0 | 1.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,193.0 | 994.0 | 1.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,193.0 | 994.0 | 1.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,193.0 | 994.0 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,193.0 | 994.0 | 1.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,193.0 | 994.0 | 1.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,193.0 | 994.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,194.0 | 994.0 | 1.20× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,341.9 | 4,428.1 | 1.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,840.0 | 8,150.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,178.0 | 2,631.5 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,933.0 | 9,045.0 | 1.21× faster |
| Output reuse: invert | 512 × 3, int64 | 522.1 | 431.8 | 1.21× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,143.0 | 944.5 | 1.21× faster |
| Array method: prod | 1,024 elements | 1,343.5 | 1,108.2 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.6 | 140.6 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 170.7 | 140.6 | 1.21× faster |
| Arguments: array copy | 8 × 3, float64 | 170.7 | 140.5 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,781.0 | 2,284.0 | 1.22× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,734.0 | 8,796.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,093.0 | 895.0 | 1.22× faster |
| in-place power | 1,024 elements | 1,104.0 | 903.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,093.0 | 894.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,093.0 | 894.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,094.0 | 894.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,094.0 | 894.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,094.0 | 894.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,094.0 | 894.0 | 1.22× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,094.0 | 894.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.0 | 894.0 | 1.22× faster |
| ptp | 1,024 elements | 1,251.2 | 1,021.1 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,178.0 | 2,582.0 | 1.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,094.8 | 10,633.0 | 1.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,425.5 | 2,781.0 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 421.7 | 341.4 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,089.0 | 1,690.0 | 1.24× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.0 | 1,043.5 | 1.24× faster |
| Output reuse: log | 512 × 3, float64 | 5,331.8 | 4,277.5 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 994.0 | 796.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 993.0 | 795.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 993.0 | 795.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 994.5 | 796.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 746.0 | 597.0 | 1.25× faster |
| Output reuse: sinh | 8 × 3, float64 | 401.6 | 321.3 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 995.0 | 796.0 | 1.25× faster |
| in-place mod | 3 elements | 1,004.0 | 803.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,491.0 | 1,192.5 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 993.0 | 794.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 993.0 | 794.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,491.0 | 1,192.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 995.0 | 795.0 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,933.0 | 8,696.5 | 1.26× faster |
| Output reuse: log | 8 × 3, float64 | 341.4 | 271.1 | 1.26× faster |
| trunc | 1,024 elements | 353.0 | 280.3 | 1.26× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,541.5 | 7,553.0 | 1.26× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,193.0 | 944.0 | 1.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,639.5 | 1,292.0 | 1.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,159.7 | 913.7 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,028.5 | 2,383.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,780.5 | 2,185.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,391.0 | 1,093.0 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,391.0 | 1,093.0 | 1.27× faster |
| Output reuse: square | 8 × 3, float64 | 281.2 | 220.9 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,392.0 | 1,093.5 | 1.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,392.0 | 1,093.0 | 1.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,392.0 | 1,093.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,392.0 | 1,093.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,392.0 | 1,093.0 | 1.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,392.0 | 1,093.0 | 1.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.0 | 2,333.5 | 1.28× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,143.0 | 895.0 | 1.28× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,143.0 | 894.0 | 1.28× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,327.0 | 3,382.0 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 895.0 | 696.5 | 1.28× faster |
| Arguments: array copy | 512 × 3, float64 | 180.7 | 140.6 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 895.0 | 696.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 896.0 | 696.5 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 895.5 | 696.0 | 1.29× faster |
| sqrt | 1,024 elements | 490.1 | 380.8 | 1.29× faster |
| where(condition): 1d | 8 elements | 288.5 | 223.8 | 1.29× faster |
| Arguments: bincount weights | 512 elements | 973.8 | 753.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.0 | 845.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.0 | 845.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.0 | 845.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.0 | 845.0 | 1.29× faster |
| Output reuse: log2 | 8 × 3, float64 | 351.4 | 271.1 | 1.30× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,741.0 | 7,504.5 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.0 | 994.0 | 1.30× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,292.0 | 994.0 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.0 | 994.0 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,292.0 | 994.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,292.0 | 994.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,292.0 | 994.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.0 | 994.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,292.0 | 994.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,292.0 | 994.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,292.0 | 994.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.0 | 994.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,292.0 | 994.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,292.0 | 994.0 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,232.5 | 2,486.5 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,292.5 | 994.0 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,292.0 | 993.5 | 1.30× faster |
| exp | 1,024 elements | 2,945.8 | 2,264.2 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.0 | 993.0 | 1.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,277.0 | 3,282.0 | 1.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,254.2 | 20,101.8 | 1.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,740.0 | 7,454.0 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,376.0 | 2,582.0 | 1.31× faster |
| Output reuse: exp | 8 × 3, float64 | 341.4 | 261.1 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,376.5 | 2,582.0 | 1.31× faster |
| Array method: reshape | 1,024 elements | 160.7 | 122.7 | 1.31× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,014.1 | 773.1 | 1.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,043.5 | 795.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,681.0 | 2,035.5 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,277.0 | 2,483.0 | 1.32× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,248.9 | 5,481.9 | 1.32× faster |
| Array method: ravel | 3 elements | 109.8 | 82.9 | 1.32× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,192.0 | 894.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,192.0 | 894.5 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,194.0 | 896.0 | 1.33× faster |
| Output reuse: trunc | 8 × 3, float64 | 281.1 | 210.9 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,193.0 | 895.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,193.0 | 895.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,193.0 | 895.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,391.0 | 1,043.5 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,192.0 | 894.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,192.0 | 894.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 796.0 | 597.0 | 1.33× faster |
| Output reuse: isinf | 8 × 3, float64 | 281.1 | 210.8 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,393.0 | 1,044.5 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,193.0 | 894.5 | 1.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,194.0 | 895.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,194.0 | 895.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,193.0 | 894.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,193.0 | 894.0 | 1.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 995.0 | 745.5 | 1.33× faster |
| in-place power | 3 elements | 803.5 | 602.0 | 1.33× faster |
| Array method: ravel | 1,024 elements | 110.7 | 82.7 | 1.34× faster |
| Output reuse: trunc | 512 × 3, float64 | 512.1 | 381.6 | 1.34× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,092.3 | 2,299.2 | 1.34× faster |
| right shift | 1,024 elements | 563.8 | 418.8 | 1.35× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,078.0 | 2,284.0 | 1.35× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 893.6 | 662.6 | 1.35× faster |
| Output reuse: rint | 8 × 3, float64 | 271.1 | 200.8 | 1.35× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,342.0 | 994.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,681.5 | 1,986.0 | 1.35× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,341.5 | 993.0 | 1.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,286.0 | 1,690.0 | 1.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,286.0 | 1,690.0 | 1.35× faster |
| Output reuse: exp | 512 × 3, float64 | 4,659.1 | 3,434.0 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 190.8 | 140.6 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,178.0 | 2,333.5 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,491.0 | 1,093.5 | 1.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,979.0 | 2,184.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,217.2 | 891.3 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,561.0 | 4,071.5 | 1.37× faster |
| Output reuse: signbit | 512 × 3, float64 | 411.7 | 301.3 | 1.37× faster |
| logical and | 1,024 elements | 773.6 | 565.6 | 1.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.0 | 944.0 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,888.0 | 1.37× faster |
| random.rand | 1,024 elements | 3,636.3 | 2,656.3 | 1.37× faster |
| zeros | 1,024 elements | 186.1 | 135.9 | 1.37× faster |
| Output reuse: negative | 512 × 3, float64 | 517.1 | 376.6 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,093.0 | 795.5 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,093.5 | 795.5 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.0 | 795.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.0 | 795.0 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,093.0 | 795.0 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,277.0 | 2,383.5 | 1.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,094.5 | 796.0 | 1.38× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,094.5 | 796.0 | 1.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 331.4 | 241.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,277.0 | 2,383.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,277.0 | 2,383.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,277.0 | 2,383.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.0 | 795.5 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,093.5 | 795.0 | 1.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,092.5 | 794.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,094.0 | 795.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,535.0 | 7,653.0 | 1.38× faster |
| operator.right shift | 1,024 elements | 545.1 | 395.8 | 1.38× faster |
| random.seed | seed value | 1,093.5 | 792.7 | 1.38× faster |
| Output reuse: isfinite | 512 × 3, float64 | 401.7 | 291.2 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,884.0 | 2,089.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,885.0 | 2,088.5 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 895.0 | 646.5 | 1.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,840.0 | 7,106.5 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,243.5 | 895.0 | 1.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,183.0 | 2,288.0 | 1.39× faster |
| square | 1,024 elements | 340.1 | 244.4 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,303.1 | 935.0 | 1.39× faster |
| hypot | 1,024 elements | 4,210.0 | 3,014.2 | 1.40× faster |
| Output reuse: sqrt | 8 × 3, float64 | 281.1 | 200.9 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,391.0 | 994.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,391.0 | 994.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,391.0 | 994.0 | 1.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,391.0 | 994.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,392.5 | 995.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,780.5 | 1,986.5 | 1.40× faster |
| Output reuse: isfinite | 8 × 3, float64 | 281.1 | 200.8 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,476.0 | 2,483.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,393.0 | 995.0 | 1.40× faster |
| Arguments: bincount weights | 8 elements | 351.4 | 251.0 | 1.40× faster |
| Output reuse: fmin | 512 × 3, float64 | 808.3 | 577.3 | 1.40× faster |
| Output reuse: negative | 8 × 3, float64 | 281.2 | 200.8 | 1.40× faster |
| Output reuse: isnan | 8 × 3, float64 | 281.2 | 200.8 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,393.0 | 994.5 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,630.5 | 2,586.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,078.5 | 2,185.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,088.5 | 7,156.0 | 1.41× faster |
| multiply | 1,024 elements | 437.7 | 310.3 | 1.41× faster |
| ceil | 1,024 elements | 362.3 | 256.5 | 1.41× faster |
| squeeze | 1 × 3 | 220.5 | 155.9 | 1.41× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,669.3 | 1,885.8 | 1.42× faster |
| Output reuse: arctan | 8 × 3, float64 | 341.4 | 241.0 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,381.5 | 2,387.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,138.0 | 7,156.0 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,430.0 | 8,051.0 | 1.42× faster |
| isfinite | 1,024 elements | 298.4 | 210.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,830.5 | 1,986.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,830.5 | 1,986.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,979.0 | 2,086.0 | 1.43× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 994.0 | 696.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 993.0 | 695.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 993.0 | 695.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 993.0 | 695.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 994.5 | 696.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 995.0 | 696.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 995.0 | 696.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 995.0 | 696.0 | 1.43× faster |
| flip | 3 elements | 321.9 | 224.8 | 1.43× faster |
| floor | 1,024 elements | 361.6 | 252.3 | 1.43× faster |
| fromiter | 1,024 elements | 12,853.3 | 8,966.7 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,282.5 | 2,288.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,277.0 | 2,284.0 | 1.43× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 331.3 | 230.9 | 1.43× faster |
| Output reuse: ceil | 8 × 3, float64 | 281.1 | 195.8 | 1.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,144.0 | 796.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,288.0 | 1,592.0 | 1.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 914.4 | 636.1 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,288.0 | 1,591.5 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 7,018.0 | 4,879.5 | 1.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,575.0 | 2,483.0 | 1.44× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 361.4 | 251.0 | 1.44× faster |
| subtract | 1,024 elements | 424.3 | 294.6 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.0 | 895.0 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,292.0 | 895.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,293.0 | 895.0 | 1.44× faster |
| atleast 1d | 3 elements | 167.9 | 116.2 | 1.44× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,292.0 | 894.0 | 1.45× faster |
| add | 1,024 elements | 424.3 | 293.3 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,939.0 | 6,858.0 | 1.45× faster |
| Output reuse: sign | 8 × 3, float64 | 291.2 | 200.8 | 1.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.7 | 150.7 | 1.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,774.0 | 3,283.0 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,591.0 | 1,094.0 | 1.45× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,590.0 | 1,093.0 | 1.45× faster |
| unique | 1,024 elements | 7,663.1 | 5,266.2 | 1.46× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,686.6 | 5,281.7 | 1.46× faster |
| atleast 1d | 1,024 elements | 169.3 | 116.2 | 1.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,535.0 | 1,739.5 | 1.46× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,476.0 | 2,383.0 | 1.46× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,890.0 | 1,293.0 | 1.46× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,079.3 | 738.0 | 1.46× faster |
| divmod | 1,024 elements | 4,855.4 | 3,315.2 | 1.46× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 632.5 | 431.7 | 1.47× faster |
| in-place floor divide | 3 elements | 1,104.0 | 753.0 | 1.47× faster |
| integer negative | 1,024 elements, int64 | 370.1 | 252.4 | 1.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,094.0 | 745.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,575.0 | 2,433.0 | 1.47× faster |
| Output reuse: isinf | 512 × 3, float64 | 487.0 | 331.4 | 1.47× faster |
| Output reuse: minimum | 512 × 3, float64 | 753.0 | 512.1 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,487.0 | 1,691.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,785.0 | 1,890.0 | 1.47× faster |
| Output reuse: floor | 8 × 3, float64 | 281.2 | 190.8 | 1.47× faster |
| integer mod | 1,024 elements, int64 | 1,459.3 | 990.1 | 1.47× faster |
| log | 1,024 elements | 3,655.6 | 2,478.0 | 1.48× faster |
| concatenate | 3 elements | 325.7 | 220.5 | 1.48× faster |
| Output reuse: subtract | 512 × 3, float64 | 682.8 | 461.9 | 1.48× faster |
| flip | 1,024 elements | 337.2 | 228.1 | 1.48× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,525.0 | 2,383.0 | 1.48× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,644.8 | 3,809.7 | 1.48× faster |
| Output reuse: isnan | 512 × 3, float64 | 492.0 | 331.4 | 1.48× faster |
| Output reuse: abs | 8 × 3, float64 | 291.2 | 195.8 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,121.7 | 754.1 | 1.49× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,178.0 | 2,135.5 | 1.49× faster |
| Array method: reshape | 3 elements | 159.1 | 106.9 | 1.49× faster |
| nvarray | 3 elements | 124.2 | 83.4 | 1.49× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,518.6 | 17,135.0 | 1.49× faster |
| Output reuse: maximum | 512 × 3, float64 | 763.2 | 512.1 | 1.49× faster |
| empty | 1,024 elements | 140.9 | 94.5 | 1.49× faster |
| negative | 1,024 elements | 368.1 | 246.7 | 1.49× faster |
| rint | 1,024 elements | 363.5 | 243.4 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,191.0 | 795.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,193.0 | 796.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,193.0 | 796.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,193.0 | 796.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 895.0 | 597.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 895.0 | 597.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,192.0 | 795.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,342.0 | 895.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,984.0 | 1,990.0 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,520.0 | 3,681.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,089.0 | 1,393.0 | 1.50× faster |
| Output reuse: sin | 8 × 3, float64 | 421.7 | 281.2 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 421.7 | 281.2 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,193.0 | 795.5 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,193.0 | 795.5 | 1.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,683.0 | 1,789.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,277.0 | 2,185.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,283.0 | 2,189.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,873.0 | 2,582.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,491.0 | 994.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,491.0 | 994.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,491.0 | 994.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,491.0 | 994.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,194.0 | 796.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,194.0 | 796.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,194.0 | 796.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,194.0 | 796.0 | 1.50× faster |
| Output reuse: less | 512 × 3, float64 | 542.3 | 361.5 | 1.50× faster |
| Output reuse: cos | 8 × 3, float64 | 421.7 | 281.1 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,575.0 | 2,383.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,984.0 | 1,989.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,490.5 | 993.5 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,641.5 | 1,094.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,981.5 | 1,987.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,193.0 | 795.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,193.0 | 795.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,193.0 | 795.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,193.0 | 795.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,194.0 | 795.5 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,194.0 | 795.5 | 1.50× faster |
| in-place bitwise and | 3 elements | 904.0 | 602.0 | 1.50× faster |
| in-place bitwise or | 3 elements | 904.0 | 602.0 | 1.50× faster |
| in-place left shift | 3 elements | 904.0 | 602.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,194.0 | 795.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,194.0 | 795.0 | 1.50× faster |
| empty | 3 elements | 120.7 | 80.3 | 1.50× faster |
| prod | 1,024 elements | 1,830.4 | 1,215.3 | 1.51× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,787.0 | 17,115.1 | 1.51× faster |
| Output reuse: multiply | 512 × 3, float64 | 682.8 | 451.8 | 1.51× faster |
| concatenate | 1,024 elements | 572.0 | 378.3 | 1.51× faster |
| var | 1,024 elements | 5,017.3 | 3,314.1 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,684.5 | 3,749.9 | 1.52× faster |
| integer remainder | 1,024 elements, int64 | 1,521.9 | 1,003.3 | 1.52× faster |
| var | 3 elements | 4,298.9 | 2,831.5 | 1.52× faster |
| float64 | scalar 1,024 | 101.9 | 67.0 | 1.52× faster |
| float64 | scalar 3 | 120.0 | 78.9 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,476.0 | 2,284.0 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 833.4 | 547.3 | 1.52× faster |
| bincount | 3 elements | 207.6 | 136.3 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,174.4 | 4,709.3 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,178.0 | 2,085.0 | 1.52× faster |
| Output reuse: positive | 8 × 3, float64 | 291.2 | 190.8 | 1.53× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,292.0 | 845.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,584.0 | 1,690.0 | 1.53× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,293.0 | 845.5 | 1.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,585.0 | 1,690.0 | 1.53× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,292.0 | 844.5 | 1.53× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,292.0 | 844.5 | 1.53× faster |
| zeros | 3 elements | 127.5 | 83.3 | 1.53× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,575.0 | 2,333.5 | 1.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,286.0 | 1,491.0 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,986.0 | 1,291.0 | 1.54× faster |
| Output reuse: logical not | 512 × 3, float64 | 974.0 | 632.6 | 1.54× faster |
| nvarray | 1,024 elements | 189.1 | 122.8 | 1.54× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,328.7 | 17,085.3 | 1.54× faster |
| frombuffer.writable | 1,024 elements | 152.6 | 99.0 | 1.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,168.7 | 1,405.7 | 1.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,382.0 | 2,188.5 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,691.0 | 1,094.0 | 1.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 954.2 | 616.2 | 1.55× faster |
| Output reuse: round | 512 × 3, float64 | 964.0 | 622.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,078.0 | 1,986.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 311.3 | 200.8 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,079.0 | 1,986.0 | 1.55× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,392.0 | 895.5 | 1.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,393.0 | 896.0 | 1.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,393.0 | 896.0 | 1.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,393.0 | 896.0 | 1.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,392.0 | 895.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,392.0 | 895.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,393.0 | 895.5 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,392.5 | 895.0 | 1.56× faster |
| in-place bitwise or | 1,024 elements | 1,405.0 | 903.0 | 1.56× faster |
| in-place left shift | 1,024 elements | 1,405.0 | 903.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,391.0 | 894.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,391.0 | 894.0 | 1.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,391.0 | 894.0 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,391.0 | 894.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,393.0 | 895.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,393.0 | 895.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,393.0 | 895.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,393.0 | 895.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,393.0 | 895.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,393.0 | 895.0 | 1.56× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,679.2 | 3,002.3 | 1.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,731.1 | 17,145.0 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 391.6 | 251.0 | 1.56× faster |
| iterable | 3 elements | 107.6 | 68.9 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,485.0 | 1,591.0 | 1.56× faster |
| iterable | 1,024 elements | 106.2 | 67.9 | 1.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,883.5 | 6,957.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,734.0 | 6,858.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,575.0 | 2,284.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,575.0 | 2,284.0 | 1.57× faster |
| Output reuse: divide | 512 × 3, float64 | 652.7 | 416.7 | 1.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,094.0 | 697.0 | 1.57× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,089.0 | 4,513.5 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,095.0 | 697.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,092.0 | 695.0 | 1.57× faster |
| Output reuse: fmax | 512 × 3, float64 | 883.6 | 562.3 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,747.0 | 5,565.5 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,277.0 | 2,085.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,462.0 | 3,475.0 | 1.57× faster |
| in-place bitwise and | 1,024 elements | 1,105.0 | 703.0 | 1.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,584.0 | 1,639.5 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,490.5 | 944.5 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,490.5 | 944.5 | 1.58× faster |
| floor divide | 1,024 elements | 4,679.1 | 2,964.5 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,979.0 | 1,887.0 | 1.58× faster |
| sin out | 8 elements | 298.1 | 188.8 | 1.58× faster |
| abs | 1,024 elements | 360.6 | 228.3 | 1.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,929.5 | 2,487.0 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,873.0 | 3,084.0 | 1.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,435.0 | 1,540.5 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,684.5 | 6,758.0 | 1.58× faster |
| integer divmod | 1,024 elements, int64 | 1,804.2 | 1,139.6 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,568.0 | 2,880.0 | 1.59× faster |
| Output reuse: left shift | 512 × 3, int64 | 828.4 | 522.1 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 382.7 | 241.1 | 1.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,683.5 | 1,690.0 | 1.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,684.0 | 1,690.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,845.5 | 5,566.0 | 1.59× faster |
| operator.floordiv | 1,024 elements | 1,160.6 | 730.2 | 1.59× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,245.1 | 783.2 | 1.59× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,731.2 | 1,717.0 | 1.59× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,233.1 | 17,120.1 | 1.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,272.9 | 17,125.1 | 1.59× faster |
| around.decimals | 1,024 elements | 2,000.7 | 1,255.5 | 1.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,869.0 | 3,680.0 | 1.59× faster |
| absolute | 1,024 elements | 372.0 | 233.2 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,326.5 | 2,085.0 | 1.60× faster |
| trunc | 3 elements | 203.3 | 127.2 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,591.0 | 995.0 | 1.60× faster |
| Output reuse: signbit | 8 × 3, float64 | 321.3 | 200.9 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,191.5 | 745.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,387.0 | 1,492.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,972.5 | 2,483.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,734.0 | 6,708.5 | 1.60× faster |
| Output reuse: clip | 512 × 3, float64 | 1,817.4 | 1,134.6 | 1.60× faster |
| Output reuse: divmod | 8 × 3, float64 | 788.2 | 492.0 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 377.2 | 235.1 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,740.5 | 6,063.0 | 1.61× faster |
| fabs | 3 elements | 201.4 | 125.3 | 1.61× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,506.5 | 17,095.3 | 1.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,441.0 | 895.0 | 1.61× faster |
| integer operator.negative | 1,024 elements, int64 | 389.7 | 241.9 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,647.5 | 5,367.0 | 1.61× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,442.5 | 895.0 | 1.61× faster |
| Output reuse: equal | 512 × 3, float64 | 542.2 | 336.4 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 341.4 | 210.9 | 1.62× faster |
| integer greater | 1,024 elements, int64 | 397.5 | 245.4 | 1.62× faster |
| mod | 1,024 elements | 4,654.4 | 2,870.4 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,982.0 | 1,838.5 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,548.0 | 5,268.0 | 1.62× faster |
| operator.divmod | 1,024 elements | 1,838.2 | 1,132.1 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,291.0 | 795.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,292.0 | 795.5 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,293.0 | 796.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,293.0 | 796.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,879.0 | 2,387.0 | 1.63× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.0 | 795.0 | 1.63× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,292.0 | 795.0 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,293.0 | 795.5 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,293.0 | 795.5 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,586.0 | 1,591.0 | 1.63× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,291.0 | 794.0 | 1.63× faster |
| less equal | 1,024 elements | 412.7 | 253.6 | 1.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,541.5 | 945.0 | 1.63× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,541.7 | 944.9 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,437.0 | 1,492.0 | 1.63× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,625.1 | 994.4 | 1.63× faster |
| expm1 | 3 elements | 206.6 | 126.3 | 1.64× faster |
| ndim | 1,024 elements | 138.7 | 84.7 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 398.4 | 243.0 | 1.64× faster |
| equal | 1,024 elements | 409.9 | 249.8 | 1.64× faster |
| square | 3 elements | 201.8 | 122.9 | 1.64× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,144.0 | 696.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,288.0 | 1,392.0 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,641.0 | 5,864.0 | 1.64× faster |
| copysign | 3 elements | 228.1 | 138.7 | 1.64× faster |
| logical xor | 1,024 elements | 888.7 | 540.3 | 1.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,392.0 | 845.5 | 1.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,392.0 | 845.5 | 1.65× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,785.0 | 1,691.0 | 1.65× faster |
| take | 1,024 elements | 1,233.0 | 747.6 | 1.65× faster |
| greater | 1,024 elements | 413.0 | 250.3 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,638.5 | 993.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,773.5 | 2,284.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,270.0 | 2,582.0 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,319.0 | 8,050.5 | 1.65× faster |
| deg2rad | 3 elements | 207.2 | 125.1 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,636.0 | 1,591.0 | 1.66× faster |
| array | 3 elements | 211.1 | 127.4 | 1.66× faster |
| Array method: astype | 1,024 elements | 439.4 | 265.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,114.0 | 3,079.0 | 1.66× faster |
| random.uniform | 1,024 elements | 4,553.6 | 2,741.5 | 1.66× faster |
| left shift | 1,024 elements | 513.4 | 309.0 | 1.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.5 | 4,270.0 | 1.66× faster |
| multiply | 3 elements | 241.5 | 145.1 | 1.66× faster |
| power | 3 elements | 264.3 | 158.7 | 1.67× faster |
| arange | 1,024 elements | 628.8 | 377.4 | 1.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,468.0 | 2,681.0 | 1.67× faster |
| Arguments: take clip | 8 × 3, float64 | 702.8 | 421.7 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,485.0 | 1,491.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,990.0 | 1,194.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 995.0 | 597.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 995.0 | 597.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 995.0 | 597.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 995.0 | 597.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 995.0 | 597.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,487.0 | 1,492.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,492.0 | 895.0 | 1.67× faster |
| greater equal | 1,024 elements | 416.9 | 249.5 | 1.67× faster |
| less | 1,024 elements | 415.6 | 248.7 | 1.67× faster |
| Array method: copy | 1,024 elements | 312.7 | 186.8 | 1.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,575.0 | 2,135.0 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,967.9 | 4,157.1 | 1.68× faster |
| integer add | 1,024 elements, int64 | 453.0 | 270.1 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,337.5 | 1,393.0 | 1.68× faster |
| rad2deg | 3 elements | 211.3 | 125.9 | 1.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,171.0 | 2,483.0 | 1.68× faster |
| round.decimals | 1,024 elements | 2,043.3 | 1,215.8 | 1.68× faster |
| integer pow | 1,024 elements, int64 | 1,272.2 | 756.7 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,178.0 | 1,887.0 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,686.1 | 1,591.5 | 1.69× faster |
| pow | 3 elements | 264.5 | 156.7 | 1.69× faster |
| add | 3 elements | 235.0 | 139.2 | 1.69× faster |
| Array method: flatten | 1,024 elements | 315.4 | 186.5 | 1.69× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,185.0 | 1,291.0 | 1.69× faster |
| sign | 1,024 elements | 679.3 | 401.3 | 1.69× faster |
| arctan | 3 elements | 196.1 | 115.7 | 1.69× faster |
| where(condition): 2d | 8 × 2 | 497.3 | 293.4 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,879.0 | 2,288.0 | 1.70× faster |
| integer operator.equal | 1,024 elements, int64 | 412.5 | 242.8 | 1.70× faster |
| frombuffer.writable | 3 elements | 165.0 | 97.1 | 1.70× faster |
| radians | 3 elements | 213.5 | 125.6 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,688.0 | 993.0 | 1.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,376.0 | 1,986.0 | 1.70× faster |
| Array method: copy | 3 elements | 166.1 | 97.6 | 1.70× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 461.9 | 271.1 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,288.0 | 1,342.5 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,730.5 | 2,188.0 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 2,372.6 | 1,390.7 | 1.71× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,272.0 | 3,083.5 | 1.71× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,291.1 | 8,931.6 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,204.0 | 703.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,204.0 | 703.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,387.0 | 1,393.0 | 1.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,386.0 | 1,392.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,388.0 | 1,393.0 | 1.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,385.5 | 1,391.5 | 1.71× faster |
| log1p | 3 elements | 201.8 | 117.7 | 1.71× faster |
| integer less | 1,024 elements, int64 | 393.0 | 229.1 | 1.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,194.0 | 696.0 | 1.72× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,194.0 | 696.0 | 1.72× faster |
| Array method: flatten | 3 elements | 170.0 | 98.8 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 421.0 | 244.3 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,369.0 | 2,532.5 | 1.73× faster |
| 2D vector addition | pre-existing rows | 249.5 | 144.6 | 1.73× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,321.5 | 3,083.5 | 1.73× faster |
| Output reuse: right shift | 512 × 3, int64 | 823.4 | 477.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,773.0 | 2,184.0 | 1.73× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 642.6 | 371.6 | 1.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,491.0 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,586.0 | 1,492.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,929.5 | 1,688.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,277.0 | 1,887.0 | 1.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,282.0 | 1,889.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,978.0 | 2,288.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,972.0 | 2,284.0 | 1.74× faster |
| bitwise invert | 1,024 elements | 417.7 | 240.1 | 1.74× faster |
| Output reuse: greater | 512 × 3, float64 | 542.2 | 311.3 | 1.74× faster |
| vecdot | 1,024 elements | 829.4 | 475.9 | 1.74× faster |
| Output reuse: add | 512 × 3, float64 | 682.8 | 391.6 | 1.74× faster |
| bitwise and | 1,024 elements | 465.5 | 266.6 | 1.75× faster |
| integer multiply | 1,024 elements, int64 | 587.7 | 336.5 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,392.0 | 796.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,392.5 | 796.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,392.5 | 796.0 | 1.75× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,044.5 | 597.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,391.0 | 795.0 | 1.75× faster |
| Output reuse: fabs | 8 × 3, float64 | 351.4 | 200.8 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,393.0 | 796.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,393.0 | 796.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,393.0 | 796.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,393.0 | 796.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,393.0 | 796.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,393.0 | 796.0 | 1.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,393.0 | 796.0 | 1.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,393.0 | 796.0 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 412.5 | 235.7 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,476.0 | 1,986.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,476.0 | 1,986.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,392.5 | 795.5 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,390.0 | 794.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,437.0 | 1,392.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,392.0 | 795.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,393.0 | 795.5 | 1.75× faster |
| invert | 1,024 elements | 427.9 | 244.3 | 1.75× faster |
| fmax | 3 elements | 236.3 | 134.9 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,393.0 | 795.0 | 1.75× faster |
| 3D vector addition | pre-existing rows | 255.5 | 145.8 | 1.75× faster |
| integer operator.less equal | 1,024 elements, int64 | 432.4 | 246.6 | 1.75× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 722.9 | 411.7 | 1.76× faster |
| bitwise not | 1,024 elements | 428.8 | 244.1 | 1.76× faster |
| mod | 3 elements | 254.1 | 144.5 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,022.0 | 2,284.0 | 1.76× faster |
| remainder | 3 elements | 253.7 | 144.0 | 1.76× faster |
| degrees | 3 elements | 214.8 | 121.9 | 1.76× faster |
| integer absolute | 1,024 elements, int64 | 434.2 | 246.2 | 1.76× faster |
| Arguments: astype dtype | 512 × 3, float64 | 602.4 | 341.3 | 1.77× faster |
| integer abs | 1,024 elements, int64 | 436.6 | 247.1 | 1.77× faster |
| Arguments: transpose axes | 512 × 3, float64 | 461.8 | 261.0 | 1.77× faster |
| Output reuse: power | 8 × 3, float64 | 622.6 | 351.4 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,873.0 | 2,184.5 | 1.77× faster |
| not equal | 1,024 elements | 440.7 | 248.5 | 1.77× faster |
| Output reuse: greater equal | 512 × 3, float64 | 632.6 | 356.4 | 1.77× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,941.8 | 1,656.6 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,591.0 | 895.5 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,591.0 | 895.5 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,591.5 | 895.5 | 1.78× faster |
| subtract | 3 elements | 245.8 | 138.3 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 254.2 | 143.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,591.0 | 895.0 | 1.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,592.0 | 895.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,592.0 | 895.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,592.0 | 895.0 | 1.78× faster |
| operator.left shift | 1,024 elements | 519.6 | 291.6 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,187.5 | 5,715.0 | 1.78× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 485.1 | 271.8 | 1.78× faster |
| operator.xor | 1,024 elements | 467.6 | 261.8 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 251.0 | 140.5 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 466.9 | 261.1 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,690.9 | 945.0 | 1.79× faster |
| Array method: all | 1,024 elements | 747.0 | 417.3 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 602.4 | 336.4 | 1.79× faster |
| 2D vector subtraction | pre-existing rows | 259.3 | 144.8 | 1.79× faster |
| remainder | 1,024 elements | 5,100.2 | 2,847.0 | 1.79× faster |
| bitwise or | 1,024 elements | 476.5 | 265.8 | 1.79× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,586.0 | 1,442.5 | 1.79× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 488.8 | 272.3 | 1.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,926.0 | 2,186.5 | 1.80× faster |
| logical not | 1,024 elements | 656.1 | 365.0 | 1.80× faster |
| integer operator.less | 1,024 elements, int64 | 432.7 | 240.6 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,580.0 | 1,989.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,575.0 | 1,986.0 | 1.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,684.0 | 1,491.0 | 1.80× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,343.0 | 746.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,681.0 | 1,489.0 | 1.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,789.5 | 993.5 | 1.80× faster |
| integer subtract | 1,024 elements, int64 | 472.9 | 262.3 | 1.80× faster |
| bitwise xor | 1,024 elements | 476.4 | 264.2 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,085.8 | 2,265.2 | 1.80× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 471.9 | 261.1 | 1.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,517.0 | 7,454.5 | 1.81× faster |
| integer operator.add | 1,024 elements, int64 | 482.7 | 265.5 | 1.82× faster |
| integer operator.greater | 1,024 elements, int64 | 443.9 | 244.1 | 1.82× faster |
| Arguments: take clip | 512 × 3, float64 | 1,917.7 | 1,054.2 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,078.0 | 1,688.5 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,078.0 | 1,688.0 | 1.82× faster |
| fmin | 3 elements | 259.2 | 142.1 | 1.82× faster |
| integer operator.invert | 1,024 elements, int64 | 446.9 | 244.8 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,263.0 | 2,880.0 | 1.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.8 | 144.9 | 1.83× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 863.6 | 472.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,094.0 | 597.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,094.0 | 597.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,733.0 | 1,491.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 449.1 | 245.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,187.0 | 1,193.0 | 1.83× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.3 | 144.0 | 1.84× faster |
| log | 3 elements | 203.8 | 111.0 | 1.84× faster |
| ndim | 3 elements | 154.0 | 83.7 | 1.84× faster |
| Output reuse: right shift | 8 × 3, int64 | 461.9 | 251.0 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,883.5 | 5,913.5 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,481.0 | 1,890.0 | 1.84× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,332.5 | 14,839.1 | 1.84× faster |
| Arguments: tobytes order | 8 × 3, float64 | 296.2 | 160.6 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,634.0 | 5,765.0 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,734.0 | 5,814.5 | 1.85× faster |
| integer operator.subtract | 1,024 elements, int64 | 496.3 | 268.4 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,674.0 | 1,986.0 | 1.85× faster |
| indices | 32 × 32 | 2,190.1 | 1,182.3 | 1.85× faster |
| frombuffer | 1,024 elements | 180.8 | 97.6 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,879.0 | 2,089.0 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,045.0 | 4,870.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,291.0 | 695.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,586.0 | 1,392.0 | 1.86× faster |
| Arguments: empty like shape | 512 × 3, float64 | 401.6 | 215.9 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,684.0 | 1,441.0 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,684.0 | 1,441.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,442.0 | 5,069.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,442.0 | 5,069.0 | 1.86× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 953.8 | 512.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,072.0 | 2,185.0 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,035.5 | 1,092.0 | 1.86× faster |
| arcsin | 3 elements | 198.0 | 106.2 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,933.0 | 5,864.0 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,926.7 | 4,247.5 | 1.87× faster |
| integer maximum | 1,024 elements, int64 | 444.6 | 238.2 | 1.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,783.0 | 1,491.0 | 1.87× faster |
| integer power | 1,024 elements, int64 | 1,286.7 | 689.3 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,561.0 | 2,979.0 | 1.87× faster |
| Output reuse: floor divide | 8 × 3, float64 | 562.3 | 301.2 | 1.87× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,785.5 | 1,492.0 | 1.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,525.5 | 1,887.0 | 1.87× faster |
| atleast 2d | 1,024 elements | 313.8 | 167.9 | 1.87× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,277.0 | 2,288.0 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,491.0 | 796.0 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,492.0 | 796.0 | 1.87× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,491.0 | 795.0 | 1.88× faster |
| size | 3 elements | 162.6 | 86.6 | 1.88× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 888.6 | 471.9 | 1.88× faster |
| integer minimum | 1,024 elements, int64 | 446.0 | 236.7 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,866.0 | 2,582.0 | 1.88× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,257.3 | 665.9 | 1.89× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 512.0 | 271.1 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,691.0 | 895.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,691.0 | 895.0 | 1.89× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,688.0 | 893.0 | 1.89× faster |
| fromiter | 3 elements | 400.0 | 211.3 | 1.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 722.8 | 381.6 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,575.0 | 1,887.0 | 1.89× faster |
| integer operator.absolute | 1,024 elements, int64 | 448.9 | 236.7 | 1.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,888.0 | 994.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 27,358.5 | 14,399.0 | 1.90× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,887.0 | 993.0 | 1.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,887.0 | 993.0 | 1.90× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,887.0 | 993.0 | 1.90× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,887.0 | 993.0 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,887.0 | 993.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,672.5 | 6,659.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,072.0 | 2,135.0 | 1.91× faster |
| Output reuse: vecdot | 8 × 3, float64 | 517.1 | 271.1 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,227.5 | 1,689.0 | 1.91× faster |
| floor divide | 3 elements | 258.0 | 135.0 | 1.91× faster |
| empty like | 3 elements | 169.3 | 88.5 | 1.91× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,098.6 | 1,094.5 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,483.0 | 1,291.0 | 1.92× faster |
| integer divmod | 3 elements, int64 | 483.9 | 251.4 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,585.5 | 1,342.5 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,684.0 | 1,392.0 | 1.93× faster |
| Output reuse: remainder | 8 × 3, float64 | 542.3 | 281.2 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,340.5 | 695.0 | 1.93× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,445.7 | 14,734.7 | 1.93× faster |
| integer operator.power | 1,024 elements, int64 | 1,359.8 | 703.7 | 1.93× faster |
| linalg.norm | 1,024 elements | 1,058.6 | 545.6 | 1.94× faster |
| Output reuse: invert | 8 × 3, int64 | 331.3 | 170.7 | 1.94× faster |
| rint | 3 elements | 222.9 | 114.8 | 1.94× faster |
| divide | 3 elements | 231.3 | 119.1 | 1.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,476.0 | 1,788.0 | 1.94× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 371.6 | 190.8 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,780.0 | 1,939.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,873.0 | 1,986.5 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,333.5 | 1,192.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,333.5 | 1,192.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,333.5 | 1,191.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 994.6 | 507.3 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,939.0 | 5,069.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,939.5 | 5,069.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,337.0 | 5,268.0 | 1.96× faster |
| atleast 2d | 3 elements | 321.4 | 163.6 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,832.5 | 1,441.0 | 1.97× faster |
| Output reuse: concatenate | 8 × 3, float64 | 592.4 | 301.2 | 1.97× faster |
| normalize | 1,024 elements | 1,615.9 | 821.2 | 1.97× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,329.0 | 1,690.0 | 1.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,319.5 | 2,185.0 | 1.98× faster |
| arctan2 | 3 elements | 248.5 | 125.1 | 1.99× faster |
| left shift | 3 elements | 218.3 | 109.6 | 1.99× faster |
| integer operator.multiply | 1,024 elements, int64 | 677.8 | 339.4 | 2.00× faster |
| sqrt out | 8 elements | 318.1 | 159.1 | 2.00× faster |
| copy | 1,024 elements | 438.1 | 219.1 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,785.5 | 1,393.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,986.0 | 993.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,986.0 | 993.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,986.0 | 993.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,185.0 | 1,092.5 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,986.0 | 993.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,292.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,982.0 | 1,491.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,976.0 | 1,988.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,392.0 | 696.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 1,004.0 | 502.0 | 2.00× faster |
| Output reuse: maximum | 8 × 3, float64 | 461.9 | 230.9 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 421.7 | 210.8 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,783.0 | 1,391.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,684.0 | 1,341.5 | 2.00× faster |
| in-place right shift | 3 elements | 1,104.5 | 552.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,987.0 | 993.0 | 2.00× faster |
| operator.divmod | 3 elements | 546.9 | 273.3 | 2.00× faster |
| arange | 3 elements | 260.1 | 129.9 | 2.00× faster |
| interp.periodic | 1,024 elements | 21,945.4 | 10,941.4 | 2.01× faster |
| Array method: astype | 3 elements | 216.1 | 107.7 | 2.01× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 587.3 | 291.2 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,846.0 | 4,373.0 | 2.02× faster |
| logical xor | 3 elements | 249.5 | 123.0 | 2.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,068.4 | 526.7 | 2.03× faster |
| Output reuse: less equal | 512 × 3, float64 | 632.6 | 311.3 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,659.5 | 1,798.2 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,835.0 | 1,392.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,633.5 | 1,292.5 | 2.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,433.0 | 1,192.0 | 2.04× faster |
| frombuffer | 3 elements | 198.5 | 97.1 | 2.04× faster |
| unique: return counts | 512 elements | 6,748.6 | 3,299.8 | 2.05× faster |
| diagonal | 32 × 32 | 489.8 | 239.1 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,873.0 | 1,887.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,876.0 | 1,888.0 | 2.05× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,837.0 | 894.0 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 371.5 | 180.7 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,313.0 | 2,582.0 | 2.06× faster |
| true divide | 3 elements | 236.8 | 115.0 | 2.06× faster |
| logical or | 3 elements | 251.7 | 122.2 | 2.06× faster |
| arcsinh | 3 elements | 229.6 | 111.4 | 2.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,008.0 | 974.0 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,081.0 | 1,491.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,081.0 | 1,491.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,081.0 | 1,491.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,081.0 | 1,491.0 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,166.5 | 2,984.0 | 2.07× faster |
| signbit | 3 elements | 193.7 | 93.7 | 2.07× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,170.1 | 14,585.6 | 2.07× faster |
| logical or | 1,024 elements | 766.2 | 370.4 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,884.5 | 1,393.0 | 2.07× faster |
| signbit | 1,024 elements | 306.1 | 147.8 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,647.0 | 4,174.0 | 2.07× faster |
| empty like | 1,024 elements | 180.8 | 87.1 | 2.08× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,552.7 | 14,714.9 | 2.08× faster |
| isnan | 3 elements | 195.6 | 94.2 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,681.0 | 1,291.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,681.0 | 1,291.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,684.0 | 1,292.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,484.5 | 1,193.0 | 2.08× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,243.5 | 597.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,485.0 | 1,193.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,485.0 | 1,193.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,485.0 | 1,192.0 | 2.08× faster |
| Output reuse: subtract | 8 × 3, float64 | 461.9 | 220.9 | 2.09× faster |
| Output reuse: divide | 8 × 3, float64 | 461.9 | 220.9 | 2.09× faster |
| Output reuse: copysign | 512 × 3, float64 | 923.8 | 441.8 | 2.09× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 923.7 | 441.7 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,186.0 | 1,043.5 | 2.09× faster |
| log10 | 3 elements | 210.5 | 100.4 | 2.10× faster |
| integer true divide | 1,024 elements, int64 | 1,170.2 | 557.5 | 2.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,709.5 | 7,007.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,087.0 | 994.0 | 2.10× faster |
| in-place floor divide | 1,024 elements | 2,109.0 | 1,004.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,088.0 | 994.0 | 2.10× faster |
| exp | 3 elements | 199.0 | 94.7 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,089.0 | 994.0 | 2.10× faster |
| integer divide | 1,024 elements, int64 | 1,170.1 | 555.8 | 2.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,989.5 | 945.0 | 2.11× faster |
| squeeze | 1 × 16 × 64 | 221.9 | 105.2 | 2.11× faster |
| diagonal | 1 × 3 | 509.4 | 241.5 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,887.0 | 894.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,887.0 | 894.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,887.0 | 894.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,887.0 | 894.0 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,890.0 | 895.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,889.0 | 894.5 | 2.11× faster |
| copy | 3 elements | 285.1 | 134.9 | 2.11× faster |
| Output reuse: hypot | 8 × 3, float64 | 532.2 | 251.0 | 2.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 532.2 | 251.0 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 232.3 | 109.5 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,379.0 | 1,591.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,382.0 | 1,592.0 | 2.12× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,820.3 | 855.4 | 2.13× faster |
| integer equal | 3 elements, int64 | 230.5 | 108.3 | 2.13× faster |
| fmin.different | 3 elements | 233.4 | 109.5 | 2.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,180.0 | 1,491.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,180.5 | 1,491.0 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,181.0 | 1,491.0 | 2.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,181.0 | 1,491.0 | 2.13× faster |
| maximum | 3 elements | 249.6 | 116.9 | 2.14× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,222.4 | 572.5 | 2.14× faster |
| Output reuse: minimum | 8 × 3, float64 | 472.0 | 220.9 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,981.5 | 1,392.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,982.0 | 1,392.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,270.0 | 1,986.0 | 2.15× faster |
| floor | 3 elements | 212.1 | 98.6 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,570.0 | 2,586.5 | 2.15× faster |
| Output reuse: take | 8 × 3, float64 | 1,104.5 | 512.1 | 2.16× faster |
| ceil | 3 elements | 212.1 | 98.3 | 2.16× faster |
| column stack | 1,024 elements | 1,500.4 | 695.0 | 2.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 477.0 | 220.9 | 2.16× faster |
| right shift | 3 elements | 242.0 | 112.0 | 2.16× faster |
| integer power | 3 elements, int64 | 230.3 | 106.4 | 2.16× faster |
| bitwise xor | 3 elements | 232.5 | 107.4 | 2.16× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,938.5 | 895.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,193.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,582.0 | 1,192.0 | 2.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,936.5 | 894.0 | 2.17× faster |
| hypot | 3 elements | 250.5 | 115.6 | 2.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,584.5 | 1,192.0 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 262.5 | 121.0 | 2.17× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,285.5 | 4,270.5 | 2.17× faster |
| integer less equal | 3 elements, int64 | 232.5 | 106.8 | 2.18× faster |
| Output reuse: not equal | 512 × 3, float64 | 677.8 | 311.3 | 2.18× faster |
| 2D vector component-wise division | pre-existing rows | 261.7 | 120.0 | 2.18× faster |
| Output reuse: add | 8 × 3, float64 | 482.0 | 220.9 | 2.18× faster |
| Output reuse: take | 512 × 3, float64 | 2,083.5 | 953.9 | 2.18× faster |
| bitwise and | 3 elements | 235.4 | 107.7 | 2.19× faster |
| Output reuse: fmax | 8 × 3, float64 | 471.9 | 215.9 | 2.19× faster |
| Output reuse: copysign | 8 × 3, float64 | 461.9 | 210.9 | 2.19× faster |
| integer remainder | 3 elements, int64 | 228.6 | 104.3 | 2.19× faster |
| tan | 3 elements | 212.4 | 96.9 | 2.19× faster |
| bitwise or | 3 elements | 236.0 | 107.6 | 2.19× faster |
| integer less | 3 elements, int64 | 240.7 | 109.7 | 2.19× faster |
| integer greater equal | 3 elements, int64 | 244.9 | 111.6 | 2.19× faster |
| integer not equal | 3 elements, int64 | 234.6 | 106.9 | 2.19× faster |
| cos | 3 elements | 215.8 | 98.3 | 2.20× faster |
| logical and | 3 elements | 252.9 | 115.0 | 2.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 994.0 | 451.8 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,187.0 | 994.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,933.0 | 4,969.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,185.0 | 993.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,185.0 | 993.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,185.0 | 993.0 | 2.20× faster |
| equal | 3 elements | 239.3 | 108.7 | 2.20× faster |
| isfinite | 3 elements | 207.6 | 94.2 | 2.20× faster |
| integer greater | 3 elements, int64 | 246.6 | 111.6 | 2.21× faster |
| greater equal | 3 elements | 254.6 | 115.2 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,081.0 | 1,392.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,081.0 | 1,392.0 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,081.0 | 1,392.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,081.5 | 1,391.5 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,081.0 | 1,391.0 | 2.21× faster |
| integer add | 3 elements, int64 | 232.2 | 104.8 | 2.22× faster |
| integer mod | 3 elements, int64 | 233.1 | 105.2 | 2.22× faster |
| arccos | 3 elements | 213.9 | 96.5 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,585.0 | 4,771.0 | 2.22× faster |
| greater | 3 elements | 253.2 | 114.1 | 2.22× faster |
| less | 3 elements | 255.5 | 115.1 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,988.0 | 895.0 | 2.22× faster |
| sin | 3 elements | 215.7 | 97.1 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,986.0 | 894.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,986.0 | 894.0 | 2.22× faster |
| not equal | 3 elements | 253.1 | 113.9 | 2.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,976.0 | 1,789.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,976.0 | 1,789.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,986.0 | 893.5 | 2.22× faster |
| sinh | 3 elements | 242.5 | 109.1 | 2.22× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,384.0 | 4,220.5 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,834.0 | 4,871.0 | 2.22× faster |
| isscalar | 1,024 elements | 526.1 | 236.3 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,635.0 | 4,771.0 | 2.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 954.1 | 427.4 | 2.23× faster |
| less equal | 3 elements | 254.4 | 113.8 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,777.0 | 1,689.5 | 2.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 471.9 | 210.9 | 2.24× faster |
| isinf | 1,024 elements | 469.2 | 209.5 | 2.24× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 652.6 | 291.2 | 2.24× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,790.0 | 796.0 | 2.25× faster |
| where | 1,024 elements | 1,035.9 | 460.6 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,684.0 | 1,193.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,684.0 | 1,193.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,684.0 | 1,193.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,684.0 | 1,193.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,682.0 | 1,192.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,735.0 | 4,771.0 | 2.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,234.5 | 993.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,684.0 | 1,192.5 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,684.0 | 1,192.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,788.0 | 794.0 | 2.25× faster |
| integer pow | 3 elements, int64 | 240.9 | 106.8 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,143.0 | 2.26× faster |
| sum method: out | 8 × 4 × 3, float64 | 988.9 | 437.3 | 2.26× faster |
| size | 1,024 elements | 197.1 | 87.1 | 2.26× faster |
| integer negative | 3 elements, int64 | 217.7 | 96.2 | 2.26× faster |
| bitwise not | 3 elements | 208.2 | 92.0 | 2.26× faster |
| absolute | 3 elements | 187.8 | 82.9 | 2.27× faster |
| integer positive | 3 elements, int64 | 218.0 | 96.2 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 345.3 | 152.1 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,482.0 | 1,093.0 | 2.27× faster |
| invert | 3 elements | 209.7 | 92.3 | 2.27× faster |
| integer multiply | 3 elements, int64 | 233.7 | 102.8 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,483.0 | 1,092.0 | 2.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 994.0 | 436.8 | 2.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,036.0 | 894.0 | 2.28× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 411.7 | 180.7 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,180.0 | 1,392.0 | 2.28× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,180.0 | 1,392.0 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,181.0 | 1,392.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,180.0 | 1,391.0 | 2.29× faster |
| bitwise invert | 3 elements | 213.9 | 93.4 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,876.0 | 1,690.0 | 2.29× faster |
| sign | 3 elements | 214.1 | 93.3 | 2.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,078.0 | 1,340.5 | 2.30× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,867.7 | 813.4 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,284.0 | 993.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,284.0 | 993.0 | 2.30× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,284.0 | 993.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,284.0 | 993.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,284.0 | 993.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,284.0 | 993.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,284.0 | 993.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,284.0 | 993.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,284.0 | 993.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,284.0 | 993.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,284.0 | 993.0 | 2.30× faster |
| positive | 3 elements | 211.7 | 92.0 | 2.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 833.3 | 361.5 | 2.31× faster |
| minimum | 3 elements | 258.2 | 112.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,837.0 | 794.0 | 2.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,044.0 | 3,475.5 | 2.31× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,185.0 | 943.5 | 2.32× faster |
| logical not | 3 elements | 213.4 | 91.7 | 2.33× faster |
| isscalar | 3 elements | 510.3 | 219.1 | 2.33× faster |
| integer maximum | 3 elements, int64 | 243.2 | 104.3 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,085.0 | 894.0 | 2.33× faster |
| log2 | 3 elements | 228.6 | 98.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,783.0 | 1,193.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,783.0 | 1,193.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,086.0 | 894.0 | 2.33× faster |
| 2D vector absolute value | pre-existing rows | 213.3 | 91.4 | 2.33× faster |
| integer minimum | 3 elements, int64 | 242.5 | 103.7 | 2.34× faster |
| integer operator.greater | 3 elements, int64 | 264.7 | 113.1 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,419.5 | 1,887.0 | 2.34× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 371.0 | 158.2 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,461.5 | 6,162.5 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 471.9 | 200.8 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,986.0 | 844.5 | 2.35× faster |
| integer positive | 1,024 elements, int64 | 427.9 | 181.9 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,976.0 | 1,689.0 | 2.35× faster |
| integer absolute | 3 elements, int64 | 219.5 | 93.1 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,282.0 | 1,392.0 | 2.36× faster |
| operator.floordiv | 3 elements | 252.1 | 106.9 | 2.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,441.0 | 3,575.0 | 2.36× faster |
| integer operator.equal | 3 elements, int64 | 266.1 | 112.7 | 2.36× faster |
| integer operator.greater equal | 3 elements, int64 | 267.7 | 113.3 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,093.5 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,582.0 | 1,092.0 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 217.1 | 91.7 | 2.37× faster |
| integer abs | 3 elements, int64 | 221.1 | 93.3 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,889.0 | 796.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,887.0 | 795.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,887.0 | 795.0 | 2.37× faster |
| sqrt | 3 elements | 210.3 | 88.6 | 2.37× faster |
| integer operator.less equal | 3 elements, int64 | 264.0 | 111.2 | 2.37× faster |
| integer operator.power | 3 elements, int64 | 260.3 | 109.6 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,888.5 | 795.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,889.0 | 795.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,887.0 | 794.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,887.0 | 794.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,887.0 | 794.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,887.0 | 794.0 | 2.38× faster |
| copysign | 1,024 elements | 679.2 | 285.5 | 2.38× faster |
| integer operator.not equal | 3 elements, int64 | 264.7 | 111.1 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,078.0 | 1,291.0 | 2.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,078.0 | 1,291.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,078.5 | 1,291.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,081.0 | 1,292.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,081.0 | 1,292.0 | 2.38× faster |
| integer operator.less | 3 elements, int64 | 267.1 | 112.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,079.0 | 1,291.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,079.0 | 1,291.0 | 2.38× faster |
| result type | 3 elements | 160.2 | 67.1 | 2.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,137.0 | 895.0 | 2.39× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,135.0 | 894.0 | 2.39× faster |
| 2D vector unary plus | pre-existing rows | 225.5 | 94.4 | 2.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,135.0 | 893.5 | 2.39× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,383.0 | 993.0 | 2.40× faster |
| 3D vector unary plus | pre-existing rows | 225.6 | 93.7 | 2.41× faster |
| isinf | 3 elements | 237.7 | 98.5 | 2.41× faster |
| operator.xor | 3 elements | 255.7 | 105.9 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,319.5 | 1,787.5 | 2.42× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,455.8 | 602.4 | 2.42× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,772.0 | 732.9 | 2.42× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,078.3 | 858.5 | 2.42× faster |
| integer operator.bitwise or | 3 elements, int64 | 268.3 | 110.8 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,382.0 | 1,392.5 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,945.0 | 3,678.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,936.5 | 795.0 | 2.44× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,876.0 | 1,591.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,938.0 | 795.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,938.0 | 795.0 | 2.44× faster |
| operator.left shift | 3 elements | 257.4 | 105.4 | 2.44× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.7 | 110.4 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,184.0 | 894.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,184.5 | 894.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,187.0 | 895.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,187.0 | 895.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,186.0 | 894.5 | 2.44× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,104.4 | 451.9 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,185.0 | 894.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,185.0 | 894.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,185.0 | 894.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,185.0 | 894.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,186.5 | 894.0 | 2.45× faster |
| Array method: any | 3 elements | 611.3 | 249.7 | 2.45× faster |
| negative | 3 elements | 214.6 | 87.6 | 2.45× faster |
| Output reuse: stack | 512 × 3, float64 | 5,156.2 | 2,103.6 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,685.5 | 1,094.0 | 2.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,490.9 | 606.3 | 2.46× faster |
| abs | 3 elements | 213.3 | 86.6 | 2.46× faster |
| operator.right shift | 3 elements | 258.1 | 104.7 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,846.0 | 3,578.0 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,582.0 | 1,042.5 | 2.48× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,585.0 | 1,043.5 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,584.7 | 1,445.9 | 2.48× faster |
| integer operator.negative | 3 elements, int64 | 231.2 | 93.1 | 2.48× faster |
| array equiv | 1,024 elements | 1,019.2 | 409.4 | 2.49× faster |
| integer operator.subtract | 3 elements, int64 | 265.2 | 106.5 | 2.49× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,986.0 | 795.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,986.0 | 795.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,986.0 | 795.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,986.0 | 795.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,986.0 | 795.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,986.0 | 795.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,986.0 | 795.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,986.0 | 795.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,986.0 | 795.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,989.0 | 796.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,989.0 | 796.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,979.0 | 1,192.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,234.5 | 894.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,484.5 | 994.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,982.0 | 1,193.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,986.0 | 794.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,986.0 | 794.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,986.0 | 794.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,986.0 | 794.5 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,937.0 | 3,575.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,227.5 | 1,291.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,987.5 | 795.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 8,938.0 | 3,575.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,979.0 | 1,191.5 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,979.0 | 1,191.5 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,989.0 | 795.5 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,988.0 | 795.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,976.0 | 1,590.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,986.0 | 794.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,986.0 | 794.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,986.0 | 794.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,986.0 | 794.0 | 2.50× faster |
| bool | scalar 1,024 | 174.6 | 69.4 | 2.52× faster |
| unravel index | 3 elements | 479.7 | 190.4 | 2.52× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,387.0 | 944.5 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,774.0 | 1,490.0 | 2.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,526.1 | 602.4 | 2.53× faster |
| column stack | 3 elements | 969.5 | 382.1 | 2.54× faster |
| integer operator.invert | 3 elements, int64 | 228.0 | 89.8 | 2.54× faster |
| 3D vector negation | pre-existing rows | 228.9 | 90.1 | 2.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,031.5 | 1,193.0 | 2.54× faster |
| 2D vector negation | pre-existing rows | 228.0 | 89.7 | 2.54× faster |
| integer operator.add | 3 elements, int64 | 267.7 | 105.3 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,781.0 | 1,093.0 | 2.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,566.0 | 2,187.0 | 2.55× faster |
| integer operator.remainder | 3 elements, int64 | 270.1 | 106.1 | 2.55× faster |
| result type | 1,024 elements | 164.6 | 64.6 | 2.55× faster |
| diag | 32 elements | 865.7 | 339.1 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,286.0 | 895.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,286.0 | 895.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,284.0 | 894.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,284.0 | 894.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,284.0 | 894.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,284.0 | 894.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,284.0 | 894.0 | 2.55× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,284.0 | 894.0 | 2.55× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,284.0 | 894.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,286.0 | 894.5 | 2.56× faster |
| Array method: min | 3 elements | 350.6 | 137.0 | 2.56× faster |
| array equal | 3 elements | 709.8 | 276.9 | 2.56× faster |
| Array method: prod | 3 elements | 419.5 | 163.6 | 2.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,604.4 | 1,405.6 | 2.56× faster |
| Array method: max | 3 elements | 355.4 | 138.2 | 2.57× faster |
| integer operator.positive | 1,024 elements, int64 | 445.5 | 173.2 | 2.57× faster |
| integer operator.positive | 3 elements, int64 | 229.4 | 89.1 | 2.57× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,203.2 | 855.5 | 2.58× faster |
| shape | 3 elements | 175.1 | 67.9 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,078.0 | 1,192.0 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,081.0 | 1,193.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,082.0 | 1,193.0 | 2.58× faster |
| vstack | 1,024 elements | 1,424.3 | 550.5 | 2.59× faster |
| integer subtract | 3 elements, int64 | 236.6 | 91.4 | 2.59× faster |
| shape | 1,024 elements | 176.0 | 67.9 | 2.59× faster |
| Arguments: unique equal nan | 512 elements | 6,014.0 | 2,314.3 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,584.0 | 994.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,585.0 | 994.0 | 2.60× faster |
| squared distance | 1,024 elements | 1,142.5 | 438.6 | 2.60× faster |
| nonzero | 3 elements | 390.3 | 149.7 | 2.61× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,530.6 | 586.4 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,933.0 | 4,174.0 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 973.9 | 371.5 | 2.62× faster |
| unravel index | 1,024 elements | 1,683.1 | 641.9 | 2.62× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,694.6 | 646.0 | 2.62× faster |
| integer operator.multiply | 3 elements, int64 | 278.6 | 106.2 | 2.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,089.0 | 796.0 | 2.62× faster |
| amin | 1,024 elements | 989.8 | 377.1 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,171.0 | 1,589.0 | 2.62× faster |
| Output reuse: positive | 512 × 3, float64 | 843.5 | 321.3 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,085.0 | 794.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,085.0 | 794.0 | 2.63× faster |
| intp | scalar 1,024 | 179.8 | 68.4 | 2.63× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,483.0 | 943.5 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,219.0 | 5,019.5 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,879.5 | 1,092.0 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 230.0 | 87.2 | 2.64× faster |
| round.decimals | 3 elements | 1,482.7 | 561.5 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,033.0 | 4,175.0 | 2.64× faster |
| repeat | 1,024 elements | 1,606.1 | 607.4 | 2.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,311.5 | 2,385.0 | 2.65× faster |
| argmin | 1,024 elements | 997.2 | 375.9 | 2.65× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,387.5 | 895.5 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,181.0 | 1,193.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,181.0 | 1,193.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,561.0 | 2,085.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,383.0 | 893.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,384.0 | 893.0 | 2.67× faster |
| around.decimals | 3 elements | 1,479.8 | 552.4 | 2.68× faster |
| full | 1,024 elements | 684.4 | 254.9 | 2.68× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,135.0 | 794.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,143.5 | 6,366.1 | 2.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,238.0 | 830.5 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,681.5 | 994.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,682.0 | 993.0 | 2.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,773.0 | 1,390.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,887.0 | 695.0 | 2.72× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,890.0 | 696.0 | 2.72× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,064.3 | 391.6 | 2.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,323.5 | 1,590.0 | 2.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,666.1 | 611.8 | 2.72× faster |
| reshape | 1,024 elements | 482.1 | 177.0 | 2.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,979.0 | 1,093.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,653.0 | 2,433.0 | 2.73× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,337.9 | 487.4 | 2.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,185.0 | 795.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,279.5 | 1,193.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,277.0 | 1,192.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,280.0 | 1,193.0 | 2.75× faster |
| Output reuse: round | 8 × 3, float64 | 773.2 | 281.2 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,185.0 | 794.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,731.0 | 993.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,184.0 | 794.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,187.0 | 795.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,187.0 | 795.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,184.5 | 794.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,188.0 | 795.0 | 2.75× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,821.3 | 1,024.1 | 2.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 278.7 | 101.1 | 2.76× faster |
| Output reuse: greater | 8 × 3, float64 | 471.9 | 170.7 | 2.76× faster |
| Output reuse: equal | 8 × 3, float64 | 472.0 | 170.7 | 2.77× faster |
| Output reuse: less equal | 8 × 3, float64 | 472.0 | 170.7 | 2.77× faster |
| searchsorted | 1,024 elements | 8,431.3 | 3,045.3 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,578.0 | 1,292.0 | 2.77× faster |
| array equal | 1,024 elements | 1,311.5 | 473.0 | 2.77× faster |
| full like | 1,024 elements | 675.8 | 243.4 | 2.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.3 | 651.5 | 2.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,178.0 | 1,142.5 | 2.78× faster |
| amax | 1,024 elements | 1,035.8 | 372.2 | 2.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,873.0 | 1,390.0 | 2.79× faster |
| vstack | 3 elements | 1,037.4 | 370.7 | 2.80× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 732.9 | 261.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,864.0 | 2,087.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,864.0 | 2,087.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,864.0 | 2,087.0 | 2.81× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,234.0 | 794.5 | 2.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,234.5 | 794.5 | 2.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,472.0 | 1,590.0 | 2.81× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,234.5 | 794.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,773.0 | 1,340.5 | 2.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,162.0 | 2,187.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,162.5 | 2,187.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,163.0 | 2,187.0 | 2.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,079.0 | 1,092.5 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,078.0 | 1,092.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,079.0 | 1,092.0 | 2.82× faster |
| Output reuse: not equal | 8 × 3, float64 | 481.9 | 170.7 | 2.82× faster |
| Output reuse: less | 8 × 3, float64 | 482.0 | 170.7 | 2.82× faster |
| Output reuse: greater equal | 8 × 3, float64 | 482.0 | 170.7 | 2.82× faster |
| Arguments: reshape copy | 8 × 3, float64 | 768.0 | 271.0 | 2.83× faster |
| Array method: sum | 1,024 elements | 502.9 | 177.1 | 2.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,212.0 | 2,187.0 | 2.84× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,374.5 | 2,585.3 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,986.0 | 695.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,986.5 | 695.0 | 2.86× faster |
| array equiv | 3 elements | 850.4 | 297.5 | 2.86× faster |
| random.randint | 1,024 elements | 8,009.9 | 2,800.2 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,284.0 | 795.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,284.0 | 795.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,284.0 | 795.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,284.0 | 795.0 | 2.87× faster |
| Arguments: searchsorted right | 512 elements | 692.8 | 241.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,284.0 | 794.5 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,284.0 | 794.5 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,284.0 | 794.5 | 2.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,286.0 | 795.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,286.0 | 795.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,286.0 | 795.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,286.0 | 795.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,284.0 | 794.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,284.0 | 794.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,284.0 | 794.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,284.0 | 794.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,284.0 | 794.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,284.0 | 794.0 | 2.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,864.0 | 2,037.5 | 2.88× faster |
| diag | 3 elements | 706.9 | 245.4 | 2.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,013.0 | 2,087.0 | 2.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,584.5 | 895.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,584.0 | 894.5 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,609.5 | 2,286.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,231.0 | 3,876.5 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,177.0 | 1,093.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,178.0 | 1,093.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,177.0 | 1,092.0 | 2.91× faster |
| count nonzero | 3 elements | 215.7 | 74.1 | 2.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,476.0 | 1,192.0 | 2.92× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,986.4 | 1,365.7 | 2.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 17,974.0 | 6,156.5 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,777.0 | 1,292.0 | 2.92× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,253.3 | 427.7 | 2.93× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,335.5 | 795.0 | 2.94× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,671.0 | 1,590.0 | 2.94× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,333.5 | 794.0 | 2.94× faster |
| clip | 1,024 elements | 1,573.1 | 535.0 | 2.94× faster |
| transpose | 16 × 64 | 298.5 | 101.4 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,566.0 | 1,889.0 | 2.95× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,526.1 | 517.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,460.0 | 2,187.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,227.5 | 1,092.0 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,517.0 | 4,572.0 | 2.96× faster |
| bool | scalar 3 | 180.3 | 60.7 | 2.97× faster |
| intp | scalar 3 | 200.4 | 67.0 | 2.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,383.0 | 795.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,384.0 | 795.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,575.0 | 1,192.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,578.0 | 1,193.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,559.5 | 2,187.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,872.5 | 1,291.0 | 3.00× faster |
| eye | 32 × 32 | 839.4 | 279.8 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,873.0 | 1,291.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,979.0 | 993.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,873.0 | 1,291.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,873.0 | 1,291.0 | 3.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,473.0 | 1,491.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,575.0 | 1,191.5 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,156.5 | 2,385.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,085.5 | 695.0 | 3.00× faster |
| Array method: transpose | 3 elements | 458.2 | 152.6 | 3.00× faster |
| Arguments: interp period | 512 elements | 9,046.1 | 3,012.0 | 3.00× faster |
| isneginf | 1,024 elements | 899.7 | 299.4 | 3.01× faster |
| sort | 3 elements, non-monotonic | 515.1 | 171.2 | 3.01× faster |
| eye | 2 × 2 | 611.7 | 203.3 | 3.01× faster |
| diff | 1,024 elements | 1,511.4 | 501.7 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,517.0 | 4,473.0 | 3.02× faster |
| where(condition): 2d | 512 × 2 | 4,122.9 | 1,362.7 | 3.03× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,240.0 | 7,016.4 | 3.03× faster |
| int64 | scalar 3 | 177.0 | 58.3 | 3.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,628.0 | 1,193.0 | 3.04× faster |
| Array protocol: iter | 1,024 int64 elements | 21,066.1 | 6,887.5 | 3.06× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,432.5 | 794.0 | 3.06× faster |
| int64 | scalar 1,024 | 177.4 | 57.9 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,709.5 | 2,187.0 | 3.07× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,636.5 | 532.1 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,665.5 | 1,838.5 | 3.08× faster |
| random.rand | 3 elements | 379.8 | 123.2 | 3.08× faster |
| stack | 1,024 elements | 1,712.0 | 555.0 | 3.08× faster |
| Array protocol: repr | 1,024 int64 elements | 16,826.8 | 5,448.4 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,379.0 | 1,094.0 | 3.09× faster |
| linspace: dtype=float64 | 512 samples | 3,322.2 | 1,074.2 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,162.5 | 1,988.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,864.0 | 1,889.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,864.0 | 1,888.0 | 3.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,785.0 | 895.0 | 3.11× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,198.3 | 706.2 | 3.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,510.5 | 2,087.0 | 3.12× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,267.8 | 726.1 | 3.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,483.0 | 795.0 | 3.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,724.0 | 1,192.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,482.0 | 794.0 | 3.13× faster |
| Array protocol: iter | 3 int64 elements | 420.9 | 134.3 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,426.0 | 1,092.5 | 3.14× faster |
| Output reuse: argmax | 8 × 3, float64 | 692.8 | 220.9 | 3.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,591.5 | 507.3 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,418.0 | 4,274.0 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,559.5 | 2,087.0 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,373.0 | 1,391.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,185.0 | 695.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,071.5 | 1,291.0 | 3.15× faster |
| ones | 1,024 elements | 728.5 | 230.8 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,814.5 | 1,839.0 | 3.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,774.0 | 1,192.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,479.0 | 1,093.5 | 3.18× faster |
| Output reuse: argmin | 8 × 3, float64 | 702.9 | 220.9 | 3.18× faster |
| divmod | 3 elements | 531.1 | 166.7 | 3.19× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,887.5 | 592.3 | 3.19× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,121.0 | 1,291.0 | 3.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,361.0 | 1,988.0 | 3.20× faster |
| trace | 32 × 32 | 722.7 | 225.3 | 3.21× faster |
| outer | 1,024 elements | 5,927.0 | 1,845.7 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,528.5 | 1,093.0 | 3.23× faster |
| all | 1,024 elements | 1,248.7 | 386.0 | 3.23× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,661.8 | 512.1 | 3.25× faster |
| Arguments: searchsorted right | 8 elements | 652.7 | 200.8 | 3.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,302.6 | 706.2 | 3.26× faster |
| positive | 1,024 elements | 582.2 | 178.2 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,659.5 | 2,037.5 | 3.27× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,286.0 | 696.0 | 3.28× faster |
| matmul | 1,024 elements | 877.5 | 264.7 | 3.32× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 632.6 | 190.8 | 3.32× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,972.0 | 1,192.0 | 3.33× faster |
| Arguments: index tuple | 512 × 3, float64 | 938.8 | 281.1 | 3.34× faster |
| matmul | 3 elements | 440.9 | 132.0 | 3.34× faster |
| nanmax | 1,024 elements, finite/NaN | 1,670.2 | 499.3 | 3.35× faster |
| inner | 1,024 elements | 746.1 | 222.9 | 3.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,098.8 | 626.6 | 3.35× faster |
| Arguments: index tuple | 8 × 3, float64 | 943.7 | 281.1 | 3.36× faster |
| fliplr | 1,024 elements | 265.9 | 78.9 | 3.37× faster |
| fliplr | 3 elements | 266.4 | 78.9 | 3.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,049.0 | 606.7 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,714.5 | 1,690.0 | 3.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,184.5 | 645.5 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,031.5 | 895.0 | 3.39× faster |
| cumprod | 1,024 elements | 3,749.0 | 1,105.9 | 3.39× faster |
| round | 1,024 elements | 819.9 | 241.8 | 3.39× faster |
| Output reuse: clip | 8 × 3, float64 | 1,430.9 | 421.7 | 3.39× faster |
| Array method: any | 1,024 elements | 800.2 | 235.8 | 3.39× faster |
| reshape | 3 elements | 489.8 | 144.0 | 3.40× faster |
| transpose | 1 × 3 | 296.5 | 87.0 | 3.41× faster |
| Arguments: ones like shape | 8 × 3, float64 | 788.2 | 231.0 | 3.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,074.9 | 1,193.0 | 3.42× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,178.3 | 636.6 | 3.42× faster |
| distance | 1,024 elements | 1,614.4 | 470.8 | 3.43× faster |
| Arguments: full like shape | 8 × 3, float64 | 793.2 | 230.9 | 3.44× faster |
| Output reuse: stack | 8 × 3, float64 | 1,727.1 | 502.0 | 3.44× faster |
| moveaxis | 1 × 3 | 1,802.7 | 521.8 | 3.45× faster |
| 2D vector addition | indexed row, tuple as left operand | 457.6 | 132.2 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,907.5 | 1,988.0 | 3.47× faster |
| Output reuse: std | 512 × 3, float64 | 17,034.8 | 4,895.0 | 3.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,835.1 | 527.2 | 3.48× faster |
| Array method: sum | 3 elements | 352.6 | 100.9 | 3.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,171.0 | 1,192.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,170.0 | 1,191.0 | 3.50× faster |
| trace | 1 × 3 | 701.6 | 199.9 | 3.51× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 473.3 | 133.9 | 3.53× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,876.0 | 1,093.5 | 3.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,325.7 | 656.0 | 3.55× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 479.6 | 135.0 | 3.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,834.5 | 796.0 | 3.56× faster |
| stack | 3 elements | 1,256.7 | 349.1 | 3.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,575.0 | 993.0 | 3.60× faster |
| flatnonzero | 3 elements | 737.0 | 204.7 | 3.60× faster |
| ones like | 1,024 elements | 839.9 | 232.9 | 3.61× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,103.4 | 582.3 | 3.61× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,879.0 | 794.0 | 3.63× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,879.5 | 794.0 | 3.63× faster |
| frombuffer.offset | 1,024 elements | 399.4 | 110.0 | 3.63× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 473.3 | 129.8 | 3.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,280.0 | 895.0 | 3.66× faster |
| squared length | 1,024 elements | 709.5 | 193.4 | 3.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.9 | 626.2 | 3.67× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,476.1 | 401.6 | 3.68× faster |
| around | 1,024 elements | 849.9 | 231.0 | 3.68× faster |
| operator.matmul | 1,024 elements | 714.6 | 194.2 | 3.68× faster |
| radians | 1,024 elements | 1,014.2 | 274.9 | 3.69× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,488.9 | 943.8 | 3.70× faster |
| diff | 3 elements | 1,261.2 | 341.0 | 3.70× faster |
| Arguments: std dtype | 512 × 3, float64 | 17,028.1 | 4,588.8 | 3.71× faster |
| broadcast arrays | 1,024 elements | 776.7 | 208.5 | 3.73× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,877.4 | 770.2 | 3.74× faster |
| zeros like: dtype=bool | 8 elements | 706.2 | 188.9 | 3.74× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 496.0 | 132.5 | 3.74× faster |
| linspace: retstep=True | 512 samples | 3,093.4 | 825.6 | 3.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,681.0 | 447.6 | 3.76× faster |
| linspace: dtype=int64 | 512 samples | 3,635.5 | 964.8 | 3.77× faster |
| ix  | 1,024 elements | 1,597.9 | 423.3 | 3.77× faster |
| nanmin | 1,024 elements, finite/NaN | 1,893.5 | 501.3 | 3.78× faster |
| ravel multi index | 3 elements | 587.3 | 155.4 | 3.78× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 507.0 | 134.1 | 3.78× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,335.7 | 616.3 | 3.79× faster |
| integer operator.matmul | 3 elements, int64 | 457.4 | 120.3 | 3.80× faster |
| Arguments: std correction | 512 × 3, float64 | 15,953.8 | 4,187.2 | 3.81× faster |
| meshgrid | two 32-element vectors | 7,179.6 | 1,884.0 | 3.81× faster |
| Arguments: index range | 8 × 3, float64 | 1,455.8 | 381.6 | 3.81× faster |
| flatnonzero | 1,024 elements | 2,344.1 | 613.6 | 3.82× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 521.2 | 136.1 | 3.83× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,943.1 | 506.9 | 3.83× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 828.3 | 215.9 | 3.84× faster |
| broadcast shapes | 3 elements | 733.7 | 190.8 | 3.85× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,877.3 | 745.3 | 3.86× faster |
| nonzero | 1,024 elements | 2,037.0 | 527.6 | 3.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,721.7 | 1,998.2 | 3.86× faster |
| Output reuse: radians | 512 × 3, float64 | 1,591.5 | 411.7 | 3.87× faster |
| broadcast shapes | 1,024 elements | 730.8 | 188.4 | 3.88× faster |
| identity | 32 × 32 | 1,166.6 | 300.4 | 3.88× faster |
| broadcast arrays | 3 elements | 811.7 | 209.0 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 520.1 | 133.9 | 3.88× faster |
| Output reuse: amax | 512 × 3, float64 | 7,274.8 | 1,872.7 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 518.1 | 133.1 | 3.89× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,799.6 | 1,225.0 | 3.92× faster |
| vecdot | 3 elements | 368.3 | 93.7 | 3.93× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,605.2 | 407.5 | 3.94× faster |
| zeros like: dtype=float | 8 elements | 706.2 | 179.0 | 3.95× faster |
| rollaxis | 16 × 64 | 474.0 | 120.0 | 3.95× faster |
| zeros like: dtype=int | 8 elements | 825.6 | 208.9 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 893.5 | 225.9 | 3.96× faster |
| where | 3 elements | 475.1 | 119.7 | 3.97× faster |
| Output reuse: sum | 512 × 3, float64 | 5,914.2 | 1,486.1 | 3.98× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,369.5 | 1,093.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,975.0 | 994.0 | 4.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,325.4 | 331.3 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,373.0 | 1,093.0 | 4.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,947.2 | 3,484.3 | 4.00× faster |
| Output reuse: var | 512 × 3, float64 | 14,037.5 | 3,504.4 | 4.01× faster |
| hstack | 1,024 elements | 1,340.6 | 334.0 | 4.01× faster |
| dot | 1,024 elements | 778.1 | 193.4 | 4.02× faster |
| moveaxis | 16 × 64 | 1,829.5 | 453.9 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 528.2 | 130.9 | 4.04× faster |
| 2D vector addition | indexed row, tuple as right operand | 542.7 | 134.4 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 523.4 | 129.5 | 4.04× faster |
| operator.matmul | 3 elements | 378.3 | 93.3 | 4.05× faster |
| isposinf | 1,024 elements | 1,216.8 | 299.9 | 4.06× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,464.9 | 606.3 | 4.07× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,659.8 | 407.5 | 4.07× faster |
| take | 3 elements | 629.4 | 154.0 | 4.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,075.0 | 994.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,075.0 | 994.0 | 4.10× faster |
| 3D vector addition | indexed row, tuple as right operand | 537.6 | 130.9 | 4.11× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.2 | 101.6 | 4.12× faster |
| identity | 2 × 2 | 905.9 | 219.1 | 4.13× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,518.5 | 1,092.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,880.0 | 695.0 | 4.14× faster |
| ix  | 3 elements | 1,646.7 | 396.9 | 4.15× faster |
| Array method: all | 3 elements | 586.2 | 140.9 | 4.16× faster |
| zeros like: dtype=bool | 512 elements | 746.0 | 179.1 | 4.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 433.2 | 104.0 | 4.17× faster |
| 3D vector addition | indexed row, tuple as left operand | 557.3 | 133.5 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 430.7 | 103.0 | 4.18× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,207.2 | 6,738.7 | 4.19× faster |
| integer true divide | 3 elements, int64 | 495.4 | 117.9 | 4.20× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,633.0 | 2,284.0 | 4.22× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 548.1 | 129.9 | 4.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 17,148.5 | 4,046.1 | 4.24× faster |
| integer divide | 3 elements, int64 | 500.4 | 118.0 | 4.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,753.0 | 1,588.5 | 4.25× faster |
| deg2rad | 1,024 elements | 1,091.3 | 256.5 | 4.25× faster |
| unique: return index | 512 elements | 7,354.9 | 1,724.4 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 421.8 | 98.7 | 4.27× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,664.4 | 6,694.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,979.0 | 695.0 | 4.29× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,300.9 | 536.7 | 4.29× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 436.9 | 101.9 | 4.29× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,085.3 | 1,184.8 | 4.29× faster |
| Arguments: var correction | 512 × 3, float64 | 14,121.4 | 3,278.4 | 4.31× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,122.5 | 2,582.0 | 4.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,148.4 | 497.4 | 4.32× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,692.7 | 1,315.3 | 4.33× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 571.9 | 132.1 | 4.33× faster |
| expand dims | 1,024 elements | 1,108.7 | 254.9 | 4.35× faster |
| linspace: dtype=bool | 512 samples | 3,511.2 | 805.7 | 4.36× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,078.2 | 1,621.6 | 4.36× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,799.7 | 1,099.5 | 4.37× faster |
| 3D vector subtraction | existing row, tuple as left operand | 450.6 | 103.2 | 4.37× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.7 | 102.3 | 4.37× faster |
| cumsum | 1,024 elements | 3,585.7 | 820.7 | 4.37× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,150.6 | 1,174.8 | 4.38× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,717.0 | 391.6 | 4.38× faster |
| 2D vector addition | existing row, tuple as left operand | 453.6 | 103.3 | 4.39× faster |
| 3D vector addition | existing row, tuple as right operand | 458.1 | 103.7 | 4.42× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,420.1 | 546.6 | 4.43× faster |
| 2D vector addition | existing row, tuple as right operand | 442.9 | 100.0 | 4.43× faster |
| rollaxis | 1 × 3 | 451.5 | 101.9 | 4.43× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.9 | 99.5 | 4.44× faster |
| frombuffer.offset | 3 elements | 414.7 | 92.8 | 4.47× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,639.5 | 813.3 | 4.47× faster |
| degrees | 1,024 elements | 1,024.1 | 228.2 | 4.49× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,225.4 | 5,620.6 | 4.49× faster |
| interp | 3 elements | 491.7 | 109.5 | 4.49× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,405.8 | 311.3 | 4.52× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,410.8 | 311.3 | 4.53× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 455.5 | 100.4 | 4.54× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,280.1 | 281.1 | 4.55× faster |
| integer operator.true divide | 3 elements, int64 | 545.2 | 119.1 | 4.58× faster |
| 2D vector cross product | pre-existing rows | 340.0 | 74.0 | 4.59× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,345.4 | 291.1 | 4.62× faster |
| rad2deg | 1,024 elements | 1,064.2 | 230.1 | 4.62× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 465.3 | 100.6 | 4.63× faster |
| broadcast to | 1,024 elements | 1,311.5 | 282.2 | 4.65× faster |
| 3D vector subtraction | existing row, tuple as right operand | 465.8 | 100.2 | 4.65× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,310.8 | 496.9 | 4.65× faster |
| zeros like: dtype=float | 512 elements | 925.1 | 198.9 | 4.65× faster |
| full | 3 elements | 419.5 | 89.9 | 4.67× faster |
| inner | 3 elements | 420.4 | 89.9 | 4.68× faster |
| 2D vector subtraction | existing row, tuple as left operand | 485.5 | 103.1 | 4.71× faster |
| split | 3 elements | 3,734.5 | 789.7 | 4.73× faster |
| split | 1,024 elements | 4,396.4 | 927.4 | 4.74× faster |
| 3D vector dot product | pre-existing rows | 351.5 | 74.1 | 4.74× faster |
| dot | 3 elements | 337.6 | 70.5 | 4.79× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,954.8 | 1,034.2 | 4.79× faster |
| expand dims | 3 elements | 1,097.7 | 229.1 | 4.79× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,487.7 | 5,526.2 | 4.79× faster |
| 2D vector dot product | pre-existing rows | 350.4 | 72.9 | 4.81× faster |
| argwhere | 1,024 elements | 2,988.8 | 621.6 | 4.81× faster |
| array split | 1,024 elements | 4,072.2 | 840.8 | 4.84× faster |
| Output reuse: mean | 512 × 3, float64 | 7,289.8 | 1,496.1 | 4.87× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,616.7 | 331.3 | 4.88× faster |
| array split | 3 elements | 3,484.3 | 712.2 | 4.89× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,432.7 | 903.6 | 4.91× faster |
| Array method: mean | 1,024 elements | 1,431.0 | 290.8 | 4.92× faster |
| repeat | 3 elements | 526.1 | 106.7 | 4.93× faster |
| std | 1,024 elements | 5,444.4 | 1,103.9 | 4.93× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,536.1 | 3,348.8 | 4.94× faster |
| meshgrid | two 3-element vectors | 6,600.4 | 1,333.9 | 4.95× faster |
| array | 1,024 elements | 17,751.2 | 3,585.0 | 4.95× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,529.5 | 506.9 | 4.99× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,335.9 | 4,870.1 | 5.00× faster |
| interp.unordered | 3 elements | 478.3 | 94.7 | 5.05× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,261.1 | 447.3 | 5.05× faster |
| mean function: out | 512 × 4 × 3, float64 | 25,811.9 | 5,073.9 | 5.09× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,034.2 | 200.8 | 5.15× faster |
| zeros like: dtype=int | 512 elements | 974.8 | 189.0 | 5.16× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,595.4 | 502.0 | 5.17× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,084.2 | 208.9 | 5.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,275.2 | 4,865.2 | 5.20× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,781.9 | 1,496.1 | 5.20× faster |
| Output reuse: prod | 512 × 3, float64 | 4,408.1 | 843.5 | 5.23× faster |
| Output reuse: isneginf | 8 × 3, float64 | 893.6 | 170.7 | 5.23× faster |
| Output reuse: amax | 8 × 3, float64 | 1,215.0 | 230.9 | 5.26× faster |
| cross | 1,024 × 3 | 15,803.3 | 2,995.9 | 5.27× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,009.1 | 190.8 | 5.29× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 25,623.0 | 4,840.3 | 5.29× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,014.2 | 190.8 | 5.32× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,059.4 | 198.9 | 5.33× faster |
| linspace: endpoint=False | 512 samples | 2,924.4 | 547.1 | 5.35× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,241.0 | 973.9 | 5.38× faster |
| Output reuse: prod | 8 × 3, float64 | 1,139.7 | 210.8 | 5.41× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,802.8 | 516.8 | 5.42× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,034.3 | 190.7 | 5.42× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,662.7 | 4,731.0 | 5.42× faster |
| 2D vector squared length | pre-existing rows | 389.4 | 71.6 | 5.44× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,778.1 | 4,532.2 | 5.47× faster |
| squared length | 3 elements | 367.1 | 66.9 | 5.49× faster |
| sum method: out | 512 × 4 × 3, float64 | 23,630.2 | 4,283.8 | 5.52× faster |
| broadcast to | 3 elements | 1,571.2 | 283.2 | 5.55× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,749.0 | 853.4 | 5.56× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 23,973.1 | 4,283.7 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,686.8 | 301.2 | 5.60× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,686.8 | 301.2 | 5.60× faster |
| diagflat | 32 elements | 2,255.6 | 402.2 | 5.61× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,415.5 | 2,738.2 | 5.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,162.0 | 1,093.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,162.0 | 1,093.0 | 5.64× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,932.9 | 341.4 | 5.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,212.0 | 1,093.0 | 5.68× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,666.6 | 2,911.7 | 5.72× faster |
| Output reuse: all | 8 × 3, float64 | 1,149.7 | 200.8 | 5.73× faster |
| Output reuse: amin | 8 × 3, float64 | 1,215.0 | 210.9 | 5.76× faster |
| full like | 3 elements | 645.7 | 111.9 | 5.77× faster |
| linalg.det | 32 × 32 | 5,780.2 | 1,001.0 | 5.77× faster |
| 3D vector squared length | pre-existing rows | 388.8 | 67.3 | 5.78× faster |
| Output reuse: any | 8 × 3, float64 | 1,164.8 | 200.9 | 5.80× faster |
| determinant | 32 × 32 | 5,818.0 | 1,002.8 | 5.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,361.5 | 1,093.0 | 5.82× faster |
| linspace: dtype=float64 | 8 samples | 2,551.4 | 437.6 | 5.83× faster |
| ones like | 3 elements | 644.3 | 110.5 | 5.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,112.5 | 1,043.5 | 5.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,410.5 | 1,093.0 | 5.87× faster |
| Arguments: index memoryview | 8 × 3, float64 | 943.8 | 160.7 | 5.87× faster |
| Output reuse: amin | 512 × 3, float64 | 7,972.7 | 1,355.5 | 5.88× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,305.2 | 220.9 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,461.0 | 1,093.0 | 5.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,089.9 | 2,203.2 | 5.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,510.0 | 1,093.0 | 5.96× faster |
| Arguments: unique options | 512 elements | 14,874.4 | 2,494.9 | 5.96× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,787.6 | 1,641.2 | 5.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,560.0 | 1,093.5 | 6.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,312.9 | 218.8 | 6.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,359.5 | 391.6 | 6.03× faster |
| Array protocol: contains | 1,024 int64 elements | 1,119.3 | 184.3 | 6.07× faster |
| argsort | 3 elements, non-monotonic | 743.7 | 122.4 | 6.08× faster |
| hstack | 3 elements | 879.4 | 143.0 | 6.15× faster |
| ones | 3 elements | 518.9 | 83.4 | 6.22× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,626.5 | 261.0 | 6.23× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,526.0 | 1,688.0 | 6.24× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,526.0 | 1,688.0 | 6.24× faster |
| unique: return index | 8 elements | 2,365.5 | 377.7 | 6.26× faster |
| Output reuse: sum | 8 × 3, float64 | 1,385.7 | 220.9 | 6.27× faster |
| Array method: mean | 3 elements | 1,295.2 | 206.1 | 6.28× faster |
| argmin | 3 elements | 720.8 | 113.8 | 6.33× faster |
| ravel multi index | 1,024 elements | 3,826.8 | 603.1 | 6.35× faster |
| sum | 1,024 elements | 1,063.1 | 166.7 | 6.38× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,174.8 | 180.7 | 6.50× faster |
| nansum | 1,024 elements, finite/NaN | 3,801.0 | 580.2 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,913.5 | 895.0 | 6.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,727.9 | 1,472.1 | 6.61× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,727.9 | 1,462.2 | 6.65× faster |
| isclose | 1,024 elements | 9,427.6 | 1,415.7 | 6.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,964.0 | 895.0 | 6.66× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,897.5 | 281.1 | 6.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,057.0 | 894.0 | 6.78× faster |
| zeros like | 1,024 elements | 861.0 | 126.9 | 6.78× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,303.0 | 188.9 | 6.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,261.5 | 895.0 | 7.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,261.5 | 895.0 | 7.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,984.4 | 283.4 | 7.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,561.0 | 794.0 | 7.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,561.0 | 794.0 | 7.00× faster |
| 3D vector addition | existing row, tuple as left operand | 716.5 | 102.2 | 7.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,311.5 | 895.0 | 7.05× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,306.0 | 894.0 | 7.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,361.0 | 895.0 | 7.11× faster |
| linspace: retstep=True | 8 samples | 2,337.5 | 328.3 | 7.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,665.5 | 795.0 | 7.13× faster |
| linspace | 1,024 elements | 2,956.6 | 414.1 | 7.14× faster |
| isneginf | 3 elements | 670.6 | 93.7 | 7.16× faster |
| linspace: dtype=bool | 8 samples | 3,133.2 | 437.7 | 7.16× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,660.9 | 371.5 | 7.16× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,656.8 | 231.0 | 7.17× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,965.9 | 1,666.1 | 7.18× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,954.4 | 823.3 | 7.23× faster |
| linspace: endpoint=False | 8 samples | 2,158.5 | 298.4 | 7.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,765.0 | 795.5 | 7.25× faster |
| fabs | 1,024 elements | 1,756.8 | 242.0 | 7.26× faster |
| round | 3 elements | 648.9 | 89.1 | 7.28× faster |
| tile | 1,024 elements | 1,851.9 | 254.0 | 7.29× faster |
| outer | 3 elements | 1,007.3 | 137.3 | 7.34× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,118.2 | 1,104.5 | 7.35× faster |
| diagflat | 3 elements | 2,114.0 | 285.5 | 7.40× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,862.6 | 251.0 | 7.42× faster |
| around | 3 elements | 695.9 | 93.3 | 7.46× faster |
| linspace: dtype=int64 | 8 samples | 3,202.8 | 427.7 | 7.49× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,656.8 | 220.9 | 7.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,964.0 | 795.0 | 7.50× faster |
| zeros like | 3 elements | 648.4 | 85.6 | 7.57× faster |
| allclose | 1,024 elements | 10,805.5 | 1,376.0 | 7.85× faster |
| interp.unordered | 1,024 elements | 37,905.9 | 4,812.1 | 7.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,361.0 | 795.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,156.0 | 894.0 | 8.00× faster |
| Output reuse: any | 512 × 3, float64 | 4,302.6 | 537.1 | 8.01× faster |
| squared distance | 3 elements | 569.6 | 70.2 | 8.11× faster |
| cumsum | 3 elements | 853.8 | 105.2 | 8.12× faster |
| searchsorted | 3 elements | 660.5 | 81.3 | 8.12× faster |
| ptp | 3 elements | 1,103.9 | 135.4 | 8.15× faster |
| 2D vector squared distance | pre-existing rows | 610.5 | 74.6 | 8.18× faster |
| any | 3 elements | 1,034.5 | 126.3 | 8.19× faster |
| 3D vector squared distance | pre-existing rows | 611.2 | 74.0 | 8.26× faster |
| amax | 3 elements | 868.6 | 104.6 | 8.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,420.7 | 170.7 | 8.32× faster |
| prod | 3 elements | 876.2 | 105.2 | 8.33× faster |
| amin | 3 elements | 877.8 | 103.2 | 8.51× faster |
| cumprod | 3 elements | 905.8 | 105.2 | 8.61× faster |
| Output reuse: all | 512 × 3, float64 | 4,337.8 | 502.1 | 8.64× faster |
| indices | 2 × 2 | 1,575.0 | 181.3 | 8.69× faster |
| sum | 3 elements | 911.7 | 103.7 | 8.79× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,862.4 | 210.8 | 8.83× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,606.4 | 179.0 | 8.97× faster |
| 3D vector length (norm) | pre-existing rows | 737.1 | 80.7 | 9.13× faster |
| 3D vector distance | pre-existing rows | 970.3 | 105.7 | 9.18× faster |
| Arguments: interp period | 8 elements | 5,818.2 | 632.5 | 9.20× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,113.1 | 1,749.1 | 9.21× faster |
| linalg.norm | 3 elements | 707.7 | 76.6 | 9.24× faster |
| 2D vector length (norm) | pre-existing rows | 738.9 | 79.9 | 9.25× faster |
| mean | 1,024 elements | 1,621.9 | 174.6 | 9.29× faster |
| clip | 3 elements | 1,254.8 | 134.9 | 9.30× faster |
| any | 1,024 elements | 1,173.7 | 124.8 | 9.40× faster |
| random.uniform | 3 elements | 1,300.5 | 137.7 | 9.44× faster |
| isposinf | 3 elements | 893.9 | 93.3 | 9.58× faster |
| interp.periodic | 3 elements | 5,078.0 | 527.6 | 9.62× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,312.7 | 238.7 | 9.69× faster |
| roll | 1,024 elements | 3,686.7 | 380.2 | 9.70× faster |
| 2D vector distance | pre-existing rows | 1,030.2 | 105.8 | 9.74× faster |
| distance | 3 elements | 979.2 | 99.3 | 9.86× faster |
| all | 3 elements | 1,080.5 | 106.9 | 10.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,007.1 | 790.8 | 10.13× faster |
| nansum | 3 elements, finite/NaN | 1,911.2 | 187.0 | 10.22× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,850.1 | 179.1 | 10.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,370.8 | 1,480.3 | 10.38× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,359.7 | 220.9 | 10.68× faster |
| argmax | 3 elements | 1,245.9 | 114.3 | 10.90× faster |
| Output reuse: mean | 8 × 3, float64 | 2,409.9 | 221.0 | 10.90× faster |
| random.randint | 3 elements | 2,421.0 | 203.6 | 11.89× faster |
| mean | 3 elements | 1,484.1 | 122.4 | 12.12× faster |
| unique: axis=0, return counts | 512 × 2 | 115,754.7 | 9,270.3 | 12.49× faster |
| Output reuse: var | 8 × 3, float64 | 4,548.7 | 361.5 | 12.58× faster |
| determinant | 3 × 3 | 1,406.1 | 111.0 | 12.67× faster |
| 3D vector normalization | pre-existing rows | 1,165.3 | 91.0 | 12.81× faster |
| 2D vector normalization | pre-existing rows | 1,160.6 | 90.2 | 12.87× faster |
| linalg.det | 3 × 3 | 1,430.3 | 111.0 | 12.89× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,191.5 | 557.0 | 12.91× faster |
| linspace | 3 elements | 2,317.9 | 177.3 | 13.07× faster |
| Output reuse: std | 8 × 3, float64 | 5,206.3 | 391.6 | 13.29× faster |
| argwhere | 3 elements | 1,420.1 | 106.4 | 13.35× faster |
| unique: return counts | 8 elements | 4,393.1 | 328.0 | 13.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,726.0 | 1,291.0 | 13.73× faster |
| normalize | 3 elements | 1,121.8 | 81.0 | 13.85× faster |
| tile | 3 elements | 1,567.8 | 107.6 | 14.57× faster |
| Arguments: unique equal nan | 8 elements | 4,839.3 | 331.3 | 14.61× faster |
| nanmax | 3 elements, finite/NaN | 1,491.3 | 101.9 | 14.63× faster |
| Array protocol: contains | 3 int64 elements | 933.0 | 63.4 | 14.72× faster |
| nanmin | 3 elements, finite/NaN | 1,559.7 | 103.8 | 15.03× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 143,764.7 | 9,509.1 | 15.12× faster |
| unique: axis=0, return index | 512 × 2 | 136,421.3 | 8,922.2 | 15.29× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,752.5 | 506.9 | 15.29× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,954.8 | 321.3 | 15.42× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,476.9 | 341.4 | 16.04× faster |
| Arguments: unique options | 8 elements | 7,976.8 | 481.9 | 16.55× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 184,652.8 | 10,958.8 | 16.85× faster |
| Arguments: var correction | 8 × 3, float64 | 5,205.8 | 301.2 | 17.28× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,421.7 | 311.3 | 17.42× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,256.0 | 301.2 | 17.45× faster |
| Arguments: std correction | 8 × 3, float64 | 5,652.6 | 321.2 | 17.60× faster |
| roll | 3 elements | 4,820.2 | 240.1 | 20.08× faster |
| unique | 3 elements | 4,292.0 | 189.0 | 22.71× faster |
| std | 3 elements | 4,677.2 | 197.5 | 23.68× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,458.7 | 552.2 | 33.43× faster |
| unique: axis=0, return index | 8 × 2 | 14,849.1 | 427.3 | 34.75× faster |
| isclose | 3 elements | 7,709.5 | 215.2 | 35.82× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,624.8 | 547.1 | 35.87× faster |
| unique: axis=0, return counts | 8 × 2 | 15,347.8 | 427.7 | 35.88× faster |
| allclose | 3 elements | 8,914.8 | 134.9 | 66.08× faster |
| 3D vector cross product | pre-existing rows | 10,974.8 | 93.5 | 117.38× faster |
| cross | 3 elements | 10,532.4 | 89.1 | 118.21× faster |
| Array protocol: repr | 3 int64 elements | 12,514.9 | 99.4 | 125.90× faster |
| coplanar | 4 points | 12,121.7 | 51.5 | 235.37× faster |
| coplanar | 1,024 points | 630,862.9 | 1,217.2 | 518.29× faster |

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

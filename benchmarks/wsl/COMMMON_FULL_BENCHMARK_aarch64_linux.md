# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 17:38 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1950/1997**
Median nvarray vs NumPy: **2.00× faster** · Average nvarray vs NumPy: **3.40× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| logical xor **NumPy wins** | 1,024 elements | 844.3 | 3,034.2 | 3.59× slower |
| Array method: min **NumPy wins** | 1,024 elements | 468.3 | 821.4 | 1.75× slower |
| Array method: max **NumPy wins** | 1,024 elements | 460.9 | 790.8 | 1.72× slower |
| Array method: reshape **NumPy wins** | 3 elements | 163.7 | 271.7 | 1.66× slower |
| divide **NumPy wins** | 1,024 elements | 445.6 | 616.0 | 1.38× slower |
| true divide **NumPy wins** | 1,024 elements | 448.1 | 613.7 | 1.37× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,337.9 | 1,699.7 | 1.27× slower |
| ptp **NumPy wins** | 1,024 elements | 1,530.1 | 1,913.7 | 1.25× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,087.7 | 1,342.4 | 1.23× slower |
| fmin.different **NumPy wins** | 1,024 elements | 433.1 | 515.7 | 1.19× slower |
| fmax **NumPy wins** | 1,024 elements | 445.1 | 521.2 | 1.17× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 750.0 | 871.2 | 1.16× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,037.0 | 21,998.0 | 1.16× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 11,211.0 | 12,903.0 | 1.15× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,883.9 | 10,153.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,042.0 | 10,153.0 | 1.12× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.1 | 57.2 | 1.12× slower |
| matrix norm: ord=None, axis=(2,0) **NumPy wins** | 2 × 3 × 3, float64 | 1,766.2 | 1,972.4 | 1.12× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,095.0 | 10,153.0 | 1.12× slower |
| fmin **NumPy wins** | 1,024 elements | 462.6 | 512.2 | 1.11× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,455.5 | 20,306.0 | 1.10× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,956.0 | 14,172.0 | 1.09× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 696.0 | 751.0 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 59.6 | 64.1 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,672.0 | 9,307.0 | 1.07× slower |
| maximum **NumPy wins** | 1,024 elements | 429.9 | 456.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 8,831.5 | 9,201.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 60.1 | 62.6 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 61.1 | 63.6 | 1.04× slower |
| minimum **NumPy wins** | 1,024 elements | 426.5 | 443.7 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.6 | 61.6 | 1.03× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 740.0 | 751.1 | 1.02× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 410.6 | 415.6 | 1.01× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,893.0 | 10,998.5 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,254.0 | 9,307.0 | 1.01× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,057.5 | 1,058.0 | 1.00× slower |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 2,600.0 | same speed |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,800.0 | same speed |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 1,100.0 | same speed |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.0 | 1,269.0 | same speed |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,375.0 | 1,375.0 | same speed |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,729.0 | 20,729.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,057.0 | 1,057.0 | same speed |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,163.0 | 1,163.0 | same speed |
| Output reuse: abs | 512 × 3, float64 | 430.6 | 430.6 | same speed |
| Output reuse: floor | 512 × 3, float64 | 430.6 | 430.6 | same speed |
| Array method: tolist.rows.int | 3 × 3 int64 | 125.2 | 125.2 | same speed |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,269.0 | 12,268.5 | 1.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 741.0 | 740.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 56.6 | 56.5 | 1.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 13,008.0 | 12,955.5 | 1.00× faster |
| Array method: tolist | 3 elements | 129.1 | 128.5 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,344.0 | 17,239.0 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,682.0 | 10,576.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,811.0 | 15,652.0 | 1.01× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,165.0 | 7,089.9 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,557.0 | 17,344.5 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,287.5 | 15,970.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,610.7 | 7,460.4 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,563.4 | 9,353.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,238.8 | 6,098.5 | 1.02× faster |
| arctan | 1,024 elements | 3,080.8 | 3,007.7 | 1.02× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,997.0 | 4,856.8 | 1.03× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,074.1 | 9,788.8 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 214.8 | 208.7 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 249.2 | 242.0 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,047.0 | 9,730.0 | 1.03× faster |
| log1p | 1,024 elements | 4,828.3 | 4,675.1 | 1.03× faster |
| expm1 | 1,024 elements | 3,713.7 | 3,591.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,469.0 | 6,253.8 | 1.03× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,900.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,268.0 | 11,845.0 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,672.5 | 8,355.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,797.0 | 12,268.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 83,088.4 | 79,630.5 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 4,300.0 | 1.05× faster |
| arccos | 1,024 elements | 4,366.2 | 4,149.4 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,691.0 | 12,057.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,061.5 | 12,374.0 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,065.5 | 10,444.7 | 1.06× faster |
| arcsin | 1,024 elements | 4,047.7 | 3,818.8 | 1.06× faster |
| cos | 1,024 elements | 4,382.8 | 4,134.2 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,903.0 | 12,163.0 | 1.06× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,691.0 | 11,951.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,930.3 | 15,934.9 | 1.06× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,889.0 | 9,307.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,333.6 | 65,041.1 | 1.07× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,412.0 | 19,142.5 | 1.07× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,692.0 | 1,586.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.2 | 1.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,884.0 | 8,302.5 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.1 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,744.5 | 11,898.5 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,800.0 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 2,800.0 | 1.07× faster |
| sin | 1,024 elements | 3,922.5 | 3,646.3 | 1.08× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 35,499.5 | 32,899.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 98.8 | 91.2 | 1.08× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,375.0 | 1,269.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,725.5 | 8,038.0 | 1.09× faster |
| sin out | 512 elements | 2,400.8 | 2,210.4 | 1.09× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,269.0 | 1,164.0 | 1.09× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.0 | 1,163.0 | 1.09× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.0 | 1,163.0 | 1.09× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,270.0 | 1,163.5 | 1.09× faster |
| arctan2 | 1,024 elements | 7,759.0 | 7,078.8 | 1.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,163.0 | 1,058.0 | 1.10× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,163.0 | 1,058.0 | 1.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,722.9 | 5,202.3 | 1.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,163.0 | 1,057.0 | 1.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,163.0 | 1,057.0 | 1.10× faster |
| tan | 1,024 elements | 4,437.2 | 4,027.7 | 1.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.7 | 450.6 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,058.0 | 952.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,625.5 | 62,437.5 | 1.12× faster |
| sinh | 1,024 elements | 5,954.8 | 5,317.4 | 1.12× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.6 | 410.6 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 952.0 | 846.5 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 952.0 | 846.5 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 952.0 | 846.0 | 1.13× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 952.0 | 846.0 | 1.13× faster |
| bincount | 1,024 elements | 1,064.5 | 945.8 | 1.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,822.6 | 1,612.3 | 1.13× faster |
| Output reuse: power | 512 × 3, float64 | 9,878.8 | 8,712.2 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,903.9 | 48,140.4 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.2 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,749.5 | 2,400.0 | 1.15× faster |
| Output reuse: tan | 512 × 3, float64 | 5,848.2 | 5,102.1 | 1.15× faster |
| arcsinh | 1,024 elements | 6,496.6 | 5,665.9 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 2,700.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,700.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,350.0 | 1.15× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.5 | 1,058.0 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| interp | 1,024 elements | 3,173.4 | 2,743.3 | 1.16× faster |
| pow | 1,024 elements | 6,643.0 | 5,742.1 | 1.16× faster |
| Array method: transpose | 3 elements | 181.3 | 156.7 | 1.16× faster |
| Arguments: bincount weights | 512 elements | 840.0 | 726.0 | 1.16× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,164.0 | 1,004.5 | 1.16× faster |
| power | 1,024 elements | 6,646.6 | 5,716.6 | 1.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 1,200.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| in-place power | 3 elements | 700.0 | 600.0 | 1.17× faster |
| bitwise and | 1,024 elements | 463.5 | 395.5 | 1.17× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,427.5 | 1,216.5 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,299.5 | 1.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 850.0 | 1.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 850.0 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,173.0 | 2,696.5 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 2,800.0 | 1.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 8,566.0 | 1.18× faster |
| Output reuse: divmod | 8 × 3, float64 | 721.0 | 610.9 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,375.0 | 1,164.0 | 1.18× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,375.0 | 1,163.0 | 1.18× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,167.5 | 11,105.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,400.0 | 1.19× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 12,057.0 | 10,153.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 186.8 | 157.2 | 1.19× faster |
| sqrt | 1,024 elements | 573.3 | 480.3 | 1.19× faster |
| log10 | 1,024 elements | 5,221.8 | 4,372.1 | 1.19× faster |
| sqrt out | 512 elements | 454.8 | 380.7 | 1.19× faster |
| Output reuse: negative | 512 × 3, float64 | 520.7 | 435.6 | 1.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,269.0 | 1,058.0 | 1.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.0 | 1,058.0 | 1.20× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,269.0 | 1,058.0 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,269.0 | 1,058.0 | 1.20× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,716.4 | 17,261.7 | 1.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,269.0 | 1,057.0 | 1.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,269.0 | 1,057.0 | 1.20× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,317.5 | 4,426.2 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 2,200.0 | 1.20× faster |
| Array method: reshape | 1,024 elements | 163.3 | 135.4 | 1.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,450.0 | 1,200.0 | 1.21× faster |
| where(condition): 1d | 8 elements | 306.7 | 253.8 | 1.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,547.8 | 4,586.5 | 1.21× faster |
| Array method: ravel | 1,024 elements | 106.8 | 88.1 | 1.21× faster |
| Arguments: array copy | 512 × 3, float64 | 170.0 | 140.2 | 1.21× faster |
| Arguments: asarray copy | 512 × 3, float64 | 170.0 | 140.2 | 1.21× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,422.0 | 9,412.0 | 1.21× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,643.0 | 11,211.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,799.5 | 2,300.0 | 1.22× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,942.0 | 8,143.0 | 1.22× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,163.0 | 952.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| in-place power | 1,024 elements | 1,100.0 | 900.0 | 1.22× faster |
| log2 | 1,024 elements | 3,577.5 | 2,926.1 | 1.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,153.0 | 8,302.5 | 1.22× faster |
| Arguments: fromiter count | 512 Python integers | 6,989.9 | 5,713.0 | 1.22× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 870.0 | 711.0 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,413.0 | 1,150.6 | 1.23× faster |
| Output reuse: sin | 512 × 3, float64 | 5,898.2 | 4,801.7 | 1.23× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,692.0 | 1,375.0 | 1.23× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.5 | 300.5 | 1.23× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 879.9 | 711.0 | 1.24× faster |
| Output reuse: log | 512 × 3, float64 | 5,287.4 | 4,271.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 4,200.0 | 1.24× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,375.0 | 1,110.5 | 1.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,750.0 | 2,221.0 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 215.3 | 173.7 | 1.24× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,232.2 | 994.1 | 1.24× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 610.0 | 490.7 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,739.0 | 9,413.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,057.0 | 846.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 1,057.0 | 846.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 2,800.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,400.0 | 1.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,369.5 | 9,095.5 | 1.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,322.5 | 1,057.5 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,587.0 | 1,269.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,058.0 | 846.0 | 1.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,322.0 | 1,057.0 | 1.25× faster |
| amax | 1,024 elements | 1,020.9 | 814.7 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,188.3 | 10,465.0 | 1.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,246.5 | 10,496.8 | 1.26× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 950.0 | 1.26× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,269.5 | 1,004.5 | 1.26× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 949.5 | 1.26× faster |
| log | 1,024 elements | 3,606.0 | 2,844.5 | 1.27× faster |
| zeros | 1,024 elements | 210.8 | 166.1 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,481.0 | 1,164.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,481.0 | 1,164.0 | 1.27× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,160.0 | 2,483.5 | 1.27× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 420.6 | 330.5 | 1.27× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,481.0 | 1,163.0 | 1.27× faster |
| right shift | 1,024 elements | 522.9 | 409.6 | 1.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,150.0 | 900.0 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 500.7 | 390.5 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 951.0 | 741.0 | 1.28× faster |
| Output reuse: exp | 512 × 3, float64 | 4,646.5 | 3,620.1 | 1.28× faster |
| rint | 1,024 elements | 346.0 | 269.4 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 952.0 | 741.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 951.5 | 740.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 952.0 | 740.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 952.0 | 740.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 952.0 | 740.0 | 1.29× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 952.0 | 740.0 | 1.29× faster |
| Arguments: transpose axes | 512 × 3, float64 | 400.0 | 310.4 | 1.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,384.0 | 10,385.7 | 1.29× faster |
| float64 | scalar 1,024 | 107.2 | 83.1 | 1.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 400.6 | 310.5 | 1.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 2,400.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,163.0 | 898.5 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,164.0 | 899.0 | 1.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,164.0 | 898.5 | 1.30× faster |
| Array method: ravel | 3 elements | 113.7 | 87.5 | 1.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,375.0 | 1,058.0 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,375.0 | 1,058.0 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,375.0 | 1,058.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,375.0 | 1,058.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,375.0 | 1,058.0 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,375.0 | 1,058.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,375.0 | 1,058.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,375.0 | 1,058.0 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,375.0 | 1,058.0 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,375.0 | 1,058.0 | 1.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,375.0 | 1,058.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,374.0 | 1,057.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,374.0 | 1,057.0 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 2,115.0 | 1.30× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,374.5 | 1,057.0 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,375.0 | 1,057.0 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,375.0 | 1,057.0 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,375.0 | 1,057.0 | 1.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,023.5 | 3,860.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,300.0 | 1.30× faster |
| Arguments: take clip | 512 × 3, float64 | 1,655.0 | 1,266.8 | 1.31× faster |
| Output reuse: round | 512 × 3, float64 | 981.4 | 751.0 | 1.31× faster |
| Output reuse: log10 | 8 × 3, float64 | 380.5 | 290.5 | 1.31× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 484.1 | 369.3 | 1.31× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.6 | 175.1 | 1.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,331.0 | 2,539.0 | 1.31× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,110.5 | 846.0 | 1.31× faster |
| empty | 1,024 elements | 146.1 | 111.0 | 1.32× faster |
| hypot | 1,024 elements | 4,033.5 | 3,062.3 | 1.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,533.5 | 1,164.0 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 290.4 | 220.3 | 1.32× faster |
| Output reuse: radians | 8 × 3, float64 | 290.5 | 220.3 | 1.32× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.5 | 250.3 | 1.32× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,364.0 | 7,826.0 | 1.32× faster |
| Output reuse: rint | 512 × 3, float64 | 490.7 | 370.5 | 1.32× faster |
| trunc | 1,024 elements | 332.0 | 249.8 | 1.33× faster |
| operator.right shift | 1,024 elements | 578.2 | 434.7 | 1.33× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,249.8 | 5,447.7 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,649.5 | 8,000.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 846.0 | 635.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,269.0 | 952.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,269.0 | 952.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.0 | 952.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,269.0 | 952.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,269.0 | 952.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,269.0 | 952.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,269.0 | 952.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,269.0 | 952.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,269.0 | 952.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 846.5 | 635.0 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.5 | 270.4 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 10,153.0 | 7,615.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,800.0 | 6,600.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,807.0 | 2,855.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,269.5 | 952.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.0 | 951.5 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,269.0 | 951.5 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,269.0 | 951.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,269.0 | 951.0 | 1.33× faster |
| nvarray | 3 elements | 132.1 | 98.9 | 1.34× faster |
| logical and | 1,024 elements | 739.3 | 552.5 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 4,100.0 | 1.34× faster |
| square | 1,024 elements | 329.0 | 244.3 | 1.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 2,300.0 | 1.35× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,427.5 | 1,058.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.7 | 370.5 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 190.0 | 140.2 | 1.36× faster |
| subtract | 1,024 elements | 424.0 | 311.9 | 1.36× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,595.0 | 2,644.0 | 1.36× faster |
| Arguments: empty like shape | 512 × 3, float64 | 340.5 | 250.3 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,364.5 | 7,615.0 | 1.36× faster |
| add | 1,024 elements | 426.3 | 313.1 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 2,350.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,176.1 | 863.5 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,586.0 | 1,164.0 | 1.36× faster |
| arange | 1,024 elements | 535.7 | 393.1 | 1.36× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.6 | 330.5 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,587.0 | 1,164.0 | 1.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,173.0 | 2,327.0 | 1.36× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,375.0 | 1,004.5 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,375.0 | 1,004.5 | 1.37× faster |
| random.rand | 1,024 elements | 3,607.6 | 2,627.7 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,163.0 | 847.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,163.0 | 846.5 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,163.0 | 846.0 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,163.0 | 846.0 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,163.0 | 846.0 | 1.37× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,163.0 | 846.0 | 1.37× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,163.0 | 846.0 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,163.0 | 846.0 | 1.37× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,163.0 | 846.0 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 800.0 | 1.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 800.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 4,000.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 3,200.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,400.0 | 3,200.0 | 1.38× faster |
| in-place floor divide | 3 elements | 1,100.0 | 800.0 | 1.38× faster |
| where(condition): 2d | 8 × 2 | 465.4 | 338.4 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 620.0 | 450.7 | 1.38× faster |
| multiply | 1,024 elements | 398.4 | 289.6 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,164.0 | 846.0 | 1.38× faster |
| Output reuse: invert | 512 × 3, int64 | 510.7 | 370.5 | 1.38× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 455.6 | 330.5 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,067.0 | 2,221.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,485.5 | 1,798.0 | 1.38× faster |
| squeeze | 1 × 3 | 216.8 | 156.7 | 1.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,549.5 | 6,900.0 | 1.38× faster |
| Output reuse: expm1 | 8 × 3, float64 | 360.5 | 260.4 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,300.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 952.0 | 687.5 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 952.0 | 687.5 | 1.38× faster |
| negative | 1,024 elements | 388.6 | 280.4 | 1.39× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| floor | 1,024 elements | 383.7 | 276.1 | 1.39× faster |
| flip | 3 elements | 320.9 | 230.8 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,300.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 2,300.0 | 1.39× faster |
| squared distance | 1,024 elements | 1,223.1 | 878.2 | 1.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,900.0 | 7,100.1 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,900.0 | 7,100.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 2,150.0 | 1.40× faster |
| exp | 1,024 elements | 3,172.4 | 2,272.7 | 1.40× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,480.0 | 1,058.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,480.5 | 1,058.0 | 1.40× faster |
| Output reuse: isnan | 512 × 3, float64 | 490.6 | 350.5 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,481.0 | 1,058.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,481.0 | 1,058.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,481.0 | 1,058.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,481.0 | 1,058.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,481.0 | 1,058.0 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,481.0 | 1,058.0 | 1.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,481.0 | 1,058.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,481.0 | 1,058.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,481.0 | 1,058.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,481.0 | 1,058.0 | 1.40× faster |
| Output reuse: sign | 8 × 3, float64 | 280.4 | 200.3 | 1.40× faster |
| Output reuse: isinf | 8 × 3, float64 | 280.4 | 200.3 | 1.40× faster |
| Output reuse: signbit | 8 × 3, float64 | 280.4 | 200.3 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,480.0 | 1,057.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,480.0 | 1,057.0 | 1.40× faster |
| Output reuse: invert | 8 × 3, int64 | 280.4 | 200.2 | 1.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,480.5 | 1,057.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,480.5 | 1,057.0 | 1.40× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,949.9 | 1,392.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,481.0 | 1,057.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,481.0 | 1,057.0 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,481.0 | 1,057.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,481.0 | 1,057.0 | 1.40× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,465.4 | 5,317.5 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,600.0 | 7,550.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 6,900.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 2,699.5 | 1.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 2,200.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,269.0 | 899.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,269.0 | 899.0 | 1.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,269.0 | 898.5 | 1.41× faster |
| isnan | 1,024 elements | 347.5 | 245.8 | 1.41× faster |
| ceil | 1,024 elements | 388.1 | 274.5 | 1.41× faster |
| Output reuse: log2 | 8 × 3, float64 | 340.5 | 240.3 | 1.42× faster |
| concatenate | 1,024 elements | 657.9 | 464.1 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,250.0 | 1.42× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.5 | 260.4 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,913.0 | 2,750.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,913.0 | 2,749.0 | 1.42× faster |
| zeros | 3 elements | 131.3 | 92.1 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,700.0 | 6,800.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,057.0 | 740.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| in-place mod | 3 elements | 1,000.0 | 700.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,058.0 | 740.5 | 1.43× faster |
| abs | 1,024 elements | 380.1 | 266.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,057.5 | 740.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,058.0 | 740.0 | 1.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 983.6 | 687.5 | 1.43× faster |
| empty | 3 elements | 128.1 | 89.4 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 790.0 | 550.8 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,490.5 | 2,433.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,300.0 | 1.43× faster |
| Output reuse: clip | 512 × 3, float64 | 1,652.3 | 1,151.6 | 1.43× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 250.4 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,216.5 | 846.0 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,433.0 | 1,692.0 | 1.44× faster |
| sin out | 8 elements | 312.0 | 216.8 | 1.44× faster |
| Output reuse: arccos | 8 × 3, float64 | 360.5 | 250.4 | 1.44× faster |
| Output reuse: sin | 8 × 3, float64 | 360.5 | 250.3 | 1.44× faster |
| Output reuse: take | 8 × 3, float64 | 966.4 | 670.9 | 1.44× faster |
| amin | 1,024 elements | 992.0 | 688.6 | 1.44× faster |
| fromiter | 1,024 elements | 13,385.8 | 9,284.0 | 1.44× faster |
| absolute | 1,024 elements | 385.7 | 267.5 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 520.0 | 360.6 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,374.0 | 952.0 | 1.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,375.0 | 952.0 | 1.44× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,375.0 | 952.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,375.0 | 952.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,375.0 | 952.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,375.0 | 952.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,375.0 | 952.0 | 1.44× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,822.3 | 1,951.6 | 1.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,440.2 | 18,243.8 | 1.45× faster |
| Output reuse: maximum | 512 × 3, float64 | 871.2 | 600.9 | 1.45× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,692.0 | 1,164.0 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,384.5 | 2,327.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,692.0 | 1,163.0 | 1.45× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 240.4 | 1.46× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.9 | 460.7 | 1.46× faster |
| Output reuse: add | 512 × 3, float64 | 671.0 | 460.7 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 350.5 | 240.4 | 1.46× faster |
| Output reuse: tan | 8 × 3, float64 | 350.5 | 240.4 | 1.46× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 701.0 | 480.6 | 1.46× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 460.6 | 315.5 | 1.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 2,600.0 | 1.46× faster |
| integer greater equal | 1,024 elements, int64 | 354.3 | 242.4 | 1.46× faster |
| integer greater | 1,024 elements, int64 | 386.1 | 263.9 | 1.46× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,694.0 | 18,233.1 | 1.46× faster |
| random.seed | seed value | 1,191.7 | 812.6 | 1.47× faster |
| integer remainder | 1,024 elements, int64 | 1,463.4 | 996.7 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,485.5 | 1,692.0 | 1.47× faster |
| nvarray | 1,024 elements | 201.4 | 137.1 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,644.0 | 1,798.0 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,644.0 | 1,798.0 | 1.47× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,075.0 | 731.0 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,599.5 | 7,200.0 | 1.47× faster |
| Output reuse: equal | 512 × 3, float64 | 530.8 | 360.5 | 1.47× faster |
| atleast 1d | 1,024 elements | 205.8 | 139.7 | 1.47× faster |
| Arguments: empty like shape | 8 × 3, float64 | 310.0 | 210.3 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 280.4 | 190.2 | 1.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,481.0 | 1,004.5 | 1.47× faster |
| integer equal | 1,024 elements, int64 | 383.3 | 259.4 | 1.48× faster |
| Output reuse: log | 8 × 3, float64 | 340.5 | 230.4 | 1.48× faster |
| atleast 1d | 3 elements | 207.3 | 139.7 | 1.48× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 701.0 | 470.7 | 1.49× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,350.0 | 1.49× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,132.9 | 18,212.0 | 1.49× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 500.0 | 335.4 | 1.49× faster |
| float64 | scalar 3 | 126.2 | 84.6 | 1.49× faster |
| less equal | 1,024 elements | 392.7 | 262.9 | 1.49× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,212.2 | 18,201.4 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,269.0 | 847.0 | 1.50× faster |
| mod | 3 elements | 243.2 | 162.3 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,586.0 | 1,058.0 | 1.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,949.9 | 1,967.8 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 952.0 | 635.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,427.5 | 952.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,586.5 | 1,058.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,221.0 | 1,481.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,538.5 | 1,692.5 | 1.50× faster |
| Output reuse: vecdot | 8 × 3, float64 | 510.7 | 340.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 800.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 800.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 800.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 900.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,269.0 | 846.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,269.0 | 846.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,269.0 | 846.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,269.0 | 846.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,538.0 | 1,692.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,269.0 | 846.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,200.0 | 800.0 | 1.50× faster |
| in-place bitwise or | 3 elements | 900.0 | 600.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 900.0 | 600.0 | 1.50× faster |
| in-place right shift | 3 elements | 900.0 | 600.0 | 1.50× faster |
| Output reuse: less equal | 512 × 3, float64 | 540.8 | 360.5 | 1.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 706.0 | 470.6 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.5 | 846.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,587.0 | 1,057.5 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,587.0 | 1,057.5 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,587.0 | 1,057.0 | 1.50× faster |
| multiply | 3 elements | 206.5 | 137.3 | 1.50× faster |
| flip | 1,024 elements | 296.9 | 197.3 | 1.50× faster |
| count nonzero | 1,024 elements | 467.7 | 310.4 | 1.51× faster |
| less | 1,024 elements | 389.8 | 258.3 | 1.51× faster |
| Output reuse: right shift | 512 × 3, int64 | 711.0 | 470.7 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,922.0 | 3,913.0 | 1.51× faster |
| Output reuse: logical not | 512 × 3, float64 | 971.4 | 640.9 | 1.52× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,970.0 | 3,279.0 | 1.52× faster |
| Output reuse: fmax | 512 × 3, float64 | 881.2 | 580.8 | 1.52× faster |
| integer divmod | 1,024 elements, int64 | 1,749.1 | 1,152.6 | 1.52× faster |
| integer mod | 1,024 elements, int64 | 1,553.0 | 1,022.6 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,950.0 | 2,600.0 | 1.52× faster |
| isinf | 1,024 elements | 353.0 | 232.3 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,650.0 | 2,400.0 | 1.52× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,310.0 | 861.2 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 2,300.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 2,300.0 | 1.52× faster |
| operator.floordiv | 1,024 elements | 1,227.9 | 806.7 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,170.0 | 4,706.6 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,869.6 | 4,506.3 | 1.52× faster |
| Output reuse: fabs | 8 × 3, float64 | 290.4 | 190.3 | 1.53× faster |
| divmod | 1,024 elements | 4,964.5 | 3,253.1 | 1.53× faster |
| power | 3 elements | 248.2 | 162.6 | 1.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,067.0 | 2,009.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,798.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,798.0 | 1.53× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,375.0 | 898.5 | 1.53× faster |
| degrees | 3 elements | 195.0 | 127.2 | 1.53× faster |
| Output reuse: right shift | 8 × 3, int64 | 460.6 | 300.4 | 1.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,432.0 | 1,586.0 | 1.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,433.0 | 1,586.0 | 1.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,433.0 | 1,586.0 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 374.4 | 244.0 | 1.53× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,026.6 | 18,264.9 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 2,150.0 | 1.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,900.0 | 7,100.0 | 1.54× faster |
| array | 3 elements | 212.2 | 138.2 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,547.5 | 2,961.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,548.0 | 2,961.0 | 1.54× faster |
| Array method: copy | 1,024 elements | 320.6 | 208.7 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,600.0 | 1.54× faster |
| unique | 1,024 elements | 8,578.0 | 5,572.5 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,071.5 | 2,644.0 | 1.54× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,798.0 | 1,164.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,349.5 | 6,700.0 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,798.0 | 1,163.5 | 1.55× faster |
| Output reuse: exp | 8 × 3, float64 | 340.5 | 220.3 | 1.55× faster |
| Output reuse: logical not | 8 × 3, float64 | 340.5 | 220.3 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,798.0 | 1,163.0 | 1.55× faster |
| integer negative | 1,024 elements, int64 | 348.5 | 225.4 | 1.55× faster |
| radians | 3 elements | 221.0 | 142.8 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,437.5 | 2,221.0 | 1.55× faster |
| isfinite | 1,024 elements | 356.5 | 230.3 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,658.8 | 1,717.4 | 1.55× faster |
| Output reuse: power | 8 × 3, float64 | 550.8 | 355.5 | 1.55× faster |
| deg2rad | 3 elements | 221.6 | 143.0 | 1.55× faster |
| pow | 3 elements | 250.9 | 161.9 | 1.55× faster |
| integer floor divide | 1,024 elements, int64 | 1,115.9 | 719.9 | 1.55× faster |
| iterable | 3 elements | 98.6 | 63.6 | 1.55× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,285.7 | 18,243.7 | 1.55× faster |
| Array method: astype | 1,024 elements | 408.7 | 263.6 | 1.55× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.6 | 290.4 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,000.0 | 5,800.0 | 1.55× faster |
| operator.divmod | 1,024 elements | 1,950.3 | 1,256.2 | 1.55× faster |
| concatenate | 3 elements | 387.5 | 249.3 | 1.55× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,480.0 | 952.0 | 1.55× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,480.0 | 952.0 | 1.55× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,480.5 | 952.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 280.4 | 180.3 | 1.56× faster |
| var | 1,024 elements | 5,307.4 | 3,412.3 | 1.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,961.5 | 1,904.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,481.0 | 952.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,481.0 | 952.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,481.0 | 952.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,481.0 | 952.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,481.0 | 952.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,481.0 | 952.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,481.0 | 952.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,481.0 | 952.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,481.0 | 952.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,481.0 | 952.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,481.0 | 952.0 | 1.56× faster |
| remainder | 3 elements | 241.6 | 155.3 | 1.56× faster |
| Output reuse: left shift | 512 × 3, int64 | 701.0 | 450.6 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,961.0 | 1,903.0 | 1.56× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,480.0 | 951.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 6,099.5 | 1.56× faster |
| vecdot | 1,024 elements | 764.1 | 490.2 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 2,500.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,300.0 | 6,600.0 | 1.56× faster |
| Array method: all | 1,024 elements | 792.6 | 507.7 | 1.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,563.0 | 1,000.8 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,644.0 | 1,692.5 | 1.56× faster |
| Array method: copy | 3 elements | 171.7 | 109.9 | 1.56× faster |
| integer less | 1,024 elements, int64 | 382.8 | 245.0 | 1.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,513.1 | 18,243.7 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,000.0 | 5,750.0 | 1.57× faster |
| Output reuse: remainder | 8 × 3, float64 | 470.6 | 300.4 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 700.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,800.0 | 5,600.0 | 1.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,164.0 | 740.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,500.0 | 5,400.0 | 1.57× faster |
| integer operator.greater equal | 1,024 elements, int64 | 383.3 | 243.1 | 1.58× faster |
| greater equal | 1,024 elements | 391.7 | 248.4 | 1.58× faster |
| equal | 1,024 elements | 389.9 | 247.2 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,950.0 | 6,300.0 | 1.58× faster |
| random.uniform | 1,024 elements | 4,452.2 | 2,815.4 | 1.58× faster |
| Array protocol: iter | 1,024 int64 elements | 24,165.3 | 15,276.6 | 1.58× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,835.7 | 18,222.6 | 1.58× faster |
| in-place bitwise and | 3 elements | 950.0 | 600.0 | 1.58× faster |
| in-place left shift | 3 elements | 950.0 | 600.0 | 1.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,019.0 | 2,538.0 | 1.58× faster |
| floor divide | 1,024 elements | 4,512.9 | 2,846.1 | 1.59× faster |
| Output reuse: sqrt | 8 × 3, float64 | 270.4 | 170.3 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,699.5 | 1,700.0 | 1.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,855.5 | 1,798.0 | 1.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,856.0 | 1,798.0 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,856.0 | 1,798.0 | 1.59× faster |
| Output reuse: sign | 512 × 3, float64 | 986.3 | 620.9 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,500.0 | 5,350.0 | 1.59× faster |
| var | 3 elements | 4,594.9 | 2,886.5 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,986.0 | 3,743.9 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,269.0 | 793.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,999.0 | 2,500.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| around.decimals | 1,024 elements | 2,127.5 | 1,327.9 | 1.60× faster |
| Array method: flatten | 3 elements | 177.3 | 110.5 | 1.60× faster |
| integer operator.negative | 1,024 elements, int64 | 388.1 | 241.7 | 1.61× faster |
| integer operator.greater | 1,024 elements, int64 | 418.5 | 260.4 | 1.61× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,017.9 | 3,743.9 | 1.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,699.5 | 2,300.0 | 1.61× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,533.5 | 952.0 | 1.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,533.5 | 952.0 | 1.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,533.5 | 952.0 | 1.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,644.0 | 1,639.5 | 1.61× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 260.4 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,221.0 | 1,375.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 2,350.0 | 1.62× faster |
| bitwise not | 1,024 elements | 453.7 | 280.5 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 446.4 | 275.9 | 1.62× faster |
| remainder | 1,024 elements | 4,568.8 | 2,823.1 | 1.62× faster |
| rad2deg | 3 elements | 229.2 | 141.6 | 1.62× faster |
| take | 1,024 elements | 1,308.8 | 808.1 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,850.0 | 1.62× faster |
| left shift | 1,024 elements | 490.2 | 302.1 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,374.0 | 846.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,374.5 | 846.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,374.5 | 846.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,374.5 | 846.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,375.0 | 846.0 | 1.63× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,375.0 | 846.0 | 1.63× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,375.0 | 846.0 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,375.0 | 846.0 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,375.0 | 846.0 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,375.0 | 846.0 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,375.0 | 846.0 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,750.0 | 1,692.0 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,750.0 | 1,692.0 | 1.63× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,375.0 | 846.0 | 1.63× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 1,692.0 | 1.63× faster |
| integer operator.less equal | 1,024 elements, int64 | 401.3 | 246.8 | 1.63× faster |
| Output reuse: concatenate | 8 × 3, float64 | 610.9 | 375.5 | 1.63× faster |
| subtract | 3 elements | 236.9 | 145.6 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 3,500.0 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,965.5 | 2,433.0 | 1.63× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.0 | 150.2 | 1.63× faster |
| where(condition): 1d | 512 elements | 1,052.4 | 645.1 | 1.63× faster |
| greater | 1,024 elements | 396.8 | 242.9 | 1.63× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,591.5 | 1,586.0 | 1.63× faster |
| Arguments: take clip | 8 × 3, float64 | 720.0 | 440.6 | 1.63× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| round.decimals | 1,024 elements | 2,123.5 | 1,292.8 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,216.3 | 740.3 | 1.64× faster |
| frombuffer.writable | 3 elements | 188.8 | 114.7 | 1.65× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,700.0 | 6,499.5 | 1.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,961.0 | 1,798.0 | 1.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,961.5 | 1,798.0 | 1.65× faster |
| Output reuse: positive | 8 × 3, float64 | 280.4 | 170.2 | 1.65× faster |
| Output reuse: isnan | 8 × 3, float64 | 280.4 | 170.2 | 1.65× faster |
| integer absolute | 1,024 elements, int64 | 395.4 | 240.0 | 1.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,481.0 | 898.5 | 1.65× faster |
| frombuffer.writable | 1,024 elements | 190.8 | 115.7 | 1.65× faster |
| integer not equal | 1,024 elements, int64 | 397.4 | 240.9 | 1.65× faster |
| integer add | 1,024 elements, int64 | 471.1 | 285.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,600.0 | 5,800.0 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,539.0 | 1,533.5 | 1.66× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 365.0 | 220.3 | 1.66× faster |
| operator.left shift | 1,024 elements | 535.5 | 323.0 | 1.66× faster |
| bincount | 3 elements | 207.8 | 125.2 | 1.66× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,142.2 | 687.4 | 1.66× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 270.4 | 1.66× faster |
| integer operator.add | 1,024 elements, int64 | 466.2 | 280.1 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 2,604.5 | 1,564.7 | 1.66× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,057.0 | 635.0 | 1.66× faster |
| sign | 1,024 elements | 683.7 | 410.5 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,586.0 | 952.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,586.0 | 952.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,644.0 | 1,587.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,173.0 | 1,904.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,230.0 | 2,538.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,173.0 | 1,903.0 | 1.67× faster |
| add | 3 elements | 244.3 | 146.5 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,934.9 | 4,155.8 | 1.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 519.9 | 310.4 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,913.5 | 2,327.0 | 1.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,349.5 | 800.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,855.0 | 1,692.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,855.5 | 1,692.0 | 1.69× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 355.5 | 1.69× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 540.8 | 320.4 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,856.0 | 1,692.0 | 1.69× faster |
| invert | 1,024 elements | 441.3 | 260.9 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,400.0 | 2,600.0 | 1.69× faster |
| sqrt out | 8 elements | 349.0 | 206.2 | 1.69× faster |
| floor divide | 3 elements | 242.5 | 143.2 | 1.69× faster |
| prod | 1,024 elements | 1,876.6 | 1,108.1 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,923.0 | 3,490.0 | 1.70× faster |
| Output reuse: rint | 8 × 3, float64 | 280.4 | 165.2 | 1.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,249.5 | 2,500.0 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,596.0 | 2,115.0 | 1.70× faster |
| not equal | 1,024 elements | 420.5 | 247.1 | 1.70× faster |
| argmax | 1,024 elements | 1,053.5 | 618.4 | 1.70× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 375.6 | 220.3 | 1.70× faster |
| fabs | 3 elements | 197.3 | 115.7 | 1.71× faster |
| logical not | 1,024 elements | 679.6 | 398.3 | 1.71× faster |
| integer multiply | 1,024 elements, int64 | 591.7 | 346.3 | 1.71× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 210.3 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,269.0 | 741.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,269.0 | 740.5 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 700.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,539.0 | 1,481.0 | 1.71× faster |
| ndim | 1,024 elements | 138.2 | 80.6 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,269.0 | 740.0 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 876.2 | 510.7 | 1.72× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,270.0 | 740.0 | 1.72× faster |
| operator.xor | 1,024 elements | 496.3 | 288.9 | 1.72× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 180.3 | 1.72× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,037.1 | 2,929.1 | 1.72× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,302.8 | 9,452.2 | 1.72× faster |
| ndim | 3 elements | 138.2 | 80.1 | 1.73× faster |
| bitwise invert | 1,024 elements | 453.6 | 262.5 | 1.73× faster |
| bitwise or | 1,024 elements | 479.7 | 277.6 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,379.5 | 1,375.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 1,300.0 | 1.73× faster |
| Output reuse: fmin | 512 × 3, float64 | 876.2 | 505.7 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,125.8 | 1,226.8 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,587.0 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,750.0 | 1,587.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,375.0 | 793.5 | 1.73× faster |
| integer operator.multiply | 1,024 elements, int64 | 580.9 | 335.2 | 1.73× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,249.5 | 1.73× faster |
| indices | 32 × 32 | 2,210.6 | 1,274.8 | 1.73× faster |
| integer pow | 1,024 elements, int64 | 1,337.1 | 769.7 | 1.74× faster |
| bitwise xor | 1,024 elements | 482.6 | 277.5 | 1.74× faster |
| copy | 3 elements | 276.4 | 158.7 | 1.74× faster |
| Output reuse: greater | 512 × 3, float64 | 540.8 | 310.5 | 1.74× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.9 | 390.6 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 468.5 | 268.7 | 1.74× faster |
| Output reuse: abs | 8 × 3, float64 | 280.4 | 160.3 | 1.75× faster |
| Output reuse: floor | 8 × 3, float64 | 280.4 | 160.3 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,480.0 | 846.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,481.0 | 846.5 | 1.75× faster |
| Output reuse: negative | 8 × 3, float64 | 280.3 | 160.2 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,591.5 | 1,481.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,961.0 | 1,692.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,961.0 | 1,692.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,701.5 | 2,115.0 | 1.75× faster |
| Output reuse: ceil | 8 × 3, float64 | 280.4 | 160.2 | 1.75× faster |
| fromiter | 3 elements | 410.1 | 234.3 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,702.0 | 2,115.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,999.5 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,481.0 | 846.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,481.0 | 846.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,481.0 | 846.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,481.0 | 846.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,481.0 | 846.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,481.0 | 846.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,481.0 | 846.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,481.0 | 846.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,481.0 | 846.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,481.0 | 846.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,481.0 | 846.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,481.0 | 846.0 | 1.75× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,349.9 | 4,195.8 | 1.75× faster |
| integer operator.less | 1,024 elements, int64 | 401.6 | 228.9 | 1.75× faster |
| Array method: flatten | 1,024 elements | 337.0 | 191.9 | 1.76× faster |
| 2D vector addition | pre-existing rows | 255.9 | 145.5 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 415.8 | 236.2 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,049.5 | 2,300.0 | 1.76× faster |
| log2 | 3 elements | 210.3 | 119.2 | 1.76× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,186.7 | 671.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,433.0 | 1,375.0 | 1.77× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,011.0 | 8,466.8 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 256.5 | 144.6 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| integer operator.equal | 1,024 elements, int64 | 420.6 | 236.9 | 1.78× faster |
| 2D vector subtraction | pre-existing rows | 254.3 | 143.2 | 1.78× faster |
| integer minimum | 1,024 elements, int64 | 419.5 | 236.2 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,692.0 | 952.0 | 1.78× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.9 | 360.5 | 1.78× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 410.6 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 2,300.0 | 1.78× faster |
| trunc | 3 elements | 206.3 | 115.7 | 1.78× faster |
| 2D vector component-wise multiplication | pre-existing rows | 255.9 | 143.5 | 1.78× faster |
| integer operator.invert | 1,024 elements, int64 | 449.3 | 251.4 | 1.79× faster |
| arange | 3 elements | 228.2 | 127.6 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| integer abs | 1,024 elements, int64 | 416.8 | 232.7 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,023.5 | 2,802.5 | 1.79× faster |
| Output reuse: isfinite | 8 × 3, float64 | 305.5 | 170.2 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,399.0 | 6,900.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,855.0 | 1,586.0 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,856.0 | 1,586.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,856.0 | 1,586.0 | 1.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,856.0 | 1,586.0 | 1.80× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 472.4 | 262.3 | 1.80× faster |
| iterable | 1,024 elements | 114.7 | 63.6 | 1.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,549.0 | 7,499.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,399.5 | 5,200.0 | 1.81× faster |
| integer power | 1,024 elements, int64 | 1,259.7 | 695.5 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,067.0 | 1,692.0 | 1.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,533.5 | 846.0 | 1.81× faster |
| argmin | 1,024 elements | 1,054.0 | 581.3 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,900.0 | 2,700.0 | 1.81× faster |
| fmin | 3 elements | 270.9 | 149.2 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.6 | 220.3 | 1.82× faster |
| Output reuse: minimum | 8 × 3, float64 | 410.6 | 225.4 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,279.0 | 1,798.0 | 1.82× faster |
| 3D vector component-wise multiplication | pre-existing rows | 259.1 | 141.9 | 1.83× faster |
| logical xor | 3 elements | 236.5 | 129.4 | 1.83× faster |
| copysign | 3 elements | 261.4 | 142.7 | 1.83× faster |
| in-place floor divide | 1,024 elements | 2,199.5 | 1,200.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,200.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,455.1 | 2,423.5 | 1.84× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.6 | 250.4 | 1.84× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,513.1 | 8,969.6 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,701.0 | 2,010.0 | 1.84× faster |
| frombuffer | 3 elements | 210.3 | 114.2 | 1.84× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,269.0 | 687.5 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,077.0 | 2,750.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,077.0 | 2,750.0 | 1.85× faster |
| copy | 1,024 elements | 408.6 | 221.3 | 1.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,299.5 | 1.85× faster |
| not equal | 3 elements | 216.2 | 117.0 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.4 | 246.2 | 1.85× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,586.5 | 856.7 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,644.0 | 1,427.5 | 1.85× faster |
| 3D vector addition | pre-existing rows | 257.9 | 139.0 | 1.86× faster |
| array split | 1,024 elements | 4,288.5 | 2,311.2 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,375.0 | 741.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,375.0 | 741.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,375.0 | 741.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,375.0 | 741.0 | 1.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,375.0 | 741.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,375.0 | 740.5 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 3,500.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,375.0 | 740.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,375.0 | 740.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,375.0 | 740.0 | 1.86× faster |
| signbit | 1,024 elements | 336.0 | 180.8 | 1.86× faster |
| arcsinh | 3 elements | 256.9 | 138.2 | 1.86× faster |
| squeeze | 1 × 16 × 64 | 202.3 | 108.7 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,855.0 | 1,533.5 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,480.0 | 793.5 | 1.87× faster |
| logical and | 3 elements | 229.3 | 122.9 | 1.87× faster |
| arctan2 | 3 elements | 256.1 | 137.2 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 750.0 | 1.87× faster |
| true divide | 3 elements | 231.3 | 123.9 | 1.87× faster |
| logical or | 3 elements | 237.0 | 126.9 | 1.87× faster |
| mod | 1,024 elements | 4,911.5 | 2,629.0 | 1.87× faster |
| operator.divmod | 3 elements | 574.5 | 307.5 | 1.87× faster |
| divide | 3 elements | 230.4 | 123.2 | 1.87× faster |
| Output reuse: divide | 512 × 3, float64 | 731.0 | 390.6 | 1.87× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,586.0 | 846.5 | 1.87× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,586.0 | 846.0 | 1.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,586.0 | 846.0 | 1.87× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,586.0 | 846.0 | 1.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,586.0 | 846.0 | 1.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,600.0 | 1.88× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,700.0 | 5,700.0 | 1.88× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,384.5 | 1,798.0 | 1.88× faster |
| floor | 3 elements | 206.3 | 109.5 | 1.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,399.5 | 6,049.5 | 1.88× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,676.4 | 15,747.8 | 1.88× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,126.4 | 597.6 | 1.88× faster |
| fmax | 3 elements | 271.9 | 144.2 | 1.89× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,798.0 | 951.5 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 1,000.0 | 1.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,750.0 | 3,550.0 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 685.9 | 360.5 | 1.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,230.0 | 2,221.0 | 1.90× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,102.9 | 1,101.5 | 1.91× faster |
| empty like | 3 elements | 179.7 | 94.1 | 1.91× faster |
| Output reuse: round | 8 × 3, float64 | 660.9 | 345.5 | 1.91× faster |
| rint | 3 elements | 232.8 | 121.7 | 1.91× faster |
| ceil | 3 elements | 208.9 | 109.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 3,700.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,644.0 | 1,375.0 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,349.5 | 1.93× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,121.0 | 581.6 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,855.0 | 1,481.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,855.5 | 1,480.5 | 1.93× faster |
| log10 | 3 elements | 243.3 | 125.7 | 1.94× faster |
| atleast 2d | 3 elements | 385.0 | 198.8 | 1.94× faster |
| Array method: astype | 3 elements | 228.6 | 118.0 | 1.94× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,550.0 | 800.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.0 | 5,000.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,700.0 | 5,000.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,490.0 | 1,798.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,100.0 | 5,200.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| integer operator.absolute | 1,024 elements, int64 | 457.7 | 235.2 | 1.95× faster |
| maximum | 3 elements | 231.4 | 118.9 | 1.95× faster |
| integer power | 3 elements, int64 | 231.1 | 118.7 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 1,289.5 | 661.1 | 1.95× faster |
| log1p | 3 elements | 246.3 | 126.2 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 2,200.0 | 1.95× faster |
| interp.periodic | 1,024 elements | 22,970.7 | 11,751.0 | 1.95× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 323.5 | 165.2 | 1.96× faster |
| arcsin | 3 elements | 240.3 | 122.7 | 1.96× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,580.7 | 15,599.7 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,550.0 | 1,300.0 | 1.96× faster |
| atleast 2d | 1,024 elements | 388.5 | 197.8 | 1.96× faster |
| frombuffer | 1,024 elements | 223.8 | 113.7 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,965.5 | 2,010.0 | 1.97× faster |
| expm1 | 3 elements | 241.8 | 122.2 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 234.5 | 117.9 | 1.99× faster |
| integer abs | 3 elements, int64 | 187.8 | 94.3 | 1.99× faster |
| integer true divide | 1,024 elements, int64 | 1,131.1 | 567.8 | 1.99× faster |
| hypot | 3 elements | 238.8 | 119.7 | 1.99× faster |
| log | 3 elements | 239.8 | 120.2 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 380.0 | 190.2 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,269.0 | 635.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,269.0 | 635.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,481.0 | 741.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,173.0 | 1,587.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,999.5 | 1,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 900.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,692.0 | 846.0 | 2.00× faster |
| Output reuse: equal | 8 × 3, float64 | 400.6 | 200.3 | 2.00× faster |
| diagonal | 32 × 32 | 434.6 | 217.3 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 999.9 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,231.0 | 2,115.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,009.5 | 1,004.5 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,374.5 | 2.00× faster |
| arctan | 3 elements | 205.3 | 102.6 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,138.3 | 568.8 | 2.00× faster |
| minimum | 3 elements | 245.0 | 122.2 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,905.4 | 1,945.8 | 2.01× faster |
| integer less | 3 elements, int64 | 230.4 | 114.7 | 2.01× faster |
| logical or | 1,024 elements | 723.8 | 359.9 | 2.01× faster |
| normalize | 1,024 elements | 1,799.7 | 894.6 | 2.01× faster |
| split | 1,024 elements | 4,729.1 | 2,348.3 | 2.01× faster |
| equal | 3 elements | 236.3 | 117.3 | 2.01× faster |
| sinh | 3 elements | 233.3 | 115.7 | 2.02× faster |
| integer equal | 3 elements, int64 | 229.9 | 114.0 | 2.02× faster |
| integer pow | 3 elements, int64 | 234.2 | 116.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,500.0 | 5,200.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,500.0 | 4,199.0 | 2.02× faster |
| isnan | 3 elements | 205.8 | 101.6 | 2.03× faster |
| signbit | 3 elements | 233.8 | 115.2 | 2.03× faster |
| unique: return counts | 512 elements | 7,096.5 | 3,495.3 | 2.03× faster |
| Output reuse: less | 512 × 3, float64 | 630.9 | 310.5 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,225.5 | 1,586.0 | 2.03× faster |
| bitwise or | 3 elements | 236.0 | 115.9 | 2.04× faster |
| array split | 3 elements | 3,708.2 | 1,821.0 | 2.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.8 | 270.4 | 2.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,802.3 | 15,610.3 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,605.0 | 2,750.0 | 2.04× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 450.7 | 2.04× faster |
| less | 3 elements | 238.0 | 116.5 | 2.04× faster |
| Output reuse: divide | 8 × 3, float64 | 470.6 | 230.3 | 2.04× faster |
| bitwise xor | 3 elements | 234.5 | 114.7 | 2.04× faster |
| greater | 3 elements | 240.3 | 117.4 | 2.05× faster |
| Output reuse: greater | 8 × 3, float64 | 410.5 | 200.3 | 2.05× faster |
| integer greater equal | 3 elements, int64 | 234.1 | 114.2 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 410.6 | 200.3 | 2.05× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.6 | 200.3 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,000.0 | 2.05× faster |
| less equal | 3 elements | 241.3 | 117.7 | 2.05× faster |
| greater equal | 3 elements | 240.7 | 117.4 | 2.05× faster |
| integer divide | 1,024 elements, int64 | 1,144.5 | 558.1 | 2.05× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.6 | 195.3 | 2.05× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,490.0 | 726.0 | 2.05× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 949.5 | 2.05× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,956.5 | 951.5 | 2.06× faster |
| isscalar | 3 elements | 507.7 | 246.8 | 2.06× faster |
| right shift | 3 elements | 241.8 | 117.5 | 2.06× faster |
| Output reuse: take | 512 × 3, float64 | 1,837.6 | 891.2 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 3,100.0 | 2.06× faster |
| integer greater | 3 elements, int64 | 236.4 | 114.5 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,278.0 | 1,587.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,950.0 | 5,300.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| integer remainder | 3 elements, int64 | 235.6 | 113.9 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,067.0 | 1,481.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,067.5 | 1,481.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,357.4 | 15,615.6 | 2.07× faster |
| 2D vector component-wise division | pre-existing rows | 251.4 | 121.3 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,856.0 | 1,375.0 | 2.08× faster |
| integer mod | 3 elements, int64 | 232.8 | 111.9 | 2.08× faster |
| isfinite | 3 elements | 240.8 | 115.7 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,644.0 | 1,269.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,644.0 | 1,269.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,644.0 | 1,269.0 | 2.08× faster |
| size | 3 elements | 171.2 | 82.1 | 2.09× faster |
| cos | 3 elements | 227.4 | 109.0 | 2.09× faster |
| size | 1,024 elements | 169.2 | 81.1 | 2.09× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 650.9 | 2.09× faster |
| exp | 3 elements | 250.3 | 119.7 | 2.09× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,903.7 | 909.5 | 2.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,331.5 | 1,587.0 | 2.10× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 999.9 | 2.10× faster |
| isinf | 3 elements | 242.3 | 115.2 | 2.10× faster |
| empty like | 1,024 elements | 192.8 | 91.6 | 2.10× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.6 | 190.3 | 2.11× faster |
| isscalar | 1,024 elements | 518.2 | 245.8 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,125.0 | 1,956.5 | 2.11× faster |
| integer positive | 3 elements, int64 | 198.7 | 94.2 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,500.0 | 6,400.0 | 2.11× faster |
| integer add | 3 elements, int64 | 244.9 | 116.1 | 2.11× faster |
| tan | 3 elements | 215.5 | 102.1 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| arccos | 3 elements | 228.1 | 108.0 | 2.11× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,787.4 | 846.1 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,100.0 | 6,200.0 | 2.11× faster |
| sin | 3 elements | 215.6 | 101.9 | 2.12× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,161.9 | 548.7 | 2.12× faster |
| integer subtract | 3 elements, int64 | 246.5 | 116.4 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,450.0 | 2,100.0 | 2.12× faster |
| integer maximum | 3 elements, int64 | 225.5 | 106.4 | 2.12× faster |
| integer multiply | 3 elements, int64 | 234.7 | 110.6 | 2.12× faster |
| positive | 3 elements | 215.6 | 101.5 | 2.12× faster |
| fmin.different | 3 elements | 240.8 | 113.2 | 2.13× faster |
| integer operator.greater equal | 3 elements, int64 | 234.9 | 110.4 | 2.13× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 305.4 | 2.13× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,047.1 | 491.8 | 2.13× faster |
| logical not | 3 elements | 229.0 | 107.4 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,250.0 | 6,200.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,279.0 | 1,533.5 | 2.14× faster |
| integer operator.less | 3 elements, int64 | 241.5 | 112.9 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,700.0 | 5,000.0 | 2.14× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,071.5 | 500.7 | 2.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,854.9 | 866.2 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,173.0 | 1,481.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,173.0 | 1,481.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| column stack | 1,024 elements | 1,555.2 | 725.5 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,299.5 | 2,000.0 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,548.0 | 2,115.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,961.0 | 1,375.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,961.5 | 1,375.0 | 2.15× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.0 | 190.2 | 2.16× faster |
| Output reuse: multiply | 8 × 3, float64 | 410.6 | 190.3 | 2.16× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 185.3 | 2.16× faster |
| Output reuse: fmax | 8 × 3, float64 | 410.6 | 190.2 | 2.16× faster |
| bitwise and | 3 elements | 231.4 | 107.1 | 2.16× faster |
| left shift | 3 elements | 254.8 | 117.9 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,499.5 | 4,849.5 | 2.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 900.0 | 2.17× faster |
| bitwise invert | 3 elements | 220.1 | 101.5 | 2.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,150.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,000.0 | 2,299.5 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 261.2 | 120.1 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,914.0 | 1,798.0 | 2.18× faster |
| split | 3 elements | 4,064.7 | 1,866.6 | 2.18× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,289.9 | 1,051.5 | 2.18× faster |
| integer minimum | 3 elements, int64 | 237.0 | 108.8 | 2.18× faster |
| bitwise not | 3 elements | 221.8 | 101.8 | 2.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| operator.floordiv | 3 elements | 263.1 | 120.1 | 2.19× faster |
| integer negative | 3 elements, int64 | 210.2 | 95.8 | 2.19× faster |
| integer absolute | 3 elements, int64 | 200.8 | 91.4 | 2.20× faster |
| integer operator.bitwise and | 3 elements, int64 | 254.3 | 115.6 | 2.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,200.0 | 999.5 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 999.5 | 2.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,802.5 | 1,269.0 | 2.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 950.0 | 2.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 949.5 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,278.0 | 1,481.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,279.0 | 1,481.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,279.0 | 1,481.0 | 2.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| operator.left shift | 3 elements | 264.4 | 119.4 | 2.21× faster |
| sqrt | 3 elements | 203.6 | 91.9 | 2.22× faster |
| abs | 3 elements | 216.0 | 97.3 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,173.0 | 1,427.5 | 2.22× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,152.8 | 518.2 | 2.22× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,410.0 | 1,081.5 | 2.23× faster |
| bool | scalar 3 | 167.7 | 75.1 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,542.5 | 1,586.0 | 2.23× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 850.0 | 2.24× faster |
| integer operator.not equal | 3 elements, int64 | 252.2 | 112.8 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,250.0 | 1,900.0 | 2.24× faster |
| where | 1,024 elements | 1,108.7 | 495.6 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,699.5 | 2,099.5 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 2,499.5 | 2.24× faster |
| 2D vector absolute value | pre-existing rows | 208.7 | 93.1 | 2.24× faster |
| operator.right shift | 3 elements | 269.0 | 119.6 | 2.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,149.5 | 1,400.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,855.0 | 1,269.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,126.6 | 500.7 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,904.0 | 846.0 | 2.25× faster |
| operator.xor | 3 elements | 269.4 | 119.5 | 2.25× faster |
| integer divmod | 3 elements, int64 | 578.8 | 256.6 | 2.26× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,016.4 | 450.6 | 2.26× faster |
| integer operator.greater | 3 elements, int64 | 265.6 | 117.6 | 2.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 393.7 | 174.3 | 2.26× faster |
| integer operator.equal | 3 elements, int64 | 259.8 | 115.0 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 248.0 | 109.7 | 2.26× faster |
| integer not equal | 3 elements, int64 | 243.5 | 107.7 | 2.26× faster |
| 3D vector unary plus | pre-existing rows | 214.9 | 94.9 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 930.0 | 410.5 | 2.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,600.0 | 2.27× faster |
| diagonal | 1 × 3 | 489.2 | 215.3 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| integer operator.power | 3 elements, int64 | 258.5 | 113.6 | 2.28× faster |
| Output reuse: copysign | 8 × 3, float64 | 410.6 | 180.3 | 2.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 900.0 | 2.28× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.6 | 180.2 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 245.2 | 107.5 | 2.28× faster |
| Array method: min | 3 elements | 349.9 | 153.2 | 2.28× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,199.5 | 1,400.0 | 2.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,384.0 | 1,480.5 | 2.29× faster |
| Arguments: index range | 512 × 3, float64 | 14,605.5 | 6,388.9 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,539.0 | 1,110.5 | 2.29× faster |
| Arguments: tobytes order | 512 × 3, float64 | 711.0 | 310.4 | 2.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,400.0 | 2.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,700.0 | 2.30× faster |
| integer operator.bitwise or | 3 elements, int64 | 249.3 | 108.5 | 2.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,887.6 | 821.2 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,299.5 | 1,000.0 | 2.30× faster |
| 3D vector absolute value | pre-existing rows | 211.6 | 92.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 999.5 | 2.30× faster |
| integer less equal | 3 elements, int64 | 241.8 | 104.9 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,300.0 | 4,900.0 | 2.31× faster |
| integer operator.add | 3 elements, int64 | 247.2 | 107.1 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,900.0 | 3,850.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,913.0 | 1,692.0 | 2.31× faster |
| copysign | 1,024 elements | 706.0 | 304.9 | 2.32× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 950.0 | 2.32× faster |
| integer operator.multiply | 3 elements, int64 | 241.8 | 104.1 | 2.32× faster |
| absolute | 3 elements | 226.9 | 97.3 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,799.5 | 1,200.0 | 2.33× faster |
| negative | 3 elements | 224.2 | 95.9 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,900.0 | 3,800.0 | 2.34× faster |
| integer positive | 1,024 elements, int64 | 405.8 | 173.2 | 2.34× faster |
| Output reuse: stack | 8 × 3, float64 | 1,502.2 | 640.9 | 2.34× faster |
| square | 3 elements | 258.4 | 110.2 | 2.34× faster |
| integer operator.positive | 1,024 elements, int64 | 426.2 | 181.5 | 2.35× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,594.9 | 2,804.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 850.0 | 2.35× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,116.0 | 898.5 | 2.36× faster |
| result type | 3 elements | 169.3 | 71.8 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,750.0 | 1,163.0 | 2.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 950.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,350.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,009.0 | 846.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,009.5 | 846.0 | 2.38× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,586.4 | 666.3 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,278.0 | 1,375.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| integer operator.invert | 3 elements, int64 | 226.3 | 94.8 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,548.0 | 1,904.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,600.0 | 3,600.0 | 2.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 2,800.0 | 2.39× faster |
| Array method: max | 3 elements | 362.6 | 151.5 | 2.39× faster |
| integer operator.positive | 3 elements, int64 | 230.7 | 96.2 | 2.40× faster |
| integer operator.subtract | 3 elements, int64 | 258.7 | 107.8 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 999.9 | 2.40× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,349.9 | 560.8 | 2.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 2,700.0 | 2.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.5 | 170.3 | 2.41× faster |
| Output reuse: less | 8 × 3, float64 | 410.6 | 170.2 | 2.41× faster |
| integer operator.absolute | 3 elements, int64 | 229.7 | 94.9 | 2.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 680.0 | 280.4 | 2.43× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,081.5 | 445.6 | 2.43× faster |
| Arguments: interp period | 512 elements | 8,169.8 | 3,364.7 | 2.43× faster |
| Output reuse: clip | 8 × 3, float64 | 1,241.8 | 510.8 | 2.43× faster |
| invert | 3 elements | 222.0 | 91.2 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,125.0 | 1,692.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,062.5 | 846.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 899.9 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| vstack | 1,024 elements | 1,366.4 | 555.8 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,384.0 | 1,375.0 | 2.46× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,405.0 | 570.8 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,449.5 | 1,400.0 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,250.0 | 2.48× faster |
| bool | scalar 1,024 | 189.3 | 76.1 | 2.49× faster |
| shape | 1,024 elements | 157.2 | 63.1 | 2.49× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 280.4 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,701.5 | 1,481.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,999.5 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 550.8 | 220.3 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,116.0 | 846.0 | 2.50× faster |
| diag | 32 elements | 766.6 | 306.4 | 2.50× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,618.1 | 645.1 | 2.51× faster |
| shape | 3 elements | 157.2 | 62.6 | 2.51× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,049.5 | 3,600.0 | 2.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,300.0 | 2,500.0 | 2.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 4,800.0 | 2.52× faster |
| 2D vector unary plus | pre-existing rows | 228.7 | 90.7 | 2.52× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,500.0 | 2.53× faster |
| Arguments: full like shape | 512 × 3, float64 | 991.3 | 390.6 | 2.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,299.5 | 1,300.0 | 2.54× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,399.5 | 3,700.0 | 2.54× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,659.9 | 1,432.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,049.5 | 800.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,168.0 | 846.0 | 2.56× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,001.4 | 390.5 | 2.56× faster |
| unravel index | 3 elements | 509.7 | 198.3 | 2.57× faster |
| Array method: prod | 3 elements | 374.5 | 145.7 | 2.57× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,436.8 | 3,274.6 | 2.58× faster |
| integer operator.negative | 3 elements, int64 | 228.4 | 88.5 | 2.58× faster |
| 3D vector negation | pre-existing rows | 231.6 | 89.7 | 2.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,099.5 | 1,200.0 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,099.5 | 1,200.0 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,653.0 | 1,798.0 | 2.59× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,326.7 | 899.0 | 2.59× faster |
| Output reuse: positive | 512 × 3, float64 | 856.2 | 330.4 | 2.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 701.0 | 270.4 | 2.59× faster |
| array equiv | 1,024 elements | 1,243.7 | 479.7 | 2.59× faster |
| column stack | 3 elements | 955.3 | 368.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,249.5 | 5,100.0 | 2.60× faster |
| result type | 1,024 elements | 175.1 | 67.2 | 2.61× faster |
| 2D vector negation | pre-existing rows | 234.8 | 89.9 | 2.61× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,803.2 | 687.4 | 2.62× faster |
| searchsorted | 1,024 elements | 8,415.3 | 3,206.5 | 2.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,149.5 | 1,200.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,149.5 | 1,200.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,331.5 | 1,269.0 | 2.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,221.0 | 846.0 | 2.63× faster |
| Output reuse: stack | 512 × 3, float64 | 4,786.7 | 1,822.5 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,913.0 | 1,481.0 | 2.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,956.5 | 740.5 | 2.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,913.0 | 1,480.0 | 2.64× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,250.0 | 850.0 | 2.65× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 850.0 | 2.65× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,777.6 | 671.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 1,300.0 | 2.65× faster |
| array equal | 1,024 elements | 1,058.5 | 398.1 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,649.5 | 4,000.0 | 2.66× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,538.5 | 952.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,384.0 | 1,269.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,384.0 | 1,269.0 | 2.67× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,925.0 | 721.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,149.5 | 800.0 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| around.decimals | 3 elements | 1,554.7 | 577.3 | 2.69× faster |
| unravel index | 1,024 elements | 1,772.0 | 657.9 | 2.69× faster |
| Arguments: index tuple | 512 × 3, float64 | 931.3 | 345.5 | 2.70× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,379.8 | 1,251.8 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 849.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,250.0 | 2,300.0 | 2.72× faster |
| nonzero | 3 elements | 366.5 | 134.7 | 2.72× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,591.0 | 952.0 | 2.72× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,341.9 | 490.7 | 2.73× faster |
| Arguments: searchsorted right | 512 elements | 684.9 | 250.3 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 286.9 | 104.6 | 2.74× faster |
| Arguments: full like shape | 8 × 3, float64 | 770.0 | 280.4 | 2.75× faster |
| repeat | 1,024 elements | 1,757.5 | 639.9 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,599.5 | 2,400.0 | 2.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,653.0 | 1,692.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,490.0 | 1,269.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,490.0 | 1,269.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,490.0 | 1,269.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,490.0 | 1,269.0 | 2.75× faster |
| round.decimals | 3 elements | 1,594.2 | 578.3 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,337.3 | 846.1 | 2.76× faster |
| nonzero | 1,024 elements | 2,008.8 | 726.5 | 2.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| divmod | 3 elements | 527.0 | 190.2 | 2.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,253.1 | 811.1 | 2.78× faster |
| clip | 1,024 elements | 1,628.7 | 586.0 | 2.78× faster |
| reshape | 1,024 elements | 494.2 | 177.7 | 2.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,199.5 | 1,150.0 | 2.78× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,988.3 | 713.9 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,909.0 | 682.2 | 2.80× faster |
| Output reuse: argmin | 8 × 3, float64 | 701.0 | 250.4 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 2,000.0 | 2.80× faster |
| eye | 2 × 2 | 695.5 | 247.8 | 2.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,760.0 | 1,692.0 | 2.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,099.5 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: unique equal nan | 512 elements | 6,779.9 | 2,398.3 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,653.5 | 1,639.5 | 2.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,999.5 | 2,100.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,999.5 | 2,100.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 32,149.5 | 11,199.5 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| Array method: any | 3 elements | 718.0 | 248.8 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,350.0 | 5,300.0 | 2.90× faster |
| Array protocol: iter | 3 int64 elements | 452.2 | 155.9 | 2.90× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,242.2 | 772.1 | 2.90× faster |
| eye | 32 × 32 | 948.3 | 326.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,809.7 | 4,741.6 | 2.91× faster |
| stack | 1,024 elements | 1,802.7 | 618.6 | 2.91× faster |
| random.randint | 1,024 elements | 8,485.4 | 2,907.1 | 2.92× faster |
| intp | scalar 3 | 215.8 | 73.6 | 2.93× faster |
| where(condition): 2d | 512 × 2 | 4,315.1 | 1,470.0 | 2.94× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,349.5 | 800.0 | 2.94× faster |
| count nonzero | 3 elements | 238.3 | 81.1 | 2.94× faster |
| int64 | scalar 1,024 | 219.3 | 74.6 | 2.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 2,500.0 | 2.94× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,115.2 | 719.2 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,899.5 | 3,700.0 | 2.95× faster |
| intp | scalar 1,024 | 218.3 | 74.1 | 2.95× faster |
| array equal | 3 elements | 779.1 | 264.4 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,899.5 | 2,000.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,050.0 | 2.95× faster |
| Output reuse: sum | 512 × 3, float64 | 4,766.7 | 1,612.3 | 2.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,550.0 | 1,200.0 | 2.96× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,268.6 | 766.7 | 2.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,250.0 | 2,100.0 | 2.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,399.0 | 2,150.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 5,100.0 | 2.98× faster |
| all | 1,024 elements | 1,332.5 | 446.8 | 2.98× faster |
| full | 1,024 elements | 679.4 | 227.8 | 2.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| array equiv | 3 elements | 1,038.5 | 346.0 | 3.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,422.0 | 803.8 | 3.01× faster |
| reshape | 3 elements | 460.6 | 152.7 | 3.02× faster |
| transpose | 1 × 3 | 277.9 | 92.1 | 3.02× faster |
| transpose | 16 × 64 | 276.4 | 91.6 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,600.0 | 4,500.0 | 3.02× faster |
| linspace: dtype=float64 | 512 samples | 3,045.9 | 1,004.8 | 3.03× faster |
| sort | 3 elements, non-monotonic | 525.2 | 173.2 | 3.03× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 790.0 | 260.4 | 3.03× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,100.0 | 1,350.0 | 3.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,349.5 | 1,100.0 | 3.04× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,191.7 | 390.5 | 3.05× faster |
| diff | 1,024 elements | 1,580.7 | 517.7 | 3.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,750.0 | 900.0 | 3.06× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,618.1 | 528.8 | 3.06× faster |
| Output reuse: std | 512 × 3, float64 | 12,843.0 | 4,195.8 | 3.06× faster |
| Array method: sum | 1,024 elements | 533.8 | 174.3 | 3.06× faster |
| ones | 1,024 elements | 777.4 | 253.8 | 3.06× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,975.5 | 1,296.8 | 3.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,230.5 | 1,375.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,699.5 | 1,200.0 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,913.0 | 1,269.0 | 3.08× faster |
| matmul | 1,024 elements | 833.2 | 269.7 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| outer | 1,024 elements | 6,442.0 | 2,071.9 | 3.11× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,201.7 | 385.6 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| flatnonzero | 1,024 elements | 2,446.9 | 780.1 | 3.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,653.0 | 1,480.5 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,654.0 | 1,480.5 | 3.14× faster |
| Arguments: index tuple | 8 × 3, float64 | 945.0 | 300.4 | 3.15× faster |
| matmul | 3 elements | 458.7 | 145.7 | 3.15× faster |
| full like | 1,024 elements | 804.6 | 255.4 | 3.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 459.7 | 145.7 | 3.16× faster |
| random.rand | 3 elements | 345.0 | 109.2 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,799.5 | 1,200.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,699.5 | 1,800.0 | 3.17× faster |
| trace | 32 × 32 | 648.4 | 204.3 | 3.17× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 700.0 | 220.3 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,150.9 | 1,291.8 | 3.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 700.0 | 3.21× faster |
| flatnonzero | 3 elements | 719.5 | 223.8 | 3.21× faster |
| stack | 3 elements | 1,331.0 | 412.1 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,914.2 | 592.3 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| diag | 3 elements | 730.0 | 224.3 | 3.25× faster |
| distance | 1,024 elements | 1,612.3 | 495.0 | 3.26× faster |
| int64 | scalar 3 | 215.3 | 66.1 | 3.26× faster |
| around | 1,024 elements | 892.8 | 273.9 | 3.26× faster |
| Arguments: ones like shape | 8 × 3, float64 | 784.9 | 240.3 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 17,212.6 | 5,269.7 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 478.6 | 145.5 | 3.29× faster |
| vstack | 3 elements | 1,278.3 | 388.0 | 3.29× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,224.9 | 1,582.2 | 3.30× faster |
| round | 1,024 elements | 876.5 | 264.9 | 3.31× faster |
| fliplr | 3 elements | 234.8 | 70.6 | 3.33× faster |
| frombuffer.offset | 3 elements | 403.6 | 121.2 | 3.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,035.0 | 610.9 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,759.0 | 1,427.5 | 3.33× faster |
| cumprod | 1,024 elements | 3,920.1 | 1,174.7 | 3.34× faster |
| nanmin | 1,024 elements, finite/NaN | 1,746.9 | 522.7 | 3.34× faster |
| fliplr | 1,024 elements | 236.3 | 70.6 | 3.35× faster |
| nanmax | 1,024 elements, finite/NaN | 1,759.5 | 524.2 | 3.36× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 470.6 | 140.2 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,199.5 | 1,250.0 | 3.36× faster |
| trace | 1 × 3 | 643.4 | 190.8 | 3.37× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 494.2 | 146.5 | 3.37× faster |
| zeros like: dtype=float | 8 elements | 750.9 | 222.1 | 3.38× faster |
| zeros like: dtype=bool | 8 elements | 787.9 | 232.7 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,300.0 | 3.39× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 498.2 | 146.9 | 3.39× faster |
| 2D vector addition | indexed row, tuple as right operand | 495.1 | 145.8 | 3.40× faster |
| linspace: dtype=int64 | 512 samples | 3,675.2 | 1,078.8 | 3.41× faster |
| 2D vector addition | indexed row, tuple as left operand | 492.4 | 144.2 | 3.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,099.5 | 1,200.0 | 3.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| moveaxis | 1 × 3 | 1,873.1 | 547.8 | 3.42× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,390.2 | 698.0 | 3.42× faster |
| isneginf | 1,024 elements | 1,075.0 | 313.4 | 3.43× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 510.0 | 148.1 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| inner | 1,024 elements | 802.1 | 232.3 | 3.45× faster |
| vecdot | 3 elements | 384.0 | 111.2 | 3.45× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 507.0 | 146.8 | 3.45× faster |
| Array method: sum | 3 elements | 371.6 | 107.1 | 3.47× faster |
| 3D vector addition | indexed row, tuple as left operand | 511.0 | 147.1 | 3.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,000.0 | 1,150.0 | 3.48× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 497.3 | 142.4 | 3.49× faster |
| Arguments: searchsorted right | 8 elements | 665.0 | 190.3 | 3.49× faster |
| dot | 1,024 elements | 736.1 | 210.6 | 3.50× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 515.1 | 147.2 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,199.5 | 1,200.0 | 3.50× faster |
| integer operator.matmul | 3 elements, int64 | 425.4 | 121.4 | 3.50× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.1 | 144.9 | 3.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,041.2 | 581.7 | 3.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,268.6 | 645.1 | 3.52× faster |
| Arguments: index range | 8 × 3, float64 | 1,480.0 | 420.6 | 3.52× faster |
| Output reuse: mean | 512 × 3, float64 | 6,133.6 | 1,742.4 | 3.52× faster |
| broadcast arrays | 3 elements | 906.3 | 257.4 | 3.52× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 512.5 | 145.3 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,249.5 | 1,200.0 | 3.54× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,453.7 | 692.7 | 3.54× faster |
| ix  | 1,024 elements | 1,714.1 | 483.9 | 3.54× faster |
| zeros like: dtype=bool | 512 elements | 825.0 | 232.6 | 3.55× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,125.2 | 877.8 | 3.56× faster |
| identity | 32 × 32 | 1,315.8 | 368.5 | 3.57× faster |
| broadcast arrays | 1,024 elements | 897.8 | 251.4 | 3.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,399.5 | 949.5 | 3.58× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,051.7 | 571.1 | 3.59× faster |
| where | 3 elements | 490.2 | 136.1 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 527.7 | 146.1 | 3.61× faster |
| Arguments: std correction | 512 × 3, float64 | 14,755.7 | 4,060.7 | 3.63× faster |
| integer true divide | 3 elements, int64 | 467.9 | 128.5 | 3.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,236.9 | 613.4 | 3.65× faster |
| 2D vector addition | existing row, tuple as left operand | 411.4 | 112.4 | 3.66× faster |
| moveaxis | 16 × 64 | 1,943.2 | 530.2 | 3.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 535.2 | 146.0 | 3.67× faster |
| radians | 1,024 elements | 1,138.4 | 310.5 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,400.0 | 1,200.0 | 3.67× faster |
| linspace: retstep=True | 512 samples | 2,834.4 | 772.1 | 3.67× faster |
| ix  | 3 elements | 1,691.1 | 460.4 | 3.67× faster |
| deg2rad | 1,024 elements | 1,132.8 | 308.1 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,049.5 | 1,100.0 | 3.68× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 401.3 | 109.0 | 3.68× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,034.7 | 4,055.7 | 3.71× faster |
| squared length | 1,024 elements | 758.3 | 204.2 | 3.71× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,105.8 | 1,101.5 | 3.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 403.9 | 108.2 | 3.73× faster |
| diff | 3 elements | 1,350.4 | 361.0 | 3.74× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,125.0 | 300.5 | 3.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,903.7 | 507.7 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| integer divide | 3 elements, int64 | 508.0 | 134.6 | 3.77× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| hstack | 1,024 elements | 1,366.1 | 361.5 | 3.78× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,875.0 | 1,021.4 | 3.79× faster |
| isposinf | 1,024 elements | 1,186.7 | 311.9 | 3.80× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,771.5 | 465.3 | 3.81× faster |
| linspace: dtype=bool | 512 samples | 3,431.9 | 899.0 | 3.82× faster |
| positive | 1,024 elements | 728.7 | 190.6 | 3.82× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 419.4 | 109.6 | 3.83× faster |
| rollaxis | 16 × 64 | 484.2 | 126.2 | 3.84× faster |
| ones like | 1,024 elements | 922.8 | 240.3 | 3.84× faster |
| meshgrid | two 32-element vectors | 7,498.0 | 1,948.2 | 3.85× faster |
| Output reuse: isneginf | 8 × 3, float64 | 771.1 | 200.3 | 3.85× faster |
| 2D vector subtraction | existing row, tuple as right operand | 414.5 | 107.5 | 3.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 414.3 | 107.3 | 3.86× faster |
| ravel multi index | 3 elements | 624.9 | 161.7 | 3.86× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,803.2 | 465.3 | 3.88× faster |
| 3D vector addition | existing row, tuple as right operand | 422.4 | 108.8 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector subtraction | existing row, tuple as left operand | 415.0 | 106.2 | 3.91× faster |
| Output reuse: logical or | 8 × 3, float64 | 901.3 | 230.3 | 3.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 406.5 | 103.8 | 3.92× faster |
| rollaxis | 1 × 3 | 492.7 | 125.7 | 3.92× faster |
| Output reuse: amax | 512 × 3, float64 | 7,320.3 | 1,862.7 | 3.93× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,709.8 | 3,229.5 | 3.94× faster |
| 2D vector subtraction | existing row, tuple as left operand | 426.8 | 108.4 | 3.94× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,849.4 | 3,514.9 | 3.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 1,700.0 | 3.94× faster |
| identity | 2 × 2 | 1,059.0 | 267.9 | 3.95× faster |
| broadcast shapes | 1,024 elements | 770.1 | 194.3 | 3.96× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,315.6 | 835.5 | 3.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 430.4 | 108.2 | 3.98× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,475.0 | 871.2 | 3.99× faster |
| Array method: all | 3 elements | 620.0 | 155.4 | 3.99× faster |
| 2D vector addition | existing row, tuple as right operand | 431.9 | 108.2 | 3.99× faster |
| zeros like: dtype=int | 512 elements | 930.7 | 232.7 | 4.00× faster |
| zeros like: dtype=int | 8 elements | 761.5 | 190.3 | 4.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 439.9 | 109.9 | 4.00× faster |
| Output reuse: radians | 512 × 3, float64 | 1,647.3 | 410.6 | 4.01× faster |
| array | 1,024 elements | 15,762.7 | 3,928.4 | 4.01× faster |
| Array method: any | 1,024 elements | 860.7 | 214.3 | 4.02× faster |
| frombuffer.offset | 1,024 elements | 418.6 | 104.2 | 4.02× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,184.0 | 539.4 | 4.05× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,141.6 | 528.8 | 4.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 430.9 | 106.2 | 4.06× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,592.3 | 390.5 | 4.08× faster |
| Arguments: var correction | 512 × 3, float64 | 13,859.5 | 3,384.7 | 4.09× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,691.6 | 655.7 | 4.10× faster |
| full like | 3 elements | 531.2 | 129.2 | 4.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,612.3 | 634.6 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,057.2 | 7,281.7 | 4.13× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 436.5 | 104.9 | 4.16× faster |
| degrees | 1,024 elements | 1,074.1 | 257.8 | 4.17× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,063.5 | 1,447.1 | 4.19× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,472.0 | 350.5 | 4.20× faster |
| expand dims | 1,024 elements | 1,142.6 | 268.4 | 4.26× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,039.9 | 1,181.7 | 4.26× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,069.9 | 1,181.6 | 4.29× faster |
| unique: return index | 512 elements | 7,784.0 | 1,813.8 | 4.29× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,358.5 | 7,022.6 | 4.32× faster |
| Output reuse: sum | 8 × 3, float64 | 1,171.7 | 270.4 | 4.33× faster |
| linspace: endpoint=False | 512 samples | 2,665.1 | 613.4 | 4.34× faster |
| integer operator.true divide | 3 elements, int64 | 541.4 | 123.9 | 4.37× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,394.9 | 1,001.4 | 4.39× faster |
| Output reuse: prod | 512 × 3, float64 | 4,351.1 | 991.4 | 4.39× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,015.6 | 911.3 | 4.41× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,700.0 | 2,200.0 | 4.41× faster |
| interp | 3 elements | 517.2 | 117.2 | 4.41× faster |
| operator.matmul | 1,024 elements | 870.7 | 197.3 | 4.41× faster |
| repeat | 3 elements | 582.3 | 131.7 | 4.42× faster |
| broadcast shapes | 3 elements | 866.2 | 195.8 | 4.42× faster |
| expand dims | 3 elements | 1,144.1 | 258.4 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,402.6 | 6,187.0 | 4.43× faster |
| cumsum | 1,024 elements | 3,807.8 | 858.2 | 4.44× faster |
| operator.matmul | 3 elements | 437.6 | 98.6 | 4.44× faster |
| Output reuse: prod | 8 × 3, float64 | 1,111.5 | 250.3 | 4.44× faster |
| Output reuse: amax | 8 × 3, float64 | 1,221.7 | 270.4 | 4.52× faster |
| Output reuse: all | 8 × 3, float64 | 1,131.6 | 250.3 | 4.52× faster |
| Output reuse: logical and | 8 × 3, float64 | 906.3 | 200.3 | 4.52× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,650.0 | 2,349.5 | 4.53× faster |
| broadcast to | 3 elements | 1,610.3 | 353.0 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,666.4 | 6,282.2 | 4.56× faster |
| dot | 3 elements | 344.5 | 75.1 | 4.59× faster |
| broadcast to | 1,024 elements | 1,591.2 | 344.5 | 4.62× faster |
| zeros like: dtype=float | 512 elements | 930.7 | 201.0 | 4.63× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,440.0 | 310.5 | 4.64× faster |
| Output reuse: any | 8 × 3, float64 | 1,171.6 | 250.4 | 4.68× faster |
| Output reuse: logical xor | 8 × 3, float64 | 891.2 | 190.3 | 4.68× faster |
| Output reuse: var | 512 × 3, float64 | 14,039.6 | 2,994.1 | 4.69× faster |
| interp.unordered | 3 elements | 467.2 | 99.6 | 4.69× faster |
| Output reuse: isposinf | 8 × 3, float64 | 941.4 | 200.3 | 4.70× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,059.9 | 861.2 | 4.71× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,490.0 | 315.5 | 4.72× faster |
| Output reuse: amin | 8 × 3, float64 | 1,216.7 | 255.4 | 4.76× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,156.4 | 1,707.4 | 4.78× faster |
| take | 3 elements | 655.9 | 137.2 | 4.78× faster |
| rad2deg | 1,024 elements | 1,249.2 | 260.8 | 4.79× faster |
| sign | 3 elements | 475.7 | 98.6 | 4.82× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,971.9 | 613.4 | 4.84× faster |
| meshgrid | two 3-element vectors | 6,652.3 | 1,371.9 | 4.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,922.6 | 390.5 | 4.92× faster |
| 2D vector dot product | pre-existing rows | 339.9 | 68.8 | 4.94× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,140.0 | 230.3 | 4.95× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,065.7 | 821.1 | 4.95× faster |
| full | 3 elements | 437.1 | 88.1 | 4.96× faster |
| argwhere | 1,024 elements | 3,207.9 | 645.8 | 4.97× faster |
| std | 1,024 elements | 5,515.2 | 1,109.6 | 4.97× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,485.4 | 497.0 | 5.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,479.7 | 2,879.0 | 5.03× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,517.1 | 486.5 | 5.17× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,152.8 | 222.1 | 5.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,249.5 | 1,200.0 | 5.21× faster |
| 3D vector addition | existing row, tuple as left operand | 563.7 | 108.2 | 5.21× faster |
| cross | 1,024 × 3 | 15,629.7 | 2,998.4 | 5.21× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,685.0 | 320.5 | 5.26× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,700.0 | 320.5 | 5.30× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,171.6 | 220.3 | 5.32× faster |
| Array method: mean | 1,024 elements | 1,401.5 | 263.4 | 5.32× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,269.3 | 5,478.4 | 5.34× faster |
| Output reuse: amin | 512 × 3, float64 | 8,556.9 | 1,592.2 | 5.37× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,136.9 | 211.5 | 5.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,149.5 | 5.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 1,100.0 | 5.45× faster |
| squared length | 3 elements | 387.4 | 70.8 | 5.47× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,858.0 | 4,880.9 | 5.50× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,112.6 | 2,919.0 | 5.52× faster |
| hstack | 3 elements | 926.9 | 167.6 | 5.53× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,666.5 | 5,177.1 | 5.54× faster |
| Arguments: unique options | 512 elements | 14,209.8 | 2,563.6 | 5.54× faster |
| 3D vector squared length | pre-existing rows | 378.1 | 67.9 | 5.57× faster |
| inner | 3 elements | 446.1 | 80.1 | 5.57× faster |
| diagflat | 32 elements | 2,198.6 | 392.5 | 5.60× faster |
| 2D vector squared length | pre-existing rows | 376.0 | 67.1 | 5.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,995.0 | 530.7 | 5.64× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,374.9 | 243.2 | 5.65× faster |
| linalg.det | 32 × 32 | 6,146.3 | 1,077.0 | 5.71× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,703.4 | 5,023.7 | 5.71× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,857.4 | 4,870.3 | 5.72× faster |
| isclose | 1,024 elements | 9,998.0 | 1,735.9 | 5.76× faster |
| determinant | 32 × 32 | 6,176.9 | 1,070.8 | 5.77× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,242.8 | 5,028.9 | 5.81× faster |
| ones | 3 elements | 548.2 | 94.2 | 5.82× faster |
| Arguments: index memoryview | 8 × 3, float64 | 935.0 | 160.2 | 5.84× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,582.2 | 270.3 | 5.85× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,016.6 | 4,595.3 | 5.88× faster |
| unique: return index | 8 elements | 2,554.1 | 433.6 | 5.89× faster |
| Array method: mean | 3 elements | 1,237.7 | 209.8 | 5.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,000.0 | 5.90× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,120.0 | 1,196.7 | 5.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,550.0 | 1,100.0 | 5.95× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,624.9 | 440.6 | 5.96× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,797.5 | 300.4 | 5.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 37,749.5 | 6,300.0 | 5.99× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,188.6 | 3,701.7 | 5.99× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,809.9 | 300.4 | 6.02× faster |
| linspace: dtype=int64 | 8 samples | 3,014.2 | 497.1 | 6.06× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,640.6 | 4,547.7 | 6.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,100.0 | 6.09× faster |
| interp.unordered | 1,024 elements | 34,567.9 | 5,640.4 | 6.13× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,364.3 | 222.1 | 6.14× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,254.9 | 851.2 | 6.17× faster |
| zeros like | 1,024 elements | 848.3 | 137.0 | 6.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,780.6 | 2,221.0 | 6.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,599.5 | 900.0 | 6.22× faster |
| 2D vector cross product | pre-existing rows | 442.0 | 70.7 | 6.25× faster |
| argmax | 3 elements | 767.1 | 121.7 | 6.30× faster |
| nansum | 1,024 elements, finite/NaN | 4,138.3 | 656.4 | 6.30× faster |
| linspace: dtype=float64 | 8 samples | 2,670.4 | 423.0 | 6.31× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,301.1 | 1,628.7 | 6.32× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 900.0 | 6.33× faster |
| argmin | 3 elements | 773.6 | 121.7 | 6.36× faster |
| sum | 1,024 elements | 1,151.9 | 181.2 | 6.36× faster |
| ravel multi index | 1,024 elements | 3,738.7 | 583.8 | 6.40× faster |
| around | 3 elements | 736.5 | 114.7 | 6.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,274.7 | 1,586.4 | 6.48× faster |
| Array protocol: contains | 1,024 int64 elements | 1,232.0 | 189.1 | 6.52× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,417.4 | 1,596.9 | 6.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 900.0 | 6.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,900.0 | 900.0 | 6.56× faster |
| linspace: retstep=True | 8 samples | 2,453.6 | 370.2 | 6.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 950.0 | 6.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,999.5 | 900.0 | 6.67× faster |
| linspace: dtype=bool | 8 samples | 2,845.0 | 423.1 | 6.72× faster |
| searchsorted | 3 elements | 533.7 | 79.1 | 6.75× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 180.3 | 6.77× faster |
| random.uniform | 3 elements | 973.4 | 143.7 | 6.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 850.0 | 6.82× faster |
| ones like | 3 elements | 659.9 | 96.6 | 6.83× faster |
| outer | 3 elements | 1,058.5 | 154.2 | 6.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| argsort | 3 elements, non-monotonic | 752.1 | 109.2 | 6.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 900.0 | 6.89× faster |
| linspace: endpoint=False | 8 samples | 2,263.3 | 327.9 | 6.90× faster |
| zeros like | 3 elements | 674.6 | 97.3 | 6.93× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,250.0 | 900.0 | 6.94× faster |
| round | 3 elements | 683.4 | 98.0 | 6.97× faster |
| linspace | 1,024 elements | 3,122.5 | 446.3 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| allclose | 1,024 elements | 11,517.1 | 1,642.3 | 7.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,750.0 | 1,100.0 | 7.05× faster |
| fabs | 1,024 elements | 1,804.0 | 254.9 | 7.08× faster |
| tile | 1,024 elements | 1,900.7 | 267.9 | 7.09× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,643.7 | 370.5 | 7.14× faster |
| Arguments: interp period | 8 elements | 5,014.9 | 701.0 | 7.15× faster |
| any | 3 elements | 1,134.6 | 158.2 | 7.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,750.0 | 800.0 | 7.19× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,146.9 | 296.2 | 7.25× faster |
| isneginf | 3 elements | 831.2 | 114.2 | 7.28× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,609.9 | 220.3 | 7.31× faster |
| diagflat | 3 elements | 1,942.2 | 265.4 | 7.32× faster |
| ptp | 3 elements | 1,249.7 | 169.2 | 7.39× faster |
| Output reuse: mean | 8 × 3, float64 | 2,052.9 | 270.4 | 7.59× faster |
| prod | 3 elements | 943.3 | 124.2 | 7.60× faster |
| cumsum | 3 elements | 981.9 | 128.7 | 7.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,305.6 | 296.1 | 7.79× faster |
| cumprod | 3 elements | 956.6 | 120.3 | 7.95× faster |
| amax | 3 elements | 834.0 | 104.5 | 7.98× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,601.4 | 1,575.8 | 8.00× faster |
| amin | 3 elements | 830.7 | 102.5 | 8.10× faster |
| any | 1,024 elements | 1,280.8 | 156.7 | 8.17× faster |
| squared distance | 3 elements | 612.1 | 74.6 | 8.21× faster |
| 2D vector squared distance | pre-existing rows | 593.9 | 71.3 | 8.33× faster |
| 3D vector squared distance | pre-existing rows | 592.6 | 70.8 | 8.37× faster |
| indices | 2 × 2 | 1,599.2 | 189.8 | 8.43× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,607.5 | 190.4 | 8.44× faster |
| sum | 3 elements | 970.9 | 113.7 | 8.54× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,164.7 | 930.7 | 8.77× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,049.5 | 800.0 | 8.81× faster |
| clip | 3 elements | 1,239.6 | 139.4 | 8.89× faster |
| Output reuse: any | 512 × 3, float64 | 4,195.9 | 470.7 | 8.91× faster |
| mean | 1,024 elements | 1,793.5 | 194.3 | 9.23× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,413.3 | 260.4 | 9.27× faster |
| linalg.norm | 3 elements | 757.4 | 80.7 | 9.39× faster |
| 3D vector distance | pre-existing rows | 974.8 | 103.4 | 9.43× faster |
| 2D vector distance | pre-existing rows | 970.5 | 102.6 | 9.46× faster |
| roll | 1,024 elements | 4,387.1 | 459.6 | 9.55× faster |
| interp.periodic | 3 elements | 5,303.9 | 552.8 | 9.59× faster |
| Output reuse: var | 8 × 3, float64 | 4,521.3 | 470.6 | 9.61× faster |
| Output reuse: std | 8 × 3, float64 | 4,736.6 | 490.7 | 9.65× faster |
| all | 3 elements | 1,083.7 | 112.0 | 9.68× faster |
| distance | 3 elements | 989.2 | 102.0 | 9.70× faster |
| Output reuse: all | 512 × 3, float64 | 4,306.0 | 440.6 | 9.77× faster |
| 2D vector length (norm) | pre-existing rows | 698.1 | 71.1 | 9.82× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,263.1 | 230.4 | 9.82× faster |
| 3D vector length (norm) | pre-existing rows | 721.3 | 72.2 | 9.99× faster |
| isposinf | 3 elements | 967.9 | 96.6 | 10.02× faster |
| nansum | 3 elements, finite/NaN | 2,185.6 | 205.3 | 10.65× faster |
| mean | 3 elements | 1,631.3 | 151.7 | 10.75× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,115.2 | 190.4 | 11.11× faster |
| linalg.det | 3 × 3 | 1,478.5 | 128.6 | 11.50× faster |
| determinant | 3 × 3 | 1,494.7 | 128.8 | 11.60× faster |
| unique: return counts | 8 elements | 4,732.7 | 396.6 | 11.93× faster |
| normalize | 3 elements | 1,131.0 | 93.8 | 12.06× faster |
| Arguments: unique equal nan | 8 elements | 4,314.9 | 350.5 | 12.31× faster |
| 3D vector normalization | pre-existing rows | 1,120.7 | 89.6 | 12.51× faster |
| 2D vector normalization | pre-existing rows | 1,129.7 | 89.7 | 12.59× faster |
| argwhere | 3 elements | 1,437.7 | 112.9 | 12.73× faster |
| random.randint | 3 elements | 2,572.1 | 201.8 | 12.75× faster |
| linspace | 3 elements | 2,461.1 | 192.5 | 12.78× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,212.9 | 550.0 | 13.11× faster |
| unique: axis=0, return counts | 512 × 2 | 136,330.7 | 9,962.7 | 13.68× faster |
| Arguments: std correction | 8 × 3, float64 | 4,859.9 | 350.5 | 13.87× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,333.9 | 592.3 | 14.07× faster |
| roll | 3 elements | 4,024.1 | 284.4 | 14.15× faster |
| nanmin | 3 elements, finite/NaN | 1,613.8 | 112.2 | 14.38× faster |
| Arguments: unique options | 8 elements | 7,599.8 | 520.7 | 14.60× faster |
| tile | 3 elements | 1,659.3 | 113.2 | 14.66× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,854.9 | 330.5 | 14.69× faster |
| Arguments: var correction | 8 × 3, float64 | 4,624.9 | 310.5 | 14.90× faster |
| unique: axis=0, return index | 512 × 2 | 144,870.9 | 9,571.3 | 15.14× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,875.3 | 10,237.6 | 15.23× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,580.0 | 290.4 | 15.77× faster |
| Array protocol: contains | 3 int64 elements | 1,075.7 | 68.2 | 15.77× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,604.9 | 350.5 | 15.99× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 183,426.6 | 11,180.6 | 16.41× faster |
| nanmax | 3 elements, finite/NaN | 1,632.8 | 94.1 | 17.35× faster |
| unique | 3 elements | 4,575.0 | 220.5 | 20.75× faster |
| Arguments: var ddof | 8 × 3, float64 | 7,489.8 | 350.5 | 21.37× faster |
| std | 3 elements | 4,436.2 | 183.8 | 24.14× faster |
| 3D vector dot product | pre-existing rows | 1,704.8 | 67.5 | 25.26× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,249.7 | 600.8 | 30.38× faster |
| unique: axis=0, return index | 8 × 2 | 15,906.4 | 497.0 | 32.00× faster |
| isclose | 3 elements | 8,010.2 | 245.8 | 32.59× faster |
| unique: axis=0, return counts | 8 × 2 | 19,808.9 | 597.6 | 33.15× faster |
| allclose | 3 elements | 9,724.6 | 145.7 | 66.74× faster |
| 3D vector cross product | pre-existing rows | 10,351.8 | 92.6 | 111.79× faster |
| cross | 3 elements | 10,931.8 | 92.1 | 118.69× faster |
| Array protocol: repr | 3 int64 elements | 15,441.1 | 113.2 | 136.41× faster |
| coplanar | 4 points | 13,078.3 | 52.6 | 248.64× faster |
| coplanar | 1,024 points | 652,942.1 | 874.2 | 746.90× faster |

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

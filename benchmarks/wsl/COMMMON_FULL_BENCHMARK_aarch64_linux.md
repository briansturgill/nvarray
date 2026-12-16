# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 17:10 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1950/1997**
Median nvarray vs NumPy: **2.00× faster** · Average nvarray vs NumPy: **3.45× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: min **NumPy wins** | 1,024 elements | 448.0 | 1,725.7 | 3.85× slower |
| variable-count repeat **NumPy wins** | 8 elements, float64, reversed | 1,540.5 | 4,519.0 | 2.93× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,661.0 | 7,785.0 | 2.93× slower |
| Array method: max **NumPy wins** | 1,024 elements | 445.6 | 802.9 | 1.80× slower |
| fmin.different **NumPy wins** | 1,024 elements | 435.9 | 713.1 | 1.64× slower |
| fmin **NumPy wins** | 1,024 elements | 458.7 | 719.2 | 1.57× slower |
| fmax **NumPy wins** | 1,024 elements | 461.7 | 709.0 | 1.54× slower |
| true divide **NumPy wins** | 1,024 elements | 428.3 | 641.9 | 1.50× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 760.1 | 1,135.0 | 1.49× slower |
| maximum **NumPy wins** | 1,024 elements | 445.3 | 646.2 | 1.45× slower |
| minimum **NumPy wins** | 1,024 elements | 456.5 | 648.6 | 1.42× slower |
| divide **NumPy wins** | 1,024 elements | 436.6 | 602.4 | 1.38× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 409.0 | 536.0 | 1.31× slower |
| ptp **NumPy wins** | 1,024 elements | 1,445.9 | 1,870.6 | 1.29× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,251.5 | 1,583.7 | 1.27× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,017.9 | 1,253.5 | 1.23× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,883.0 | 11,505.0 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 8,211.0 | 9,342.0 | 1.14× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,131.0 | 1,278.0 | 1.13× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,160.0 | 15,930.0 | 1.12× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,457.0 | 9,440.5 | 1.12× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,339.5 | 20,355.0 | 1.11× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,030.0 | 11,112.0 | 1.11× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 830.9 | 891.8 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,063.5 | 8,653.5 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,161.5 | 8,752.0 | 1.07× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,126.5 | 20,453.5 | 1.07× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 901.9 | 962.7 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 8,309.5 | 8,801.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,260.0 | 8,653.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.4 | 72.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.4 | 72.5 | 1.04× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 881.6 | 912.0 | 1.03× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,652.5 | 12,046.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 68.9 | 69.9 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.5 | 52.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 69.4 | 69.9 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.5 | 51.6 | 1.00× slower |
| 2D arccos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 983.5 | 984.0 | 1.00× slower |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,876.0 | 2,876.0 | same speed |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,876.0 | 2,876.0 | same speed |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,457.0 | 8,457.0 | same speed |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,562.0 | 2,562.0 | same speed |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 788.0 | 788.0 | same speed |
| Arguments: fmax zero out | 512 × 3, float64 | 912.0 | 912.0 | same speed |
| Output reuse: floor | 512 × 3, float64 | 435.7 | 435.7 | same speed |
| Output reuse: isnan | 512 × 3, float64 | 415.5 | 415.5 | same speed |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,082.0 | 1,081.0 | 1.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 789.0 | 788.0 | 1.00× faster |
| in-place power | 3 elements | 710.0 | 709.0 | 1.00× faster |
| cumprod | 1,024 elements | 3,756.9 | 3,732.4 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,767.0 | 13,571.0 | 1.01× faster |
| arctan2 | 1,024 elements | 7,806.2 | 7,672.8 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,423.0 | 10,227.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,437.9 | 7,286.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,637.0 | 9,440.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,077.0 | 18,683.5 | 1.02× faster |
| arccos | 1,024 elements | 4,132.0 | 4,041.1 | 1.02× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 435.7 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,897.5 | 14,554.0 | 1.02× faster |
| sinh | 1,024 elements | 6,146.5 | 5,997.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,372.0 | 18,831.0 | 1.03× faster |
| Arguments: asarray copy | 8 × 3, float64 | 172.2 | 167.2 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 206.4 | 200.3 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,066.7 | 4,914.8 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,619.1 | 5,441.7 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,340.5 | 14,848.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,619.0 | 13,176.5 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,800.0 | 11,407.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,784.5 | 9,440.0 | 1.04× faster |
| log1p | 1,024 elements | 4,805.0 | 4,628.1 | 1.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,773.0 | 2,670.0 | 1.04× faster |
| log10 | 1,024 elements | 5,240.3 | 5,039.1 | 1.04× faster |
| arcsinh | 1,024 elements | 6,474.9 | 6,218.4 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,898.0 | 11,407.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,505.0 | 11,013.0 | 1.04× faster |
| arctan | 1,024 elements | 3,341.8 | 3,198.4 | 1.04× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,131.0 | 1,081.5 | 1.05× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,313.2 | 6,029.4 | 1.05× faster |
| arcsin | 1,024 elements | 4,041.2 | 3,855.2 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,620.1 | 69,187.3 | 1.05× faster |
| Array method: tolist | 3 elements | 126.4 | 120.3 | 1.05× faster |
| cos | 1,024 elements | 4,120.5 | 3,909.4 | 1.05× faster |
| Array method: tolist | 1,024 elements | 15,880.0 | 15,049.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,144.0 | 11,505.0 | 1.06× faster |
| Array method: transpose | 3 elements | 187.6 | 177.4 | 1.06× faster |
| expm1 | 1,024 elements | 3,684.4 | 3,482.7 | 1.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,948.5 | 8,456.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,850.0 | 81,906.6 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,292.5 | 8,752.0 | 1.06× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,800.5 | 11,112.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 172.3 | 162.2 | 1.06× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,849.5 | 11,111.5 | 1.07× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,577.0 | 1,478.0 | 1.07× faster |
| sin | 1,024 elements | 3,856.1 | 3,613.8 | 1.07× faster |
| tan | 1,024 elements | 4,250.5 | 3,981.3 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,242.0 | 11,456.0 | 1.07× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 739.0 | 690.0 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,081.5 | 2,876.0 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,082.0 | 2,876.0 | 1.07× faster |
| Output reuse: square | 512 × 3, float64 | 435.8 | 405.3 | 1.08× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,376.0 | 1,278.0 | 1.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,773.0 | 2,567.5 | 1.08× faster |
| sin out | 512 elements | 2,232.2 | 2,065.0 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,345.5 | 4,935.0 | 1.08× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,279.0 | 1,180.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,356.9 | 65,619.7 | 1.09× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,180.0 | 1,082.0 | 1.09× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,180.0 | 1,082.0 | 1.09× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,180.0 | 1,081.5 | 1.09× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,180.0 | 1,081.5 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,162.0 | 7,473.5 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 259.4 | 237.2 | 1.09× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,082.0 | 984.0 | 1.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.0 | 983.0 | 1.10× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,081.0 | 983.0 | 1.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.0 | 983.0 | 1.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,082.0 | 983.0 | 1.10× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,082.0 | 983.0 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,082.0 | 983.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 93.8 | 85.1 | 1.10× faster |
| Output reuse: sinh | 8 × 3, float64 | 415.4 | 374.9 | 1.11× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 983.0 | 885.0 | 1.11× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,923.9 | 9,834.6 | 1.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 984.0 | 885.0 | 1.11× faster |
| Output reuse: rint | 512 × 3, float64 | 496.6 | 445.9 | 1.11× faster |
| Output reuse: logical not | 512 × 3, float64 | 841.1 | 755.0 | 1.11× faster |
| Output reuse: isfinite | 512 × 3, float64 | 476.3 | 425.6 | 1.12× faster |
| sqrt | 1,024 elements | 529.5 | 472.1 | 1.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,472.0 | 11,997.0 | 1.12× faster |
| Output reuse: log1p | 8 × 3, float64 | 364.8 | 324.3 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,802.7 | 51,384.7 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,774.0 | 2,465.0 | 1.13× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 887.0 | 788.0 | 1.13× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 887.0 | 788.0 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 885.0 | 786.0 | 1.13× faster |
| Arguments: bincount weights | 512 elements | 983.0 | 871.5 | 1.13× faster |
| Output reuse: maximum | 512 × 3, float64 | 886.7 | 785.4 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,686.0 | 8,555.0 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 126.2 | 111.0 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,287.0 | 2,876.0 | 1.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 789.0 | 690.0 | 1.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,160.4 | 10,632.9 | 1.14× faster |
| Output reuse: minimum | 512 × 3, float64 | 881.6 | 770.2 | 1.14× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,275.4 | 8,958.1 | 1.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 395.2 | 344.5 | 1.15× faster |
| Output reuse: ceil | 512 × 3, float64 | 430.7 | 375.0 | 1.15× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,874.7 | 1,631.5 | 1.15× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,131.0 | 983.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 190.6 | 165.3 | 1.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,622.0 | 4,006.0 | 1.15× faster |
| Output reuse: power | 512 × 3, float64 | 10,184.1 | 8,816.2 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,408.0 | 7,276.0 | 1.16× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,081.0 | 934.0 | 1.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,519.0 | 3,903.0 | 1.16× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,631.9 | 8,304.4 | 1.16× faster |
| Output reuse: expm1 | 8 × 3, float64 | 364.8 | 314.1 | 1.16× faster |
| Output reuse: trunc | 512 × 3, float64 | 506.7 | 435.8 | 1.16× faster |
| bincount | 1,024 elements | 1,223.9 | 1,051.1 | 1.16× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,145.1 | 982.9 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 690.0 | 592.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 690.0 | 592.0 | 1.17× faster |
| pow | 1,024 elements | 7,137.7 | 6,119.9 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,104.0 | 2,661.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 690.0 | 591.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,773.0 | 2,363.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 188.6 | 160.7 | 1.17× faster |
| power | 1,024 elements | 7,144.5 | 6,087.4 | 1.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,661.0 | 2,266.5 | 1.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,660.5 | 2,266.0 | 1.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,971.0 | 1,675.0 | 1.18× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,095.0 | 10,276.0 | 1.18× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,145.5 | 7,769.0 | 1.18× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,047.0 | 7,670.0 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,278.0 | 1,082.0 | 1.18× faster |
| interp | 1,024 elements | 3,274.6 | 2,772.3 | 1.18× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,357.5 | 10,450.7 | 1.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,935.0 | 8,390.0 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,287.0 | 2,773.0 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 192.5 | 162.1 | 1.19× faster |
| Output reuse: arctan | 8 × 3, float64 | 349.6 | 293.8 | 1.19× faster |
| Output reuse: sign | 512 × 3, float64 | 871.5 | 729.6 | 1.19× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,711.6 | 6,434.8 | 1.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,180.0 | 984.0 | 1.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,180.0 | 983.5 | 1.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 887.0 | 739.0 | 1.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,180.0 | 983.0 | 1.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,180.0 | 983.0 | 1.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,180.0 | 983.0 | 1.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,180.0 | 983.0 | 1.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,182.5 | 985.0 | 1.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,180.5 | 983.0 | 1.20× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,546.3 | 5,441.7 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,243.0 | 7,670.0 | 1.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,618.6 | 10,460.4 | 1.21× faster |
| Array method: ravel | 1,024 elements | 105.7 | 87.6 | 1.21× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,353.7 | 5,264.4 | 1.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,595.0 | 2,978.0 | 1.21× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,997.0 | 9,932.0 | 1.21× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,620.0 | 8,752.0 | 1.21× faster |
| Arguments: array copy | 8 × 3, float64 | 172.3 | 141.9 | 1.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,876.0 | 2,363.0 | 1.22× faster |
| Array method: ravel | 3 elements | 100.2 | 82.3 | 1.22× faster |
| Arguments: bincount weights | 8 elements | 364.8 | 298.9 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.0 | 885.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,389.0 | 2,774.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,389.5 | 2,774.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,084.0 | 887.0 | 1.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,192.0 | 8,339.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,082.0 | 885.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,082.0 | 885.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.0 | 885.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.0 | 885.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,082.0 | 885.0 | 1.22× faster |
| zeros | 1,024 elements | 174.6 | 142.5 | 1.23× faster |
| log2 | 1,024 elements | 3,596.8 | 2,934.4 | 1.23× faster |
| Arguments: fromiter count | 512 Python integers | 7,083.3 | 5,776.1 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,773.0 | 2,260.0 | 1.23× faster |
| Output reuse: sin | 512 × 3, float64 | 5,968.6 | 4,864.1 | 1.23× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,574.0 | 1,279.0 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,153.0 | 2,562.0 | 1.23× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,573.0 | 1,278.0 | 1.23× faster |
| Output reuse: tan | 512 × 3, float64 | 5,918.0 | 4,803.3 | 1.23× faster |
| Output reuse: invert | 512 × 3, int64 | 537.0 | 435.8 | 1.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,069.0 | 1,675.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,817.0 | 8,752.0 | 1.24× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,033.6 | 831.0 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,446.2 | 1,157.8 | 1.25× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,478.0 | 1,183.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,027.0 | 822.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,027.0 | 822.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,475.0 | 1,180.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,475.0 | 1,180.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 985.0 | 788.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 985.0 | 788.0 | 1.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,229.0 | 983.0 | 1.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,229.0 | 983.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,027.0 | 821.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 986.0 | 788.0 | 1.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 986.0 | 788.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 162.2 | 129.5 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,978.5 | 2,362.0 | 1.26× faster |
| Output reuse: exp | 8 × 3, float64 | 339.5 | 268.5 | 1.26× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,238.0 | 3,350.0 | 1.27× faster |
| Output reuse: signbit | 512 × 3, float64 | 385.0 | 304.0 | 1.27× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 936.0 | 739.0 | 1.27× faster |
| amax | 1,024 elements | 1,003.6 | 790.1 | 1.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,377.0 | 1,082.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,377.0 | 1,082.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.0 | 1,082.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,380.0 | 1,084.0 | 1.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,377.0 | 1,081.0 | 1.27× faster |
| log | 1,024 elements | 3,587.1 | 2,809.7 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,543.5 | 2,773.0 | 1.28× faster |
| operator.right shift | 1,024 elements | 525.9 | 410.5 | 1.28× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 506.7 | 395.2 | 1.28× faster |
| Arguments: array copy | 512 × 3, float64 | 182.4 | 141.9 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,697.0 | 2,876.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 887.0 | 690.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,697.0 | 2,875.5 | 1.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,184.0 | 2,465.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,184.0 | 2,465.0 | 1.29× faster |
| Output reuse: negative | 512 × 3, float64 | 537.1 | 415.5 | 1.29× faster |
| in-place mod | 1,024 elements | 2,229.0 | 1,723.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,082.0 | 836.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,082.0 | 836.0 | 1.29× faster |
| float64 | scalar 3 | 107.9 | 83.1 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.0 | 984.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,278.0 | 984.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,278.0 | 984.0 | 1.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,281.0 | 986.0 | 1.30× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,281.0 | 986.0 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,278.5 | 984.0 | 1.30× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,278.5 | 984.0 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.0 | 983.5 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,279.0 | 984.0 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,279.0 | 984.0 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,278.5 | 983.5 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,277.9 | 983.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,277.9 | 983.0 | 1.30× faster |
| in-place power | 1,024 elements | 1,317.0 | 1,013.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.0 | 983.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.0 | 983.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.0 | 983.0 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.0 | 983.0 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.0 | 983.0 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,279.0 | 983.5 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,278.5 | 983.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,279.0 | 983.0 | 1.30× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,489.0 | 7,277.0 | 1.30× faster |
| right shift | 1,024 elements | 571.4 | 437.4 | 1.31× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 206.7 | 158.2 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,493.0 | 2,671.0 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,493.0 | 2,671.0 | 1.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,858.0 | 2,168.0 | 1.32× faster |
| Arguments: empty like shape | 512 × 3, float64 | 334.4 | 253.3 | 1.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,389.0 | 2,567.0 | 1.32× faster |
| Output reuse: arcsin | 8 × 3, float64 | 415.5 | 314.1 | 1.32× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,544.0 | 2,670.0 | 1.33× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 633.3 | 476.2 | 1.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,558.1 | 16,943.2 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,182.0 | 887.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,182.0 | 887.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,180.0 | 885.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,180.0 | 885.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,180.0 | 885.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,180.0 | 885.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,180.0 | 885.0 | 1.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,180.0 | 885.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,180.0 | 885.0 | 1.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,380.0 | 1,035.0 | 1.33× faster |
| in-place bitwise xor | 1,024 elements | 1,216.0 | 912.0 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,707.0 | 8,030.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,287.0 | 2,465.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,154.0 | 2,365.0 | 1.33× faster |
| Output reuse: trunc | 8 × 3, float64 | 283.8 | 212.8 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,183.0 | 887.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,183.0 | 887.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,027.0 | 770.0 | 1.33× faster |
| amin | 1,024 elements | 1,061.0 | 794.2 | 1.34× faster |
| hypot | 1,024 elements | 4,025.9 | 3,005.6 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,637.0 | 7,178.0 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,174.5 | 873.8 | 1.34× faster |
| Output reuse: exp | 512 × 3, float64 | 4,702.0 | 3,490.9 | 1.35× faster |
| nvarray | 3 elements | 125.3 | 93.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,184.5 | 2,362.0 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,758.5 | 7,979.0 | 1.35× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,327.5 | 983.5 | 1.35× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 957.6 | 709.4 | 1.35× faster |
| logical and | 1,024 elements | 736.8 | 545.4 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,930.0 | 3,646.5 | 1.35× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,131.0 | 836.0 | 1.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,262.0 | 1,672.0 | 1.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,059.0 | 6,691.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,314.0 | 3,184.0 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 192.6 | 141.8 | 1.36× faster |
| multiply | 1,024 elements | 450.7 | 331.6 | 1.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,081.0 | 2,259.5 | 1.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,081.5 | 2,259.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,876.0 | 2,106.0 | 1.37× faster |
| add | 1,024 elements | 425.8 | 311.4 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,557.0 | 1,869.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.0 | 934.0 | 1.37× faster |
| random.rand | 1,024 elements | 3,819.0 | 2,789.0 | 1.37× faster |
| trunc | 1,024 elements | 397.8 | 290.4 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,295.0 | 7,515.0 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,081.0 | 787.0 | 1.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.5 | 787.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.0 | 787.0 | 1.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.0 | 787.0 | 1.37× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,082.0 | 787.0 | 1.37× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,082.0 | 787.0 | 1.37× faster |
| in-place floor divide | 3 elements | 1,115.0 | 811.0 | 1.37× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,389.0 | 2,465.0 | 1.37× faster |
| where(condition): 1d | 8 elements | 325.2 | 236.5 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,084.0 | 788.0 | 1.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,084.0 | 788.0 | 1.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,084.0 | 788.0 | 1.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,084.0 | 788.0 | 1.38× faster |
| in-place mod | 3 elements | 1,115.0 | 810.5 | 1.38× faster |
| subtract | 1,024 elements | 460.5 | 334.3 | 1.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,025.5 | 3,646.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,858.0 | 2,069.0 | 1.38× faster |
| exp | 1,024 elements | 3,196.9 | 2,311.5 | 1.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 904.7 | 653.9 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 887.0 | 640.5 | 1.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,266.0 | 4,519.0 | 1.39× faster |
| logical xor | 1,024 elements | 851.5 | 613.9 | 1.39× faster |
| isfinite | 1,024 elements | 307.6 | 220.5 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,346.5 | 7,413.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,376.0 | 984.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.0 | 984.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,379.0 | 986.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,438.0 | 1,028.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,377.0 | 984.0 | 1.40× faster |
| arange | 1,024 elements | 593.5 | 424.1 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 851.2 | 608.1 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.0 | 983.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,377.0 | 983.5 | 1.40× faster |
| Output reuse: negative | 8 × 3, float64 | 283.7 | 202.6 | 1.40× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,376.5 | 983.0 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,376.5 | 983.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,377.0 | 983.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,377.0 | 983.0 | 1.40× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,377.0 | 983.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,377.0 | 983.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.0 | 983.0 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,377.0 | 983.0 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,377.0 | 983.0 | 1.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,377.0 | 983.0 | 1.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,377.0 | 983.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,380.0 | 985.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,380.0 | 985.0 | 1.40× faster |
| integer negative | 1,024 elements, int64 | 355.3 | 253.6 | 1.40× faster |
| concatenate | 3 elements | 327.4 | 233.6 | 1.40× faster |
| random.seed | seed value | 1,358.0 | 966.2 | 1.41× faster |
| empty | 1,024 elements | 148.5 | 105.5 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,824.0 | 2,003.0 | 1.41× faster |
| floor | 1,024 elements | 364.5 | 258.5 | 1.41× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,180.0 | 836.0 | 1.41× faster |
| Output reuse: isinf | 512 × 3, float64 | 486.4 | 344.6 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,365.0 | 1,675.5 | 1.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,183.0 | 838.0 | 1.41× faster |
| Arguments: fromiter count | 8 Python integers | 608.1 | 430.7 | 1.41× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,380.9 | 3,810.2 | 1.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,182.5 | 837.0 | 1.41× faster |
| abs | 1,024 elements | 343.0 | 242.7 | 1.41× faster |
| Array method: reshape | 3 elements | 156.9 | 110.8 | 1.42× faster |
| sqrt out | 512 elements | 501.5 | 354.0 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,351.0 | 2,365.0 | 1.42× faster |
| remainder | 1,024 elements | 4,438.1 | 3,123.0 | 1.42× faster |
| isinf | 1,024 elements | 313.7 | 220.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 985.0 | 690.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,027.0 | 719.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,027.0 | 719.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,027.0 | 719.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,027.0 | 719.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,027.0 | 719.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,027.0 | 719.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,027.0 | 719.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,081.0 | 2,157.0 | 1.43× faster |
| rint | 1,024 elements | 370.0 | 259.0 | 1.43× faster |
| in-place bitwise or | 3 elements | 1,013.0 | 709.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 986.0 | 690.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,475.0 | 1,032.0 | 1.43× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,239.5 | 1,565.6 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 986.0 | 689.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 986.0 | 689.0 | 1.43× faster |
| isnan | 1,024 elements | 315.2 | 220.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,389.0 | 2,363.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,390.0 | 2,362.5 | 1.43× faster |
| linalg.det | 32 × 32 | 5,901.0 | 4,111.4 | 1.44× faster |
| empty | 3 elements | 121.9 | 84.9 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,266.0 | 1,577.0 | 1.44× faster |
| Output reuse: take | 8 × 3, float64 | 977.9 | 679.0 | 1.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.0 | 885.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.0 | 885.0 | 1.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.0 | 885.0 | 1.44× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.0 | 885.0 | 1.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.0 | 885.0 | 1.44× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,278.0 | 885.0 | 1.44× faster |
| in-place bitwise or | 1,024 elements | 1,317.0 | 912.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,281.0 | 887.0 | 1.44× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,281.0 | 887.0 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,279.0 | 885.0 | 1.45× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,279.0 | 885.0 | 1.45× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,279.0 | 885.0 | 1.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 924.3 | 639.1 | 1.45× faster |
| fromiter | 1,024 elements | 13,662.7 | 9,445.7 | 1.45× faster |
| Output reuse: log2 | 8 × 3, float64 | 344.6 | 238.2 | 1.45× faster |
| unique | 1,024 elements | 7,724.4 | 5,329.0 | 1.45× faster |
| ceil | 1,024 elements | 365.4 | 252.0 | 1.45× faster |
| Output reuse: arccos | 8 × 3, float64 | 440.8 | 304.0 | 1.45× faster |
| nvarray | 1,024 elements | 194.7 | 134.1 | 1.45× faster |
| absolute | 1,024 elements | 362.6 | 249.3 | 1.45× faster |
| Output reuse: log | 512 × 3, float64 | 5,380.9 | 3,688.6 | 1.46× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,708.8 | 2,538.5 | 1.46× faster |
| array | 3 elements | 223.2 | 152.5 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,698.4 | 1,841.0 | 1.47× faster |
| integer remainder | 1,024 elements, int64 | 1,564.4 | 1,065.4 | 1.47× faster |
| flip | 1,024 elements | 354.3 | 241.2 | 1.47× faster |
| square | 1,024 elements | 388.7 | 264.6 | 1.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 253.3 | 172.3 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,463.0 | 1,675.0 | 1.47× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 820.9 | 557.4 | 1.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,996.8 | 16,972.6 | 1.47× faster |
| concatenate | 1,024 elements | 593.0 | 402.4 | 1.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,380.0 | 936.0 | 1.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,380.0 | 936.0 | 1.47× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,041.0 | 16,962.8 | 1.48× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.9 | 562.4 | 1.48× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,646.0 | 2,465.0 | 1.48× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,094.4 | 739.8 | 1.48× faster |
| Output reuse: log | 8 × 3, float64 | 405.3 | 273.6 | 1.48× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 825.9 | 557.4 | 1.48× faster |
| squeeze | 1 × 3 | 237.7 | 160.1 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,153.0 | 2,119.0 | 1.49× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,595.0 | 2,414.0 | 1.49× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 739.7 | 496.5 | 1.49× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.9 | 557.4 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,092.1 | 3,415.0 | 1.49× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,257.4 | 16,923.4 | 1.49× faster |
| negative | 1,024 elements | 358.4 | 239.9 | 1.49× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 886.0 | 592.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 887.0 | 592.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 887.0 | 592.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,232.0 | 822.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,180.0 | 787.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,183.0 | 789.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,183.0 | 788.9 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 425.6 | 283.8 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,182.5 | 788.5 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,950.0 | 1,967.0 | 1.50× faster |
| Output reuse: clip | 512 × 3, float64 | 1,763.2 | 1,175.5 | 1.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,005.0 | 2,670.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,182.0 | 788.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,330.5 | 887.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,182.0 | 788.0 | 1.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,035.0 | 690.0 | 1.50× faster |
| Arguments: transpose axes | 512 × 3, float64 | 471.2 | 314.1 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,698.0 | 2,465.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,698.0 | 2,465.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,081.5 | 2,054.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,180.0 | 786.5 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,082.0 | 2,054.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,478.0 | 985.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,478.0 | 985.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,475.0 | 983.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,475.0 | 983.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,475.0 | 983.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,475.0 | 983.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,475.0 | 983.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,475.0 | 983.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,182.5 | 788.0 | 1.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,974.1 | 1,981.1 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,183.0 | 788.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,183.0 | 788.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,183.0 | 788.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,183.0 | 788.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,183.0 | 788.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,183.0 | 788.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,183.0 | 788.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,183.0 | 788.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,183.0 | 788.0 | 1.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,074.1 | 715.0 | 1.50× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,720.5 | 3,793.9 | 1.51× faster |
| var | 1,024 elements | 5,068.6 | 3,352.2 | 1.51× faster |
| Output reuse: vecdot | 8 × 3, float64 | 506.7 | 334.4 | 1.52× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,632.0 | 3,055.0 | 1.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,797.5 | 1,181.0 | 1.52× faster |
| float64 | scalar 1,024 | 126.7 | 83.1 | 1.52× faster |
| atleast 1d | 1,024 elements | 182.4 | 119.6 | 1.53× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.0 | 836.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,557.0 | 1,672.0 | 1.53× faster |
| Output reuse: round | 512 × 3, float64 | 993.1 | 648.6 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,266.0 | 1,478.5 | 1.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,261.5 | 1,475.0 | 1.53× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,715.6 | 3,724.9 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,662.5 | 8,236.0 | 1.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 608.0 | 395.2 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,646.0 | 2,365.0 | 1.54× faster |
| operator.floordiv | 1,024 elements | 1,140.4 | 739.7 | 1.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,547.0 | 3,595.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,473.0 | 6,785.0 | 1.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,271.9 | 17,018.6 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,675.0 | 1,084.0 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,676.0 | 1,084.0 | 1.55× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,676.0 | 1,084.0 | 1.55× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,202.5 | 2,070.0 | 1.55× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.9 | 537.0 | 1.55× faster |
| less | 1,024 elements | 382.8 | 247.3 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,184.0 | 2,054.0 | 1.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,524.5 | 983.0 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 387.3 | 249.6 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,814.0 | 3,745.0 | 1.55× faster |
| degrees | 3 elements | 207.3 | 133.5 | 1.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,379.0 | 887.0 | 1.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.0 | 885.0 | 1.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,376.0 | 885.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,759.0 | 1,774.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,376.5 | 885.0 | 1.56× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 425.6 | 273.6 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,089.0 | 6,485.5 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,380.0 | 887.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,380.0 | 887.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,380.0 | 887.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,380.0 | 887.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,380.0 | 887.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,380.0 | 887.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,380.0 | 887.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,380.0 | 887.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,380.0 | 887.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,380.0 | 887.0 | 1.56× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,380.0 | 887.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.0 | 885.0 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.0 | 885.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,754.0 | 1,770.0 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,377.0 | 885.0 | 1.56× faster |
| deg2rad | 3 elements | 208.4 | 133.9 | 1.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,598.0 | 3,594.5 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,380.0 | 886.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,843.0 | 2,464.0 | 1.56× faster |
| add | 3 elements | 233.6 | 149.6 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,229.0 | 787.0 | 1.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,229.0 | 787.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,229.0 | 787.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,458.0 | 1,573.5 | 1.56× faster |
| where(condition): 2d | 8 × 2 | 492.7 | 315.3 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,696.0 | 2,365.0 | 1.56× faster |
| fabs | 3 elements | 212.3 | 135.8 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,232.0 | 788.0 | 1.56× faster |
| multiply | 3 elements | 237.0 | 151.5 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,697.0 | 2,363.0 | 1.56× faster |
| radians | 3 elements | 210.3 | 134.4 | 1.56× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,607.0 | 16,998.9 | 1.57× faster |
| integer mod | 1,024 elements, int64 | 1,547.5 | 988.1 | 1.57× faster |
| rad2deg | 3 elements | 209.1 | 133.5 | 1.57× faster |
| integer positive | 1,024 elements, int64 | 426.9 | 272.5 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 392.2 | 250.1 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 386.2 | 246.1 | 1.57× faster |
| Output reuse: left shift | 8 × 3, int64 | 461.1 | 293.8 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 392.6 | 250.1 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,389.5 | 2,157.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,252.0 | 2,069.0 | 1.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,170.5 | 7,104.0 | 1.57× faster |
| in-place bitwise xor | 3 elements | 1,115.0 | 709.0 | 1.57× faster |
| in-place left shift | 3 elements | 1,115.0 | 709.0 | 1.57× faster |
| iterable | 3 elements | 112.5 | 71.5 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,341.0 | 3,390.0 | 1.58× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,697.9 | 16,943.1 | 1.58× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,211.0 | 2,671.0 | 1.58× faster |
| signbit | 1,024 elements | 288.9 | 183.0 | 1.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,791.4 | 16,953.0 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,829.0 | 3,055.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,351.0 | 2,118.5 | 1.58× faster |
| less equal | 1,024 elements | 390.9 | 246.7 | 1.58× faster |
| Array method: copy | 3 elements | 166.4 | 105.0 | 1.58× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.1 | 293.9 | 1.59× faster |
| atleast 1d | 3 elements | 185.0 | 116.6 | 1.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,655.0 | 1,672.0 | 1.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,655.0 | 1,672.0 | 1.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,655.0 | 1,672.0 | 1.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,655.0 | 1,672.0 | 1.59× faster |
| count nonzero | 1,024 elements | 498.2 | 313.7 | 1.59× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,655.0 | 1,671.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,163.0 | 5,766.0 | 1.59× faster |
| power | 3 elements | 271.8 | 171.0 | 1.59× faster |
| integer operator.negative | 1,024 elements, int64 | 399.7 | 251.4 | 1.59× faster |
| sin out | 8 elements | 344.2 | 216.4 | 1.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,595.0 | 2,260.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,595.0 | 2,260.0 | 1.59× faster |
| Output reuse: degrees | 8 × 3, float64 | 354.7 | 222.9 | 1.59× faster |
| pow | 3 elements | 273.4 | 171.8 | 1.59× faster |
| Array method: flatten | 3 elements | 163.6 | 102.8 | 1.59× faster |
| greater equal | 1,024 elements | 393.6 | 247.3 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,633.0 | 7,309.0 | 1.59× faster |
| mod | 3 elements | 263.2 | 165.3 | 1.59× faster |
| floor divide | 1,024 elements | 4,486.1 | 2,815.6 | 1.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,728.0 | 4,211.0 | 1.60× faster |
| integer divmod | 1,024 elements, int64 | 1,856.9 | 1,161.7 | 1.60× faster |
| equal | 1,024 elements | 388.8 | 243.1 | 1.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,643.0 | 1,027.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,440.5 | 5,900.5 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 891.7 | 557.3 | 1.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,365.0 | 1,478.0 | 1.60× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,171.9 | 10,106.2 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,577.0 | 985.5 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,287.0 | 2,054.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,287.0 | 2,054.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,259.0 | 7,031.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,376.0 | 7,103.5 | 1.60× faster |
| greater | 1,024 elements | 393.1 | 244.8 | 1.61× faster |
| around.decimals | 1,024 elements | 2,141.2 | 1,333.2 | 1.61× faster |
| arcsinh | 3 elements | 222.5 | 138.4 | 1.61× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,587.5 | 987.2 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 2,428.9 | 1,508.3 | 1.61× faster |
| trunc | 3 elements | 217.9 | 135.3 | 1.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,851.5 | 1,770.0 | 1.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,429.0 | 887.0 | 1.61× faster |
| Output reuse: divide | 512 × 3, float64 | 653.6 | 405.3 | 1.61× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,174.6 | 4,448.6 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,646.0 | 2,259.0 | 1.61× faster |
| round.decimals | 1,024 elements | 2,125.0 | 1,315.9 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,069.0 | 1,281.0 | 1.62× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 425.6 | 263.5 | 1.62× faster |
| integer abs | 1,024 elements, int64 | 427.3 | 264.2 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,649.0 | 3,492.5 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 344.6 | 212.8 | 1.62× faster |
| Output reuse: logical not | 8 × 3, float64 | 344.6 | 212.8 | 1.62× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,549.4 | 4,656.4 | 1.62× faster |
| integer operator.greater equal | 1,024 elements, int64 | 400.0 | 246.6 | 1.62× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,281.0 | 789.0 | 1.62× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,281.0 | 789.0 | 1.62× faster |
| iterable | 1,024 elements | 113.5 | 69.9 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.0 | 787.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.0 | 787.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,278.0 | 787.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,335.0 | 822.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.5 | 787.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,281.0 | 788.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,005.5 | 2,465.0 | 1.62× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,850.3 | 4,215.5 | 1.63× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,279.0 | 787.0 | 1.63× faster |
| Output reuse: concatenate | 8 × 3, float64 | 526.9 | 324.2 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,281.0 | 788.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,281.0 | 788.0 | 1.63× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,562.0 | 1,576.0 | 1.63× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,335.0 | 821.0 | 1.63× faster |
| vecdot | 1,024 elements | 787.1 | 484.0 | 1.63× faster |
| Array method: astype | 1,024 elements | 452.5 | 278.2 | 1.63× faster |
| invert | 1,024 elements | 429.1 | 263.8 | 1.63× faster |
| divmod | 1,024 elements | 5,139.1 | 3,156.7 | 1.63× faster |
| subtract | 3 elements | 254.0 | 156.0 | 1.63× faster |
| integer operator.less equal | 1,024 elements, int64 | 409.5 | 251.4 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,184.0 | 1,952.0 | 1.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,048.0 | 1,868.5 | 1.63× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 474.6 | 290.7 | 1.63× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,188.0 | 2,562.0 | 1.63× faster |
| mod | 1,024 elements | 5,200.4 | 3,180.7 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,848.5 | 1,130.0 | 1.64× faster |
| Arguments: take clip | 512 × 3, float64 | 1,915.3 | 1,170.4 | 1.64× faster |
| Array method: copy | 1,024 elements | 314.2 | 192.0 | 1.64× faster |
| ndim | 1,024 elements | 143.9 | 87.7 | 1.64× faster |
| left shift | 1,024 elements | 497.9 | 303.3 | 1.64× faster |
| integer subtract | 1,024 elements, int64 | 461.4 | 280.9 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,266.0 | 1,379.0 | 1.64× faster |
| Output reuse: floor | 8 × 3, float64 | 283.7 | 172.2 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 413.7 | 251.1 | 1.65× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,315.5 | 798.2 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,389.0 | 2,054.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,903.0 | 2,363.0 | 1.65× faster |
| square | 3 elements | 214.4 | 129.7 | 1.65× faster |
| argmax | 1,024 elements | 1,035.4 | 625.9 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,883.5 | 5,971.0 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,612.0 | 1,577.0 | 1.66× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,104.0 | 1,872.0 | 1.66× faster |
| integer operator.greater | 1,024 elements, int64 | 414.1 | 249.5 | 1.66× faster |
| Array method: flatten | 1,024 elements | 318.6 | 191.8 | 1.66× faster |
| sign | 1,024 elements | 684.5 | 411.7 | 1.66× faster |
| bitwise and | 1,024 elements | 468.7 | 281.7 | 1.66× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 985.0 | 592.0 | 1.66× faster |
| operator.divmod | 1,024 elements | 1,921.1 | 1,154.1 | 1.66× faster |
| in-place right shift | 3 elements | 1,013.0 | 608.0 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 456.0 | 273.6 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,950.0 | 1,770.0 | 1.67× faster |
| sum method: out | 8 × 4 × 3, float64 | 885.0 | 531.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,449.0 | 2,069.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 986.0 | 591.0 | 1.67× faster |
| operator.left shift | 1,024 elements | 521.8 | 312.3 | 1.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,468.0 | 2,670.0 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 364.8 | 217.9 | 1.67× faster |
| Output reuse: add | 512 × 3, float64 | 679.0 | 405.4 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,153.0 | 1,873.0 | 1.68× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,576.0 | 936.0 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,154.0 | 1,872.0 | 1.68× faster |
| bincount | 3 elements | 248.8 | 147.5 | 1.69× faster |
| random.uniform | 1,024 elements | 4,789.3 | 2,833.1 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,519.0 | 2,670.5 | 1.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,265.0 | 1,338.0 | 1.69× faster |
| not equal | 1,024 elements | 455.0 | 268.3 | 1.70× faster |
| Output reuse: rint | 8 × 3, float64 | 283.7 | 167.2 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,519.0 | 3,252.0 | 1.70× faster |
| Output reuse: subtract | 512 × 3, float64 | 689.0 | 405.3 | 1.70× faster |
| Output reuse: multiply | 512 × 3, float64 | 689.0 | 405.3 | 1.70× faster |
| integer absolute | 1,024 elements, int64 | 423.5 | 248.9 | 1.70× faster |
| integer not equal | 1,024 elements, int64 | 422.6 | 248.1 | 1.70× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,533.0 | 2,660.0 | 1.70× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,061.5 | 9,998.2 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,449.0 | 2,020.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,020.0 | 1,183.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,211.0 | 2,465.0 | 1.71× faster |
| take | 1,024 elements | 1,352.9 | 790.3 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,182.0 | 690.1 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,232.0 | 719.0 | 1.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,360.0 | 1,377.0 | 1.71× faster |
| Arguments: take wrap | 8 × 3, float64 | 729.7 | 425.6 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 474.8 | 276.9 | 1.71× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,183.0 | 689.0 | 1.72× faster |
| flip | 3 elements | 351.7 | 204.7 | 1.72× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,150.2 | 668.8 | 1.72× faster |
| fmin | 3 elements | 253.4 | 147.0 | 1.72× faster |
| bitwise xor | 1,024 elements | 468.4 | 271.7 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,927.0 | 2,857.5 | 1.72× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,534.7 | 9,008.8 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,903.0 | 2,260.0 | 1.73× faster |
| bitwise not | 1,024 elements | 428.2 | 247.8 | 1.73× faster |
| integer less | 1,024 elements, int64 | 401.3 | 231.8 | 1.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,557.0 | 1,475.0 | 1.73× faster |
| operator.xor | 1,024 elements | 478.4 | 275.5 | 1.74× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 405.4 | 233.1 | 1.74× faster |
| Output reuse: floor divide | 8 × 3, float64 | 476.3 | 273.6 | 1.74× faster |
| integer minimum | 1,024 elements, int64 | 411.0 | 236.0 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 547.2 | 314.1 | 1.74× faster |
| integer add | 1,024 elements, int64 | 473.2 | 271.4 | 1.74× faster |
| Output reuse: cos | 8 × 3, float64 | 415.5 | 238.2 | 1.74× faster |
| bitwise invert | 1,024 elements | 431.4 | 247.3 | 1.74× faster |
| in-place bitwise and | 1,024 elements | 1,418.0 | 811.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,379.0 | 788.5 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,376.5 | 787.0 | 1.75× faster |
| sqrt out | 8 elements | 275.3 | 157.4 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,380.0 | 789.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,759.0 | 1,577.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,759.0 | 1,577.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,070.0 | 1,183.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,392.0 | 3,081.5 | 1.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,033.0 | 2,876.0 | 1.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,379.0 | 788.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,379.0 | 788.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,379.0 | 788.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,314.0 | 2,465.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,760.0 | 1,577.0 | 1.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,380.0 | 788.5 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,595.0 | 2,054.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,954.5 | 2,259.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,380.0 | 788.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,380.0 | 788.0 | 1.75× faster |
| Array method: all | 1,024 elements | 758.7 | 432.1 | 1.76× faster |
| integer operator.not equal | 1,024 elements, int64 | 434.2 | 247.0 | 1.76× faster |
| logical not | 1,024 elements | 652.8 | 371.1 | 1.76× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,245.5 | 4,109.1 | 1.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,641.0 | 7,721.0 | 1.77× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,234.1 | 698.2 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,363.0 | 1,335.0 | 1.77× faster |
| integer operator.add | 1,024 elements, int64 | 480.8 | 271.3 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,055.9 | 2,288.6 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,843.0 | 2,168.0 | 1.77× faster |
| Output reuse: divide | 8 × 3, float64 | 395.2 | 222.9 | 1.77× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,843.0 | 2,167.5 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,390.0 | 6,982.0 | 1.77× faster |
| floor divide | 3 elements | 244.9 | 138.0 | 1.77× faster |
| integer multiply | 1,024 elements, int64 | 620.3 | 349.4 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,577.0 | 887.0 | 1.78× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,643.5 | 924.0 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 421.7 | 236.9 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,211.5 | 2,362.0 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 249.7 | 140.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,463.0 | 1,380.0 | 1.78× faster |
| prod | 1,024 elements | 1,998.3 | 1,119.5 | 1.78× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,458.0 | 1,377.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,463.0 | 1,379.5 | 1.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,232.0 | 690.0 | 1.79× faster |
| 2D vector component-wise multiplication | pre-existing rows | 248.8 | 139.3 | 1.79× faster |
| 2D vector subtraction | pre-existing rows | 249.6 | 139.7 | 1.79× faster |
| 3D vector component-wise multiplication | pre-existing rows | 251.3 | 140.6 | 1.79× faster |
| indices | 32 × 32 | 2,305.9 | 1,288.8 | 1.79× faster |
| Output reuse: square | 8 × 3, float64 | 344.6 | 192.5 | 1.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,213.0 | 1,236.0 | 1.79× faster |
| 2D vector addition | pre-existing rows | 249.4 | 139.2 | 1.79× faster |
| integer operator.subtract | 1,024 elements, int64 | 490.6 | 273.8 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,999.0 | 1,672.0 | 1.79× faster |
| 3D vector addition | pre-existing rows | 249.9 | 139.3 | 1.79× faster |
| copysign | 3 elements | 265.6 | 148.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,552.5 | 5,868.5 | 1.80× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 638.4 | 354.7 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,655.0 | 1,475.0 | 1.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,655.0 | 1,475.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,698.0 | 2,054.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,661.0 | 1,478.0 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,824.0 | 1,013.0 | 1.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,774.0 | 985.0 | 1.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,324.5 | 6,280.0 | 1.80× faster |
| integer operator.multiply | 1,024 elements, int64 | 630.3 | 349.2 | 1.80× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,746.2 | 1,520.1 | 1.81× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,463.3 | 808.1 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,852.0 | 1,574.0 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,852.0 | 1,573.5 | 1.81× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,006.0 | 2,208.0 | 1.81× faster |
| integer operator.invert | 1,024 elements, int64 | 453.4 | 249.8 | 1.82× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 405.4 | 222.9 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,048.0 | 1,672.0 | 1.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,049.0 | 1,672.0 | 1.82× faster |
| Output reuse: sin | 8 × 3, float64 | 425.6 | 233.1 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,538.0 | 7,412.5 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,913.0 | 5,971.0 | 1.83× faster |
| atleast 2d | 3 elements | 328.9 | 179.9 | 1.83× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,428.8 | 780.3 | 1.83× faster |
| array split | 1,024 elements | 4,361.0 | 2,380.4 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,265.0 | 1,236.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,084.0 | 591.5 | 1.83× faster |
| Output reuse: power | 8 × 3, float64 | 557.3 | 304.0 | 1.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,245.0 | 1,770.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,192.0 | 5,559.0 | 1.83× faster |
| in-place bitwise and | 3 elements | 1,115.0 | 608.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,084.0 | 591.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,084.0 | 591.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,084.0 | 591.0 | 1.83× faster |
| fromiter | 3 elements | 446.6 | 243.3 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,518.0 | 3,006.0 | 1.84× faster |
| Output reuse: abs | 8 × 3, float64 | 344.6 | 187.5 | 1.84× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 521.9 | 283.7 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,449.0 | 1,873.0 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,449.0 | 1,872.5 | 1.84× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,823.1 | 4,246.0 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.5 | 1,573.5 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,930.0 | 2,670.0 | 1.85× faster |
| log | 3 elements | 219.4 | 118.6 | 1.85× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,037.5 | 560.6 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,235.0 | 1,746.0 | 1.85× faster |
| var | 3 elements | 4,836.4 | 2,609.5 | 1.85× faster |
| in-place right shift | 1,024 elements | 1,317.0 | 710.0 | 1.85× faster |
| arctan2 | 3 elements | 249.5 | 134.5 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,281.0 | 690.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,557.0 | 1,377.0 | 1.86× faster |
| logical or | 3 elements | 241.8 | 130.2 | 1.86× faster |
| integer pow | 1,024 elements, int64 | 1,299.2 | 699.2 | 1.86× faster |
| log2 | 3 elements | 220.5 | 118.6 | 1.86× faster |
| operator.divmod | 3 elements | 562.1 | 302.3 | 1.86× faster |
| ndim | 3 elements | 162.2 | 87.2 | 1.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,027.3 | 14,514.2 | 1.86× faster |
| atleast 2d | 1,024 elements | 322.8 | 173.3 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,211.5 | 2,260.0 | 1.86× faster |
| arange | 3 elements | 275.3 | 147.7 | 1.86× faster |
| Arguments: take clip | 8 × 3, float64 | 831.0 | 445.8 | 1.86× faster |
| logical xor | 3 elements | 245.7 | 131.8 | 1.86× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,759.0 | 1,478.0 | 1.87× faster |
| integer divide | 1,024 elements, int64 | 1,196.9 | 639.3 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,956.0 | 1,577.0 | 1.87× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,541.0 | 822.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,427.0 | 6,074.5 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 324.2 | 172.3 | 1.88× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,147.0 | 1,672.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,287.0 | 1,746.0 | 1.88× faster |
| divide | 3 elements | 233.0 | 123.6 | 1.89× faster |
| true divide | 3 elements | 251.7 | 133.5 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,067.0 | 5,868.0 | 1.89× faster |
| integer operator.power | 1,024 elements, int64 | 1,337.0 | 708.8 | 1.89× faster |
| integer divmod | 3 elements, int64 | 521.8 | 276.2 | 1.89× faster |
| fmax | 3 elements | 272.1 | 143.9 | 1.89× faster |
| rint | 3 elements | 233.2 | 123.2 | 1.89× faster |
| frombuffer.writable | 3 elements | 198.7 | 104.9 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,698.0 | 1,951.5 | 1.89× faster |
| sinh | 3 elements | 256.4 | 135.3 | 1.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,704.0 | 1,426.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,324.0 | 5,971.0 | 1.90× faster |
| argmin | 1,024 elements | 1,060.2 | 559.0 | 1.90× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,946.8 | 14,711.0 | 1.90× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,117.9 | 1,114.7 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,903.0 | 2,054.0 | 1.90× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,952.0 | 1,027.0 | 1.90× faster |
| where(condition): 1d | 512 elements | 1,143.1 | 601.1 | 1.90× faster |
| empty like | 3 elements | 210.3 | 110.5 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 618.1 | 324.2 | 1.91× faster |
| remainder | 3 elements | 277.9 | 145.7 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,162.0 | 1,132.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,362.5 | 1,233.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,362.5 | 1,233.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,702.0 | 6,097.0 | 1.92× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 13,044.5 | 6,779.0 | 1.92× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,044.5 | 6,779.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,891.0 | 6,177.0 | 1.93× faster |
| maximum | 3 elements | 225.0 | 116.7 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,655.0 | 1,377.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,655.0 | 1,377.0 | 1.93× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,900.0 | 983.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,851.0 | 1,475.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,942.0 | 6,177.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 1,278.0 | 660.3 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 314.1 | 162.2 | 1.94× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,055.0 | 1,577.0 | 1.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 628.3 | 324.3 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 334.4 | 172.3 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 334.4 | 172.2 | 1.94× faster |
| integer true divide | 1,024 elements, int64 | 1,217.9 | 626.7 | 1.94× faster |
| log10 | 3 elements | 247.3 | 127.2 | 1.94× faster |
| frombuffer | 3 elements | 201.2 | 103.4 | 1.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,357.0 | 7,375.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,314.0 | 2,207.5 | 1.95× faster |
| Array method: astype | 3 elements | 219.5 | 112.3 | 1.95× faster |
| interp.periodic | 1,024 elements | 22,983.7 | 11,752.2 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,238.0 | 2,670.0 | 1.96× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 537.1 | 273.6 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,710.0 | 1,379.0 | 1.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,670.0 | 7,464.0 | 1.97× faster |
| floor | 3 elements | 212.3 | 107.9 | 1.97× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,941.3 | 985.5 | 1.97× faster |
| bitwise xor | 3 elements | 215.0 | 109.1 | 1.97× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,057.0 | 2,054.0 | 1.98× faster |
| linalg.norm | 1,024 elements | 1,092.8 | 553.2 | 1.98× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,041.9 | 1,033.6 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,468.0 | 2,260.0 | 1.98× faster |
| integer pow | 3 elements, int64 | 228.0 | 115.3 | 1.98× faster |
| log1p | 3 elements | 248.8 | 125.7 | 1.98× faster |
| integer operator.absolute | 1,024 elements, int64 | 447.3 | 225.2 | 1.99× faster |
| split | 1,024 elements | 4,839.9 | 2,436.7 | 1.99× faster |
| right shift | 3 elements | 239.7 | 120.5 | 1.99× faster |
| copy | 1,024 elements | 451.6 | 227.0 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,708.9 | 1,863.6 | 1.99× faster |
| unique: return counts | 512 elements | 6,459.6 | 3,242.1 | 1.99× faster |
| logical and | 3 elements | 240.9 | 120.8 | 1.99× faster |
| in-place left shift | 1,024 elements | 1,418.0 | 710.0 | 2.00× faster |
| minimum | 3 elements | 255.9 | 128.1 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,577.0 | 789.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,853.0 | 927.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,059.0 | 1,030.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,153.0 | 1,577.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,343.0 | 1,672.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,903.1 | 1,952.0 | 2.00× faster |
| Output reuse: add | 8 × 3, float64 | 476.3 | 238.2 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,458.5 | 1,229.5 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,054.0 | 1,027.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,314.0 | 2,157.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,054.0 | 1,027.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,054.0 | 1,027.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,054.0 | 1,027.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,054.0 | 1,027.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,054.0 | 1,027.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,952.0 | 976.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,054.0 | 1,027.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,956.0 | 978.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,475.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,344.0 | 1,672.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,365.0 | 1,182.5 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 587.8 | 293.9 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 344.6 | 172.3 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 334.4 | 167.2 | 2.00× faster |
| Output reuse: greater | 8 × 3, float64 | 405.4 | 202.7 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 385.0 | 192.5 | 2.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 547.2 | 273.6 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,054.5 | 1,027.0 | 2.00× faster |
| Arguments: tobytes order | 8 × 3, float64 | 324.3 | 162.1 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,557.0 | 1,278.0 | 2.00× faster |
| arcsin | 3 elements | 245.3 | 122.6 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,971.0 | 985.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,853.0 | 926.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,577.0 | 788.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,577.0 | 788.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,082.0 | 1,540.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,183.0 | 591.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,183.0 | 591.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,260.0 | 1,129.0 | 2.00× faster |
| ceil | 3 elements | 211.2 | 105.4 | 2.00× faster |
| logical or | 1,024 elements | 726.8 | 362.6 | 2.00× faster |
| diagonal | 32 × 32 | 531.6 | 264.6 | 2.01× faster |
| Output reuse: take | 512 × 3, float64 | 2,097.7 | 1,043.8 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,140.5 | 5,044.0 | 2.01× faster |
| Output reuse: greater | 512 × 3, float64 | 633.4 | 314.1 | 2.02× faster |
| normalize | 1,024 elements | 1,757.0 | 870.5 | 2.02× faster |
| exp | 3 elements | 239.7 | 118.6 | 2.02× faster |
| expm1 | 3 elements | 247.8 | 122.6 | 2.02× faster |
| bitwise or | 3 elements | 227.6 | 112.4 | 2.02× faster |
| bitwise or | 1,024 elements | 486.7 | 240.2 | 2.03× faster |
| hypot | 3 elements | 238.3 | 117.6 | 2.03× faster |
| equal | 3 elements | 233.1 | 114.9 | 2.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,868.7 | 14,717.6 | 2.03× faster |
| Output reuse: less equal | 512 × 3, float64 | 638.4 | 314.2 | 2.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 638.4 | 314.1 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,012.0 | 2,957.0 | 2.03× faster |
| Output reuse: equal | 512 × 3, float64 | 628.3 | 309.0 | 2.03× faster |
| arctan | 3 elements | 242.3 | 119.1 | 2.03× faster |
| integer floor divide | 3 elements, int64 | 226.9 | 111.5 | 2.03× faster |
| integer power | 3 elements, int64 | 241.9 | 118.6 | 2.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,522.0 | 1,235.0 | 2.04× faster |
| integer equal | 3 elements, int64 | 235.9 | 115.5 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,827.0 | 2,362.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,827.0 | 2,362.0 | 2.04× faster |
| array split | 3 elements | 3,839.5 | 1,878.2 | 2.04× faster |
| signbit | 3 elements | 203.2 | 99.3 | 2.05× faster |
| arccos | 3 elements | 213.5 | 104.3 | 2.05× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,297.1 | 633.4 | 2.05× faster |
| integer greater equal | 3 elements, int64 | 240.5 | 117.4 | 2.05× faster |
| Output reuse: less equal | 8 × 3, float64 | 415.5 | 202.7 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,835.0 | 1,868.0 | 2.05× faster |
| left shift | 3 elements | 235.0 | 114.2 | 2.06× faster |
| integer not equal | 3 elements, int64 | 239.2 | 116.1 | 2.06× faster |
| greater | 3 elements | 241.6 | 117.2 | 2.06× faster |
| Output reuse: invert | 8 × 3, int64 | 334.4 | 162.2 | 2.06× faster |
| Output reuse: ceil | 8 × 3, float64 | 334.4 | 162.1 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,574.0 | 3,184.0 | 2.06× faster |
| operator.floordiv | 3 elements | 226.0 | 109.4 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,048.0 | 1,475.0 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 942.4 | 456.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,048.5 | 1,475.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,184.0 | 1,540.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,852.0 | 1,377.0 | 2.07× faster |
| bitwise and | 3 elements | 234.5 | 113.2 | 2.07× faster |
| not equal | 3 elements | 256.2 | 123.4 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,660.5 | 1,281.0 | 2.08× faster |
| greater equal | 3 elements | 243.5 | 117.2 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,458.0 | 1,180.0 | 2.08× faster |
| integer greater | 3 elements, int64 | 240.2 | 115.3 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,458.5 | 1,180.0 | 2.08× faster |
| Output reuse: hypot | 8 × 3, float64 | 466.1 | 222.9 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,363.0 | 1,130.0 | 2.09× faster |
| copy | 3 elements | 302.1 | 144.4 | 2.09× faster |
| Output reuse: positive | 8 × 3, float64 | 339.5 | 162.1 | 2.09× faster |
| fmin.different | 3 elements | 242.2 | 115.6 | 2.10× faster |
| less equal | 3 elements | 243.5 | 116.1 | 2.10× faster |
| tan | 3 elements | 215.2 | 102.6 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,162.0 | 1,030.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,162.0 | 1,030.0 | 2.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,097.5 | 1,475.0 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,069.0 | 985.0 | 2.10× faster |
| isinf | 3 elements | 209.8 | 99.8 | 2.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,400.3 | 14,445.4 | 2.10× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,933.0 | 1,868.0 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,933.0 | 1,868.0 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.5 | 1,377.0 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,901.0 | 1,377.0 | 2.11× faster |
| column stack | 1,024 elements | 1,613.1 | 764.8 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,951.0 | 925.0 | 2.11× faster |
| Arguments: unique equal nan | 512 elements | 6,039.6 | 2,862.7 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,956.0 | 927.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,956.0 | 927.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,956.0 | 927.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,956.0 | 927.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,956.0 | 927.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,952.0 | 925.0 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,872.0 | 887.0 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,872.0 | 887.0 | 2.11× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,956.5 | 927.0 | 2.11× faster |
| integer remainder | 3 elements, int64 | 236.4 | 112.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,956.0 | 926.5 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,952.0 | 924.0 | 2.11× faster |
| empty like | 1,024 elements | 228.1 | 107.9 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,704.0 | 1,278.0 | 2.12× faster |
| 2D vector component-wise division | pre-existing rows | 244.0 | 115.3 | 2.12× faster |
| 3D vector component-wise division | pre-existing rows | 245.7 | 116.1 | 2.12× faster |
| sin | 3 elements | 215.9 | 102.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,697.5 | 1,746.0 | 2.12× faster |
| cos | 3 elements | 215.4 | 101.7 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,350.0 | 1,577.0 | 2.12× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,227.2 | 576.7 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,146.0 | 1,475.0 | 2.13× faster |
| integer add | 3 elements, int64 | 236.3 | 110.7 | 2.13× faster |
| Output reuse: maximum | 8 × 3, float64 | 476.3 | 223.0 | 2.14× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 476.2 | 222.9 | 2.14× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,074.1 | 502.6 | 2.14× faster |
| isfinite | 3 elements | 212.3 | 99.3 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,955.0 | 1,849.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,377.0 | 2.14× faster |
| isnan | 3 elements | 213.9 | 99.8 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,950.0 | 1,376.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,059.5 | 4,221.0 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,242.5 | 5,704.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,749.0 | 1,746.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,589.0 | 1,671.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,417.0 | 2,054.5 | 2.15× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,379.0 | 641.0 | 2.15× faster |
| squeeze | 1 × 16 × 64 | 236.7 | 110.0 | 2.15× faster |
| integer subtract | 3 elements, int64 | 240.3 | 111.6 | 2.15× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,759.0 | 1,281.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,751.5 | 2,670.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,876.0 | 1,335.0 | 2.15× faster |
| Output reuse: not equal | 8 × 3, float64 | 415.5 | 192.6 | 2.16× faster |
| integer abs | 3 elements, int64 | 203.7 | 94.4 | 2.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 415.5 | 192.5 | 2.16× faster |
| integer operator.less | 3 elements, int64 | 252.4 | 116.9 | 2.16× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 360.9 | 166.8 | 2.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,003.0 | 925.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,670.5 | 1,233.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,677.0 | 1,236.0 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,835.0 | 1,770.0 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,196.0 | 1,475.0 | 2.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,676.0 | 1,235.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,281.0 | 591.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,281.0 | 591.0 | 2.17× faster |
| split | 3 elements | 4,214.5 | 1,940.0 | 2.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,574.0 | 1,184.0 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 362.5 | 166.7 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,800.0 | 1,746.0 | 2.18× faster |
| frombuffer.writable | 1,024 elements | 197.7 | 90.7 | 2.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,008.0 | 462.2 | 2.18× faster |
| Output reuse: minimum | 8 × 3, float64 | 486.4 | 222.9 | 2.18× faster |
| integer maximum | 3 elements, int64 | 237.0 | 108.6 | 2.18× faster |
| integer multiply | 3 elements, int64 | 241.4 | 110.4 | 2.19× faster |
| sign | 3 elements | 214.0 | 97.8 | 2.19× faster |
| diagonal | 1 × 3 | 514.9 | 235.2 | 2.19× faster |
| isscalar | 3 elements | 536.7 | 244.8 | 2.19× faster |
| Output reuse: not equal | 512 × 3, float64 | 689.0 | 314.1 | 2.19× faster |
| isscalar | 1,024 elements | 539.7 | 245.8 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,264.5 | 1,030.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,265.0 | 1,030.0 | 2.20× faster |
| size | 3 elements | 201.7 | 91.7 | 2.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,259.5 | 1,027.0 | 2.20× faster |
| Output reuse: remainder | 8 × 3, float64 | 557.4 | 253.3 | 2.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,260.0 | 1,027.0 | 2.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,260.0 | 1,027.0 | 2.20× faster |
| Output reuse: subtract | 8 × 3, float64 | 445.9 | 202.6 | 2.20× faster |
| integer operator.less equal | 3 elements, int64 | 250.9 | 113.7 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,147.0 | 1,426.0 | 2.21× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,728.0 | 1,235.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,048.0 | 1,377.0 | 2.21× faster |
| integer minimum | 3 elements, int64 | 238.1 | 107.5 | 2.21× faster |
| integer positive | 3 elements, int64 | 214.2 | 96.7 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,048.0 | 1,376.0 | 2.22× faster |
| integer less equal | 3 elements, int64 | 244.0 | 110.1 | 2.22× faster |
| negative | 3 elements | 203.7 | 91.9 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,054.0 | 925.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,054.0 | 925.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,054.0 | 925.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,059.0 | 927.0 | 2.22× faster |
| size | 1,024 elements | 203.7 | 91.7 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,055.0 | 925.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,933.0 | 1,770.0 | 2.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 405.3 | 182.4 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,971.0 | 887.0 | 2.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,933.5 | 1,770.0 | 2.22× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,059.0 | 926.5 | 2.22× faster |
| integer mod | 3 elements, int64 | 242.5 | 109.1 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,054.0 | 924.0 | 2.22× faster |
| integer operator.greater | 3 elements, int64 | 261.4 | 117.5 | 2.22× faster |
| shape | 3 elements | 159.1 | 71.5 | 2.23× faster |
| integer negative | 3 elements, int64 | 216.9 | 97.4 | 2.23× faster |
| bitwise not | 3 elements | 210.8 | 94.6 | 2.23× faster |
| bitwise invert | 3 elements | 209.7 | 94.1 | 2.23× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,462.4 | 1,104.5 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,766.0 | 5,713.5 | 2.23× faster |
| where | 1,024 elements | 1,054.0 | 471.2 | 2.24× faster |
| integer operator.greater equal | 3 elements, int64 | 268.3 | 119.5 | 2.25× faster |
| integer less | 3 elements, int64 | 249.7 | 111.1 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,097.5 | 1,377.0 | 2.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,779.0 | 1,235.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,773.5 | 1,232.5 | 2.25× faster |
| copysign | 1,024 elements | 710.5 | 315.7 | 2.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,316.0 | 1,029.0 | 2.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,780.0 | 1,235.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,097.5 | 1,376.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,853.0 | 823.0 | 2.25× faster |
| integer operator.bitwise or | 3 elements, int64 | 263.1 | 116.8 | 2.25× faster |
| sqrt | 3 elements | 206.2 | 91.5 | 2.25× faster |
| integer operator.equal | 3 elements, int64 | 262.6 | 116.5 | 2.25× faster |
| operator.right shift | 3 elements | 260.6 | 115.6 | 2.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,383.0 | 2,831.0 | 2.25× faster |
| operator.xor | 3 elements | 258.0 | 114.3 | 2.26× faster |
| integer operator.bitwise and | 3 elements, int64 | 263.7 | 116.4 | 2.27× faster |
| integer absolute | 3 elements, int64 | 218.5 | 96.3 | 2.27× faster |
| positive | 3 elements | 215.8 | 94.9 | 2.27× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,874.7 | 820.8 | 2.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,146.0 | 1,377.0 | 2.28× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,146.5 | 1,377.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,147.0 | 1,377.0 | 2.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,287.0 | 1,438.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,649.5 | 2,465.0 | 2.29× faster |
| invert | 3 elements | 212.7 | 92.8 | 2.29× faster |
| operator.left shift | 3 elements | 263.1 | 114.4 | 2.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,362.0 | 1,027.0 | 2.30× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,362.0 | 1,027.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,362.5 | 1,027.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,362.5 | 1,027.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,362.5 | 1,027.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,363.0 | 1,027.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,363.0 | 1,027.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,368.0 | 1,029.0 | 2.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 841.0 | 364.8 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,081.5 | 1,336.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,950.5 | 1,279.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,949.5 | 1,278.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,905.0 | 824.0 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,823.0 | 788.0 | 2.31× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,259.5 | 976.0 | 2.32× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,625.0 | 1,133.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,238.0 | 2,260.0 | 2.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,971.0 | 2,574.0 | 2.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,971.0 | 2,573.5 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,737.0 | 5,044.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,753.0 | 1,180.0 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 207.2 | 88.8 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,876.0 | 1,232.5 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,876.0 | 1,232.5 | 2.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,765.0 | 2,470.5 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,070.0 | 887.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,754.0 | 1,180.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,876.0 | 1,232.0 | 2.33× faster |
| absolute | 3 elements | 211.5 | 90.3 | 2.34× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,475.0 | 629.4 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,655.0 | 1,131.0 | 2.35× faster |
| Array method: max | 3 elements | 348.3 | 148.1 | 2.35× faster |
| 2D vector absolute value | pre-existing rows | 207.5 | 88.2 | 2.35× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,059.0 | 875.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,273.0 | 4,787.0 | 2.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,074.0 | 2,574.0 | 2.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,074.0 | 2,574.0 | 2.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,074.0 | 2,574.0 | 2.36× faster |
| result type | 1,024 elements | 161.6 | 68.4 | 2.36× faster |
| integer operator.invert | 3 elements, int64 | 220.7 | 93.4 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,677.0 | 1,132.0 | 2.36× faster |
| 2D vector unary plus | pre-existing rows | 221.8 | 93.7 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,311.0 | 976.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,850.5 | 3,736.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,872.0 | 789.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,872.0 | 789.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,956.0 | 824.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,956.0 | 824.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,956.0 | 824.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,956.0 | 824.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,956.0 | 824.0 | 2.37× faster |
| Output reuse: signbit | 8 × 3, float64 | 385.1 | 162.2 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,952.0 | 822.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,956.0 | 823.5 | 2.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,539.5 | 2,753.0 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,184.0 | 1,338.5 | 2.38× faster |
| result type | 3 elements | 162.4 | 68.2 | 2.38× faster |
| integer operator.subtract | 3 elements, int64 | 262.2 | 110.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,055.0 | 1,281.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,048.5 | 1,278.0 | 2.39× faster |
| Array method: min | 3 elements | 348.8 | 146.2 | 2.39× faster |
| Output reuse: clip | 8 × 3, float64 | 1,281.9 | 537.1 | 2.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,213.0 | 927.0 | 2.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,089.4 | 456.0 | 2.39× faster |
| 3D vector negation | pre-existing rows | 223.4 | 93.5 | 2.39× faster |
| integer operator.multiply | 3 elements, int64 | 265.7 | 111.1 | 2.39× faster |
| Output reuse: multiply | 8 × 3, float64 | 461.1 | 192.5 | 2.40× faster |
| Output reuse: less | 8 × 3, float64 | 486.4 | 202.7 | 2.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,177.0 | 2,574.0 | 2.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,471.0 | 1,029.5 | 2.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,465.0 | 1,027.0 | 2.40× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,465.0 | 1,027.0 | 2.40× faster |
| 3D vector unary plus | pre-existing rows | 223.7 | 93.2 | 2.40× faster |
| logical not | 3 elements | 218.1 | 90.7 | 2.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,691.0 | 2,779.0 | 2.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 415.4 | 172.3 | 2.41× faster |
| Output reuse: equal | 8 × 3, float64 | 415.5 | 172.3 | 2.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,714.0 | 2,368.0 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,851.0 | 1,180.0 | 2.42× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 440.8 | 182.4 | 2.42× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,986.0 | 1,235.0 | 2.42× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,986.0 | 1,235.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,362.0 | 976.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,363.0 | 976.0 | 2.42× faster |
| integer operator.negative | 3 elements, int64 | 232.9 | 96.1 | 2.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,235.5 | 1,335.0 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,054.6 | 847.5 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,351.0 | 1,380.0 | 2.43× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,205.9 | 496.5 | 2.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,765.5 | 2,368.0 | 2.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,007.5 | 824.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,003.5 | 822.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,005.0 | 1,643.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,265.0 | 927.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,265.0 | 927.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,265.0 | 927.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,265.0 | 927.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,265.0 | 927.0 | 2.44× faster |
| integer operator.positive | 3 elements, int64 | 236.8 | 96.9 | 2.44× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,140.0 | 466.1 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 449.9 | 183.9 | 2.45× faster |
| integer operator.remainder | 3 elements, int64 | 261.7 | 106.8 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,957.0 | 3,655.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,779.0 | 1,132.0 | 2.45× faster |
| abs | 3 elements | 209.3 | 85.2 | 2.46× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,768.9 | 719.4 | 2.46× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,844.3 | 749.9 | 2.46× faster |
| repeat | 1,024 elements | 1,808.8 | 732.8 | 2.47× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 689.1 | 278.7 | 2.47× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,196.0 | 4,519.0 | 2.48× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,927.4 | 776.8 | 2.48× faster |
| integer operator.add | 3 elements, int64 | 270.6 | 109.0 | 2.48× faster |
| diag | 32 elements | 924.9 | 371.5 | 2.49× faster |
| integer operator.absolute | 3 elements, int64 | 237.1 | 95.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,311.0 | 925.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,311.0 | 925.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,311.0 | 925.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,054.0 | 822.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,054.0 | 822.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,054.0 | 822.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,054.0 | 822.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,054.0 | 822.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,054.0 | 822.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,054.0 | 822.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,059.0 | 824.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,054.5 | 822.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,567.0 | 1,027.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,055.0 | 822.0 | 2.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,088.0 | 1,235.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,136.0 | 2,054.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,568.0 | 1,027.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,196.0 | 1,278.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,081.0 | 1,232.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,311.0 | 924.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,089.0 | 1,235.0 | 2.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,089.0 | 1,235.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,055.0 | 821.5 | 2.50× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,514.3 | 604.8 | 2.50× faster |
| array equiv | 1,024 elements | 1,247.7 | 497.2 | 2.51× faster |
| vstack | 1,024 elements | 1,511.8 | 598.5 | 2.53× faster |
| frombuffer | 1,024 elements | 226.6 | 89.7 | 2.53× faster |
| Output reuse: fmax | 8 × 3, float64 | 486.4 | 192.5 | 2.53× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,347.0 | 3,697.5 | 2.53× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,637.9 | 1,438.9 | 2.53× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,158.1 | 852.4 | 2.53× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,155.2 | 456.0 | 2.53× faster |
| unravel index | 3 elements | 502.3 | 198.2 | 2.53× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,537.0 | 2,573.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,876.0 | 1,130.0 | 2.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,625.0 | 1,030.0 | 2.55× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,033.6 | 405.3 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,362.0 | 925.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,362.0 | 925.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,362.0 | 925.0 | 2.55× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,368.0 | 927.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,368.0 | 927.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,368.0 | 927.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,363.0 | 925.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,363.0 | 925.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,362.0 | 924.5 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,362.0 | 924.5 | 2.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,266.5 | 887.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,362.0 | 924.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,362.0 | 924.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,362.5 | 924.0 | 2.56× faster |
| bool | scalar 3 | 188.0 | 73.5 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,106.0 | 822.0 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,663.0 | 4,941.0 | 2.56× faster |
| squared distance | 1,024 elements | 1,182.9 | 460.3 | 2.57× faster |
| 2D vector negation | pre-existing rows | 224.9 | 87.1 | 2.58× faster |
| transpose | 16 × 64 | 282.8 | 109.5 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,048.0 | 1,180.0 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,048.0 | 1,180.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,184.0 | 1,232.5 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,049.0 | 1,180.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,049.0 | 1,180.0 | 2.58× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,295.5 | 3,595.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,262.0 | 1,644.0 | 2.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,206.5 | 2,779.0 | 2.59× faster |
| Output reuse: round | 8 × 3, float64 | 790.4 | 304.0 | 2.60× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,640.8 | 630.6 | 2.60× faster |
| Output reuse: positive | 512 × 3, float64 | 871.5 | 334.4 | 2.61× faster |
| shape | 1,024 elements | 186.5 | 71.5 | 2.61× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,414.0 | 925.0 | 2.61× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 476.3 | 182.4 | 2.61× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,161.9 | 824.0 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,162.0 | 824.0 | 2.62× faster |
| column stack | 3 elements | 1,086.6 | 414.1 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,157.0 | 822.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,157.0 | 822.0 | 2.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,606.3 | 611.0 | 2.63× faster |
| around.decimals | 3 elements | 1,560.8 | 593.1 | 2.63× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,560.5 | 592.8 | 2.63× faster |
| Output reuse: stack | 512 × 3, float64 | 4,894.5 | 1,854.5 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,245.0 | 1,229.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,779.0 | 2,567.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,638.0 | 1,377.0 | 2.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,438.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,639.0 | 1,377.0 | 2.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,785.0 | 2,556.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,868.0 | 4,838.5 | 2.66× faster |
| unravel index | 1,024 elements | 1,790.9 | 673.2 | 2.66× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,565.6 | 587.8 | 2.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,465.0 | 925.0 | 2.66× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,465.0 | 925.0 | 2.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,412.0 | 2,780.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,465.0 | 924.5 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,147.0 | 1,180.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,465.0 | 924.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,465.0 | 924.0 | 2.67× faster |
| vstack | 3 elements | 1,133.7 | 424.7 | 2.67× faster |
| count nonzero | 3 elements | 213.9 | 80.1 | 2.67× faster |
| full | 1,024 elements | 721.7 | 270.1 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,303.0 | 6,475.4 | 2.67× faster |
| linspace: dtype=float64 | 512 samples | 2,926.8 | 1,093.8 | 2.68× faster |
| Array method: prod | 3 elements | 438.5 | 163.7 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,931.0 | 4,818.0 | 2.68× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,208.0 | 822.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,603.0 | 1,338.0 | 2.69× faster |
| stack | 1,024 elements | 1,646.7 | 610.8 | 2.70× faster |
| nonzero | 3 elements | 424.2 | 157.1 | 2.70× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,150.2 | 425.6 | 2.70× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,362.0 | 873.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,368.0 | 875.0 | 2.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,737.0 | 1,377.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,952.0 | 719.0 | 2.71× faster |
| diag | 3 elements | 718.6 | 264.0 | 2.72× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,742.0 | 2,837.4 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,707.0 | 3,912.0 | 2.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,677.0 | 978.0 | 2.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,236.0 | 1,181.0 | 2.74× faster |
| zeros | 3 elements | 248.0 | 90.4 | 2.74× faster |
| Arguments: interp period | 512 elements | 9,373.5 | 3,415.0 | 2.74× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,264.5 | 824.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,389.0 | 1,233.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,265.0 | 824.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,265.0 | 824.0 | 2.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,265.0 | 824.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,389.5 | 1,233.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,260.0 | 822.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,260.0 | 822.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,245.0 | 1,180.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,245.0 | 1,180.0 | 2.75× faster |
| divmod | 3 elements | 529.9 | 192.6 | 2.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,265.0 | 823.0 | 2.75× faster |
| Arguments: searchsorted right | 512 elements | 699.2 | 253.3 | 2.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,697.0 | 1,335.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,698.0 | 1,335.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,698.0 | 1,335.0 | 2.77× faster |
| searchsorted | 1,024 elements | 8,972.4 | 3,234.9 | 2.77× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,567.5 | 925.0 | 2.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,721.0 | 2,780.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,464.0 | 887.0 | 2.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,251.7 | 808.1 | 2.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,835.0 | 1,376.0 | 2.79× faster |
| reshape | 1,024 elements | 520.5 | 186.5 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,603.0 | 1,287.0 | 2.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,311.0 | 822.0 | 2.81× faster |
| Array method: any | 3 elements | 727.9 | 258.5 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,048.0 | 1,082.0 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,048.0 | 1,082.0 | 2.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,465.0 | 873.0 | 2.82× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,950.7 | 689.1 | 2.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,492.0 | 1,233.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,801.0 | 1,335.0 | 2.85× faster |
| full like | 1,024 elements | 857.5 | 301.0 | 2.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,059.0 | 721.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,054.0 | 719.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,054.0 | 719.0 | 2.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,934.0 | 1,376.0 | 2.86× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,627.8 | 1,266.7 | 2.86× faster |
| eye | 32 × 32 | 1,008.0 | 351.7 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,490.0 | 2,262.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,362.0 | 822.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,362.0 | 822.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,362.0 | 822.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,362.0 | 822.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,362.0 | 822.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,362.0 | 822.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,368.0 | 824.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,368.0 | 824.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,368.0 | 824.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,362.5 | 822.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,362.5 | 822.0 | 2.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,523.0 | 1,573.5 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,363.0 | 822.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,363.0 | 822.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,363.0 | 822.0 | 2.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,266.0 | 788.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,552.0 | 1,235.0 | 2.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,941.4 | 675.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,996.0 | 5,212.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,362.5 | 821.0 | 2.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,791.0 | 621.3 | 2.88× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,256.6 | 435.7 | 2.88× faster |
| transpose | 1 × 3 | 315.2 | 109.0 | 2.89× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.9 | 283.7 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,978.5 | 1,027.5 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,286.0 | 1,130.0 | 2.91× faster |
| fliplr | 1,024 elements | 244.8 | 84.1 | 2.91× faster |
| Arguments: reshape copy | 8 × 3, float64 | 825.9 | 283.7 | 2.91× faster |
| clip | 1,024 elements | 1,715.0 | 586.3 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,519.0 | 1,540.5 | 2.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,765.0 | 1,956.0 | 2.95× faster |
| intp | scalar 1,024 | 212.9 | 72.0 | 2.96× faster |
| where(condition): 2d | 512 × 2 | 4,055.0 | 1,369.8 | 2.96× faster |
| array equal | 3 elements | 794.7 | 268.1 | 2.96× faster |
| trace | 32 × 32 | 755.6 | 254.9 | 2.96× faster |
| array equiv | 3 elements | 1,014.6 | 340.1 | 2.98× faster |
| nonzero | 1,024 elements | 2,153.4 | 721.7 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,317.5 | 5,456.0 | 2.99× faster |
| matmul | 1,024 elements | 803.3 | 268.3 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,465.0 | 822.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,465.0 | 822.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,398.0 | 1,133.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,698.0 | 1,233.0 | 3.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,158.2 | 719.4 | 3.00× faster |
| Output reuse: argmax | 8 × 3, float64 | 820.8 | 273.6 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,080.0 | 2,360.0 | 3.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,862.5 | 620.8 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,081.5 | 1,027.0 | 3.00× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 270.7 | 90.2 | 3.00× faster |
| bool | scalar 1,024 | 188.5 | 62.8 | 3.00× faster |
| Array method: sum | 1,024 elements | 501.4 | 166.7 | 3.01× faster |
| Output reuse: stack | 8 × 3, float64 | 1,677.1 | 557.3 | 3.01× faster |
| int64 | scalar 3 | 218.4 | 72.5 | 3.01× faster |
| intp | scalar 3 | 218.4 | 72.5 | 3.01× faster |
| array equal | 1,024 elements | 1,058.2 | 350.7 | 3.02× faster |
| isneginf | 1,024 elements | 1,030.8 | 341.1 | 3.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,537.0 | 2,162.0 | 3.02× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,079.2 | 354.7 | 3.04× faster |
| diff | 1,024 elements | 1,595.4 | 524.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,589.0 | 2,162.0 | 3.05× faster |
| eye | 2 × 2 | 766.3 | 251.4 | 3.05× faster |
| ones | 1,024 elements | 748.0 | 245.3 | 3.05× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,219.5 | 6,956.6 | 3.05× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,043.2 | 1,322.4 | 3.06× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,414.0 | 789.0 | 3.06× faster |
| int64 | scalar 1,024 | 220.5 | 72.0 | 3.06× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,789.9 | 4,828.6 | 3.06× faster |
| Output reuse: radians | 512 × 3, float64 | 1,525.2 | 496.5 | 3.07× faster |
| stack | 3 elements | 1,239.4 | 403.1 | 3.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,233.0 | 3.08× faster |
| reshape | 3 elements | 526.6 | 170.8 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,232.0 | 3.08× faster |
| round.decimals | 3 elements | 1,866.4 | 604.2 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,501.0 | 1,132.5 | 3.09× faster |
| Arguments: index range | 8 × 3, float64 | 1,347.8 | 435.7 | 3.09× faster |
| Array protocol: iter | 1,024 int64 elements | 21,280.7 | 6,874.9 | 3.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,059.6 | 665.1 | 3.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,191.0 | 1,030.0 | 3.10× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,291.1 | 739.1 | 3.10× faster |
| sort | 3 elements, non-monotonic | 555.1 | 178.4 | 3.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,760.0 | 887.0 | 3.11× faster |
| flatnonzero | 1,024 elements | 2,515.2 | 806.8 | 3.12× faster |
| nanmin | 1,024 elements, finite/NaN | 1,940.0 | 621.8 | 3.12× faster |
| 2D vector addition | indexed row, tuple as left operand | 487.1 | 156.0 | 3.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,697.0 | 1,181.0 | 3.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,887.2 | 601.1 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,519.0 | 1,438.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,260.0 | 719.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,260.0 | 719.0 | 3.14× faster |
| Arguments: std correction | 512 × 3, float64 | 14,876.0 | 4,732.3 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,327.0 | 1,376.0 | 3.14× faster |
| outer | 1,024 elements | 6,353.2 | 2,017.6 | 3.15× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,140.0 | 359.7 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,244.0 | 1,967.0 | 3.17× faster |
| random.randint | 1,024 elements | 9,557.7 | 3,008.0 | 3.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,083.7 | 4,737.4 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,118.0 | 1,287.0 | 3.20× faster |
| operator.matmul | 1,024 elements | 753.1 | 235.2 | 3.20× faster |
| matmul | 3 elements | 445.3 | 138.8 | 3.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,425.0 | 1,377.0 | 3.21× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,631.5 | 506.6 | 3.22× faster |
| Output reuse: sum | 512 × 3, float64 | 4,833.6 | 1,499.8 | 3.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,314.0 | 1,335.0 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,314.0 | 1,335.0 | 3.23× faster |
| all | 1,024 elements | 1,342.5 | 415.3 | 3.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,501.0 | 1,081.5 | 3.24× faster |
| Output reuse: argmin | 8 × 3, float64 | 820.9 | 253.4 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,015.0 | 1,236.0 | 3.25× faster |
| round | 1,024 elements | 822.8 | 252.4 | 3.26× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 628.2 | 192.5 | 3.26× faster |
| Array protocol: iter | 3 int64 elements | 421.7 | 129.2 | 3.26× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,698.0 | 1,130.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,706.0 | 1,132.0 | 3.27× faster |
| Array method: any | 1,024 elements | 847.5 | 258.5 | 3.28× faster |
| random.rand | 3 elements | 420.7 | 128.2 | 3.28× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,362.0 | 719.0 | 3.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,362.0 | 719.0 | 3.29× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,266.6 | 385.1 | 3.29× faster |
| distance | 1,024 elements | 1,640.9 | 497.7 | 3.30× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 770.2 | 233.1 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 16,903.3 | 5,102.8 | 3.31× faster |
| zeros like: dtype=float | 8 elements | 689.9 | 206.9 | 3.33× faster |
| 3D vector addition | indexed row, tuple as left operand | 504.2 | 150.8 | 3.34× faster |
| Array method: sum | 3 elements | 344.8 | 102.9 | 3.35× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 494.4 | 147.3 | 3.36× faster |
| fliplr | 3 elements | 282.8 | 84.1 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,130.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,130.0 | 3.36× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 505.4 | 150.1 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 487.4 | 144.7 | 3.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,463.5 | 2,213.0 | 3.37× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,691.4 | 501.5 | 3.37× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,492.0 | 1,027.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,501.0 | 1,029.5 | 3.40× faster |
| zeros like: dtype=bool | 512 elements | 739.1 | 216.8 | 3.41× faster |
| linspace: dtype=int64 | 512 samples | 3,444.2 | 1,010.1 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,221.0 | 1,236.0 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,221.0 | 1,236.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,103.5 | 2,059.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,544.0 | 1,027.0 | 3.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.9 | 611.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,912.0 | 1,132.5 | 3.45× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,246.8 | 650.4 | 3.45× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,178.7 | 628.2 | 3.47× faster |
| 3D vector addition | indexed row, tuple as right operand | 527.0 | 151.8 | 3.47× faster |
| around | 1,024 elements | 894.2 | 257.5 | 3.47× faster |
| positive | 1,024 elements | 603.6 | 173.8 | 3.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,442.5 | 4,427.0 | 3.49× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 483.6 | 138.6 | 3.49× faster |
| frombuffer.offset | 1,024 elements | 412.6 | 118.1 | 3.49× faster |
| ones like | 1,024 elements | 1,006.5 | 287.9 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,603.0 | 1,030.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,603.0 | 1,030.0 | 3.50× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.3 | 146.4 | 3.50× faster |
| flatnonzero | 3 elements | 750.6 | 214.4 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,324.0 | 1,235.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,603.0 | 1,029.0 | 3.50× faster |
| dot | 1,024 elements | 702.1 | 200.3 | 3.51× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,966.7 | 560.5 | 3.51× faster |
| inner | 1,024 elements | 820.7 | 233.7 | 3.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,618.0 | 2,162.0 | 3.52× faster |
| Output reuse: std | 512 × 3, float64 | 14,936.8 | 4,235.8 | 3.53× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 510.9 | 144.6 | 3.53× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,878.2 | 531.0 | 3.54× faster |
| zeros like: dtype=bool | 8 elements | 768.6 | 216.8 | 3.55× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 507.0 | 142.7 | 3.55× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,271.6 | 639.2 | 3.55× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 524.0 | 147.4 | 3.55× faster |
| moveaxis | 1 × 3 | 2,009.5 | 564.6 | 3.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,854.0 | 1,643.0 | 3.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,927.0 | 821.0 | 3.57× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 519.4 | 145.3 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.5 | 140.9 | 3.58× faster |
| squared length | 1,024 elements | 731.9 | 204.4 | 3.58× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 521.5 | 145.6 | 3.58× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,489.7 | 415.4 | 3.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,060.0 | 4,478.0 | 3.59× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,768.8 | 492.7 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,066.5 | 1,132.0 | 3.59× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,224.4 | 618.1 | 3.60× faster |
| ix  | 1,024 elements | 1,661.1 | 461.4 | 3.60× faster |
| moveaxis | 16 × 64 | 1,989.7 | 551.9 | 3.61× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,492.9 | 413.9 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,691.5 | 1,853.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,692.0 | 1,853.0 | 3.61× faster |
| integer operator.matmul | 3 elements, int64 | 445.5 | 123.0 | 3.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,978.0 | 822.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,979.0 | 821.0 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 502.3 | 138.4 | 3.63× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,104.5 | 304.0 | 3.63× faster |
| broadcast arrays | 3 elements | 919.8 | 252.9 | 3.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,619.0 | 719.0 | 3.64× faster |
| linspace: retstep=True | 512 samples | 2,621.3 | 719.4 | 3.64× faster |
| zeros like: dtype=int | 512 elements | 847.5 | 231.6 | 3.66× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 521.7 | 142.2 | 3.67× faster |
| linspace: dtype=bool | 512 samples | 3,074.6 | 837.6 | 3.67× faster |
| broadcast arrays | 1,024 elements | 932.0 | 252.9 | 3.69× faster |
| integer operator.not equal | 3 elements, int64 | 376.4 | 102.1 | 3.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,034.9 | 551.8 | 3.69× faster |
| radians | 1,024 elements | 1,073.4 | 291.0 | 3.69× faster |
| trace | 1 × 3 | 748.0 | 202.7 | 3.69× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,142.7 | 1,393.4 | 3.69× faster |
| ix  | 3 elements | 1,651.5 | 446.3 | 3.70× faster |
| meshgrid | two 32-element vectors | 7,626.8 | 2,060.6 | 3.70× faster |
| Arguments: ones like shape | 8 × 3, float64 | 901.9 | 243.2 | 3.71× faster |
| where | 3 elements | 475.2 | 127.8 | 3.72× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 424.4 | 114.0 | 3.72× faster |
| ravel multi index | 3 elements | 604.2 | 162.2 | 3.73× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 831.0 | 222.9 | 3.73× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,735.6 | 1,535.3 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,081.0 | 822.0 | 3.75× faster |
| Arguments: index memoryview | 512 × 3, float64 | 3,800.0 | 1,013.4 | 3.75× faster |
| diff | 3 elements | 1,365.8 | 363.9 | 3.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,813.2 | 482.9 | 3.75× faster |
| integer true divide | 3 elements, int64 | 465.4 | 123.8 | 3.76× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,266.7 | 334.5 | 3.79× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.0 | 109.7 | 3.80× faster |
| broadcast shapes | 3 elements | 888.4 | 233.6 | 3.80× faster |
| 2D vector subtraction | existing row, tuple as left operand | 425.6 | 111.6 | 3.81× faster |
| identity | 32 × 32 | 1,210.7 | 316.2 | 3.83× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 906.6 | 236.5 | 3.83× faster |
| broadcast shapes | 1,024 elements | 895.5 | 233.6 | 3.83× faster |
| Output reuse: mean | 512 × 3, float64 | 5,811.6 | 1,509.9 | 3.85× faster |
| 2D vector addition | existing row, tuple as right operand | 428.9 | 111.4 | 3.85× faster |
| 2D vector addition | existing row, tuple as left operand | 429.5 | 111.5 | 3.85× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,155.6 | 2,371.3 | 3.86× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,033.2 | 1,043.8 | 3.86× faster |
| Output reuse: logical and | 8 × 3, float64 | 901.8 | 233.1 | 3.87× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,088.9 | 1,053.9 | 3.88× faster |
| hstack | 1,024 elements | 1,336.4 | 344.2 | 3.88× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,178.2 | 4,164.9 | 3.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 866.4 | 222.9 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,015.0 | 1,030.0 | 3.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 421.8 | 108.2 | 3.90× faster |
| unique: return index | 512 elements | 7,193.8 | 1,842.8 | 3.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 426.3 | 109.2 | 3.90× faster |
| Array method: all | 3 elements | 589.1 | 150.6 | 3.91× faster |
| deg2rad | 1,024 elements | 1,066.2 | 272.4 | 3.91× faster |
| zeros like: dtype=int | 8 elements | 694.7 | 177.4 | 3.92× faster |
| 3D vector subtraction | existing row, tuple as left operand | 442.7 | 113.0 | 3.92× faster |
| zeros like: dtype=float | 512 elements | 852.5 | 216.8 | 3.93× faster |
| 3D vector addition | existing row, tuple as left operand | 446.2 | 112.9 | 3.95× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 412.8 | 103.8 | 3.98× faster |
| take | 3 elements | 643.8 | 161.7 | 3.98× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,519.0 | 1,130.0 | 4.00× faster |
| vecdot | 3 elements | 402.4 | 100.3 | 4.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 442.8 | 110.3 | 4.01× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,414.1 | 599.9 | 4.02× faster |
| rollaxis | 1 × 3 | 512.4 | 127.2 | 4.03× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,171.3 | 786.7 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as right operand | 435.5 | 108.0 | 4.03× faster |
| Output reuse: logical xor | 8 × 3, float64 | 901.8 | 223.0 | 4.04× faster |
| Arguments: searchsorted right | 8 elements | 780.3 | 192.6 | 4.05× faster |
| 3D vector addition | existing row, tuple as right operand | 455.9 | 112.3 | 4.06× faster |
| frombuffer.offset | 3 elements | 408.1 | 100.4 | 4.06× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,525.1 | 374.9 | 4.07× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,841.9 | 698.2 | 4.07× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,111.0 | 3,460.6 | 4.08× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 439.5 | 107.7 | 4.08× faster |
| Arguments: var correction | 512 × 3, float64 | 14,268.0 | 3,475.8 | 4.10× faster |
| 2D vector subtraction | existing row, tuple as right operand | 423.1 | 103.0 | 4.11× faster |
| integer operator.true divide | 3 elements, int64 | 529.9 | 128.8 | 4.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,981.2 | 6,760.5 | 4.14× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,799.5 | 432.7 | 4.16× faster |
| isposinf | 1,024 elements | 1,322.2 | 315.7 | 4.19× faster |
| linspace: endpoint=False | 512 samples | 2,404.5 | 571.5 | 4.21× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,556.8 | 3,445.3 | 4.23× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,117.4 | 1,205.9 | 4.24× faster |
| full like | 3 elements | 610.7 | 142.4 | 4.29× faster |
| expand dims | 1,024 elements | 1,182.9 | 275.7 | 4.29× faster |
| identity | 2 × 2 | 1,168.7 | 271.6 | 4.30× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,669.6 | 6,657.3 | 4.31× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,966.0 | 2,773.0 | 4.32× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,489.7 | 344.5 | 4.32× faster |
| integer divide | 3 elements, int64 | 505.6 | 116.7 | 4.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,073.2 | 1,631.5 | 4.34× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,848.9 | 1,114.7 | 4.35× faster |
| less | 3 elements | 512.6 | 117.7 | 4.36× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,864.1 | 1,114.7 | 4.36× faster |
| degrees | 1,024 elements | 1,060.8 | 242.1 | 4.38× faster |
| rad2deg | 1,024 elements | 1,064.3 | 242.5 | 4.39× faster |
| cumsum | 1,024 elements | 3,817.7 | 869.7 | 4.39× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,783.0 | 1,084.3 | 4.41× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,863.5 | 2,671.0 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,118.0 | 927.0 | 4.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 447.1 | 99.5 | 4.49× faster |
| operator.matmul | 3 elements | 393.3 | 87.2 | 4.51× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,802.5 | 619.5 | 4.52× faster |
| broadcast to | 3 elements | 1,602.0 | 351.7 | 4.56× faster |
| 2D vector cross product | pre-existing rows | 314.5 | 68.8 | 4.57× faster |
| Output reuse: amax | 512 × 3, float64 | 8,633.8 | 1,884.9 | 4.58× faster |
| broadcast to | 1,024 elements | 1,618.7 | 352.7 | 4.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,624.2 | 5,782.1 | 4.60× faster |
| Output reuse: amax | 8 × 3, float64 | 1,261.7 | 273.6 | 4.61× faster |
| rollaxis | 16 × 64 | 498.2 | 108.0 | 4.61× faster |
| Output reuse: var | 512 × 3, float64 | 14,308.5 | 3,060.3 | 4.68× faster |
| dot | 3 elements | 337.7 | 72.0 | 4.69× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,808.3 | 1,023.5 | 4.70× faster |
| array | 1,024 elements | 20,179.1 | 4,287.9 | 4.71× faster |
| full | 3 elements | 495.7 | 104.9 | 4.73× faster |
| interp | 3 elements | 556.6 | 117.1 | 4.75× faster |
| inner | 3 elements | 448.1 | 93.8 | 4.78× faster |
| repeat | 3 elements | 638.1 | 133.3 | 4.79× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.6 | 482.8 | 4.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,758.3 | 570.4 | 4.84× faster |
| expand dims | 3 elements | 1,177.3 | 243.3 | 4.84× faster |
| meshgrid | two 3-element vectors | 7,054.7 | 1,455.0 | 4.85× faster |
| 3D vector dot product | pre-existing rows | 327.7 | 67.5 | 4.85× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,580.9 | 324.3 | 4.87× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,823.5 | 983.0 | 4.91× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,316.5 | 5,128.2 | 4.94× faster |
| Array method: mean | 1,024 elements | 1,562.3 | 316.3 | 4.94× faster |
| Output reuse: isposinf | 8 × 3, float64 | 952.6 | 192.5 | 4.95× faster |
| std | 1,024 elements | 5,840.6 | 1,176.0 | 4.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,146.0 | 1,229.0 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,947.9 | 1,773.3 | 5.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,280.0 | 1,236.0 | 5.08× faster |
| Output reuse: prod | 512 × 3, float64 | 4,392.9 | 861.3 | 5.10× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,374.8 | 462.1 | 5.14× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,545.5 | 5,123.3 | 5.18× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,760.7 | 4,764.3 | 5.20× faster |
| interp.unordered | 3 elements | 519.6 | 99.9 | 5.20× faster |
| 2D vector dot product | pre-existing rows | 328.8 | 63.2 | 5.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,748.1 | 334.4 | 5.23× faster |
| argwhere | 1,024 elements | 3,689.0 | 705.3 | 5.23× faster |
| Output reuse: isneginf | 8 × 3, float64 | 901.9 | 172.3 | 5.23× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,864.5 | 354.7 | 5.26× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,904.6 | 5,103.7 | 5.27× faster |
| Arguments: unique options | 512 elements | 15,707.0 | 2,953.9 | 5.32× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,984.3 | 557.3 | 5.35× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.9 | 177.4 | 5.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,074.0 | 1,132.0 | 5.37× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,607.0 | 4,951.8 | 5.37× faster |
| cross | 1,024 × 3 | 17,314.1 | 3,219.2 | 5.38× faster |
| Output reuse: sum | 8 × 3, float64 | 1,216.0 | 223.0 | 5.45× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,773.3 | 324.3 | 5.47× faster |
| squared length | 3 elements | 375.1 | 68.5 | 5.48× faster |
| Output reuse: all | 8 × 3, float64 | 1,165.3 | 212.8 | 5.48× faster |
| 3D vector squared length | pre-existing rows | 362.8 | 66.2 | 5.48× faster |
| 2D vector squared length | pre-existing rows | 361.3 | 65.6 | 5.51× faster |
| hstack | 3 elements | 896.2 | 161.7 | 5.54× faster |
| Output reuse: amin | 8 × 3, float64 | 1,241.4 | 222.9 | 5.57× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,133.2 | 202.1 | 5.61× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,312.3 | 233.1 | 5.63× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,007.7 | 4,788.9 | 5.64× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,945.6 | 344.5 | 5.65× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,630.5 | 462.1 | 5.69× faster |
| Output reuse: any | 8 × 3, float64 | 1,246.4 | 217.9 | 5.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,486.0 | 1,132.5 | 5.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,486.0 | 1,132.0 | 5.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 932.3 | 162.1 | 5.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,824.7 | 4,307.2 | 5.76× faster |
| linspace: dtype=int64 | 8 samples | 3,153.4 | 546.9 | 5.77× faster |
| Array method: mean | 3 elements | 1,392.5 | 241.3 | 5.77× faster |
| ones | 3 elements | 533.8 | 91.7 | 5.82× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,654.9 | 456.0 | 5.82× faster |
| unique: return index | 8 elements | 2,384.7 | 404.0 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,927.0 | 1,338.5 | 5.92× faster |
| diagflat | 32 elements | 2,510.2 | 423.2 | 5.93× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,145.1 | 192.5 | 5.95× faster |
| ravel multi index | 1,024 elements | 3,714.6 | 614.9 | 6.04× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,565.1 | 2,572.0 | 6.05× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,758.8 | 4,238.3 | 6.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,898.0 | 1,132.0 | 6.09× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,943.8 | 2,123.6 | 6.10× faster |
| around | 3 elements | 714.7 | 117.1 | 6.10× faster |
| argmax | 3 elements | 733.3 | 120.1 | 6.11× faster |
| Array protocol: contains | 1,024 int64 elements | 1,107.7 | 181.4 | 6.11× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,363.6 | 4,302.2 | 6.13× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,289.6 | 861.3 | 6.14× faster |
| Output reuse: prod | 8 × 3, float64 | 1,307.2 | 212.8 | 6.14× faster |
| nansum | 1,024 elements, finite/NaN | 4,428.4 | 720.2 | 6.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,714.0 | 927.0 | 6.16× faster |
| Output reuse: amin | 512 × 3, float64 | 8,451.4 | 1,368.0 | 6.18× faster |
| sum | 1,024 elements | 1,081.1 | 174.9 | 6.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,961.7 | 1,114.7 | 6.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,434.0 | 1,029.0 | 6.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,104.0 | 1,132.0 | 6.28× faster |
| determinant | 32 × 32 | 6,363.4 | 1,010.5 | 6.30× faster |
| linspace: endpoint=False | 8 samples | 2,069.4 | 325.2 | 6.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,206.5 | 1,132.0 | 6.37× faster |
| argmin | 3 elements | 749.0 | 117.1 | 6.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,785.4 | 1,527.4 | 6.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,971.0 | 927.0 | 6.44× faster |
| linspace: dtype=bool | 8 samples | 2,631.2 | 404.0 | 6.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,412.0 | 1,133.0 | 6.54× faster |
| linspace: retstep=True | 8 samples | 2,256.6 | 344.9 | 6.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,736.1 | 1,488.0 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,080.0 | 1,082.0 | 6.54× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,677.1 | 1,478.2 | 6.55× faster |
| zeros like | 1,024 elements | 885.2 | 134.5 | 6.58× faster |
| isclose | 1,024 elements | 10,012.3 | 1,505.2 | 6.65× faster |
| argsort | 3 elements, non-monotonic | 904.3 | 134.8 | 6.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,589.0 | 978.0 | 6.74× faster |
| ones like | 3 elements | 772.9 | 114.5 | 6.75× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,641.7 | 243.2 | 6.75× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,281.0 | 187.2 | 6.84× faster |
| searchsorted | 3 elements | 649.2 | 94.8 | 6.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,474.0 | 1,082.0 | 6.91× faster |
| interp.unordered | 1,024 elements | 35,724.3 | 5,144.6 | 6.94× faster |
| ptp | 3 elements | 1,189.5 | 170.8 | 6.96× faster |
| linspace | 1,024 elements | 3,031.9 | 434.3 | 6.98× faster |
| round | 3 elements | 647.8 | 92.3 | 7.02× faster |
| outer | 3 elements | 1,088.6 | 154.1 | 7.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,670.0 | 1,082.0 | 7.09× faster |
| zeros like | 3 elements | 653.3 | 91.4 | 7.15× faster |
| diagflat | 3 elements | 2,248.7 | 313.2 | 7.18× faster |
| fabs | 1,024 elements | 1,831.1 | 254.9 | 7.18× faster |
| linspace: dtype=float64 | 8 samples | 2,813.4 | 389.3 | 7.23× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,433.8 | 197.1 | 7.27× faster |
| random.uniform | 3 elements | 1,059.4 | 145.5 | 7.28× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,403.5 | 192.6 | 7.29× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,808.8 | 243.2 | 7.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,637.5 | 885.0 | 7.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,754.5 | 1,027.0 | 7.55× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,985.0 | 925.0 | 7.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 6,750.0 | 887.0 | 7.61× faster |
| any | 3 elements | 1,199.1 | 156.1 | 7.68× faster |
| tile | 1,024 elements | 2,204.6 | 285.8 | 7.71× faster |
| amin | 3 elements | 917.6 | 118.6 | 7.74× faster |
| unique with inverse indices | 8 elements, int64, reversed | 7,190.0 | 925.0 | 7.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,206.5 | 926.0 | 7.78× faster |
| isneginf | 3 elements | 768.8 | 98.3 | 7.82× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,593.7 | 1,473.2 | 7.87× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,824.0 | 228.0 | 8.00× faster |
| cumprod | 3 elements | 925.9 | 115.1 | 8.04× faster |
| allclose | 1,024 elements | 11,377.7 | 1,413.5 | 8.05× faster |
| Arguments: interp period | 8 elements | 5,811.6 | 719.5 | 8.08× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,498.0 | 925.0 | 8.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,515.0 | 926.0 | 8.12× faster |
| 2D vector squared distance | pre-existing rows | 575.7 | 69.6 | 8.27× faster |
| squared distance | 3 elements | 594.8 | 71.7 | 8.30× faster |
| 3D vector squared distance | pre-existing rows | 579.5 | 69.1 | 8.39× faster |
| sum | 3 elements | 927.1 | 110.4 | 8.40× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,151.5 | 375.0 | 8.40× faster |
| cumsum | 3 elements | 950.2 | 112.5 | 8.45× faster |
| isposinf | 3 elements | 963.4 | 114.0 | 8.45× faster |
| indices | 2 × 2 | 1,626.8 | 191.6 | 8.49× faster |
| any | 1,024 elements | 1,344.0 | 154.1 | 8.72× faster |
| Output reuse: mean | 8 × 3, float64 | 2,421.9 | 273.6 | 8.85× faster |
| integer operator.power | 3 elements, int64 | 1,065.5 | 116.0 | 9.19× faster |
| interp.periodic | 3 elements | 5,377.3 | 582.4 | 9.23× faster |
| clip | 3 elements | 1,408.5 | 151.9 | 9.27× faster |
| amax | 3 elements | 949.7 | 101.8 | 9.33× faster |
| linalg.norm | 3 elements | 721.5 | 77.3 | 9.33× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,894.9 | 202.7 | 9.35× faster |
| prod | 3 elements | 1,000.9 | 105.4 | 9.50× faster |
| 2D vector length (norm) | pre-existing rows | 702.9 | 73.5 | 9.56× faster |
| distance | 3 elements | 976.8 | 101.9 | 9.59× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,271.4 | 236.5 | 9.60× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,286.2 | 236.5 | 9.67× faster |
| 3D vector length (norm) | pre-existing rows | 709.9 | 73.4 | 9.67× faster |
| mean | 1,024 elements | 1,829.6 | 187.5 | 9.76× faster |
| 3D vector distance | pre-existing rows | 997.4 | 100.8 | 9.89× faster |
| 2D vector distance | pre-existing rows | 1,017.7 | 101.2 | 10.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,785.0 | 758.8 | 10.26× faster |
| all | 3 elements | 1,216.5 | 116.7 | 10.42× faster |
| Output reuse: any | 512 × 3, float64 | 4,990.8 | 476.3 | 10.48× faster |
| mean | 3 elements | 1,625.8 | 151.5 | 10.73× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,956.1 | 177.4 | 11.03× faster |
| roll | 1,024 elements | 4,684.9 | 413.6 | 11.33× faster |
| determinant | 3 × 3 | 1,438.4 | 123.7 | 11.63× faster |
| unique: return counts | 8 elements | 4,257.1 | 364.6 | 11.68× faster |
| linalg.det | 3 × 3 | 1,460.9 | 124.3 | 11.75× faster |
| nansum | 3 elements, finite/NaN | 2,447.8 | 206.8 | 11.84× faster |
| linspace | 3 elements | 2,336.6 | 196.0 | 11.92× faster |
| unique: axis=0, return counts | 512 × 2 | 130,600.7 | 10,859.6 | 12.03× faster |
| random.randint | 3 elements | 2,558.4 | 210.4 | 12.16× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,272.6 | 596.2 | 12.20× faster |
| variable-count repeat | 512 elements, float64, reversed | 53,923.5 | 4,417.0 | 12.21× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,756.3 | 222.9 | 12.37× faster |
| normalize | 3 elements | 1,121.9 | 89.5 | 12.54× faster |
| 3D vector normalization | pre-existing rows | 1,112.5 | 87.3 | 12.74× faster |
| 2D vector normalization | pre-existing rows | 1,111.1 | 86.5 | 12.85× faster |
| Output reuse: all | 512 × 3, float64 | 5,943.2 | 445.8 | 13.33× faster |
| Output reuse: var | 8 × 3, float64 | 5,274.5 | 395.3 | 13.34× faster |
| Output reuse: std | 8 × 3, float64 | 5,578.5 | 415.5 | 13.43× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,696.3 | 561.7 | 13.70× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,745.7 | 405.4 | 14.17× faster |
| tile | 3 elements | 1,898.0 | 133.3 | 14.24× faster |
| Arguments: unique equal nan | 8 elements | 5,087.0 | 354.7 | 14.34× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,654.5 | 385.0 | 14.69× faster |
| Array protocol: contains | 3 int64 elements | 936.2 | 62.3 | 15.03× faster |
| roll | 3 elements | 4,340.2 | 288.4 | 15.05× faster |
| unique: axis=0, return index | 512 × 2 | 134,882.5 | 8,928.1 | 15.11× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,375.9 | 354.7 | 15.16× faster |
| nanmin | 3 elements, finite/NaN | 1,686.6 | 111.0 | 15.19× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,904.5 | 9,509.5 | 15.24× faster |
| argwhere | 3 elements | 1,721.3 | 112.0 | 15.37× faster |
| nanmax | 3 elements, finite/NaN | 1,709.4 | 111.0 | 15.40× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,441.7 | 344.5 | 15.80× faster |
| Arguments: unique options | 8 elements | 8,694.6 | 537.1 | 16.19× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,321.4 | 11,329.2 | 16.62× faster |
| Arguments: var correction | 8 × 3, float64 | 5,431.6 | 319.2 | 17.02× faster |
| Arguments: std correction | 8 × 3, float64 | 5,740.6 | 334.4 | 17.17× faster |
| unique | 3 elements | 5,323.0 | 203.7 | 26.13× faster |
| std | 3 elements | 5,001.7 | 186.0 | 26.89× faster |
| unique: axis=0, return counts | 8 × 2 | 16,250.0 | 561.7 | 28.93× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,949.7 | 618.1 | 30.66× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,019.7 | 709.6 | 31.03× faster |
| unique: axis=0, return index | 8 × 2 | 15,220.2 | 473.1 | 32.17× faster |
| isclose | 3 elements | 8,211.2 | 251.4 | 32.66× faster |
| allclose | 3 elements | 9,414.3 | 144.9 | 64.97× faster |
| cross | 3 elements | 10,151.1 | 98.3 | 103.27× faster |
| 3D vector cross product | pre-existing rows | 10,296.6 | 89.7 | 114.79× faster |
| Array protocol: repr | 3 int64 elements | 12,364.4 | 103.3 | 119.69× faster |
| coplanar | 4 points | 14,001.3 | 44.6 | 313.93× faster |
| coplanar | 1,024 points | 685,219.6 | 963.3 | 711.33× faster |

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

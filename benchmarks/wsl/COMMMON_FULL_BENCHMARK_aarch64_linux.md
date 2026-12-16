# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 19:44 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1954/1997**
Median nvarray vs NumPy: **2.04× faster** · Average nvarray vs NumPy: **3.49× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| operator.floordiv **NumPy wins** | 1,024 elements | 1,056.2 | 1,639.4 | 1.55× slower |
| Output reuse: nanmax **NumPy wins** | 512 × 3, float64 | 7,874.5 | 11,403.0 | 1.45× slower |
| true divide **NumPy wins** | 1,024 elements | 403.9 | 523.9 | 1.30× slower |
| Output reuse: var **NumPy wins** | 512 × 3, float64 | 13,550.5 | 17,134.8 | 1.26× slower |
| divide **NumPy wins** | 1,024 elements | 466.1 | 553.1 | 1.19× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,811.5 | 12,630.0 | 1.17× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,822.0 | 13,641.0 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 8,437.0 | 9,700.0 | 1.15× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,205.0 | 11,721.0 | 1.15× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,488.0 | 9,700.0 | 1.14× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,306.0 | 11,721.0 | 1.14× slower |
| fmax **NumPy wins** | 1,024 elements | 417.4 | 472.8 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,083.0 | 9,144.0 | 1.13× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,690.0 | 9,649.5 | 1.11× slower |
| fmin **NumPy wins** | 1,024 elements | 429.5 | 472.8 | 1.10× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,811.5 | 11,822.0 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,184.0 | 8,942.0 | 1.09× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,112.0 | 1,212.0 | 1.09× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,212.0 | 1,313.5 | 1.08× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,660.5 | 11,519.0 | 1.08× slower |
| minimum **NumPy wins** | 1,024 elements | 375.3 | 404.3 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,285.0 | 8,892.0 | 1.07× slower |
| Array method: max **NumPy wins** | 1,024 elements | 443.2 | 475.3 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,386.0 | 8,993.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,387.0 | 8,993.0 | 1.07× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,449.0 | 15,156.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.5 | 71.1 | 1.04× slower |
| maximum **NumPy wins** | 1,024 elements | 412.6 | 427.0 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 8,488.0 | 8,740.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 69.1 | 71.1 | 1.03× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,408.0 | 10,660.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.6 | 71.1 | 1.02× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 7,681.5 | 7,844.0 | 1.02× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,600.5 | 14,903.5 | 1.02× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 9,661.5 | 9,813.8 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 69.6 | 70.6 | 1.01× slower |
| fmin.different **NumPy wins** | 1,024 elements | 438.1 | 443.1 | 1.01× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 6,285.3 | 6,356.4 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 53.5 | 1.00× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,609.0 | 10,610.0 | 1.00× slower |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,829.0 | 2,829.0 | same speed |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,829.0 | 2,829.0 | same speed |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,829.0 | 2,829.0 | same speed |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,369.0 | 16,368.5 | 1.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,627.5 | 2,627.0 | 1.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 708.0 | 707.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.6 | 53.5 | 1.00× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,138.6 | 9,087.9 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,401.9 | 5,366.4 | 1.01× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,710.0 | 10,609.0 | 1.01× faster |
| arcsinh | 1,024 elements | 5,922.3 | 5,865.0 | 1.01× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,045.2 | 1,034.2 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,087.0 | 17,885.0 | 1.01× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,077.0 | 5,011.1 | 1.01× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,852.0 | 9,700.0 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,778.5 | 2,729.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,499.0 | 8,306.0 | 1.02× faster |
| Array method: tolist | 3 elements | 114.3 | 111.7 | 1.02× faster |
| log1p | 1,024 elements | 4,435.3 | 4,331.7 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,975.5 | 16,571.0 | 1.02× faster |
| arctan2 | 1,024 elements | 7,575.5 | 7,390.3 | 1.03× faster |
| sinh | 1,024 elements | 5,827.4 | 5,684.7 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,923.0 | 11,620.0 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,498.0 | 9,245.5 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,330.8 | 4,198.6 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,625.3 | 5,452.7 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,832.0 | 12,428.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,395.5 | 4,244.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 17,177.0 | 16,571.0 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,386.5 | 8,083.0 | 1.04× faster |
| Output reuse: sin | 512 × 3, float64 | 5,914.7 | 5,676.1 | 1.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,743.5 | 17,986.0 | 1.04× faster |
| log10 | 1,024 elements | 4,983.1 | 4,775.4 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,722.5 | 15,964.0 | 1.05× faster |
| tan | 1,024 elements | 4,117.8 | 3,930.4 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,919.8 | 5,635.4 | 1.05× faster |
| arcsin | 1,024 elements | 3,835.2 | 3,637.2 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 81,831.2 | 77,587.2 | 1.05× faster |
| expm1 | 1,024 elements | 3,478.8 | 3,284.8 | 1.06× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,307.0 | 9,700.0 | 1.06× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 859.0 | 808.0 | 1.06× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 771.7 | 720.9 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,226.0 | 11,418.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 152.3 | 142.2 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 152.3 | 142.1 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,012.7 | 64,347.7 | 1.07× faster |
| Array method: reshape | 1,024 elements | 157.6 | 146.6 | 1.08× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 707.0 | 657.0 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,357.0 | 9,599.0 | 1.08× faster |
| Array method: tolist.rows | 3 × 3 float64 | 191.9 | 177.8 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,185.0 | 7,579.0 | 1.08× faster |
| arctan | 1,024 elements | 3,221.4 | 2,979.7 | 1.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,627.0 | 2,425.0 | 1.08× faster |
| sin out | 512 elements | 1,965.3 | 1,808.7 | 1.09× faster |
| cos | 1,024 elements | 4,516.3 | 4,140.7 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,213.0 | 1,112.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 91.7 | 83.9 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,111.0 | 1,010.0 | 1.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,233.0 | 2,930.5 | 1.10× faster |
| interp | 1,024 elements | 2,936.2 | 2,654.2 | 1.11× faster |
| Array method: min | 1,024 elements | 449.3 | 405.7 | 1.11× faster |
| sin | 1,024 elements | 4,153.9 | 3,743.2 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,031.0 | 2,728.0 | 1.11× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,010.0 | 909.0 | 1.11× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,010.0 | 909.0 | 1.11× faster |
| Output reuse: sqrt | 512 × 3, float64 | 710.8 | 639.7 | 1.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,011.0 | 909.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,011.0 | 909.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,419.4 | 60,299.2 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 909.0 | 809.0 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 910.0 | 809.0 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 182.8 | 162.5 | 1.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,728.0 | 2,425.0 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 909.0 | 808.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 909.0 | 808.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,728.5 | 2,425.0 | 1.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,848.1 | 1,634.8 | 1.13× faster |
| Output reuse: log | 512 × 3, float64 | 4,894.2 | 4,325.6 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 48,247.5 | 42,640.0 | 1.13× faster |
| Output reuse: trunc | 512 × 3, float64 | 436.6 | 385.8 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,697.1 | 48,111.1 | 1.14× faster |
| bincount | 1,024 elements | 1,084.7 | 951.2 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,588.5 | 7,527.5 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,215.2 | 1,061.8 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 267.4 | 233.3 | 1.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,306.5 | 8,992.0 | 1.15× faster |
| integer floor divide | 1,024 elements, int64 | 1,108.0 | 961.7 | 1.15× faster |
| Array method: tobytes | 1,024 elements | 199.3 | 172.6 | 1.15× faster |
| Output reuse: square | 512 × 3, float64 | 446.8 | 385.9 | 1.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,749.0 | 4,092.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 181.8 | 156.6 | 1.16× faster |
| Output reuse: abs | 512 × 3, float64 | 436.6 | 375.7 | 1.16× faster |
| Output reuse: ceil | 512 × 3, float64 | 436.6 | 375.7 | 1.16× faster |
| Arguments: bincount weights | 512 elements | 979.9 | 842.7 | 1.16× faster |
| Output reuse: rint | 512 × 3, float64 | 426.5 | 365.6 | 1.17× faster |
| log2 | 1,024 elements | 3,348.3 | 2,857.8 | 1.17× faster |
| power | 1,024 elements | 6,422.9 | 5,478.1 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,728.0 | 2,324.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 125.4 | 106.8 | 1.17× faster |
| pow | 1,024 elements | 6,406.0 | 5,454.5 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,334.0 | 2,829.0 | 1.18× faster |
| Array method: tolist | 1,024 elements | 16,441.4 | 13,942.0 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 167.6 | 142.1 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 192.9 | 162.5 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,446.0 | 3,739.0 | 1.19× faster |
| Output reuse: floor | 512 × 3, float64 | 436.6 | 365.6 | 1.19× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,728.0 | 2,273.5 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.0 | 1,010.0 | 1.20× faster |
| log | 1,024 elements | 3,286.3 | 2,738.0 | 1.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,213.0 | 1,010.5 | 1.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,660.3 | 9,710.2 | 1.20× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 1,010.0 | 1.20× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 1,010.0 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,213.0 | 1,010.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,677.5 | 2,223.0 | 1.20× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,595.2 | 6,305.7 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,930.0 | 2,425.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,913.0 | 8,993.0 | 1.21× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,111.0 | 909.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,111.0 | 909.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,111.0 | 909.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,111.0 | 909.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 909.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 909.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,111.0 | 909.0 | 1.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,111.0 | 909.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,111.0 | 909.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,111.5 | 909.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,112.0 | 909.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,112.0 | 909.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.0 | 909.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,112.0 | 909.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.0 | 909.0 | 1.22× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,112.0 | 909.0 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,112.0 | 909.0 | 1.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,953.3 | 9,770.8 | 1.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,032.0 | 2,475.5 | 1.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,728.0 | 2,223.0 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,728.0 | 2,223.0 | 1.23× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,364.0 | 1,111.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,419.5 | 1,156.2 | 1.23× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,616.0 | 1,313.5 | 1.23× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,822.0 | 9,599.0 | 1.23× faster |
| integer negative | 1,024 elements, int64 | 354.0 | 286.3 | 1.24× faster |
| rint | 1,024 elements | 376.2 | 303.1 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 177.7 | 142.2 | 1.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,526.0 | 2,021.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,031.0 | 2,425.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,031.0 | 2,425.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,031.0 | 2,425.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,031.0 | 2,425.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,010.0 | 808.0 | 1.25× faster |
| in-place power | 3 elements | 761.5 | 609.0 | 1.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,011.0 | 808.5 | 1.25× faster |
| negative | 1,024 elements | 373.2 | 298.4 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 758.0 | 606.0 | 1.25× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 903.7 | 720.9 | 1.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,234.0 | 2,576.5 | 1.26× faster |
| abs | 1,024 elements | 371.0 | 295.4 | 1.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,256.5 | 9,715.2 | 1.26× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,488.0 | 6,719.5 | 1.26× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,213.0 | 960.0 | 1.26× faster |
| sqrt out | 512 elements | 434.5 | 343.5 | 1.26× faster |
| Output reuse: power | 512 × 3, float64 | 9,950.9 | 7,864.3 | 1.27× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 989.9 | 781.9 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,415.0 | 1,112.0 | 1.27× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 426.5 | 335.1 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,415.0 | 1,111.0 | 1.27× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,161.5 | 909.0 | 1.28× faster |
| Output reuse: round | 512 × 3, float64 | 863.1 | 675.2 | 1.28× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,162.0 | 909.0 | 1.28× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,162.0 | 909.0 | 1.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,234.0 | 2,526.0 | 1.28× faster |
| sqrt | 1,024 elements | 519.7 | 405.3 | 1.28× faster |
| absolute | 1,024 elements | 380.5 | 296.7 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 909.0 | 707.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 909.0 | 707.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 909.0 | 707.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 909.0 | 707.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 909.0 | 707.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 909.0 | 707.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 910.0 | 707.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,203.5 | 4,042.0 | 1.29× faster |
| ptp | 1,024 elements | 3,313.8 | 2,573.5 | 1.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 406.2 | 314.7 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 6,264.0 | 4,850.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,111.0 | 859.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 859.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,234.0 | 1,726.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.0 | 859.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,112.0 | 859.0 | 1.29× faster |
| float64 | scalar 1,024 | 107.8 | 83.1 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,082.0 | 2,374.5 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,082.0 | 2,374.5 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.0 | 1,011.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,627.0 | 2,021.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,313.5 | 1,010.0 | 1.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,345.0 | 3,335.0 | 1.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,345.0 | 3,334.9 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,031.0 | 2,324.0 | 1.30× faster |
| where(condition): 1d | 8 elements | 303.1 | 232.4 | 1.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,435.0 | 2,627.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,710.0 | 8,185.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 107.3 | 81.6 | 1.31× faster |
| Output reuse: isfinite | 512 × 3, float64 | 401.1 | 304.6 | 1.32× faster |
| Array method: ravel | 3 elements | 107.5 | 81.6 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 842.8 | 639.7 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,334.0 | 2,526.0 | 1.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,334.5 | 2,526.0 | 1.32× faster |
| integer operator.negative | 1,024 elements, int64 | 375.2 | 283.2 | 1.32× faster |
| atleast 1d | 1,024 elements | 178.2 | 134.5 | 1.32× faster |
| zeros | 1,024 elements | 179.3 | 135.1 | 1.33× faster |
| trunc | 1,024 elements | 387.9 | 291.9 | 1.33× faster |
| logical and | 1,024 elements | 763.5 | 573.3 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.0 | 910.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.0 | 910.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,212.0 | 910.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,160.9 | 871.6 | 1.33× faster |
| isnan | 1,024 elements | 317.8 | 238.6 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 808.5 | 607.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,212.5 | 910.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,212.5 | 910.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.0 | 909.5 | 1.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 284.3 | 213.3 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 910.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,213.0 | 910.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,213.0 | 910.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,212.5 | 909.5 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,627.0 | 1,970.5 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,233.0 | 2,425.0 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,233.0 | 2,425.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.0 | 909.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,212.0 | 909.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,212.0 | 909.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,212.0 | 909.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,212.0 | 909.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 808.0 | 606.0 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,105.0 | 7,578.5 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 365.5 | 274.1 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,415.0 | 1,061.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,213.0 | 909.5 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,212.5 | 909.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,212.5 | 909.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,212.5 | 909.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,212.5 | 909.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 909.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 909.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 909.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,213.0 | 909.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,213.0 | 909.0 | 1.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,791.0 | 6,568.0 | 1.34× faster |
| Output reuse: log10 | 8 × 3, float64 | 380.8 | 284.3 | 1.34× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 7,174.0 | 5,355.0 | 1.34× faster |
| square | 1,024 elements | 334.6 | 249.3 | 1.34× faster |
| right shift | 1,024 elements | 521.3 | 387.4 | 1.35× faster |
| Output reuse: expm1 | 8 × 3, float64 | 355.4 | 264.0 | 1.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,768.5 | 1,313.0 | 1.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,132.0 | 2,324.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,133.0 | 2,324.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,728.0 | 2,021.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,728.0 | 2,021.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,728.0 | 2,021.0 | 1.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,104.0 | 7,477.0 | 1.35× faster |
| not equal | 3 elements | 233.1 | 172.4 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,324.0 | 1,718.0 | 1.35× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,648.0 | 3,436.0 | 1.35× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 471.1 | 347.9 | 1.35× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,448.0 | 5,462.9 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.0 | 960.0 | 1.37× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 903.7 | 660.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 809.0 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 809.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 809.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 809.0 | 1.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 809.0 | 1.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 809.0 | 1.37× faster |
| in-place power | 1,024 elements | 1,117.0 | 813.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 808.5 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,111.0 | 808.5 | 1.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 808.5 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 808.5 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 808.5 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 808.5 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 809.0 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.0 | 809.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.0 | 809.0 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 809.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,112.0 | 809.0 | 1.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,334.0 | 2,425.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 808.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 808.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 808.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 808.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 808.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 808.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,111.0 | 808.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 808.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 808.0 | 1.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,111.0 | 808.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,111.0 | 808.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 808.5 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.0 | 808.5 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 808.5 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.0 | 808.5 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,112.0 | 808.5 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 808.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 808.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 808.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,112.0 | 808.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,112.0 | 808.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,112.0 | 808.0 | 1.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,112.0 | 808.0 | 1.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,167.7 | 847.8 | 1.38× faster |
| Output reuse: invert | 512 × 3, int64 | 517.9 | 375.6 | 1.38× faster |
| exp | 1,024 elements | 3,097.0 | 2,244.5 | 1.38× faster |
| Output reuse: degrees | 8 × 3, float64 | 294.4 | 213.3 | 1.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,902.0 | 7,174.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,931.0 | 2,122.0 | 1.38× faster |
| unique | 1,024 elements | 7,371.7 | 5,332.5 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 909.0 | 657.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 909.0 | 657.0 | 1.38× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,638.0 | 2,627.0 | 1.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,263.0 | 910.0 | 1.39× faster |
| random.seed | seed value | 1,134.5 | 817.3 | 1.39× faster |
| isfinite | 1,024 elements | 312.2 | 224.9 | 1.39× faster |
| random.rand | 1,024 elements | 3,688.5 | 2,655.2 | 1.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,233.0 | 2,324.0 | 1.39× faster |
| Output reuse: sign | 512 × 3, float64 | 863.1 | 619.4 | 1.39× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,415.0 | 1,011.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,415.0 | 1,011.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,829.0 | 2,021.0 | 1.40× faster |
| Output reuse: arcsin | 8 × 3, float64 | 355.4 | 253.8 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,122.0 | 1,515.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,415.0 | 1,010.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,415.0 | 1,010.0 | 1.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,406.9 | 17,419.7 | 1.40× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,351.1 | 3,817.9 | 1.40× faster |
| count nonzero | 1,024 elements | 441.7 | 314.8 | 1.40× faster |
| operator.right shift | 1,024 elements | 543.3 | 387.1 | 1.40× faster |
| Array method: transpose | 3 elements | 188.8 | 134.5 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,953.0 | 7,073.0 | 1.41× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,151.9 | 818.4 | 1.41× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 629.6 | 446.8 | 1.41× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.0 | 859.0 | 1.41× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,212.0 | 859.0 | 1.41× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,212.5 | 859.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,213.0 | 859.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,425.0 | 1,717.0 | 1.41× faster |
| Output reuse: arctan | 8 × 3, float64 | 345.2 | 243.7 | 1.42× faster |
| isinf | 1,024 elements | 316.8 | 222.9 | 1.42× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 919.5 | 646.7 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,738.5 | 2,627.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,010.0 | 708.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,010.0 | 708.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,010.0 | 708.0 | 1.43× faster |
| squeeze | 1 × 3 | 478.8 | 335.6 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,010.5 | 708.0 | 1.43× faster |
| in-place floor divide | 3 elements | 1,015.0 | 711.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,011.0 | 708.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,010.0 | 707.0 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 304.6 | 213.2 | 1.43× faster |
| Output reuse: isinf | 512 × 3, float64 | 406.2 | 284.3 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,010.5 | 707.0 | 1.43× faster |
| in-place mod | 3 elements | 1,015.0 | 710.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,011.0 | 707.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,011.0 | 707.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,011.0 | 707.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,011.0 | 707.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,011.0 | 707.0 | 1.43× faster |
| Output reuse: negative | 512 × 3, float64 | 522.9 | 365.6 | 1.43× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,912.0 | 7,629.0 | 1.43× faster |
| Arguments: fromiter count | 512 Python integers | 7,041.8 | 4,914.6 | 1.43× faster |
| atleast 1d | 3 elements | 179.7 | 125.4 | 1.43× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,026.4 | 4,203.8 | 1.43× faster |
| fromiter | 1,024 elements | 13,025.4 | 9,084.6 | 1.43× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,947.5 | 17,399.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,335.0 | 2,324.0 | 1.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 335.1 | 233.5 | 1.44× faster |
| multiply | 1,024 elements | 418.8 | 291.7 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,161.5 | 809.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,162.0 | 809.0 | 1.44× faster |
| integer abs | 1,024 elements, int64 | 411.4 | 286.4 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,162.5 | 809.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,324.0 | 1,617.0 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,161.5 | 808.0 | 1.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,161.5 | 808.0 | 1.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,023.2 | 17,399.6 | 1.44× faster |
| Output reuse: arccos | 8 × 3, float64 | 365.5 | 253.9 | 1.44× faster |
| integer absolute | 1,024 elements, int64 | 412.0 | 286.2 | 1.44× faster |
| concatenate | 3 elements | 334.6 | 232.0 | 1.44× faster |
| nvarray | 3 elements | 109.5 | 75.9 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,313.0 | 910.0 | 1.44× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 6,719.5 | 1.44× faster |
| divmod | 1,024 elements | 4,797.5 | 3,323.2 | 1.44× faster |
| floor | 1,024 elements | 375.6 | 260.1 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,313.0 | 909.0 | 1.44× faster |
| ceil | 1,024 elements | 374.0 | 258.9 | 1.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,627.0 | 1,818.5 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,314.0 | 909.0 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,801.0 | 6,770.0 | 1.45× faster |
| arange | 1,024 elements | 556.3 | 382.9 | 1.45× faster |
| zeros | 3 elements | 115.7 | 79.6 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,233.0 | 2,223.0 | 1.45× faster |
| Output reuse: cos | 8 × 3, float64 | 355.4 | 243.7 | 1.46× faster |
| Output reuse: tan | 8 × 3, float64 | 355.4 | 243.7 | 1.46× faster |
| empty | 3 elements | 116.1 | 79.6 | 1.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,447.6 | 17,429.9 | 1.46× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,920.0 | 1,313.0 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,071.0 | 1,415.0 | 1.46× faster |
| subtract | 1,024 elements | 422.4 | 288.6 | 1.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,031.5 | 2,071.0 | 1.46× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.4 | 284.3 | 1.46× faster |
| Array method: reshape | 3 elements | 156.9 | 107.1 | 1.46× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,111.0 | 758.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,223.0 | 1,515.0 | 1.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,749.0 | 3,233.5 | 1.47× faster |
| Arguments: bincount weights | 8 elements | 365.5 | 248.8 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,771.5 | 7,982.5 | 1.47× faster |
| integer remainder | 1,024 elements, int64 | 1,416.9 | 960.1 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,132.0 | 2,122.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,132.0 | 2,122.0 | 1.48× faster |
| Output reuse: log2 | 8 × 3, float64 | 345.3 | 233.5 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 721.0 | 487.4 | 1.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,738.0 | 2,526.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,738.0 | 2,526.0 | 1.48× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,072.3 | 4,762.2 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,751.5 | 1,852.5 | 1.49× faster |
| Output reuse: multiply | 512 × 3, float64 | 588.9 | 396.0 | 1.49× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 619.4 | 416.3 | 1.49× faster |
| bitwise or | 1,024 elements | 475.2 | 318.8 | 1.49× faster |
| empty | 1,024 elements | 141.1 | 94.6 | 1.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,749.0 | 3,183.0 | 1.49× faster |
| integer less | 1,024 elements, int64 | 378.9 | 253.7 | 1.49× faster |
| integer subtract | 1,024 elements, int64 | 449.7 | 300.9 | 1.49× faster |
| nvarray | 1,024 elements | 174.2 | 116.5 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 909.0 | 607.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 909.0 | 607.0 | 1.50× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.7 | 146.7 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.0 | 809.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,212.0 | 809.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,212.0 | 809.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,212.0 | 809.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 909.0 | 606.5 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.5 | 809.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,212.5 | 809.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,213.0 | 809.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 809.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.0 | 809.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,213.0 | 809.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,122.0 | 1,415.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,122.0 | 1,415.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,122.0 | 1,415.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,425.0 | 1,617.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,031.0 | 2,021.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,031.0 | 2,021.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,031.0 | 2,021.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,031.0 | 2,021.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,334.0 | 2,223.0 | 1.50× faster |
| Output reuse: sin | 8 × 3, float64 | 365.5 | 243.7 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,212.0 | 808.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,940.5 | 2,627.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,212.0 | 808.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,212.0 | 808.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,212.0 | 808.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,212.0 | 808.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,212.0 | 808.0 | 1.50× faster |
| in-place right shift | 1,024 elements | 1,218.0 | 812.0 | 1.50× faster |
| Output reuse: maximum | 512 × 3, float64 | 761.6 | 507.7 | 1.50× faster |
| Output reuse: log | 8 × 3, float64 | 350.3 | 233.5 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 517.9 | 345.2 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,213.0 | 808.5 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 808.5 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,213.0 | 808.5 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 808.5 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,213.0 | 808.5 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,213.0 | 808.5 | 1.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,124.6 | 17,409.6 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.5 | 808.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,212.5 | 808.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,212.5 | 808.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,212.5 | 808.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,122.0 | 1,414.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 914.0 | 609.0 | 1.50× faster |
| in-place bitwise or | 3 elements | 914.0 | 609.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 914.0 | 609.0 | 1.50× faster |
| in-place left shift | 3 elements | 914.0 | 609.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,213.0 | 808.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,213.0 | 808.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 808.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 808.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,213.0 | 808.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,213.0 | 808.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,213.0 | 808.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,213.0 | 808.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,213.0 | 808.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,213.0 | 808.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,213.0 | 808.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,213.0 | 808.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,213.0 | 808.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,213.0 | 808.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,213.0 | 808.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,213.0 | 808.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,213.0 | 808.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,213.0 | 808.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,213.0 | 808.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,213.0 | 808.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 910.0 | 606.0 | 1.50× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,129.6 | 17,369.2 | 1.50× faster |
| Output reuse: exp | 512 × 3, float64 | 4,736.8 | 3,147.7 | 1.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 589.0 | 390.9 | 1.51× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 944.8 | 626.4 | 1.51× faster |
| arcsinh | 3 elements | 219.8 | 145.7 | 1.51× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,435.0 | 2,273.5 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,436.0 | 2,273.0 | 1.51× faster |
| flip | 3 elements | 729.1 | 482.3 | 1.51× faster |
| flip | 1,024 elements | 730.1 | 482.3 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,249.1 | 3,460.7 | 1.52× faster |
| Array method: all | 1,024 elements | 735.8 | 484.6 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 385.9 | 253.9 | 1.52× faster |
| float64 | scalar 3 | 107.3 | 70.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,385.0 | 2,223.0 | 1.52× faster |
| add | 1,024 elements | 435.8 | 286.1 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,233.0 | 2,122.0 | 1.52× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,568.9 | 1,685.5 | 1.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,950.5 | 4,559.1 | 1.52× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,548.9 | 17,409.7 | 1.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,313.0 | 859.0 | 1.53× faster |
| concatenate | 1,024 elements | 611.8 | 400.1 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,627.0 | 1,717.5 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,627.0 | 1,717.0 | 1.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,324.0 | 1,515.0 | 1.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,324.0 | 1,515.0 | 1.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,324.0 | 1,515.0 | 1.53× faster |
| integer operator.absolute | 1,024 elements, int64 | 432.6 | 281.9 | 1.53× faster |
| Output reuse: clip | 512 × 3, float64 | 1,731.3 | 1,127.1 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 1,636.7 | 1,064.9 | 1.54× faster |
| Output reuse: add | 512 × 3, float64 | 609.2 | 396.0 | 1.54× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,011.0 | 657.0 | 1.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,913.0 | 7,073.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,435.0 | 2,223.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,718.0 | 1,111.0 | 1.55× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,112.0 | 1,365.7 | 1.55× faster |
| var | 1,024 elements | 5,025.5 | 3,244.9 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 314.8 | 203.1 | 1.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,980.5 | 1,920.0 | 1.55× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,415.0 | 910.0 | 1.55× faster |
| Output reuse: trunc | 8 × 3, float64 | 284.3 | 182.8 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 284.3 | 182.8 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,414.0 | 909.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,244.0 | 2,728.0 | 1.56× faster |
| integer mod | 1,024 elements, int64 | 1,522.1 | 978.3 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,415.0 | 909.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,415.0 | 909.0 | 1.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,014.0 | 7,073.0 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 396.0 | 253.9 | 1.56× faster |
| remainder | 1,024 elements | 4,192.2 | 2,687.5 | 1.56× faster |
| Output reuse: minimum | 512 × 3, float64 | 792.0 | 507.7 | 1.56× faster |
| logical xor | 1,024 elements | 819.9 | 525.5 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,262.5 | 809.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,263.0 | 808.5 | 1.56× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,711.8 | 4,295.2 | 1.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,263.0 | 808.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,263.0 | 808.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 357.1 | 228.4 | 1.56× faster |
| var | 3 elements | 4,289.8 | 2,743.4 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,327.0 | 7,881.0 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,721.5 | 2,376.0 | 1.57× faster |
| sinh | 3 elements | 218.8 | 139.6 | 1.57× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 812.4 | 517.9 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,488.0 | 5,406.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,711.0 | 6,820.5 | 1.57× faster |
| trunc | 3 elements | 219.3 | 139.6 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,891.0 | 5,658.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,335.0 | 2,122.0 | 1.57× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,362.3 | 17,389.4 | 1.57× faster |
| integer operator.subtract | 1,024 elements, int64 | 471.1 | 299.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,508.0 | 6,669.0 | 1.58× faster |
| Arguments: fromiter count | 8 Python integers | 528.0 | 335.1 | 1.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,436.0 | 2,172.5 | 1.58× faster |
| mod | 1,024 elements | 4,172.7 | 2,636.0 | 1.58× faster |
| iterable | 1,024 elements | 98.0 | 61.9 | 1.58× faster |
| in-place right shift | 3 elements | 964.5 | 609.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,244.0 | 2,678.0 | 1.58× faster |
| Arguments: take clip | 512 × 3, float64 | 1,675.4 | 1,056.0 | 1.59× faster |
| argmax | 1,024 elements | 987.5 | 621.9 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,384.5 | 2,121.0 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,425.0 | 1,516.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,233.0 | 2,021.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,233.0 | 2,021.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,233.5 | 2,021.0 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,233.5 | 2,021.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,425.0 | 1,515.5 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,213.0 | 758.0 | 1.60× faster |
| deg2rad | 3 elements | 204.2 | 127.4 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,205.0 | 6,366.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,902.0 | 6,163.5 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,547.0 | 2,829.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,599.0 | 5,961.5 | 1.61× faster |
| add | 3 elements | 227.9 | 141.5 | 1.61× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,930.0 | 1,819.0 | 1.61× faster |
| sin out | 8 elements | 293.1 | 181.9 | 1.61× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,465.0 | 909.0 | 1.61× faster |
| integer greater | 1,024 elements, int64 | 373.3 | 231.3 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,122.0 | 1,314.0 | 1.61× faster |
| rad2deg | 3 elements | 215.7 | 133.4 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,557.5 | 3,436.0 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 368.7 | 227.9 | 1.62× faster |
| array | 3 elements | 191.3 | 118.2 | 1.62× faster |
| equal | 1,024 elements | 376.0 | 231.9 | 1.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,313.5 | 809.0 | 1.62× faster |
| less equal | 1,024 elements | 402.7 | 248.0 | 1.62× faster |
| integer less equal | 1,024 elements, int64 | 370.1 | 227.9 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.0 | 808.5 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,627.0 | 1,617.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,313.0 | 808.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,313.0 | 808.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.5 | 808.0 | 1.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,314.0 | 808.0 | 1.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,101.4 | 677.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,537.0 | 2,172.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,446.0 | 2,728.0 | 1.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,475.5 | 1,516.0 | 1.63× faster |
| operator.divmod | 1,024 elements | 1,810.4 | 1,106.7 | 1.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,819.0 | 1,111.0 | 1.64× faster |
| greater equal | 1,024 elements | 400.9 | 244.8 | 1.64× faster |
| Array method: astype | 1,024 elements | 419.0 | 255.5 | 1.64× faster |
| expm1 | 3 elements | 211.7 | 129.0 | 1.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,324.0 | 1,415.0 | 1.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,324.0 | 1,415.0 | 1.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,324.0 | 1,415.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,324.0 | 1,414.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,324.0 | 1,414.0 | 1.64× faster |
| log10 | 3 elements | 213.7 | 130.0 | 1.64× faster |
| indices | 32 × 32 | 2,144.1 | 1,302.7 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,317.0 | 6,871.0 | 1.65× faster |
| Output reuse: sqrt | 8 × 3, float64 | 284.3 | 172.6 | 1.65× faster |
| Output reuse: isinf | 8 × 3, float64 | 284.3 | 172.6 | 1.65× faster |
| Output reuse: isfinite | 8 × 3, float64 | 284.3 | 172.6 | 1.65× faster |
| Output reuse: signbit | 8 × 3, float64 | 284.3 | 172.6 | 1.65× faster |
| Output reuse: invert | 8 × 3, int64 | 284.3 | 172.6 | 1.65× faster |
| greater | 1,024 elements | 394.8 | 239.6 | 1.65× faster |
| degrees | 3 elements | 216.7 | 131.5 | 1.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,163.0 | 3,739.0 | 1.65× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,289.6 | 781.9 | 1.65× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,678.0 | 1,617.0 | 1.66× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 538.2 | 324.9 | 1.66× faster |
| multiply | 3 elements | 223.9 | 135.1 | 1.66× faster |
| pow | 3 elements | 235.7 | 142.2 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 2,451.9 | 1,478.9 | 1.66× faster |
| take | 1,024 elements | 1,297.2 | 781.5 | 1.66× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,569.8 | 4,559.2 | 1.66× faster |
| radians | 3 elements | 215.7 | 129.7 | 1.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,515.0 | 910.0 | 1.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,011.0 | 607.0 | 1.67× faster |
| less | 1,024 elements | 401.4 | 240.9 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,010.0 | 606.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,010.0 | 606.0 | 1.67× faster |
| Output reuse: concatenate | 8 × 3, float64 | 507.7 | 304.6 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,032.0 | 1,819.0 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 355.4 | 213.2 | 1.67× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 558.5 | 335.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,010.5 | 606.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,010.5 | 606.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,011.0 | 606.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,011.0 | 606.0 | 1.67× faster |
| bincount | 3 elements | 209.5 | 125.4 | 1.67× faster |
| power | 3 elements | 242.3 | 144.8 | 1.67× faster |
| left shift | 1,024 elements | 498.8 | 297.9 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,627.0 | 1,566.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,749.0 | 2,829.5 | 1.68× faster |
| subtract | 3 elements | 228.7 | 136.1 | 1.68× faster |
| log1p | 3 elements | 216.8 | 129.0 | 1.68× faster |
| Array method: flatten | 1,024 elements | 304.7 | 181.1 | 1.68× faster |
| round.decimals | 1,024 elements | 2,023.8 | 1,202.0 | 1.68× faster |
| rint | 3 elements | 208.0 | 123.4 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,728.0 | 1,617.0 | 1.69× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,541.3 | 913.5 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,728.0 | 1,616.5 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 274.1 | 162.4 | 1.69× faster |
| bitwise and | 1,024 elements | 422.0 | 249.4 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,223.0 | 1,313.0 | 1.69× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,643.2 | 3,329.3 | 1.70× faster |
| Array method: copy | 3 elements | 162.1 | 95.5 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 345.3 | 203.1 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,436.0 | 2,021.0 | 1.70× faster |
| log2 | 3 elements | 210.7 | 123.9 | 1.70× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,648.0 | 2,728.0 | 1.70× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 467.1 | 274.1 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,930.0 | 1,717.5 | 1.71× faster |
| Output reuse: sign | 8 × 3, float64 | 294.5 | 172.6 | 1.71× faster |
| Output reuse: fabs | 8 × 3, float64 | 294.5 | 172.6 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,930.0 | 1,717.0 | 1.71× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 477.2 | 279.3 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,212.0 | 708.0 | 1.71× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,574.1 | 1,502.8 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,218.0 | 711.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,218.0 | 711.0 | 1.71× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 365.5 | 213.3 | 1.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,425.0 | 1,415.0 | 1.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,425.0 | 1,415.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,425.0 | 1,415.0 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,218.5 | 711.0 | 1.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 383.9 | 224.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,637.0 | 2,122.0 | 1.71× faster |
| iterable | 3 elements | 106.1 | 61.9 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,212.0 | 707.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,212.0 | 707.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,219.0 | 711.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,213.0 | 707.0 | 1.72× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,213.0 | 707.0 | 1.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,779.0 | 1,616.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,345.0 | 2,526.0 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 434.5 | 252.6 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 472.2 | 274.2 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,132.0 | 1,818.5 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 392.0 | 227.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,840.0 | 2,223.0 | 1.73× faster |
| fabs | 3 elements | 203.6 | 117.8 | 1.73× faster |
| Output reuse: greater | 512 × 3, float64 | 649.9 | 375.7 | 1.73× faster |
| Arguments: transpose axes | 512 × 3, float64 | 457.0 | 264.0 | 1.73× faster |
| integer operator.greater | 1,024 elements, int64 | 398.3 | 229.9 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,627.0 | 1,516.0 | 1.73× faster |
| Output reuse: power | 8 × 3, float64 | 528.0 | 304.6 | 1.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,314.0 | 758.0 | 1.73× faster |
| operator.left shift | 1,024 elements | 510.7 | 294.6 | 1.73× faster |
| Array method: flatten | 3 elements | 163.1 | 94.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,334.0 | 1,920.0 | 1.74× faster |
| random.uniform | 1,024 elements | 4,661.9 | 2,683.4 | 1.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,041.5 | 2,324.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,041.5 | 2,324.0 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 399.5 | 229.5 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,728.5 | 1,566.0 | 1.74× faster |
| integer operator.greater equal | 1,024 elements, int64 | 396.8 | 227.5 | 1.74× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 832.6 | 477.2 | 1.74× faster |
| integer multiply | 1,024 elements, int64 | 580.6 | 332.5 | 1.75× faster |
| vecdot | 1,024 elements | 738.7 | 423.0 | 1.75× faster |
| diagonal | 32 × 32 | 438.1 | 250.8 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,122.0 | 1,213.0 | 1.75× faster |
| sqrt out | 8 elements | 282.9 | 161.7 | 1.75× faster |
| Output reuse: abs | 8 × 3, float64 | 284.3 | 162.5 | 1.75× faster |
| Output reuse: positive | 8 × 3, float64 | 284.3 | 162.5 | 1.75× faster |
| Output reuse: floor | 8 × 3, float64 | 284.3 | 162.5 | 1.75× faster |
| Output reuse: ceil | 8 × 3, float64 | 284.3 | 162.5 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 284.3 | 162.5 | 1.75× faster |
| invert | 1,024 elements | 435.5 | 248.9 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,414.0 | 808.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,414.0 | 808.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,414.0 | 808.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,244.0 | 2,425.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,537.0 | 2,021.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,122.0 | 1,212.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,415.0 | 808.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,415.0 | 808.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,415.0 | 808.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,415.0 | 808.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,415.0 | 808.0 | 1.75× faster |
| exp | 3 elements | 215.3 | 122.9 | 1.75× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 827.5 | 472.2 | 1.75× faster |
| Output reuse: vecdot | 8 × 3, float64 | 507.7 | 289.4 | 1.75× faster |
| remainder | 3 elements | 233.2 | 132.8 | 1.76× faster |
| Arguments: take clip | 8 × 3, float64 | 731.1 | 416.3 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,638.0 | 2,071.5 | 1.76× faster |
| bitwise invert | 1,024 elements | 429.5 | 244.5 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 294.5 | 167.6 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,739.0 | 2,122.0 | 1.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,515.0 | 859.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,031.0 | 1,718.0 | 1.76× faster |
| bitwise not | 1,024 elements | 436.7 | 247.5 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,031.0 | 1,717.5 | 1.76× faster |
| integer add | 1,024 elements, int64 | 445.0 | 252.0 | 1.77× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 842.8 | 477.2 | 1.77× faster |
| 3D vector addition | pre-existing rows | 239.9 | 135.8 | 1.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,677.5 | 1,515.0 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,678.0 | 1,515.0 | 1.77× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,153.2 | 2,914.2 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,323.5 | 1,313.5 | 1.77× faster |
| Array method: copy | 1,024 elements | 310.7 | 175.5 | 1.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,265.0 | 3,536.0 | 1.77× faster |
| Output reuse: exp | 8 × 3, float64 | 396.0 | 223.4 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 451.2 | 254.4 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,557.5 | 3,133.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,587.0 | 2,021.0 | 1.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,707.7 | 959.9 | 1.78× faster |
| operator.xor | 1,024 elements | 448.9 | 252.0 | 1.78× faster |
| Output reuse: right shift | 512 × 3, int64 | 832.6 | 467.1 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,143.0 | 2,324.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,118.4 | 2,298.8 | 1.79× faster |
| bitwise xor | 1,024 elements | 485.9 | 271.1 | 1.79× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 528.0 | 294.5 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,627.5 | 1,465.5 | 1.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,627.0 | 1,465.0 | 1.79× faster |
| around.decimals | 1,024 elements | 2,019.3 | 1,125.9 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,728.0 | 1,516.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,728.0 | 1,516.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,728.0 | 1,516.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,457.0 | 3,032.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,637.5 | 2,021.0 | 1.80× faster |
| Output reuse: fmax | 512 × 3, float64 | 913.8 | 507.7 | 1.80× faster |
| Output reuse: fmin | 512 × 3, float64 | 913.9 | 507.7 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,828.0 | 1,015.5 | 1.80× faster |
| signbit | 1,024 elements | 292.9 | 162.5 | 1.80× faster |
| integer operator.invert | 1,024 elements, int64 | 397.5 | 220.4 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,749.0 | 2,627.0 | 1.81× faster |
| Output reuse: negative | 8 × 3, float64 | 294.4 | 162.5 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,930.0 | 1,617.0 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,993.0 | 4,951.5 | 1.82× faster |
| integer operator.add | 1,024 elements, int64 | 453.7 | 249.8 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,993.0 | 4,951.0 | 1.82× faster |
| sign | 1,024 elements | 731.7 | 402.5 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,115.0 | 6,113.0 | 1.82× faster |
| logical not | 1,024 elements | 1,474.8 | 809.5 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,132.0 | 1,718.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,132.0 | 1,718.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,397.0 | 5,153.0 | 1.82× faster |
| integer operator.multiply | 1,024 elements, int64 | 602.0 | 329.4 | 1.83× faster |
| square | 3 elements | 207.1 | 113.2 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,223.0 | 1,213.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,111.5 | 606.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,112.0 | 606.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,112.0 | 606.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,761.0 | 5,860.5 | 1.84× faster |
| integer maximum | 1,024 elements, int64 | 426.5 | 231.8 | 1.84× faster |
| Output reuse: left shift | 512 × 3, int64 | 822.5 | 446.8 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,536.5 | 1,920.0 | 1.84× faster |
| logical xor | 3 elements | 210.0 | 114.0 | 1.84× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,980.5 | 1,616.5 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,850.0 | 2,628.0 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,213.0 | 656.5 | 1.85× faster |
| integer minimum | 1,024 elements, int64 | 427.7 | 231.4 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,731.0 | 6,871.0 | 1.85× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,313.0 | 708.0 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,627.0 | 1,415.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,627.0 | 1,415.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,627.0 | 1,415.0 | 1.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,627.0 | 1,415.0 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,314.0 | 707.5 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,314.0 | 707.0 | 1.86× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,604.3 | 863.1 | 1.86× faster |
| Arguments: take wrap | 8 × 3, float64 | 736.1 | 396.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 472.2 | 253.8 | 1.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,728.0 | 1,465.0 | 1.86× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,269.2 | 680.3 | 1.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 425.5 | 228.0 | 1.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,415.0 | 757.5 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,761.0 | 5,760.0 | 1.87× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,515.0 | 809.0 | 1.87× faster |
| unique: return counts | 512 elements | 6,198.9 | 3,309.2 | 1.87× faster |
| 2D vector component-wise multiplication | pre-existing rows | 244.0 | 129.9 | 1.88× faster |
| Output reuse: take | 8 × 3, float64 | 974.8 | 517.9 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,234.0 | 1,718.0 | 1.88× faster |
| ndim | 1,024 elements | 140.6 | 74.6 | 1.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,718.0 | 910.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,718.0 | 910.0 | 1.89× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 517.9 | 274.2 | 1.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,678.0 | 1,414.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,637.0 | 1,920.0 | 1.89× faster |
| linalg.norm | 1,024 elements | 1,010.6 | 533.3 | 1.89× faster |
| isscalar | 1,024 elements | 472.8 | 249.3 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,920.0 | 1,010.0 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,920.0 | 1,010.0 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,920.0 | 1,010.0 | 1.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,920.0 | 1,010.0 | 1.90× faster |
| ndim | 3 elements | 140.1 | 73.6 | 1.90× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,946.7 | 7,844.0 | 1.91× faster |
| Output reuse: divide | 512 × 3, float64 | 756.5 | 396.0 | 1.91× faster |
| floor divide | 3 elements | 244.2 | 127.7 | 1.91× faster |
| distance | 1,024 elements | 1,483.6 | 775.8 | 1.91× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,117.1 | 1,106.8 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,223.0 | 1,162.0 | 1.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 467.1 | 243.7 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 467.1 | 243.7 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,324.0 | 1,212.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,324.0 | 1,212.0 | 1.92× faster |
| 2D vector addition | pre-existing rows | 250.5 | 130.6 | 1.92× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,571.1 | 818.5 | 1.92× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,425.0 | 1,263.0 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,010.4 | 525.4 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 253.9 | 132.0 | 1.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 245.5 | 127.6 | 1.92× faster |
| fmax | 3 elements | 253.3 | 131.4 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,728.0 | 1,415.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,728.0 | 1,415.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,728.0 | 1,415.0 | 1.93× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,364.0 | 707.0 | 1.93× faster |
| arctan2 | 3 elements | 263.5 | 136.4 | 1.93× faster |
| atleast 2d | 3 elements | 334.1 | 172.6 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,132.0 | 1,616.5 | 1.94× faster |
| empty like | 3 elements | 217.8 | 112.2 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,104.0 | 5,204.0 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,435.0 | 1,768.0 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,435.0 | 1,768.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,537.0 | 1,819.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,637.5 | 1,869.0 | 1.95× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,970.0 | 1,011.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,839.0 | 1,970.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,940.0 | 2,021.0 | 1.95× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,970.0 | 1,010.0 | 1.95× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,970.0 | 1,010.0 | 1.95× faster |
| true divide | 3 elements | 224.3 | 114.9 | 1.95× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,883.6 | 964.6 | 1.95× faster |
| interp.periodic | 1,024 elements | 21,042.0 | 10,770.5 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,345.0 | 2,223.0 | 1.95× faster |
| divide | 3 elements | 236.0 | 120.7 | 1.96× faster |
| frombuffer.writable | 1,024 elements | 183.3 | 93.7 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 477.2 | 243.7 | 1.96× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,374.5 | 1,212.5 | 1.96× faster |
| fmin | 3 elements | 284.0 | 145.0 | 1.96× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,811.9 | 14,171.2 | 1.96× faster |
| integer pow | 1,024 elements, int64 | 1,289.0 | 655.7 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,125.0 | 6,163.5 | 1.97× faster |
| integer power | 1,024 elements, int64 | 1,289.1 | 654.8 | 1.97× faster |
| atleast 2d | 1,024 elements | 335.6 | 169.6 | 1.98× faster |
| logical or | 3 elements | 244.5 | 123.5 | 1.98× faster |
| integer operator.power | 1,024 elements, int64 | 1,296.8 | 655.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,607.5 | 2,829.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,214.0 | 3,132.0 | 1.98× faster |
| integer operator.less | 1,024 elements, int64 | 424.5 | 213.7 | 1.99× faster |
| copysign | 3 elements | 259.3 | 130.4 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,952.5 | 5,001.5 | 1.99× faster |
| isscalar | 3 elements | 487.4 | 244.7 | 1.99× faster |
| integer divmod | 3 elements, int64 | 507.3 | 254.1 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,212.5 | 607.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,213.0 | 607.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,515.0 | 758.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,819.0 | 910.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,627.0 | 1,314.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 426.5 | 213.3 | 2.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,920.0 | 960.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,627.0 | 1,313.5 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,021.0 | 1,010.5 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,122.0 | 1,061.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,902.0 | 4,951.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,212.0 | 606.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,212.0 | 606.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,414.0 | 707.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,212.0 | 606.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,829.0 | 1,414.0 | 2.00× faster |
| operator.divmod | 3 elements | 535.0 | 267.4 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,627.0 | 1,313.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,223.0 | 1,111.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,223.0 | 1,111.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,223.0 | 1,111.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,223.0 | 1,111.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,021.0 | 1,010.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,021.0 | 1,010.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,021.0 | 1,010.0 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,021.0 | 1,010.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,819.0 | 909.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,617.0 | 808.0 | 2.00× faster |
| copy | 1,024 elements | 424.9 | 212.2 | 2.00× faster |
| log | 3 elements | 213.2 | 106.1 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 324.8 | 161.6 | 2.01× faster |
| isnan | 3 elements | 210.2 | 104.1 | 2.02× faster |
| fromiter | 3 elements | 422.5 | 209.0 | 2.02× faster |
| sum method: out | 8 × 4 × 3, float64 | 899.2 | 444.6 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,092.0 | 2,021.0 | 2.02× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,933.8 | 14,777.4 | 2.03× faster |
| Output reuse: less equal | 512 × 3, float64 | 639.7 | 314.8 | 2.03× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,600.1 | 14,044.9 | 2.04× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,678.0 | 1,314.0 | 2.04× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,071.0 | 525.4 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,760.7 | 1,841.9 | 2.04× faster |
| Output reuse: hypot | 8 × 3, float64 | 457.0 | 223.4 | 2.05× faster |
| isfinite | 3 elements | 207.7 | 101.5 | 2.05× faster |
| normalize | 1,024 elements | 1,628.3 | 795.4 | 2.05× faster |
| Output reuse: minimum | 8 × 3, float64 | 396.0 | 193.0 | 2.05× faster |
| Output reuse: divide | 8 × 3, float64 | 396.0 | 192.9 | 2.05× faster |
| Output reuse: maximum | 8 × 3, float64 | 396.0 | 192.9 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,941.0 | 1,919.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,738.0 | 1,819.0 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 375.7 | 182.8 | 2.06× faster |
| Array method: astype | 3 elements | 224.2 | 108.8 | 2.06× faster |
| 3D vector subtraction | pre-existing rows | 266.0 | 128.9 | 2.06× faster |
| Output reuse: equal | 512 × 3, float64 | 649.9 | 314.8 | 2.06× faster |
| Output reuse: less | 512 × 3, float64 | 649.9 | 314.8 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,466.0 | 3,132.0 | 2.06× faster |
| Output reuse: greater equal | 512 × 3, float64 | 649.9 | 314.7 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,132.0 | 1,515.0 | 2.07× faster |
| diagonal | 1 × 3 | 449.8 | 217.3 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,930.0 | 1,415.0 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 225.7 | 108.9 | 2.07× faster |
| copy | 3 elements | 262.5 | 126.4 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,728.0 | 1,313.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.0 | 1,313.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,728.0 | 1,313.0 | 2.08× faster |
| empty like | 1,024 elements | 229.0 | 110.2 | 2.08× faster |
| arccos | 1,024 elements | 9,016.9 | 4,338.3 | 2.08× faster |
| isinf | 3 elements | 211.2 | 101.5 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,526.0 | 1,213.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,526.5 | 1,213.0 | 2.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,527.0 | 1,213.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,052.0 | 2,425.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,526.0 | 1,212.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,526.0 | 1,212.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,526.0 | 1,212.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,526.0 | 1,212.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,526.0 | 1,212.0 | 2.08× faster |
| mod | 3 elements | 254.0 | 121.8 | 2.09× faster |
| floor | 3 elements | 218.2 | 104.6 | 2.09× faster |
| bitwise or | 3 elements | 223.1 | 106.9 | 2.09× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 934.1 | 446.8 | 2.09× faster |
| frombuffer.writable | 3 elements | 185.3 | 88.6 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,486.5 | 1,667.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,324.0 | 1,111.0 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,122.0 | 1,010.5 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,122.0 | 1,010.0 | 2.10× faster |
| maximum | 3 elements | 229.5 | 109.2 | 2.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,489.6 | 14,504.6 | 2.10× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,021.0 | 960.0 | 2.11× faster |
| Output reuse: add | 8 × 3, float64 | 406.1 | 192.9 | 2.11× faster |
| Output reuse: fmax | 8 × 3, float64 | 406.2 | 192.9 | 2.11× faster |
| Output reuse: subtract | 8 × 3, float64 | 396.1 | 187.9 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,641.0 | 6,466.5 | 2.11× faster |
| bitwise invert | 3 elements | 196.2 | 93.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,920.0 | 910.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,920.0 | 910.0 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,439.0 | 6,366.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,919.5 | 909.0 | 2.11× faster |
| ceil | 3 elements | 220.9 | 104.6 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,920.0 | 909.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,920.0 | 909.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,779.0 | 1,314.0 | 2.11× faster |
| signbit | 3 elements | 214.8 | 101.5 | 2.12× faster |
| hypot | 3 elements | 241.8 | 114.2 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,638.0 | 1,717.0 | 2.12× faster |
| integer power | 3 elements, int64 | 222.4 | 104.9 | 2.12× faster |
| not equal | 1,024 elements | 453.8 | 213.7 | 2.12× faster |
| integer equal | 3 elements, int64 | 209.6 | 98.7 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,435.0 | 1,617.0 | 2.12× faster |
| bitwise and | 3 elements | 236.5 | 111.3 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,436.0 | 1,617.0 | 2.12× faster |
| right shift | 3 elements | 225.5 | 106.0 | 2.13× faster |
| integer pow | 3 elements, int64 | 225.9 | 106.1 | 2.13× faster |
| bitwise xor | 3 elements | 237.2 | 111.4 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,136.0 | 6,163.0 | 2.13× faster |
| integer not equal | 3 elements, int64 | 226.4 | 106.2 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,234.0 | 1,515.0 | 2.13× faster |
| frombuffer | 3 elements | 189.3 | 88.6 | 2.14× faster |
| squeeze | 1 × 16 × 64 | 495.0 | 231.5 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,782.0 | 5,961.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,407.0 | 4,850.0 | 2.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,611.0 | 7,275.0 | 2.15× faster |
| size | 1,024 elements | 172.1 | 80.2 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,172.5 | 1,011.0 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,172.5 | 1,011.0 | 2.15× faster |
| integer greater | 3 elements, int64 | 228.9 | 106.2 | 2.16× faster |
| column stack | 1,024 elements | 1,465.7 | 679.8 | 2.16× faster |
| integer subtract | 3 elements, int64 | 212.4 | 98.4 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.0 | 1,263.0 | 2.16× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 406.1 | 187.9 | 2.16× faster |
| sin | 3 elements | 219.7 | 101.6 | 2.16× faster |
| logical and | 3 elements | 246.9 | 114.1 | 2.16× faster |
| integer divide | 1,024 elements, int64 | 1,157.3 | 534.8 | 2.16× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,314.0 | 607.0 | 2.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,627.0 | 1,213.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,627.0 | 1,213.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,627.0 | 1,212.5 | 2.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,627.0 | 1,212.5 | 2.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,627.0 | 1,212.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,627.0 | 1,212.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,313.5 | 606.0 | 2.17× faster |
| integer true divide | 1,024 elements, int64 | 1,162.0 | 535.6 | 2.17× faster |
| cos | 3 elements | 222.9 | 102.6 | 2.17× faster |
| 2D vector component-wise division | pre-existing rows | 232.4 | 106.8 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,738.0 | 1,717.0 | 2.18× faster |
| less | 3 elements | 242.7 | 111.4 | 2.18× faster |
| greater | 3 elements | 238.3 | 109.3 | 2.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,193.0 | 1,920.0 | 2.18× faster |
| arcsin | 3 elements | 236.1 | 108.1 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,324.0 | 1,061.0 | 2.19× faster |
| size | 3 elements | 172.6 | 78.7 | 2.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 975.1 | 444.6 | 2.19× faster |
| less equal | 3 elements | 245.7 | 111.8 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,223.0 | 1,011.0 | 2.20× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,165.4 | 529.8 | 2.20× faster |
| integer less | 3 elements, int64 | 233.1 | 105.9 | 2.20× faster |
| operator.floordiv | 3 elements | 242.6 | 110.2 | 2.20× faster |
| 2D vector subtraction | pre-existing rows | 266.9 | 121.0 | 2.21× faster |
| greater equal | 3 elements | 246.4 | 111.7 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,678.0 | 1,213.0 | 2.21× faster |
| integer positive | 3 elements, int64 | 203.4 | 92.1 | 2.21× faster |
| sign | 3 elements | 216.7 | 98.1 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,244.0 | 1,920.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,508.0 | 4,749.0 | 2.21× faster |
| arccos | 3 elements | 223.6 | 101.0 | 2.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,133.0 | 1,414.0 | 2.22× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,350.5 | 609.2 | 2.22× faster |
| integer remainder | 3 elements, int64 | 239.5 | 108.0 | 2.22× faster |
| integer add | 3 elements, int64 | 226.2 | 102.0 | 2.22× faster |
| integer less equal | 3 elements, int64 | 232.5 | 104.8 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,021.0 | 910.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,021.0 | 910.0 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,021.0 | 910.0 | 2.22× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 406.1 | 182.8 | 2.22× faster |
| Output reuse: multiply | 8 × 3, float64 | 406.2 | 182.8 | 2.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 406.2 | 182.8 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,020.5 | 909.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,021.0 | 909.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,021.0 | 909.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,021.0 | 909.0 | 2.22× faster |
| bitwise not | 3 elements | 213.2 | 95.8 | 2.23× faster |
| Output reuse: not equal | 512 × 3, float64 | 700.6 | 314.8 | 2.23× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 995.1 | 446.7 | 2.23× faster |
| equal | 3 elements | 265.6 | 119.2 | 2.23× faster |
| invert | 3 elements | 214.6 | 96.3 | 2.23× faster |
| Output reuse: copysign | 8 × 3, float64 | 396.0 | 177.7 | 2.23× faster |
| Output reuse: take | 512 × 3, float64 | 1,878.5 | 842.8 | 2.23× faster |
| Arguments: full like shape | 512 × 3, float64 | 985.0 | 441.7 | 2.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,920.0 | 859.0 | 2.24× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 385.8 | 172.6 | 2.24× faster |
| logical not | 3 elements | 217.9 | 97.2 | 2.24× faster |
| integer negative | 3 elements, int64 | 205.6 | 91.7 | 2.24× faster |
| integer mod | 3 elements, int64 | 230.5 | 102.7 | 2.24× faster |
| integer multiply | 3 elements, int64 | 232.7 | 103.6 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,728.0 | 1,213.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.0 | 1,213.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.0 | 1,213.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.0 | 1,213.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.5 | 1,213.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,819.0 | 808.5 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.0 | 1,212.5 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,728.0 | 1,212.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,728.0 | 1,212.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.0 | 1,212.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.0 | 1,212.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.0 | 1,212.0 | 2.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,273.5 | 1,010.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,819.0 | 808.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,819.0 | 808.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,728.5 | 1,212.0 | 2.25× faster |
| arange | 3 elements | 254.8 | 113.0 | 2.25× faster |
| arctan | 3 elements | 241.7 | 107.1 | 2.26× faster |
| positive | 3 elements | 215.6 | 95.4 | 2.26× faster |
| integer minimum | 3 elements, int64 | 226.8 | 100.2 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,435.0 | 1,516.0 | 2.27× faster |
| frombuffer | 1,024 elements | 200.4 | 88.1 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,071.0 | 909.5 | 2.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,071.5 | 909.0 | 2.28× faster |
| integer absolute | 3 elements, int64 | 207.1 | 90.7 | 2.28× faster |
| ones | 1,024 elements | 679.3 | 297.4 | 2.28× faster |
| integer abs | 3 elements, int64 | 209.3 | 91.3 | 2.29× faster |
| integer maximum | 3 elements, int64 | 228.3 | 99.5 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,324.0 | 1,011.0 | 2.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,486.0 | 1,516.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,324.0 | 1,010.5 | 2.30× faster |
| sqrt | 3 elements | 209.3 | 90.9 | 2.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,193.5 | 1,819.0 | 2.31× faster |
| Arguments: tobytes order | 512 × 3, float64 | 842.8 | 365.5 | 2.31× faster |
| result type | 3 elements | 146.6 | 63.5 | 2.31× faster |
| Output reuse: round | 8 × 3, float64 | 680.3 | 294.4 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 404.3 | 174.7 | 2.31× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,903.9 | 822.4 | 2.32× faster |
| integer operator.power | 3 elements, int64 | 224.7 | 97.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,559.0 | 4,546.9 | 2.32× faster |
| minimum | 3 elements | 232.4 | 100.0 | 2.32× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,829.0 | 1,213.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,829.0 | 1,213.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,829.0 | 1,213.0 | 2.33× faster |
| integer operator.equal | 3 elements, int64 | 246.1 | 105.5 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,829.0 | 1,212.5 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,829.0 | 1,212.5 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,829.0 | 1,212.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,829.0 | 1,212.0 | 2.33× faster |
| integer operator.less equal | 3 elements, int64 | 241.6 | 103.2 | 2.34× faster |
| integer operator.greater | 3 elements, int64 | 250.4 | 106.9 | 2.34× faster |
| tan | 3 elements | 234.1 | 99.8 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,082.0 | 1,313.5 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,082.0 | 1,313.5 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,374.5 | 1,011.0 | 2.35× faster |
| Output reuse: less | 8 × 3, float64 | 406.2 | 172.6 | 2.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,021.0 | 858.5 | 2.35× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,627.0 | 1,112.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,627.0 | 1,112.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,627.0 | 1,112.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,627.0 | 1,112.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,627.0 | 1,112.0 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,627.5 | 1,111.5 | 2.36× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,437.0 | 1,030.7 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,841.0 | 3,739.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,627.0 | 1,111.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,627.0 | 1,111.0 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,627.5 | 1,111.0 | 2.36× faster |
| integer operator.greater equal | 3 elements, int64 | 251.4 | 106.3 | 2.37× faster |
| integer operator.not equal | 3 elements, int64 | 250.5 | 105.9 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,920.0 | 809.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,920.0 | 809.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,920.0 | 809.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,920.0 | 809.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,920.0 | 809.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,920.0 | 809.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,920.0 | 809.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,920.0 | 809.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,920.0 | 809.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,920.0 | 809.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,920.0 | 809.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,920.0 | 809.0 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,839.0 | 1,617.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,880.0 | 1,213.0 | 2.37× faster |
| result type | 1,024 elements | 151.5 | 63.8 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,920.0 | 808.5 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,920.0 | 808.5 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,920.0 | 808.5 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,920.0 | 808.5 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,919.0 | 808.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,919.0 | 808.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,919.5 | 808.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,919.5 | 808.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,919.5 | 808.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,920.0 | 808.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,920.0 | 808.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,920.0 | 808.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,920.0 | 808.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,920.0 | 808.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,920.0 | 808.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,920.0 | 808.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,920.0 | 808.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,920.0 | 808.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,920.0 | 808.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,920.0 | 808.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,920.0 | 808.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,920.0 | 808.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,920.0 | 808.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,920.0 | 808.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,920.0 | 808.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,132.5 | 1,314.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,132.0 | 1,313.0 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,132.0 | 1,313.0 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 203.1 | 85.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,345.0 | 1,818.0 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,385.0 | 1,415.0 | 2.39× faster |
| 3D vector absolute value | pre-existing rows | 204.2 | 85.3 | 2.39× faster |
| count nonzero | 3 elements | 194.4 | 81.2 | 2.39× faster |
| integer operator.bitwise or | 3 elements, int64 | 250.0 | 104.4 | 2.39× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,500.5 | 626.5 | 2.40× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,425.0 | 1,011.0 | 2.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,425.0 | 1,010.0 | 2.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,425.0 | 1,010.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,425.0 | 1,010.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,205.0 | 4,244.0 | 2.40× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,091.6 | 868.9 | 2.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.3 | 172.7 | 2.41× faster |
| Output reuse: equal | 8 × 3, float64 | 416.3 | 172.6 | 2.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.3 | 172.6 | 2.41× faster |
| Output reuse: less equal | 8 × 3, float64 | 416.3 | 172.6 | 2.41× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,355.7 | 974.8 | 2.42× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 255.8 | 105.7 | 2.42× faster |
| abs | 3 elements | 220.3 | 91.0 | 2.42× faster |
| integer operator.bitwise and | 3 elements, int64 | 248.4 | 102.6 | 2.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,183.0 | 1,314.0 | 2.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,183.0 | 1,314.0 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,589.0 | 3,537.0 | 2.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,803.6 | 742.7 | 2.43× faster |
| fmin.different | 3 elements | 236.2 | 97.2 | 2.43× faster |
| absolute | 3 elements | 220.2 | 90.6 | 2.43× faster |
| vstack | 1,024 elements | 1,419.5 | 583.9 | 2.43× faster |
| 3D vector component-wise division | pre-existing rows | 263.8 | 108.5 | 2.43× faster |
| integer operator.less | 3 elements, int64 | 273.8 | 112.6 | 2.43× faster |
| operator.right shift | 3 elements | 250.7 | 103.1 | 2.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,970.0 | 809.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,970.0 | 808.5 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,970.5 | 808.5 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,970.0 | 808.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,970.0 | 808.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,970.0 | 808.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,970.5 | 808.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,970.5 | 808.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,970.5 | 808.0 | 2.44× faster |
| operator.left shift | 3 elements | 251.0 | 102.8 | 2.44× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,397.0 | 3,839.0 | 2.45× faster |
| operator.xor | 3 elements | 230.4 | 94.1 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,062.5 | 2,475.5 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,951.0 | 2,021.0 | 2.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,475.5 | 1,010.0 | 2.45× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,096.6 | 446.8 | 2.45× faster |
| round | 1,024 elements | 860.8 | 350.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,233.0 | 1,313.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,739.0 | 1,516.0 | 2.47× faster |
| left shift | 3 elements | 257.6 | 104.4 | 2.47× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,122.0 | 859.0 | 2.47× faster |
| Output reuse: greater | 8 × 3, float64 | 426.4 | 172.6 | 2.47× faster |
| integer operator.invert | 3 elements, int64 | 221.3 | 89.5 | 2.47× faster |
| unravel index | 3 elements | 472.3 | 190.8 | 2.48× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 364.0 | 146.7 | 2.48× faster |
| integer operator.remainder | 3 elements, int64 | 253.8 | 102.1 | 2.49× faster |
| where | 1,024 elements | 1,072.0 | 429.6 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,020.0 | 809.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,020.5 | 809.0 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 427.1 | 171.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,021.0 | 809.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,021.0 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,021.0 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,021.0 | 809.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,021.0 | 809.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,021.0 | 809.0 | 2.50× faster |
| integer greater equal | 3 elements, int64 | 249.9 | 100.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,093.0 | 3,638.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,021.0 | 808.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,021.0 | 808.5 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,021.0 | 808.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,021.0 | 808.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,021.0 | 808.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,021.0 | 808.5 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,021.0 | 808.5 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,020.0 | 808.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,536.5 | 1,414.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,020.5 | 808.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,020.5 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,020.5 | 808.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,273.5 | 909.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,021.0 | 808.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,021.0 | 808.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,021.0 | 808.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,021.0 | 808.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,021.0 | 808.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,021.0 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,021.0 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,021.0 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,021.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,021.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,021.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,021.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,021.0 | 808.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,021.0 | 808.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,021.0 | 808.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,021.0 | 808.0 | 2.50× faster |
| 2D vector unary plus | pre-existing rows | 218.8 | 87.4 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 218.9 | 87.4 | 2.50× faster |
| Array method: max | 3 elements | 337.7 | 134.7 | 2.51× faster |
| repeat | 1,024 elements | 1,621.6 | 646.8 | 2.51× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,773.3 | 707.3 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,397.0 | 3,739.0 | 2.51× faster |
| copysign | 1,024 elements | 694.4 | 276.0 | 2.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,435.0 | 1,364.0 | 2.52× faster |
| integer operator.positive | 3 elements, int64 | 222.2 | 88.2 | 2.52× faster |
| amax | 1,024 elements | 972.7 | 385.7 | 2.52× faster |
| transpose | 1 × 3 | 277.7 | 109.7 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,839.5 | 1,516.0 | 2.53× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,920.0 | 758.0 | 2.53× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,094.0 | 3,587.0 | 2.54× faster |
| integer operator.add | 3 elements, int64 | 249.5 | 98.4 | 2.54× faster |
| argmin | 1,024 elements | 1,260.4 | 496.5 | 2.54× faster |
| Array method: min | 3 elements | 347.0 | 136.6 | 2.54× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,324.0 | 909.5 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,324.0 | 909.0 | 2.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,635.2 | 1,421.6 | 2.56× faster |
| diag | 32 elements | 814.3 | 318.3 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,071.0 | 808.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,819.0 | 707.5 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,913.0 | 4,244.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,457.0 | 2,122.0 | 2.57× faster |
| integer operator.multiply | 3 elements, int64 | 256.3 | 99.6 | 2.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 680.3 | 264.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,035.0 | 5,052.0 | 2.58× faster |
| integer operator.subtract | 3 elements, int64 | 255.7 | 99.1 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,573.9 | 609.2 | 2.58× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,223.0 | 859.0 | 2.59× faster |
| squared distance | 1,024 elements | 1,083.9 | 418.1 | 2.59× faster |
| shape | 3 elements | 159.4 | 61.4 | 2.60× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,535.8 | 591.2 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,627.0 | 1,011.0 | 2.60× faster |
| column stack | 3 elements | 971.2 | 373.7 | 2.60× faster |
| unravel index | 1,024 elements | 1,723.2 | 660.7 | 2.61× faster |
| 3D vector unary plus | pre-existing rows | 239.5 | 91.8 | 2.61× faster |
| shape | 1,024 elements | 159.4 | 60.9 | 2.62× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,803.2 | 2,594.3 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,122.0 | 809.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,121.0 | 808.5 | 2.62× faster |
| searchsorted | 1,024 elements | 8,378.1 | 3,193.5 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,122.0 | 808.5 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,122.0 | 808.0 | 2.63× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,183.0 | 1,212.0 | 2.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,122.0 | 808.0 | 2.63× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,391.1 | 528.0 | 2.63× faster |
| amin | 1,024 elements | 966.1 | 366.6 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,739.0 | 1,415.0 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 226.4 | 85.6 | 2.64× faster |
| Output reuse: stack | 512 × 3, float64 | 4,848.5 | 1,827.7 | 2.65× faster |
| nonzero | 3 elements | 362.5 | 136.6 | 2.65× faster |
| Array method: prod | 3 elements | 425.0 | 160.1 | 2.65× faster |
| negative | 3 elements | 231.8 | 87.1 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,233.0 | 1,213.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,233.0 | 1,213.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,233.0 | 1,212.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,233.0 | 1,212.0 | 2.67× faster |
| 2D vector negation | pre-existing rows | 221.3 | 82.8 | 2.67× faster |
| Output reuse: positive | 512 × 3, float64 | 761.6 | 284.3 | 2.68× faster |
| Array method: any | 3 elements | 668.7 | 249.3 | 2.68× faster |
| array equal | 1,024 elements | 924.0 | 344.2 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 16,221.0 | 6,041.7 | 2.68× faster |
| 3D vector negation | pre-existing rows | 223.4 | 83.2 | 2.69× faster |
| full | 1,024 elements | 734.1 | 273.1 | 2.69× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,172.0 | 808.0 | 2.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.3 | 375.7 | 2.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,728.0 | 1,011.0 | 2.70× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,909.7 | 707.3 | 2.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,324.0 | 859.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,324.0 | 859.0 | 2.71× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,431.7 | 528.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,920.0 | 708.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,920.0 | 707.0 | 2.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,920.0 | 707.0 | 2.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,920.0 | 707.0 | 2.72× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,076.4 | 396.0 | 2.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,899.6 | 697.2 | 2.72× faster |
| reshape | 1,024 elements | 440.7 | 161.5 | 2.73× faster |
| Arguments: reshape copy | 8 × 3, float64 | 720.9 | 264.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,811.0 | 3,941.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,812.0 | 3,941.0 | 2.74× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,970.3 | 717.4 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,222.5 | 809.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,223.0 | 809.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,334.0 | 1,213.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,334.0 | 1,213.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,223.0 | 808.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,223.0 | 808.0 | 2.75× faster |
| array equiv | 1,024 elements | 1,151.0 | 417.3 | 2.76× faster |
| diag | 3 elements | 633.6 | 229.5 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,861.0 | 2,121.5 | 2.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,233.0 | 1,162.0 | 2.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,941.0 | 1,414.0 | 2.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,941.0 | 1,414.0 | 2.79× faster |
| full like | 1,024 elements | 849.9 | 304.6 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,385.0 | 1,212.0 | 2.79× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,537.0 | 1,263.0 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,961.5 | 2,122.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,961.5 | 2,122.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,132.5 | 1,112.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,133.0 | 1,112.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,264.0 | 2,223.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,264.5 | 2,223.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,265.0 | 2,223.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,265.0 | 2,223.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,132.0 | 1,111.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,132.5 | 1,111.0 | 2.82× faster |
| where(condition): 2d | 512 × 2 | 3,895.2 | 1,379.2 | 2.82× faster |
| around | 1,024 elements | 844.5 | 298.6 | 2.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 22,028.0 | 7,780.0 | 2.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,435.0 | 1,213.0 | 2.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,436.0 | 1,212.0 | 2.83× faster |
| vstack | 3 elements | 1,097.1 | 386.4 | 2.84× faster |
| random.randint | 1,024 elements | 8,322.7 | 2,929.7 | 2.84× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,096.6 | 385.8 | 2.84× faster |
| Arguments: index tuple | 512 × 3, float64 | 924.0 | 325.0 | 2.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,739.0 | 1,314.0 | 2.85× faster |
| around.decimals | 3 elements | 1,503.1 | 527.7 | 2.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,727.9 | 606.2 | 2.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,021.0 | 708.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,020.5 | 707.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,021.0 | 707.0 | 2.86× faster |
| round.decimals | 3 elements | 1,491.0 | 519.2 | 2.87× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.6 | 596.2 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,324.0 | 808.5 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,324.0 | 808.5 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,324.0 | 808.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,324.0 | 808.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,486.0 | 1,212.0 | 2.88× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,665.7 | 1,269.2 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,557.0 | 1,920.0 | 2.89× faster |
| Output reuse: sum | 512 × 3, float64 | 4,350.9 | 1,502.8 | 2.90× faster |
| ones like | 1,024 elements | 1,019.5 | 351.8 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,860.0 | 2,021.0 | 2.90× faster |
| eye | 32 × 32 | 1,041.3 | 358.9 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,931.0 | 1,010.0 | 2.90× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,263.0 | 434.5 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,233.5 | 1,112.0 | 2.91× faster |
| Arguments: interp period | 512 elements | 8,301.0 | 2,853.4 | 2.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,955.2 | 671.9 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,234.0 | 1,111.0 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,536.0 | 1,212.5 | 2.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,073.0 | 2,425.0 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,536.0 | 1,212.0 | 2.92× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 548.3 | 187.9 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,839.0 | 1,314.0 | 2.92× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,625.0 | 1,238.8 | 2.93× faster |
| nonzero | 1,024 elements | 1,973.9 | 673.7 | 2.93× faster |
| bool | scalar 3 | 189.8 | 64.5 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,659.0 | 1,920.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,962.0 | 2,021.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,962.0 | 2,020.5 | 2.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,981.0 | 1,010.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,568.0 | 2,223.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,439.0 | 4,547.0 | 2.96× faster |
| array equiv | 3 elements | 902.2 | 305.1 | 2.96× faster |
| clip | 1,024 elements | 1,532.8 | 518.0 | 2.96× faster |
| Arguments: unique equal nan | 512 elements | 7,123.0 | 2,406.5 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,618.0 | 2,223.0 | 2.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,770.0 | 2,273.5 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,540.0 | 4,547.0 | 2.98× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,990.6 | 666.9 | 2.98× faster |
| outer | 1,024 elements | 5,980.2 | 2,002.9 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,425.0 | 809.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,031.0 | 1,011.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,637.0 | 1,213.0 | 3.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,940.0 | 1,314.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,244.0 | 1,415.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,031.0 | 1,010.5 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,972.0 | 2,324.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,031.0 | 1,010.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,425.0 | 808.0 | 3.00× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,293.2 | 7,389.9 | 3.02× faster |
| matmul | 1,024 elements | 758.4 | 251.1 | 3.02× faster |
| Output reuse: clip | 8 × 3, float64 | 1,274.3 | 421.4 | 3.02× faster |
| bool | scalar 1,024 | 189.3 | 62.4 | 3.03× faster |
| int64 | scalar 3 | 186.3 | 61.4 | 3.03× faster |
| Array protocol: iter | 1,024 int64 elements | 22,205.8 | 7,313.3 | 3.04× faster |
| isneginf | 1,024 elements | 969.2 | 318.8 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,224.5 | 2,374.5 | 3.04× faster |
| eye | 2 × 2 | 768.1 | 252.3 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,770.0 | 2,223.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,237.0 | 4,345.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,237.0 | 4,345.0 | 3.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,466.5 | 2,122.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,601.6 | 525.4 | 3.05× faster |
| transpose | 16 × 64 | 287.9 | 94.4 | 3.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,475.5 | 808.5 | 3.06× faster |
| Array protocol: repr | 1,024 int64 elements | 16,469.9 | 5,362.9 | 3.07× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,172.0 | 707.0 | 3.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,697.5 | 550.7 | 3.08× faster |
| stack | 1,024 elements | 1,658.5 | 538.0 | 3.08× faster |
| nanmin | 1,024 elements, finite/NaN | 1,624.5 | 526.2 | 3.09× faster |
| linspace: dtype=float64 | 512 samples | 2,910.0 | 939.7 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,132.0 | 1,010.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,962.0 | 1,920.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,921.5 | 2,223.0 | 3.11× faster |
| matmul | 3 elements | 393.4 | 126.2 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,578.0 | 2,425.0 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,578.0 | 2,425.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,526.0 | 808.0 | 3.13× faster |
| Arguments: std dtype | 512 × 3, float64 | 12,824.5 | 4,102.2 | 3.13× faster |
| nanmax | 1,024 elements, finite/NaN | 1,645.1 | 526.2 | 3.13× faster |
| diff | 1,024 elements | 1,403.8 | 448.8 | 3.13× faster |
| Array method: sum | 1,024 elements | 510.0 | 162.2 | 3.14× faster |
| Array protocol: iter | 3 int64 elements | 438.2 | 139.3 | 3.15× faster |
| all | 1,024 elements | 1,202.9 | 382.2 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,366.0 | 2,021.0 | 3.15× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,878.5 | 594.0 | 3.16× faster |
| reshape | 3 elements | 460.5 | 145.2 | 3.17× faster |
| positive | 1,024 elements | 587.9 | 185.0 | 3.18× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,903.9 | 599.0 | 3.18× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,349.0 | 424.4 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,537.0 | 1,112.0 | 3.18× faster |
| Output reuse: argmax | 8 × 3, float64 | 710.8 | 223.4 | 3.18× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,685.6 | 528.0 | 3.19× faster |
| Output reuse: argmin | 8 × 3, float64 | 700.7 | 218.3 | 3.21× faster |
| flatnonzero | 1,024 elements | 2,306.5 | 717.9 | 3.21× faster |
| array equal | 3 elements | 729.6 | 226.9 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,930.0 | 910.0 | 3.22× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 721.0 | 223.4 | 3.23× faster |
| trace | 32 × 32 | 663.6 | 205.6 | 3.23× faster |
| Arguments: index range | 8 × 3, float64 | 1,279.4 | 396.0 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,243.0 | 1,313.0 | 3.23× faster |
| distance | 3 elements | 976.7 | 301.5 | 3.24× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,436.0 | 1,060.5 | 3.24× faster |
| Output reuse: std | 512 × 3, float64 | 13,931.4 | 4,244.3 | 3.28× faster |
| Arguments: index tuple | 8 × 3, float64 | 934.2 | 284.3 | 3.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,324.0 | 707.0 | 3.29× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.4 | 507.7 | 3.29× faster |
| moveaxis | 1 × 3 | 1,889.2 | 573.7 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,659.0 | 1,718.0 | 3.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,864.2 | 565.9 | 3.29× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,132.0 | 646.6 | 3.30× faster |
| trace | 1 × 3 | 648.3 | 195.5 | 3.32× faster |
| sort | 3 elements, non-monotonic | 498.5 | 150.1 | 3.32× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,536.0 | 1,061.5 | 3.33× faster |
| Arguments: searchsorted right | 512 elements | 812.3 | 243.7 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,385.0 | 1,010.5 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,739.0 | 1,112.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,738.0 | 1,111.0 | 3.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,738.5 | 1,111.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,739.0 | 1,111.0 | 3.37× faster |
| Arguments: full like shape | 8 × 3, float64 | 787.0 | 233.5 | 3.37× faster |
| cumprod | 1,024 elements | 3,803.4 | 1,125.8 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,809.5 | 1,718.0 | 3.38× faster |
| fliplr | 1,024 elements | 241.2 | 71.1 | 3.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,768.3 | 520.4 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,436.0 | 1,011.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,789.0 | 1,112.0 | 3.41× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,687.4 | 495.2 | 3.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,142.0 | 1,213.0 | 3.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,143.0 | 1,213.0 | 3.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,142.5 | 1,212.0 | 3.42× faster |
| Array method: any | 1,024 elements | 802.2 | 234.7 | 3.42× faster |
| Output reuse: mean | 512 × 3, float64 | 5,137.9 | 1,502.8 | 3.42× faster |
| Array method: sum | 3 elements | 334.9 | 97.8 | 3.42× faster |
| broadcast arrays | 3 elements | 806.2 | 235.1 | 3.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,132.0 | 910.0 | 3.44× faster |
| 2D vector subtraction | existing row, tuple as left operand | 367.7 | 106.6 | 3.45× faster |
| ravel multi index | 3 elements | 561.0 | 162.6 | 3.45× faster |
| Arguments: std correction | 512 × 3, float64 | 14,185.1 | 4,092.1 | 3.47× faster |
| Arguments: searchsorted right | 8 elements | 670.1 | 192.9 | 3.47× faster |
| Arguments: ones like shape | 8 × 3, float64 | 781.9 | 223.4 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,536.5 | 1,010.0 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,636.9 | 464.8 | 3.52× faster |
| int64 | scalar 1,024 | 216.5 | 61.4 | 3.53× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,510.1 | 4,107.3 | 3.53× faster |
| intp | scalar 3 | 217.5 | 61.4 | 3.54× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 792.0 | 223.4 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,882.0 | 2,223.0 | 3.55× faster |
| intp | scalar 1,024 | 218.5 | 61.4 | 3.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,759.0 | 1,617.0 | 3.56× faster |
| linspace: dtype=int64 | 512 samples | 3,506.2 | 980.1 | 3.58× faster |
| divmod | 3 elements | 581.5 | 162.5 | 3.58× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,492.6 | 416.3 | 3.59× faster |
| random.rand | 3 elements | 393.3 | 109.3 | 3.60× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,472.7 | 964.6 | 3.60× faster |
| 2D vector addition | indexed row, tuple as left operand | 474.5 | 131.8 | 3.60× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,495.4 | 414.3 | 3.61× faster |
| broadcast arrays | 1,024 elements | 823.0 | 228.0 | 3.61× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 476.3 | 131.8 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 477.2 | 131.9 | 3.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,930.5 | 809.0 | 3.62× faster |
| ix  | 1,024 elements | 1,466.7 | 404.5 | 3.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,930.0 | 808.0 | 3.63× faster |
| dot | 1,024 elements | 676.2 | 186.4 | 3.63× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,990.5 | 545.7 | 3.65× faster |
| Output reuse: radians | 512 × 3, float64 | 1,482.5 | 406.2 | 3.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,323.9 | 636.6 | 3.65× faster |
| frombuffer.offset | 3 elements | 363.1 | 99.2 | 3.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,223.0 | 607.0 | 3.66× faster |
| rad2deg | 1,024 elements | 1,065.7 | 289.8 | 3.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,092.0 | 1,112.0 | 3.68× faster |
| degrees | 1,024 elements | 1,065.1 | 289.2 | 3.68× faster |
| vecdot | 3 elements | 356.5 | 96.7 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 425.8 | 115.2 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 489.4 | 132.4 | 3.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 482.3 | 130.4 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 492.4 | 133.0 | 3.70× faster |
| 2D vector addition | indexed row, tuple as right operand | 483.8 | 130.5 | 3.71× faster |
| flatnonzero | 3 elements | 665.6 | 179.2 | 3.71× faster |
| linspace: retstep=True | 512 samples | 2,667.5 | 717.4 | 3.72× faster |
| 3D vector addition | indexed row, tuple as left operand | 492.4 | 131.8 | 3.74× faster |
| 2D vector subtraction | existing row, tuple as right operand | 386.9 | 103.5 | 3.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,854.1 | 495.1 | 3.74× faster |
| squared length | 1,024 elements | 701.9 | 187.3 | 3.75× faster |
| radians | 1,024 elements | 1,068.6 | 284.7 | 3.75× faster |
| isposinf | 1,024 elements | 1,206.8 | 320.4 | 3.77× faster |
| broadcast shapes | 3 elements | 776.8 | 206.1 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 493.6 | 130.7 | 3.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 498.0 | 131.7 | 3.78× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 481.6 | 127.2 | 3.79× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,153.0 | 1,096.6 | 3.79× faster |
| 2D vector addition | existing row, tuple as left operand | 382.5 | 100.9 | 3.79× faster |
| inner | 1,024 elements | 757.9 | 199.4 | 3.80× faster |
| take | 3 elements | 616.9 | 162.1 | 3.81× faster |
| operator.matmul | 1,024 elements | 755.8 | 198.4 | 3.81× faster |
| diff | 3 elements | 1,189.0 | 311.2 | 3.82× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 379.7 | 99.3 | 3.82× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,208.4 | 314.8 | 3.84× faster |
| meshgrid | two 32-element vectors | 7,187.7 | 1,870.2 | 3.84× faster |
| broadcast shapes | 1,024 elements | 761.6 | 198.0 | 3.85× faster |
| 3D vector addition | indexed row, tuple as right operand | 503.9 | 130.6 | 3.86× faster |
| 3D vector addition | existing row, tuple as left operand | 395.7 | 102.1 | 3.88× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,667.5 | 687.1 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,537.0 | 910.0 | 3.89× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,554.1 | 1,167.7 | 3.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 394.9 | 101.2 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 504.3 | 129.2 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,344.5 | 1,112.0 | 3.91× faster |
| Output reuse: amax | 512 × 3, float64 | 7,382.0 | 1,888.7 | 3.91× faster |
| fliplr | 3 elements | 280.8 | 71.6 | 3.92× faster |
| floor divide | 1,024 elements | 10,514.8 | 2,677.6 | 3.93× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 513.5 | 130.6 | 3.93× faster |
| linspace: dtype=bool | 512 samples | 3,233.4 | 818.5 | 3.95× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,223.6 | 309.7 | 3.95× faster |
| rollaxis | 16 × 64 | 1,047.4 | 264.5 | 3.96× faster |
| 3D vector addition | existing row, tuple as right operand | 414.9 | 104.6 | 3.97× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 398.9 | 100.3 | 3.98× faster |
| rollaxis | 1 × 3 | 1,060.1 | 265.5 | 3.99× faster |
| zeros like: dtype=bool | 8 elements | 727.5 | 181.9 | 4.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,137.2 | 284.3 | 4.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,137.3 | 284.3 | 4.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.5 | 616.4 | 4.01× faster |
| hstack | 1,024 elements | 1,407.7 | 350.4 | 4.02× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,711.7 | 1,421.6 | 4.02× faster |
| frombuffer.offset | 1,024 elements | 401.3 | 99.7 | 4.03× faster |
| Output reuse: prod | 512 × 3, float64 | 3,751.9 | 929.1 | 4.04× faster |
| 2D vector addition | existing row, tuple as right operand | 400.9 | 99.2 | 4.04× faster |
| 3D vector subtraction | existing row, tuple as left operand | 400.9 | 98.7 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.9 | 130.8 | 4.07× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,347.3 | 3,036.1 | 4.07× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 393.7 | 96.4 | 4.08× faster |
| inner | 3 elements | 381.2 | 93.2 | 4.09× faster |
| prod | 1,024 elements | 11,076.0 | 2,703.0 | 4.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,792.7 | 1,167.7 | 4.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 403.6 | 98.3 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 479.2 | 116.6 | 4.11× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,530.4 | 3,508.2 | 4.14× faster |
| zeros like: dtype=bool | 512 elements | 757.8 | 181.9 | 4.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,687.5 | 404.2 | 4.17× faster |
| zeros like: dtype=float | 8 elements | 717.4 | 171.8 | 4.18× faster |
| where | 3 elements | 526.1 | 125.5 | 4.19× faster |
| Array method: all | 3 elements | 584.5 | 139.4 | 4.19× faster |
| identity | 2 × 2 | 1,135.7 | 270.1 | 4.20× faster |
| logical or | 1,024 elements | 1,691.0 | 402.0 | 4.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 424.5 | 100.6 | 4.22× faster |
| 3D vector subtraction | existing row, tuple as right operand | 418.7 | 99.1 | 4.23× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 410.6 | 97.1 | 4.23× faster |
| zeros like: dtype=int | 8 elements | 727.5 | 171.8 | 4.23× faster |
| stack | 3 elements | 1,366.3 | 322.0 | 4.24× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,482.8 | 817.4 | 4.26× faster |
| integer divide | 3 elements, int64 | 498.0 | 116.8 | 4.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,952.5 | 2,324.0 | 4.28× faster |
| integer true divide | 3 elements, int64 | 498.6 | 116.4 | 4.28× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,180.8 | 6,507.2 | 4.33× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,772.4 | 1,096.6 | 4.35× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,485.7 | 570.9 | 4.35× faster |
| 2D vector cross product | pre-existing rows | 297.3 | 68.1 | 4.37× faster |
| identity | 32 × 32 | 1,400.2 | 320.4 | 4.37× faster |
| full like | 3 elements | 616.9 | 141.1 | 4.37× faster |
| cumsum | 1,024 elements | 3,822.5 | 872.7 | 4.38× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,879.7 | 656.7 | 4.39× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,472.4 | 335.1 | 4.39× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,107.4 | 934.2 | 4.40× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,299.7 | 294.5 | 4.41× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,010.7 | 454.7 | 4.42× faster |
| unique: return index | 512 elements | 7,472.1 | 1,687.5 | 4.43× faster |
| deg2rad | 1,024 elements | 1,256.3 | 283.7 | 4.43× faster |
| linspace: endpoint=False | 512 samples | 2,505.9 | 565.8 | 4.43× faster |
| Output reuse: logical and | 8 × 3, float64 | 903.7 | 203.1 | 4.45× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,902.0 | 2,223.0 | 4.45× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,071.4 | 464.8 | 4.46× faster |
| Output reuse: isneginf | 8 × 3, float64 | 771.7 | 172.6 | 4.47× faster |
| ix  | 3 elements | 1,668.7 | 372.2 | 4.48× faster |
| expand dims | 1,024 elements | 2,517.7 | 560.0 | 4.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,372.7 | 6,300.0 | 4.50× faster |
| operator.matmul | 3 elements | 379.2 | 84.1 | 4.51× faster |
| expand dims | 3 elements | 2,534.9 | 561.5 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,726.6 | 1,045.9 | 4.52× faster |
| Arguments: var correction | 512 × 3, float64 | 13,454.0 | 2,954.8 | 4.55× faster |
| Output reuse: logical xor | 8 × 3, float64 | 883.4 | 193.0 | 4.58× faster |
| integer operator.true divide | 3 elements, int64 | 521.9 | 112.3 | 4.65× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 944.8 | 202.1 | 4.67× faster |
| interp | 3 elements | 466.8 | 99.7 | 4.68× faster |
| Output reuse: logical or | 8 × 3, float64 | 903.7 | 192.9 | 4.68× faster |
| dot | 3 elements | 304.1 | 64.9 | 4.69× faster |
| full | 3 elements | 504.7 | 107.6 | 4.69× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 420.8 | 89.5 | 4.70× faster |
| interp.unordered | 3 elements | 471.8 | 100.2 | 4.71× faster |
| argwhere | 1,024 elements | 2,966.2 | 629.4 | 4.71× faster |
| 3D vector dot product | pre-existing rows | 329.0 | 69.8 | 4.71× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 24,457.3 | 5,168.3 | 4.73× faster |
| array | 1,024 elements | 16,985.8 | 3,589.4 | 4.73× faster |
| broadcast to | 1,024 elements | 1,418.5 | 299.5 | 4.74× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,037.9 | 2,954.9 | 4.75× faster |
| 2D vector dot product | pre-existing rows | 323.3 | 67.8 | 4.77× faster |
| array split | 3 elements | 3,316.8 | 693.5 | 4.78× faster |
| array split | 1,024 elements | 3,851.4 | 804.7 | 4.79× faster |
| zeros like: dtype=float | 512 elements | 919.5 | 191.9 | 4.79× faster |
| repeat | 3 elements | 556.4 | 115.3 | 4.83× faster |
| std | 1,024 elements | 5,406.7 | 1,116.9 | 4.84× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,381.0 | 284.3 | 4.86× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,965.6 | 1,431.7 | 4.87× faster |
| meshgrid | two 3-element vectors | 6,532.6 | 1,340.5 | 4.87× faster |
| split | 1,024 elements | 4,240.8 | 859.0 | 4.94× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,488.1 | 908.8 | 4.94× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,665.3 | 335.1 | 4.97× faster |
| broadcast to | 3 elements | 1,498.2 | 299.5 | 5.00× faster |
| split | 3 elements | 3,772.7 | 750.9 | 5.02× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,127.1 | 223.4 | 5.05× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,553.6 | 304.6 | 5.10× faster |
| vector norm: ord=1, axis=0 | 8 elements | 929.6 | 181.9 | 5.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,563.8 | 304.6 | 5.13× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,821.8 | 5,203.7 | 5.15× faster |
| linalg.det | 32 × 32 | 5,570.5 | 1,078.9 | 5.16× faster |
| Array method: mean | 1,024 elements | 1,462.8 | 281.0 | 5.21× faster |
| Output reuse: sum | 8 × 3, float64 | 1,167.7 | 223.4 | 5.23× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,818.6 | 1,492.7 | 5.24× faster |
| Output reuse: prod | 8 × 3, float64 | 1,116.9 | 213.2 | 5.24× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,609.6 | 497.6 | 5.24× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,814.0 | 535.6 | 5.25× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,354.3 | 444.6 | 5.30× faster |
| determinant | 32 × 32 | 5,537.2 | 1,037.3 | 5.34× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,975.7 | 1,116.9 | 5.35× faster |
| cross | 1,024 × 3 | 15,463.5 | 2,887.4 | 5.36× faster |
| Output reuse: amin | 512 × 3, float64 | 7,361.7 | 1,360.6 | 5.41× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,313.9 | 424.4 | 5.45× faster |
| squared length | 3 elements | 358.3 | 65.6 | 5.46× faster |
| Output reuse: isposinf | 8 × 3, float64 | 944.3 | 172.6 | 5.47× faster |
| 3D vector squared length | pre-existing rows | 355.0 | 64.8 | 5.48× faster |
| ravel multi index | 1,024 elements | 3,616.0 | 658.1 | 5.49× faster |
| Output reuse: amin | 8 × 3, float64 | 1,228.7 | 223.3 | 5.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,559.0 | 4,789.4 | 5.55× faster |
| 2D vector squared length | pre-existing rows | 356.1 | 64.2 | 5.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,164.0 | 1,111.0 | 5.55× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,121.6 | 202.1 | 5.55× faster |
| Output reuse: amax | 8 × 3, float64 | 1,248.9 | 223.4 | 5.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,265.0 | 1,111.0 | 5.64× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,039.0 | 4,789.5 | 5.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,426.5 | 1,313.5 | 5.65× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,762.2 | 837.7 | 5.68× faster |
| fabs | 1,024 elements | 1,827.7 | 321.4 | 5.69× faster |
| Output reuse: all | 8 × 3, float64 | 1,157.6 | 203.1 | 5.70× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,264.3 | 396.0 | 5.72× faster |
| zeros like: dtype=int | 512 elements | 1,040.8 | 181.9 | 5.72× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,987.7 | 4,365.1 | 5.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,527.5 | 1,314.0 | 5.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 934.2 | 162.5 | 5.75× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,417.9 | 4,759.1 | 5.76× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,523.1 | 264.0 | 5.77× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,428.0 | 4,749.0 | 5.78× faster |
| argmax | 3 elements | 695.9 | 120.4 | 5.78× faster |
| Output reuse: any | 8 × 3, float64 | 1,177.8 | 203.1 | 5.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,860.5 | 1,010.0 | 5.80× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,215.1 | 4,344.9 | 5.80× faster |
| Array method: mean | 3 elements | 1,313.8 | 225.6 | 5.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,661.3 | 2,485.6 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,567.5 | 1,112.0 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,568.0 | 1,111.0 | 5.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,997.8 | 1,515.7 | 5.94× faster |
| Arguments: unique options | 512 elements | 14,489.7 | 2,437.0 | 5.95× faster |
| diagflat | 32 elements | 2,201.9 | 369.1 | 5.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,881.0 | 1,314.0 | 6.00× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,023.5 | 4,334.7 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,947.3 | 1,485.3 | 6.02× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,716.0 | 284.3 | 6.04× faster |
| nansum | 1,024 elements, finite/NaN | 4,410.4 | 729.1 | 6.05× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,139.8 | 4,319.6 | 6.05× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,116.9 | 182.8 | 6.11× faster |
| Array protocol: contains | 1,024 int64 elements | 1,120.8 | 183.4 | 6.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,144.4 | 1,485.3 | 6.16× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,121.6 | 181.9 | 6.17× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,710.5 | 1,718.0 | 6.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,012.0 | 960.0 | 6.26× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,761.5 | 1,718.0 | 6.26× faster |
| isclose | 1,024 elements | 9,509.2 | 1,504.3 | 6.32× faster |
| sum | 1,024 elements | 1,036.0 | 163.4 | 6.34× faster |
| around | 3 elements | 642.0 | 100.2 | 6.41× faster |
| unique: return index | 8 elements | 2,435.1 | 373.9 | 6.51× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,523.8 | 842.8 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,961.0 | 909.5 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,962.0 | 909.0 | 6.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,366.0 | 960.0 | 6.63× faster |
| argmin | 3 elements | 675.8 | 101.7 | 6.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,943.5 | 1,945.1 | 6.65× faster |
| random.uniform | 3 elements | 958.3 | 143.0 | 6.70× faster |
| ones | 3 elements | 559.9 | 83.2 | 6.73× faster |
| linspace: dtype=float64 | 8 samples | 2,541.2 | 373.9 | 6.80× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,553.5 | 228.5 | 6.80× faster |
| zeros like | 1,024 elements | 853.8 | 125.3 | 6.81× faster |
| linspace: dtype=int64 | 8 samples | 2,894.9 | 424.4 | 6.82× faster |
| hypot | 1,024 elements | 22,472.3 | 3,275.7 | 6.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,315.0 | 910.0 | 6.94× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,558.7 | 223.4 | 6.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,658.0 | 809.0 | 6.99× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,366.0 | 910.0 | 7.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,073.0 | 1,010.0 | 7.00× faster |
| linspace: endpoint=False | 8 samples | 2,142.1 | 303.1 | 7.07× faster |
| diagflat | 3 elements | 1,970.9 | 277.7 | 7.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,466.5 | 910.0 | 7.11× faster |
| round | 3 elements | 668.7 | 93.9 | 7.12× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,759.5 | 808.0 | 7.13× faster |
| tile | 1,024 elements | 1,925.7 | 269.6 | 7.14× faster |
| argsort | 3 elements, non-monotonic | 781.0 | 109.3 | 7.15× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,810.0 | 808.0 | 7.19× faster |
| linspace: retstep=True | 8 samples | 2,334.0 | 323.4 | 7.22× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,249.0 | 172.7 | 7.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,083.0 | 1,112.0 | 7.27× faster |
| allclose | 1,024 elements | 10,655.3 | 1,457.8 | 7.31× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,690.8 | 365.6 | 7.36× faster |
| ones like | 3 elements | 852.9 | 115.8 | 7.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,961.0 | 808.5 | 7.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,719.0 | 909.0 | 7.39× faster |
| isneginf | 3 elements | 740.2 | 100.0 | 7.40× faster |
| searchsorted | 3 elements | 607.3 | 81.1 | 7.49× faster |
| zeros like | 3 elements | 635.1 | 84.8 | 7.49× faster |
| outer | 3 elements | 998.6 | 133.0 | 7.51× faster |
| 2D vector squared distance | pre-existing rows | 531.0 | 68.8 | 7.72× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,265.0 | 808.5 | 7.75× faster |
| any | 3 elements | 1,051.4 | 135.6 | 7.75× faster |
| Arguments: interp period | 8 elements | 5,046.6 | 649.8 | 7.77× faster |
| cumsum | 3 elements | 892.5 | 113.2 | 7.88× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,604.4 | 203.1 | 7.90× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,640.1 | 1,465.1 | 7.94× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,614.5 | 203.1 | 7.95× faster |
| linspace: dtype=bool | 8 samples | 3,011.1 | 373.9 | 8.05× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,465.1 | 181.8 | 8.06× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,517.0 | 808.0 | 8.07× faster |
| ptp | 3 elements | 2,859.9 | 352.8 | 8.11× faster |
| 3D vector squared distance | pre-existing rows | 559.4 | 68.8 | 8.13× faster |
| prod | 3 elements | 4,893.2 | 597.6 | 8.19× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,030.9 | 242.5 | 8.37× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,036.0 | 242.5 | 8.40× faster |
| mean | 1,024 elements | 1,612.5 | 191.9 | 8.40× faster |
| sum | 3 elements | 899.8 | 106.9 | 8.42× faster |
| squared distance | 3 elements | 552.5 | 65.1 | 8.49× faster |
| amin | 3 elements | 862.1 | 101.1 | 8.53× faster |
| amax | 3 elements | 859.4 | 100.5 | 8.55× faster |
| cumprod | 3 elements | 902.0 | 104.9 | 8.60× faster |
| hstack | 3 elements | 2,638.7 | 304.2 | 8.67× faster |
| any | 1,024 elements | 1,173.8 | 134.5 | 8.73× faster |
| moveaxis | 16 × 64 | 10,246.9 | 1,170.2 | 8.76× faster |
| interp.unordered | 1,024 elements | 40,652.0 | 4,628.7 | 8.78× faster |
| isposinf | 3 elements | 893.0 | 100.5 | 8.89× faster |
| clip | 3 elements | 1,228.3 | 137.7 | 8.92× faster |
| 2D vector distance | pre-existing rows | 876.7 | 96.9 | 9.05× faster |
| Output reuse: mean | 8 × 3, float64 | 2,030.8 | 223.4 | 9.09× faster |
| Output reuse: any | 512 × 3, float64 | 4,269.8 | 467.1 | 9.14× faster |
| 3D vector distance | pre-existing rows | 901.8 | 97.3 | 9.27× faster |
| linalg.norm | 3 elements | 689.5 | 74.0 | 9.32× faster |
| indices | 2 × 2 | 1,571.1 | 165.7 | 9.48× faster |
| interp.periodic | 3 elements | 4,870.9 | 510.6 | 9.54× faster |
| all | 3 elements | 1,046.8 | 108.1 | 9.68× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,763.1 | 181.8 | 9.70× faster |
| roll | 1,024 elements | 3,973.8 | 406.7 | 9.77× faster |
| 3D vector length (norm) | pre-existing rows | 693.0 | 69.8 | 9.93× faster |
| Output reuse: all | 512 × 3, float64 | 4,381.5 | 436.6 | 10.04× faster |
| 2D vector length (norm) | pre-existing rows | 692.5 | 68.2 | 10.15× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,355.9 | 717.4 | 10.25× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,778.4 | 1,613.9 | 10.40× faster |
| mean | 3 elements | 1,466.2 | 131.5 | 11.15× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,437.0 | 213.2 | 11.43× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,019.6 | 1,397.9 | 11.46× faster |
| nansum | 3 elements, finite/NaN | 2,459.3 | 209.7 | 11.73× faster |
| Output reuse: var | 8 × 3, float64 | 4,625.1 | 385.8 | 11.99× faster |
| normalize | 3 elements | 1,009.7 | 84.1 | 12.01× faster |
| Output reuse: std | 8 × 3, float64 | 4,813.0 | 396.0 | 12.15× faster |
| random.randint | 3 elements | 2,498.1 | 203.9 | 12.25× faster |
| determinant | 3 × 3 | 1,368.8 | 109.8 | 12.47× faster |
| linalg.det | 3 × 3 | 1,379.3 | 109.5 | 12.60× faster |
| linspace | 3 elements | 2,217.3 | 175.7 | 12.62× faster |
| Arguments: unique equal nan | 8 elements | 4,361.1 | 335.1 | 13.01× faster |
| 2D vector normalization | pre-existing rows | 1,096.2 | 83.6 | 13.11× faster |
| unique: return counts | 8 elements | 4,405.5 | 333.5 | 13.21× faster |
| unique: axis=0, return counts | 512 × 2 | 130,991.6 | 9,649.6 | 13.57× faster |
| 3D vector normalization | pre-existing rows | 1,174.6 | 84.7 | 13.87× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,956.7 | 500.2 | 13.91× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,706.4 | 325.0 | 14.48× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,904.4 | 335.1 | 14.64× faster |
| unique: axis=0, return index | 512 × 2 | 137,443.0 | 9,306.1 | 14.77× faster |
| tile | 3 elements | 1,688.1 | 114.2 | 14.78× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 145,481.1 | 9,841.6 | 14.78× faster |
| Arguments: var correction | 8 × 3, float64 | 4,681.0 | 314.7 | 14.87× faster |
| argwhere | 3 elements | 1,405.6 | 94.2 | 14.92× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,599.7 | 304.6 | 15.10× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,659.0 | 505.2 | 15.16× faster |
| Arguments: std correction | 8 × 3, float64 | 4,914.6 | 319.9 | 15.36× faster |
| Arguments: unique options | 8 elements | 7,646.0 | 497.5 | 15.37× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,863.8 | 314.8 | 15.45× faster |
| Array protocol: contains | 3 int64 elements | 908.5 | 58.3 | 15.58× faster |
| nanmax | 3 elements, finite/NaN | 1,517.7 | 95.7 | 15.86× faster |
| linspace | 1,024 elements | 6,631.1 | 398.4 | 16.64× faster |
| nanmin | 3 elements, finite/NaN | 1,562.0 | 91.6 | 17.05× faster |
| roll | 3 elements | 4,356.6 | 247.8 | 17.58× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 185,523.9 | 9,859.6 | 18.82× faster |
| std | 3 elements | 4,743.0 | 208.5 | 22.75× faster |
| unique | 3 elements | 4,398.5 | 191.2 | 23.00× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,820.1 | 568.6 | 29.58× faster |
| unique: axis=0, return index | 8 × 2 | 14,060.1 | 434.5 | 32.36× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,097.0 | 565.8 | 33.75× faster |
| isclose | 3 elements | 7,664.2 | 212.7 | 36.03× faster |
| unique: axis=0, return counts | 8 × 2 | 16,020.3 | 444.6 | 36.03× faster |
| allclose | 3 elements | 8,686.3 | 146.7 | 59.21× faster |
| 3D vector cross product | pre-existing rows | 9,421.0 | 88.1 | 106.94× faster |
| cross | 3 elements | 10,257.1 | 88.1 | 116.43× faster |
| Array protocol: repr | 3 int64 elements | 12,167.5 | 97.8 | 124.41× faster |
| coplanar | 4 points | 12,163.9 | 45.8 | 265.59× faster |
| coplanar | 1,024 points | 631,818.1 | 841.4 | 750.91× faster |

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

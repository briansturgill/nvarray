# nvarray full benchmark (x86_64, linux)

**2026-12-16 00:28 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1945/1997**
Median nvarray vs NumPy: **2.59× faster** · Average nvarray vs NumPy: **4.51× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 808.3 | 1,354.1 | 1.68× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 819.3 | 1,178.5 | 1.44× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,238.0 | 4,202.5 | 1.30× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,128.9 | 14,913.8 | 1.23× slower |
| isfinite **NumPy wins** | 1,024 elements | 599.9 | 721.1 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,523.5 | 21,893.0 | 1.18× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 825.7 | 961.7 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,116.5 | 19,825.5 | 1.16× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 809.3 | 937.3 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,188.5 | 22,181.5 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,185.5 | 19,861.0 | 1.16× slower |
| vecdot **NumPy wins** | 1,024 elements | 791.7 | 909.3 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,018.5 | 19,352.0 | 1.14× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 848.4 | 964.6 | 1.14× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 585.9 | 664.1 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,032.0 | 19,279.0 | 1.13× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 662.8 | 741.4 | 1.12× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,087.2 | 2,306.4 | 1.11× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,867.3 | 69,354.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,758.5 | 21,764.0 | 1.10× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,409.8 | 1,549.5 | 1.10× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 604.7 | 664.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,805.5 | 21,645.5 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,958.5 | 19,618.0 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,966.5 | 19,575.0 | 1.09× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,682.3 | 14,892.8 | 1.09× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,062.5 | 8,734.5 | 1.08× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,119.3 | 68,971.3 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 27,218.0 | 29,163.0 | 1.07× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 524.2 | 557.6 | 1.06× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 27,049.5 | 28,768.5 | 1.06× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 521.5 | 554.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.3 | 88.1 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.3 | 86.6 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 87.6 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,977.0 | 29,306.0 | 1.05× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,646.0 | 18,437.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 82.7 | 86.4 | 1.04× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,364.5 | 8,709.0 | 1.04× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,964.0 | 15,575.1 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,298.5 | 18,933.5 | 1.03× slower |
| remainder **NumPy wins** | 1,024 elements | 8,101.8 | 8,378.5 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,322.5 | 18,882.5 | 1.03× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 648.0 | 664.3 | 1.03× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 640.9 | 656.6 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 650.8 | 662.7 | 1.02× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 28,403.0 | 28,904.0 | 1.02× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,425.5 | 69,382.2 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 654.9 | 663.7 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.7 | 47.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.7 | 47.9 | 1.00× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,121.7 | 69,156.8 | 1.00× slower |
| Output reuse: signbit | 512 × 3, float64 | 599.5 | 598.7 | 1.00× faster |
| mod | 1,024 elements | 8,412.9 | 8,365.8 | 1.01× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,424.8 | 1,411.4 | 1.01× faster |
| Output reuse: arctan | 8 × 3, float64 | 525.2 | 519.3 | 1.01× faster |
| integer operator.not equal | 1,024 elements, int64 | 665.5 | 656.9 | 1.01× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.3 | 522.1 | 1.02× faster |
| pow | 1,024 elements | 16,726.6 | 16,413.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,157.5 | 27,560.0 | 1.02× faster |
| power | 1,024 elements | 16,756.0 | 16,399.0 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,662.9 | 22,164.0 | 1.02× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,814.4 | 3,726.5 | 1.02× faster |
| integer less equal | 1,024 elements, int64 | 680.5 | 664.3 | 1.02× faster |
| integer operator.absolute | 1,024 elements, int64 | 635.7 | 619.9 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,142.5 | 24,502.2 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 214.5 | 204.7 | 1.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 554.0 | 528.6 | 1.05× faster |
| Output reuse: isnan | 512 × 3, float64 | 637.4 | 607.5 | 1.05× faster |
| Output reuse: log1p | 8 × 3, float64 | 572.8 | 545.0 | 1.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,250.8 | 2,121.8 | 1.06× faster |
| isinf | 1,024 elements | 585.2 | 550.4 | 1.06× faster |
| trunc | 1,024 elements | 625.9 | 588.3 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 64,155.7 | 60,194.8 | 1.07× faster |
| Output reuse: expm1 | 8 × 3, float64 | 557.0 | 522.1 | 1.07× faster |
| Output reuse: less equal | 512 × 3, float64 | 820.7 | 768.4 | 1.07× faster |
| linalg.norm | 1,024 elements | 1,208.6 | 1,126.2 | 1.07× faster |
| integer operator.less | 1,024 elements, int64 | 705.9 | 656.3 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,552.0 | 20,037.0 | 1.08× faster |
| integer operator.greater | 1,024 elements, int64 | 710.4 | 659.6 | 1.08× faster |
| normalize | 1,024 elements | 2,716.5 | 2,509.7 | 1.08× faster |
| pow | 3 elements | 410.5 | 378.9 | 1.08× faster |
| power | 3 elements | 410.6 | 378.5 | 1.08× faster |
| mod | 3 elements | 388.0 | 357.4 | 1.09× faster |
| remainder | 3 elements | 388.5 | 357.8 | 1.09× faster |
| integer operator.greater equal | 1,024 elements, int64 | 713.8 | 657.0 | 1.09× faster |
| integer operator.less equal | 1,024 elements, int64 | 714.7 | 656.3 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,708.5 | 2,483.1 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 284.7 | 260.4 | 1.09× faster |
| invert | 1,024 elements | 556.8 | 507.9 | 1.10× faster |
| in-place mod | 1,024 elements | 9,013.5 | 8,204.0 | 1.10× faster |
| integer mod | 1,024 elements, int64 | 8,445.8 | 7,664.0 | 1.10× faster |
| integer remainder | 1,024 elements, int64 | 8,448.8 | 7,654.9 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,921.9 | 12,564.7 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,192.4 | 64,240.1 | 1.11× faster |
| Output reuse: trunc | 512 × 3, float64 | 793.9 | 713.9 | 1.11× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,431.4 | 2,179.8 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.3 | 122.0 | 1.12× faster |
| fmin | 1,024 elements | 745.8 | 666.3 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,145.0 | 7,260.0 | 1.12× faster |
| unique | 1,024 elements | 10,190.0 | 8,981.3 | 1.13× faster |
| Array method: tolist | 3 elements | 126.7 | 111.6 | 1.14× faster |
| integer operator.invert | 1,024 elements, int64 | 570.2 | 501.5 | 1.14× faster |
| bincount | 1,024 elements | 1,278.9 | 1,122.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 122.8 | 1.14× faster |
| fmin.different | 1,024 elements | 691.0 | 606.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 885.0 | 774.5 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 870.0 | 760.0 | 1.14× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.7 | 121.0 | 1.15× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,757.2 | 7,636.2 | 1.15× faster |
| logical and | 1,024 elements | 1,593.2 | 1,388.9 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 138.6 | 120.3 | 1.15× faster |
| floor divide | 1,024 elements | 9,048.4 | 7,853.4 | 1.15× faster |
| bitwise not | 1,024 elements | 585.6 | 507.0 | 1.16× faster |
| bitwise invert | 1,024 elements | 586.6 | 506.8 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 141.1 | 121.7 | 1.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,967.0 | 4,270.0 | 1.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,430.5 | 7,237.5 | 1.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,895.0 | 4,195.0 | 1.17× faster |
| Array method: transpose | 3 elements | 238.8 | 204.6 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.7 | 149.3 | 1.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,744.5 | 1,485.5 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,588.1 | 1,348.2 | 1.18× faster |
| Array method: transpose | 1,024 elements | 241.2 | 204.4 | 1.18× faster |
| Output reuse: log10 | 8 × 3, float64 | 626.2 | 530.4 | 1.18× faster |
| signbit | 1,024 elements | 535.8 | 453.1 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 476.6 | 402.5 | 1.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,211.0 | 5,232.5 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,701.0 | 3,115.5 | 1.19× faster |
| Output reuse: degrees | 8 × 3, float64 | 406.3 | 341.4 | 1.19× faster |
| interp | 1,024 elements | 7,271.8 | 6,099.4 | 1.19× faster |
| trunc | 3 elements | 372.1 | 310.7 | 1.20× faster |
| divmod | 1,024 elements | 10,270.1 | 8,563.1 | 1.20× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,394.0 | 1,162.3 | 1.20× faster |
| operator.divmod | 1,024 elements | 10,077.9 | 8,397.1 | 1.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,476.0 | 3,720.0 | 1.20× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,198.9 | 1,822.7 | 1.21× faster |
| around.decimals | 1,024 elements | 3,717.7 | 3,081.2 | 1.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,522.0 | 16,965.0 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,119.0 | 8,364.8 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 783.6 | 644.9 | 1.22× faster |
| logical xor | 1,024 elements | 1,589.4 | 1,305.3 | 1.22× faster |
| Output reuse: square | 8 × 3, float64 | 392.3 | 321.3 | 1.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,231.0 | 5,095.0 | 1.22× faster |
| Array method: astype | 1,024 elements | 783.6 | 640.7 | 1.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,111.5 | 16,433.0 | 1.22× faster |
| Array method: tobytes | 3 elements | 106.9 | 87.1 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,858.0 | 3,126.0 | 1.23× faster |
| square | 3 elements | 374.7 | 303.4 | 1.24× faster |
| isnan | 1,024 elements | 567.8 | 459.0 | 1.24× faster |
| floor divide | 3 elements | 391.9 | 315.6 | 1.24× faster |
| round.decimals | 1,024 elements | 3,804.9 | 3,059.0 | 1.24× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,068.8 | 859.0 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,097.4 | 2,484.1 | 1.25× faster |
| fmax | 1,024 elements | 779.8 | 623.8 | 1.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,659.5 | 2,925.5 | 1.25× faster |
| Output reuse: trunc | 8 × 3, float64 | 388.5 | 307.9 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,202.1 | 52,351.3 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,923.0 | 3,088.5 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,048.0 | 6,325.0 | 1.27× faster |
| logical not | 1,024 elements | 1,067.8 | 839.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,705.5 | 2,910.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,300.0 | 6,508.5 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,557.9 | 9,844.6 | 1.28× faster |
| maximum | 1,024 elements | 736.7 | 576.6 | 1.28× faster |
| minimum | 1,024 elements | 739.4 | 578.2 | 1.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,624.5 | 2,831.0 | 1.28× faster |
| count nonzero | 1,024 elements | 787.0 | 612.8 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 786.8 | 611.7 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,478.0 | 45,404.8 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,218.0 | 4,046.0 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,960.5 | 16,225.5 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,570.8 | 9,729.8 | 1.29× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 690.6 | 533.9 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,706.0 | 2,863.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,482.5 | 9,634.8 | 1.30× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 923.0 | 710.5 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,955.0 | 3,043.0 | 1.30× faster |
| Arguments: bincount weights | 512 elements | 1,045.7 | 804.5 | 1.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,089.0 | 3,143.5 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,681.5 | 16,665.5 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,327.3 | 1,019.9 | 1.30× faster |
| add | 1,024 elements | 691.3 | 529.9 | 1.30× faster |
| Arguments: astype dtype | 8 × 3, float64 | 349.4 | 267.6 | 1.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,602.0 | 4,257.5 | 1.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,549.5 | 4,203.5 | 1.32× faster |
| square | 1,024 elements | 639.8 | 484.1 | 1.32× faster |
| Output reuse: floor | 512 × 3, float64 | 788.9 | 596.0 | 1.32× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,663.1 | 13,311.2 | 1.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,335.5 | 4,019.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,832.5 | 2,885.5 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,893.0 | 2,919.5 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,886.5 | 2,912.5 | 1.33× faster |
| Array method: reshape | 1,024 elements | 208.7 | 156.1 | 1.34× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 906.5 | 678.0 | 1.34× faster |
| Output reuse: round | 512 × 3, float64 | 1,411.0 | 1,054.4 | 1.34× faster |
| Output reuse: ceil | 512 × 3, float64 | 796.3 | 594.9 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.0 | 117.6 | 1.34× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,272.8 | 943.7 | 1.35× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,567.5 | 1,160.5 | 1.35× faster |
| bitwise and | 1,024 elements | 731.8 | 541.2 | 1.35× faster |
| rint | 1,024 elements | 618.4 | 457.1 | 1.35× faster |
| Output reuse: sign | 512 × 3, float64 | 1,733.1 | 1,279.7 | 1.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,466.0 | 4,032.0 | 1.36× faster |
| subtract | 1,024 elements | 779.7 | 574.9 | 1.36× faster |
| divide | 1,024 elements | 980.3 | 720.8 | 1.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,217.5 | 3,101.0 | 1.36× faster |
| Array method: all | 1,024 elements | 1,267.4 | 927.6 | 1.37× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.6 | 388.3 | 1.37× faster |
| true divide | 1,024 elements | 991.0 | 724.7 | 1.37× faster |
| Output reuse: isfinite | 512 × 3, float64 | 699.3 | 511.1 | 1.37× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.3 | 115.6 | 1.37× faster |
| Output reuse: rint | 512 × 3, float64 | 802.5 | 583.7 | 1.37× faster |
| hypot | 1,024 elements | 9,109.2 | 6,620.8 | 1.38× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,091.0 | 3,697.3 | 1.38× faster |
| sqrt | 1,024 elements | 1,180.3 | 856.8 | 1.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,686.5 | 6,276.0 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,488.2 | 1,074.1 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,605.5 | 6,205.5 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 742.9 | 535.1 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 763.0 | 548.8 | 1.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,933.0 | 2,825.5 | 1.39× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,008.0 | 723.5 | 1.39× faster |
| Output reuse: cos | 8 × 3, float64 | 534.5 | 383.2 | 1.39× faster |
| Output reuse: sinh | 8 × 3, float64 | 729.7 | 522.6 | 1.40× faster |
| repeat | 1,024 elements | 2,800.9 | 2,003.6 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 8,296.0 | 5,879.8 | 1.41× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,265.3 | 895.1 | 1.41× faster |
| operator.floordiv | 1,024 elements | 8,310.4 | 5,862.0 | 1.42× faster |
| concatenate | 1,024 elements | 1,067.2 | 750.7 | 1.42× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,197.5 | 841.5 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 19,925.5 | 14,001.5 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,883.0 | 14,661.5 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,936.0 | 2,762.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,097.0 | 769.0 | 1.43× faster |
| Array method: ravel | 1,024 elements | 139.6 | 97.8 | 1.43× faster |
| Output reuse: tan | 8 × 3, float64 | 547.1 | 383.2 | 1.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,773.7 | 3,341.7 | 1.43× faster |
| Array method: prod | 1,024 elements | 1,710.4 | 1,197.3 | 1.43× faster |
| fromiter | 1,024 elements | 19,907.8 | 13,926.1 | 1.43× faster |
| squeeze | 1 × 3 | 287.2 | 200.9 | 1.43× faster |
| sign | 1,024 elements | 1,219.0 | 851.2 | 1.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,093.0 | 2,858.0 | 1.43× faster |
| Array method: ravel | 3 elements | 139.9 | 97.6 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,389.0 | 14,187.0 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 10,329.5 | 7,165.1 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,532.0 | 3,143.5 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,799.0 | 11,583.5 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,324.5 | 11,220.0 | 1.45× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 533.6 | 366.5 | 1.46× faster |
| Output reuse: sin | 8 × 3, float64 | 554.9 | 380.8 | 1.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,019.0 | 2,756.5 | 1.46× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,636.5 | 1,122.0 | 1.46× faster |
| float64 | scalar 1,024 | 132.2 | 90.6 | 1.46× faster |
| interp.periodic | 1,024 elements | 38,441.7 | 26,326.6 | 1.46× faster |
| float64 | scalar 3 | 131.6 | 90.1 | 1.46× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,251.5 | 856.0 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,723.0 | 3,226.0 | 1.46× faster |
| integer absolute | 1,024 elements, int64 | 923.1 | 629.1 | 1.47× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 989.0 | 673.5 | 1.47× faster |
| integer abs | 1,024 elements, int64 | 925.5 | 629.2 | 1.47× faster |
| Arguments: take clip | 8 × 3, float64 | 1,010.9 | 685.2 | 1.48× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,723.9 | 2,515.3 | 1.48× faster |
| frombuffer.writable | 3 elements | 241.7 | 163.2 | 1.48× faster |
| multiply | 1,024 elements | 784.4 | 529.6 | 1.48× faster |
| sqrt out | 512 elements | 785.7 | 530.0 | 1.48× faster |
| ceil | 1,024 elements | 633.7 | 427.0 | 1.48× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,214.4 | 818.1 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 242.9 | 163.5 | 1.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,716.5 | 3,172.5 | 1.49× faster |
| Output reuse: invert | 512 × 3, int64 | 657.4 | 442.0 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,532.5 | 1,027.5 | 1.49× faster |
| floor | 1,024 elements | 628.6 | 421.3 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,159.5 | 2,116.0 | 1.49× faster |
| integer multiply | 1,024 elements, int64 | 803.5 | 537.7 | 1.49× faster |
| Output reuse: power | 8 × 3, float64 | 1,051.3 | 702.5 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,365.0 | 911.5 | 1.50× faster |
| Array method: reshape | 3 elements | 208.0 | 138.8 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,069.5 | 2,045.0 | 1.50× faster |
| Output reuse: floor divide | 8 × 3, float64 | 851.1 | 565.5 | 1.51× faster |
| negative | 1,024 elements | 577.0 | 383.3 | 1.51× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,297.3 | 16,781.7 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,755.0 | 14,430.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,746.5 | 3,144.5 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,669.5 | 3,091.5 | 1.51× faster |
| iterable | 1,024 elements | 127.1 | 84.0 | 1.51× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,691.0 | 1,117.0 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,583.2 | 2,365.9 | 1.51× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,718.5 | 1,133.0 | 1.52× faster |
| frombuffer | 3 elements | 246.7 | 162.6 | 1.52× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,777.5 | 3,148.5 | 1.52× faster |
| Output reuse: remainder | 8 × 3, float64 | 828.9 | 545.0 | 1.52× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,010.5 | 664.2 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,387.7 | 1,569.3 | 1.52× faster |
| Output reuse: add | 512 × 3, float64 | 1,066.6 | 700.6 | 1.52× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,549.9 | 1,018.0 | 1.52× faster |
| frombuffer | 1,024 elements | 246.7 | 162.0 | 1.52× faster |
| Output reuse: logical not | 8 × 3, float64 | 401.5 | 263.6 | 1.52× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,548.3 | 16,733.5 | 1.53× faster |
| iterable | 3 elements | 127.8 | 83.7 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,022.0 | 2,632.5 | 1.53× faster |
| integer divide | 1,024 elements, int64 | 2,400.8 | 1,570.3 | 1.53× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,146.6 | 748.6 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 468.9 | 305.1 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,803.0 | 12,233.0 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,813.0 | 10,930.5 | 1.54× faster |
| zeros | 1,024 elements | 284.4 | 184.8 | 1.54× faster |
| atleast 1d | 1,024 elements | 249.1 | 161.8 | 1.54× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,307.9 | 17,065.1 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,827.5 | 2,474.0 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,228.0 | 11,737.5 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,546.5 | 995.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,503.0 | 966.5 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 469.2 | 301.1 | 1.56× faster |
| concatenate | 3 elements | 577.9 | 370.7 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,815.5 | 1,163.5 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,759.0 | 1,123.0 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 829.9 | 529.5 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,517.5 | 965.5 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,014.0 | 2,553.5 | 1.57× faster |
| flip | 3 elements | 411.4 | 261.7 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,541.0 | 980.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,381.0 | 11,679.5 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 782.1 | 496.1 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,039.0 | 13,319.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,529.5 | 968.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,316.0 | 11,584.5 | 1.58× faster |
| flip | 1,024 elements | 410.8 | 259.4 | 1.58× faster |
| Arguments: fromiter count | 8 Python integers | 691.7 | 436.7 | 1.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,069.5 | 674.2 | 1.59× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,205.7 | 2,020.4 | 1.59× faster |
| arange | 1,024 elements | 670.3 | 422.1 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,120.0 | 12,034.5 | 1.59× faster |
| in-place floor divide | 1,024 elements | 1,994.0 | 1,255.0 | 1.59× faster |
| empty | 3 elements | 167.0 | 105.1 | 1.59× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,357.2 | 3,371.4 | 1.59× faster |
| nvarray | 3 elements | 169.0 | 106.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,587.5 | 12,899.5 | 1.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,682.5 | 4,812.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.5 | 243.7 | 1.60× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,629.5 | 1,019.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 7,880.5 | 4,925.0 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 706.8 | 441.4 | 1.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,616.0 | 4,741.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,008.0 | 3,109.5 | 1.61× faster |
| zeros | 3 elements | 169.0 | 104.9 | 1.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,632.0 | 1,012.5 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,978.5 | 3,081.5 | 1.62× faster |
| integer add | 1,024 elements, int64 | 716.6 | 443.4 | 1.62× faster |
| atleast 1d | 3 elements | 261.6 | 161.6 | 1.62× faster |
| not equal | 1,024 elements | 535.1 | 329.5 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,039.0 | 2,485.0 | 1.63× faster |
| Arguments: take clip | 512 × 3, float64 | 2,428.4 | 1,490.6 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,791.0 | 1,097.5 | 1.63× faster |
| less | 1,024 elements | 546.3 | 333.9 | 1.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,323.0 | 2,638.5 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,261.0 | 2,596.5 | 1.64× faster |
| greater equal | 1,024 elements | 536.5 | 326.4 | 1.64× faster |
| less equal | 1,024 elements | 540.7 | 328.7 | 1.64× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,138.1 | 691.7 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,023.5 | 2,445.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,254.0 | 2,584.5 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,165.5 | 2,521.5 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,973.0 | 13,276.0 | 1.66× faster |
| log | 1,024 elements | 6,059.6 | 3,660.2 | 1.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,576.5 | 950.5 | 1.66× faster |
| integer negative | 1,024 elements, int64 | 535.9 | 322.6 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,419.5 | 5,063.0 | 1.66× faster |
| logical or | 1,024 elements | 1,590.0 | 955.2 | 1.66× faster |
| ndim | 1,024 elements | 179.2 | 107.5 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,488.0 | 12,880.5 | 1.67× faster |
| ndim | 3 elements | 179.7 | 107.7 | 1.67× faster |
| greater | 1,024 elements | 553.3 | 331.4 | 1.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,017.5 | 3,601.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,620.0 | 2,764.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,581.0 | 945.0 | 1.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,827.5 | 2,287.5 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,834.5 | 5,276.3 | 1.67× faster |
| equal | 1,024 elements | 550.8 | 328.6 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,210.0 | 3,703.5 | 1.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,618.5 | 964.5 | 1.68× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,055.5 | 2,413.0 | 1.68× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 953.0 | 566.0 | 1.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,616.5 | 960.0 | 1.68× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,272.0 | 754.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,842.0 | 2,868.5 | 1.69× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,601.5 | 2,726.0 | 1.69× faster |
| where(condition): 1d | 8 elements | 372.9 | 220.9 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,715.5 | 2,792.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,848.5 | 1,686.5 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,320.0 | 778.5 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 23,714.5 | 13,978.5 | 1.70× faster |
| fromiter | 3 elements | 528.4 | 311.1 | 1.70× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,184.5 | 10,110.5 | 1.70× faster |
| copysign | 1,024 elements | 1,250.5 | 735.5 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.0 | 769.5 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,830.0 | 2,829.5 | 1.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,372.5 | 14,221.5 | 1.71× faster |
| var | 1,024 elements | 10,352.8 | 6,034.7 | 1.72× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,190.0 | 1,275.3 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 772.3 | 448.6 | 1.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,169.0 | 2,421.5 | 1.72× faster |
| array | 3 elements | 319.4 | 185.5 | 1.72× faster |
| indices | 32 × 32 | 3,173.7 | 1,842.6 | 1.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,470.0 | 1,430.2 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,184.5 | 1,841.5 | 1.73× faster |
| copysign | 3 elements | 396.4 | 229.2 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,923.5 | 2,265.0 | 1.73× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,290.5 | 743.5 | 1.74× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,308.0 | 752.5 | 1.74× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,034.8 | 594.9 | 1.74× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,232.5 | 708.5 | 1.74× faster |
| Output reuse: exp | 512 × 3, float64 | 8,680.2 | 4,986.4 | 1.74× faster |
| Arguments: tobytes order | 512 × 3, float64 | 912.3 | 523.4 | 1.74× faster |
| random.rand | 1,024 elements | 6,230.8 | 3,572.4 | 1.74× faster |
| diagonal | 32 × 32 | 617.3 | 353.8 | 1.74× faster |
| diagonal | 1 × 3 | 623.0 | 356.9 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,218.5 | 2,416.0 | 1.75× faster |
| add | 3 elements | 369.9 | 211.7 | 1.75× faster |
| Output reuse: take | 8 × 3, float64 | 1,560.6 | 892.9 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,524.5 | 2,588.0 | 1.75× faster |
| size | 3 elements | 219.8 | 125.6 | 1.75× faster |
| multiply | 3 elements | 368.8 | 210.7 | 1.75× faster |
| exp | 1,024 elements | 6,052.0 | 3,447.6 | 1.76× faster |
| in-place power | 1,024 elements | 824.5 | 469.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,807.0 | 3,872.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,800.5 | 3,863.0 | 1.76× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,924.0 | 2,224.0 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,912.0 | 9,585.0 | 1.76× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,948.5 | 2,236.5 | 1.77× faster |
| Output reuse: stack | 512 × 3, float64 | 7,095.6 | 4,018.0 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,100.5 | 14,212.0 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,610.5 | 12,793.5 | 1.77× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,327.0 | 750.5 | 1.77× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,046.8 | 590.7 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,462.5 | 2,514.0 | 1.78× faster |
| size | 1,024 elements | 219.4 | 123.6 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,239.0 | 1,261.0 | 1.78× faster |
| subtract | 3 elements | 374.0 | 210.6 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.5 | 745.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,330.0 | 747.5 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,329.0 | 745.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,124.0 | 3,431.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,328.5 | 744.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,386.0 | 10,283.0 | 1.79× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 426.5 | 238.5 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,533.0 | 13,718.0 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 2,826.7 | 1,580.4 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,762.5 | 9,929.5 | 1.79× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,383.0 | 772.5 | 1.79× faster |
| empty like | 3 elements | 280.0 | 156.3 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,355.0 | 756.0 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 435.6 | 242.8 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,301.0 | 10,191.0 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 431.0 | 240.0 | 1.80× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,900.8 | 1,058.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 951.0 | 528.5 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 434.5 | 241.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,691.5 | 9,808.5 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,952.5 | 1,636.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,092.0 | 2,821.0 | 1.81× faster |
| fmin | 3 elements | 427.3 | 236.2 | 1.81× faster |
| fmax | 3 elements | 427.6 | 236.3 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 450.8 | 248.9 | 1.81× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,358.5 | 750.0 | 1.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,504.5 | 12,421.5 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,337.0 | 737.0 | 1.81× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,390.0 | 765.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,258.0 | 1,791.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,183.5 | 650.5 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,401.5 | 769.5 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.4 | 208.3 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,166.0 | 2,285.5 | 1.82× faster |
| fabs | 3 elements | 361.0 | 197.9 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,358.5 | 744.0 | 1.83× faster |
| empty | 1,024 elements | 218.2 | 119.5 | 1.83× faster |
| integer operator.negative | 1,024 elements, int64 | 575.4 | 314.9 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,394.0 | 762.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,220.0 | 2,304.5 | 1.83× faster |
| Array method: flatten | 3 elements | 260.3 | 142.1 | 1.83× faster |
| atleast 2d | 3 elements | 473.1 | 258.0 | 1.83× faster |
| atleast 2d | 1,024 elements | 473.9 | 258.0 | 1.84× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,151.0 | 626.1 | 1.84× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,235.2 | 1,759.7 | 1.84× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 985.0 | 535.5 | 1.84× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,242.0 | 2,305.5 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,214.5 | 660.0 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,353.5 | 735.5 | 1.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,170.5 | 2,264.5 | 1.84× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,348.5 | 732.0 | 1.84× faster |
| Array method: min | 1,024 elements | 739.1 | 401.2 | 1.84× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,388.5 | 753.5 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,321.0 | 12,634.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,422.0 | 3,477.5 | 1.85× faster |
| Array method: copy | 3 elements | 258.4 | 139.9 | 1.85× faster |
| arcsinh | 3 elements | 403.4 | 218.0 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,209.0 | 2,274.0 | 1.85× faster |
| Array method: max | 1,024 elements | 746.0 | 403.0 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 998.3 | 538.6 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,625.3 | 2,492.7 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,524.0 | 821.0 | 1.86× faster |
| sinh | 3 elements | 396.3 | 213.2 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 456.2 | 244.6 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,746.0 | 12,177.0 | 1.87× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 670.6 | 357.6 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,361.5 | 9,249.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,861.0 | 2,056.0 | 1.88× faster |
| abs | 1,024 elements | 592.5 | 315.1 | 1.88× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,204.0 | 1,172.0 | 1.88× faster |
| bincount | 3 elements | 356.1 | 189.3 | 1.88× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 451.5 | 240.0 | 1.88× faster |
| Output reuse: radians | 8 × 3, float64 | 412.6 | 219.3 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,927.5 | 4,730.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,856.5 | 4,687.0 | 1.89× faster |
| var | 3 elements | 8,957.7 | 4,736.9 | 1.89× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 731.0 | 386.5 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,398.0 | 735.0 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,893.0 | 2,042.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,971.0 | 2,604.0 | 1.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,895.5 | 2,039.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,764.5 | 2,493.0 | 1.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,444.5 | 755.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,812.0 | 1,467.5 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,290.5 | 672.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,418.0 | 2,823.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,905.0 | 2,554.5 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,220.5 | 2,198.0 | 1.92× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 725.0 | 377.0 | 1.92× faster |
| logical xor | 3 elements | 369.7 | 192.2 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,234.0 | 1,161.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,163.5 | 3,717.5 | 1.93× faster |
| Arguments: bincount weights | 8 elements | 529.2 | 274.6 | 1.93× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,413.5 | 733.0 | 1.93× faster |
| bitwise or | 1,024 elements | 720.9 | 373.6 | 1.93× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 436.5 | 225.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,019.0 | 2,592.0 | 1.94× faster |
| bitwise xor | 1,024 elements | 725.5 | 374.5 | 1.94× faster |
| divide | 3 elements | 356.9 | 184.2 | 1.94× faster |
| sin out | 8 elements | 435.2 | 224.6 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,560.0 | 804.5 | 1.94× faster |
| rint | 3 elements | 358.7 | 184.9 | 1.94× faster |
| expm1 | 3 elements | 376.8 | 194.0 | 1.94× faster |
| fmin.different | 3 elements | 388.9 | 200.2 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,813.0 | 2,474.5 | 1.95× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,154.6 | 593.6 | 1.95× faster |
| true divide | 3 elements | 358.0 | 184.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,142.0 | 2,642.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,469.5 | 2,291.5 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,333.0 | 2,221.0 | 1.95× faster |
| logical or | 3 elements | 374.1 | 191.7 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,335.5 | 684.0 | 1.95× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 733.5 | 375.5 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 289.3 | 148.1 | 1.95× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,402.5 | 717.0 | 1.96× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.5 | 580.5 | 1.96× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,343.5 | 686.5 | 1.96× faster |
| 2D vector addition | pre-existing rows | 398.7 | 203.7 | 1.96× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 440.5 | 225.0 | 1.96× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,072.0 | 547.5 | 1.96× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,915.5 | 1,489.0 | 1.96× faster |
| 3D vector subtraction | pre-existing rows | 398.1 | 203.1 | 1.96× faster |
| 3D vector addition | pre-existing rows | 399.5 | 203.8 | 1.96× faster |
| 2D vector subtraction | pre-existing rows | 396.3 | 202.0 | 1.96× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,340.5 | 683.0 | 1.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.6 | 203.6 | 1.96× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,420.0 | 723.5 | 1.96× faster |
| column stack | 1,024 elements | 2,609.9 | 1,328.5 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,930.0 | 2,508.5 | 1.97× faster |
| nvarray | 1,024 elements | 327.7 | 166.6 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,149.5 | 1,600.5 | 1.97× faster |
| arctan2 | 3 elements | 403.7 | 205.1 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.2 | 202.8 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,652.5 | 2,362.5 | 1.97× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,396.0 | 1,724.0 | 1.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,034.5 | 3,565.0 | 1.97× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,374.0 | 1,709.0 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,282.0 | 1,661.5 | 1.98× faster |
| log1p | 3 elements | 380.6 | 192.6 | 1.98× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,166.0 | 589.0 | 1.98× faster |
| absolute | 1,024 elements | 625.1 | 315.5 | 1.98× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,520.0 | 766.5 | 1.98× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,364.5 | 1,696.5 | 1.98× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,050.0 | 529.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,157.5 | 11,146.0 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,610.0 | 2,318.0 | 1.99× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,106.0 | 2,567.0 | 1.99× faster |
| rad2deg | 3 elements | 326.9 | 164.0 | 1.99× faster |
| radians | 3 elements | 326.9 | 164.0 | 1.99× faster |
| deg2rad | 3 elements | 326.7 | 163.8 | 1.99× faster |
| log10 | 3 elements | 382.6 | 191.8 | 1.99× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,430.0 | 1,718.5 | 2.00× faster |
| degrees | 3 elements | 326.9 | 163.7 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,534.0 | 767.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,330.0 | 10,663.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,893.5 | 3,443.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,981.5 | 2,484.5 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,482.0 | 1,733.0 | 2.01× faster |
| log | 3 elements | 376.2 | 187.1 | 2.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,899.0 | 13,367.1 | 2.01× faster |
| Output reuse: add | 8 × 3, float64 | 670.8 | 332.9 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,146.0 | 1,560.5 | 2.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,593.5 | 2,773.0 | 2.02× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,166.0 | 578.0 | 2.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,755.5 | 2,849.5 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,301.0 | 11,041.0 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,464.0 | 1,709.5 | 2.03× faster |
| empty like | 1,024 elements | 311.9 | 153.9 | 2.03× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,201.5 | 592.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,329.5 | 2,627.0 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 774.9 | 381.9 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,650.5 | 1,798.5 | 2.03× faster |
| Output reuse: divide | 8 × 3, float64 | 661.1 | 325.7 | 2.03× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,154.0 | 567.0 | 2.04× faster |
| where(condition): 1d | 512 elements | 1,478.9 | 726.0 | 2.04× faster |
| operator.xor | 1,024 elements | 740.0 | 363.1 | 2.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,152.5 | 565.5 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,086.0 | 2,493.5 | 2.04× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,192.5 | 584.0 | 2.04× faster |
| cumprod | 1,024 elements | 5,185.4 | 2,538.9 | 2.04× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,439.5 | 704.5 | 2.04× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,407.2 | 688.6 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,772.0 | 10,650.5 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,302.5 | 637.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,772.0 | 2,821.5 | 2.05× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 751.9 | 367.4 | 2.05× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,369.5 | 669.0 | 2.05× faster |
| log2 | 3 elements | 377.0 | 184.1 | 2.05× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,341.5 | 653.5 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,173.0 | 1,545.0 | 2.05× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.7 | 321.6 | 2.05× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,176.5 | 572.5 | 2.06× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,418.5 | 690.0 | 2.06× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,202.0 | 584.5 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,201.5 | 1,552.5 | 2.06× faster |
| exp | 3 elements | 374.4 | 181.5 | 2.06× faster |
| where(condition): 2d | 8 × 2 | 665.9 | 322.5 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,895.5 | 2,855.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,543.0 | 2,199.0 | 2.07× faster |
| arctan | 3 elements | 375.8 | 181.8 | 2.07× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,258.0 | 608.0 | 2.07× faster |
| Arguments: interp period | 512 elements | 16,539.1 | 7,984.6 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,189.0 | 574.0 | 2.07× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,199.5 | 579.0 | 2.07× faster |
| prod | 1,024 elements | 2,372.6 | 1,144.8 | 2.07× faster |
| arcsin | 3 elements | 374.6 | 180.7 | 2.07× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.9 | 366.9 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,488.5 | 2,158.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,015.5 | 1,450.0 | 2.08× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,453.0 | 698.0 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 669.0 | 321.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,083.0 | 519.0 | 2.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,095.0 | 2,435.0 | 2.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,107.5 | 2,439.5 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,907.0 | 910.0 | 2.10× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,386.5 | 1,616.0 | 2.10× faster |
| operator.divmod | 3 elements | 983.6 | 469.2 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,181.5 | 562.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,094.0 | 2,422.0 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,191.5 | 566.5 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,431.4 | 680.4 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,946.5 | 2,822.5 | 2.11× faster |
| take | 1,024 elements | 2,289.7 | 1,086.7 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,623.5 | 2,193.5 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,880.0 | 1,840.5 | 2.11× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,229.5 | 2,478.0 | 2.11× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,985.0 | 940.5 | 2.11× faster |
| integer mod | 3 elements, int64 | 383.4 | 181.6 | 2.11× faster |
| integer remainder | 3 elements, int64 | 383.9 | 181.7 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,606.0 | 2,176.5 | 2.12× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,372.6 | 5,844.7 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,456.5 | 688.0 | 2.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.1 | 368.4 | 2.12× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,437.1 | 678.3 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,176.5 | 554.0 | 2.12× faster |
| arange | 3 elements | 354.0 | 166.6 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,213.0 | 1,512.0 | 2.12× faster |
| random.uniform | 1,024 elements | 7,845.8 | 3,683.3 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,192.0 | 1,498.0 | 2.13× faster |
| integer divmod | 3 elements, int64 | 950.6 | 446.1 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 384.7 | 180.5 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 854.5 | 400.5 | 2.13× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,444.0 | 1,613.0 | 2.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,917.0 | 2,302.4 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,634.0 | 2,638.0 | 2.14× faster |
| Output reuse: multiply | 8 × 3, float64 | 673.5 | 315.0 | 2.14× faster |
| signbit | 3 elements | 365.5 | 170.9 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,817.0 | 2,244.5 | 2.15× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,429.5 | 1,129.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,898.0 | 2,273.0 | 2.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,125.3 | 1,449.5 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,766.0 | 1,743.5 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,049.4 | 485.4 | 2.16× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,302.5 | 602.0 | 2.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,176.0 | 543.5 | 2.16× faster |
| copy | 3 elements | 425.1 | 196.4 | 2.16× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,291.5 | 596.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,530.0 | 8,083.5 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,709.0 | 2,171.0 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,336.0 | 615.5 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,174.0 | 540.5 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,939.5 | 892.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,568.5 | 8,078.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,174.5 | 540.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.5 | 602.5 | 2.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,477.9 | 12,158.2 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,947.0 | 2,271.5 | 2.18× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,088.0 | 499.5 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,921.0 | 2,259.0 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 687.5 | 315.5 | 2.18× faster |
| Output reuse: ceil | 8 × 3, float64 | 387.3 | 177.7 | 2.18× faster |
| argmax | 1,024 elements | 1,126.2 | 516.5 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 676.0 | 310.0 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 855.0 | 392.0 | 2.18× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,409.3 | 645.7 | 2.18× faster |
| isinf | 3 elements | 377.7 | 173.0 | 2.18× faster |
| right shift | 3 elements | 365.7 | 167.5 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,075.0 | 1,407.5 | 2.18× faster |
| Array method: astype | 3 elements | 308.8 | 141.3 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,938.0 | 2,259.0 | 2.19× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,613.2 | 5,299.0 | 2.19× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 795.6 | 363.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,701.0 | 2,143.5 | 2.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,244.5 | 1,479.0 | 2.19× faster |
| Output reuse: floor | 8 × 3, float64 | 387.0 | 176.4 | 2.19× faster |
| Output reuse: sign | 8 × 3, float64 | 411.9 | 187.7 | 2.19× faster |
| integer less equal | 3 elements, int64 | 364.9 | 166.2 | 2.20× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,425.1 | 2,468.4 | 2.20× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,168.8 | 986.3 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,751.5 | 1,706.0 | 2.20× faster |
| arcsinh | 1,024 elements | 17,029.9 | 7,741.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,754.5 | 797.5 | 2.20× faster |
| Output reuse: signbit | 8 × 3, float64 | 385.5 | 175.2 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,335.0 | 606.5 | 2.20× faster |
| Output reuse: sqrt | 8 × 3, float64 | 379.2 | 172.1 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,340.0 | 608.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,569.0 | 2,073.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 658.0 | 298.5 | 2.20× faster |
| bitwise xor | 3 elements | 366.9 | 166.4 | 2.20× faster |
| isnan | 3 elements | 375.9 | 170.4 | 2.21× faster |
| integer not equal | 3 elements, int64 | 365.4 | 165.5 | 2.21× faster |
| integer equal | 3 elements, int64 | 365.2 | 165.3 | 2.21× faster |
| integer less | 3 elements, int64 | 365.2 | 165.3 | 2.21× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,379.0 | 624.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,790.5 | 2,166.0 | 2.21× faster |
| integer power | 3 elements, int64 | 363.8 | 164.4 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,756.5 | 793.5 | 2.21× faster |
| hypot | 3 elements | 376.1 | 169.9 | 2.21× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,185.5 | 535.5 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 16,881.0 | 7,620.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,848.0 | 2,187.5 | 2.22× faster |
| floor | 3 elements | 338.2 | 152.6 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,053.5 | 22,579.5 | 2.22× faster |
| Array protocol: pickle | 3 int64 elements | 4,089.9 | 1,844.7 | 2.22× faster |
| integer greater | 3 elements, int64 | 365.8 | 164.9 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,351.5 | 609.0 | 2.22× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,055.5 | 926.0 | 2.22× faster |
| integer pow | 3 elements, int64 | 364.3 | 163.9 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,123.5 | 2,302.5 | 2.23× faster |
| Output reuse: isfinite | 8 × 3, float64 | 408.7 | 183.6 | 2.23× faster |
| searchsorted | 1,024 elements | 13,682.8 | 6,146.2 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,695.5 | 761.5 | 2.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,361.0 | 1,509.0 | 2.23× faster |
| left shift | 3 elements | 371.8 | 166.9 | 2.23× faster |
| squared distance | 1,024 elements | 1,700.6 | 763.2 | 2.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,589.0 | 2,059.0 | 2.23× faster |
| integer operator.subtract | 1,024 elements, int64 | 954.8 | 428.4 | 2.23× faster |
| ceil | 3 elements | 338.9 | 152.0 | 2.23× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,298.5 | 582.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,407.0 | 22,585.0 | 2.23× faster |
| bitwise and | 3 elements | 371.1 | 166.2 | 2.23× faster |
| integer operator.add | 1,024 elements, int64 | 960.1 | 429.8 | 2.23× faster |
| isfinite | 3 elements | 377.4 | 168.9 | 2.23× faster |
| Output reuse: invert | 8 × 3, int64 | 378.9 | 169.5 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,265.0 | 5,486.5 | 2.24× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,197.0 | 535.0 | 2.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,116.0 | 1,392.3 | 2.24× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,480.9 | 2,448.7 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,847.5 | 2,165.5 | 2.24× faster |
| integer greater equal | 3 elements, int64 | 366.5 | 163.7 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,977.5 | 2,221.0 | 2.24× faster |
| operator.right shift | 1,024 elements | 787.8 | 351.4 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,283.0 | 1,461.5 | 2.25× faster |
| bitwise or | 3 elements | 371.6 | 165.3 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,018.0 | 2,229.5 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,759.0 | 3,447.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,197.0 | 531.0 | 2.25× faster |
| Output reuse: isnan | 8 × 3, float64 | 399.3 | 176.8 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,115.0 | 1,379.0 | 2.26× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,185.0 | 524.5 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 891.5 | 394.5 | 2.26× faster |
| integer operator.true divide | 1,024 elements, int64 | 3,512.6 | 1,554.1 | 2.26× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,182.5 | 523.0 | 2.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,396.5 | 1,943.5 | 2.26× faster |
| Output reuse: isinf | 8 × 3, float64 | 401.2 | 177.2 | 2.26× faster |
| sqrt out | 8 elements | 375.5 | 165.8 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,238.0 | 546.5 | 2.27× faster |
| Output reuse: abs | 8 × 3, float64 | 391.5 | 172.8 | 2.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,665.0 | 2,058.5 | 2.27× faster |
| left shift | 1,024 elements | 660.0 | 291.2 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,407.5 | 620.5 | 2.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,386.0 | 1,933.5 | 2.27× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,334.5 | 588.0 | 2.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,403.0 | 617.0 | 2.27× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,329.5 | 584.5 | 2.27× faster |
| less equal | 3 elements | 376.7 | 165.6 | 2.27× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,218.0 | 535.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,673.0 | 10,824.5 | 2.28× faster |
| Output reuse: rint | 8 × 3, float64 | 399.5 | 175.2 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,791.5 | 1,662.5 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,808.5 | 1,668.5 | 2.28× faster |
| 3D vector component-wise division | pre-existing rows | 386.1 | 169.1 | 2.28× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,603.0 | 702.0 | 2.28× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,064.5 | 904.0 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 372.0 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,889.0 | 1,701.5 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,094.5 | 1,350.5 | 2.29× faster |
| Output reuse: right shift | 8 × 3, int64 | 748.9 | 326.8 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,883.5 | 1,694.0 | 2.29× faster |
| not equal | 3 elements | 376.1 | 163.9 | 2.29× faster |
| tan | 3 elements | 341.1 | 148.5 | 2.30× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,324.5 | 576.5 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,249.5 | 543.5 | 2.30× faster |
| where | 1,024 elements | 1,742.5 | 756.7 | 2.30× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,967.1 | 1,720.8 | 2.31× faster |
| 2D vector component-wise division | pre-existing rows | 385.7 | 167.0 | 2.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,856.5 | 1,236.5 | 2.31× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,355.0 | 586.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,286.0 | 1,854.5 | 2.31× faster |
| copy | 1,024 elements | 634.7 | 274.5 | 2.31× faster |
| sin | 3 elements | 341.4 | 147.6 | 2.31× faster |
| integer add | 3 elements, int64 | 363.6 | 157.1 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,007.5 | 2,162.0 | 2.32× faster |
| Output reuse: positive | 8 × 3, float64 | 391.1 | 168.8 | 2.32× faster |
| equal | 3 elements | 382.4 | 165.0 | 2.32× faster |
| logical and | 3 elements | 373.2 | 160.9 | 2.32× faster |
| Array method: copy | 1,024 elements | 432.1 | 186.2 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 854.0 | 368.0 | 2.32× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,155.5 | 497.0 | 2.32× faster |
| integer subtract | 3 elements, int64 | 362.7 | 156.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,404.5 | 604.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,424.5 | 612.5 | 2.33× faster |
| greater equal | 3 elements | 381.9 | 164.1 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,967.5 | 2,133.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,720.0 | 2,454.0 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,518.4 | 11,371.3 | 2.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,979.5 | 2,992.5 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,192.5 | 1,797.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 654.5 | 280.5 | 2.33× faster |
| integer multiply | 3 elements, int64 | 364.8 | 156.3 | 2.33× faster |
| Array method: flatten | 1,024 elements | 449.4 | 192.3 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,399.0 | 598.5 | 2.34× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,212.5 | 518.5 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 890.0 | 380.5 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 855.0 | 365.5 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,419.5 | 606.5 | 2.34× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,014.4 | 1,714.9 | 2.34× faster |
| cos | 3 elements | 342.0 | 145.9 | 2.34× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,785.0 | 1,188.0 | 2.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 708.0 | 302.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,062.5 | 10,686.0 | 2.35× faster |
| maximum | 3 elements | 380.6 | 162.1 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 767.0 | 326.5 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 853.0 | 363.0 | 2.35× faster |
| less | 3 elements | 387.4 | 164.8 | 2.35× faster |
| transpose | 16 × 64 | 364.0 | 154.8 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,968.5 | 1,687.5 | 2.35× faster |
| integer operator.remainder | 3 elements, int64 | 407.1 | 173.1 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,741.0 | 7,542.5 | 2.35× faster |
| Output reuse: fabs | 8 × 3, float64 | 400.6 | 170.3 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 868.5 | 369.0 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 755.0 | 320.5 | 2.36× faster |
| minimum | 3 elements | 381.0 | 161.4 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,842.0 | 1,203.5 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,754.0 | 2,436.0 | 2.36× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,777.0 | 751.5 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,244.0 | 526.0 | 2.37× faster |
| vstack | 1,024 elements | 2,339.0 | 988.8 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,440.0 | 2,299.0 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 852.0 | 360.0 | 2.37× faster |
| Output reuse: take | 512 × 3, float64 | 3,596.9 | 1,518.5 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,779.5 | 10,453.5 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,420.5 | 599.0 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,847.5 | 1,199.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,263.5 | 532.0 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,351.2 | 988.5 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,427.5 | 600.0 | 2.38× faster |
| Output reuse: left shift | 8 × 3, int64 | 759.5 | 319.1 | 2.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,890.5 | 2,053.5 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,092.5 | 2,136.5 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,422.0 | 596.0 | 2.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 592.0 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,424.0 | 595.5 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,441.0 | 2,272.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,812.5 | 3,261.5 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,808.0 | 1,170.5 | 2.40× faster |
| all | 1,024 elements | 2,109.2 | 879.2 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 763.0 | 318.0 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,995.0 | 5,410.5 | 2.40× faster |
| integer pow | 1,024 elements, int64 | 2,372.5 | 987.7 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,560.0 | 2,314.5 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,420.0 | 590.5 | 2.40× faster |
| unique: return counts | 512 elements | 12,298.6 | 5,113.6 | 2.41× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,449.5 | 2,265.5 | 2.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,191.0 | 2,989.0 | 2.41× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,175.5 | 488.5 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,331.0 | 553.0 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,773.5 | 7,384.0 | 2.41× faster |
| arccos | 3 elements | 336.9 | 139.9 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,062.0 | 3,341.5 | 2.41× faster |
| divmod | 3 elements | 922.0 | 382.0 | 2.41× faster |
| Output reuse: negative | 8 × 3, float64 | 414.8 | 171.7 | 2.42× faster |
| greater | 3 elements | 394.9 | 163.4 | 2.42× faster |
| isscalar | 3 elements | 687.2 | 284.3 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,262.0 | 10,450.0 | 2.42× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 685.0 | 283.0 | 2.42× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 671.5 | 277.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 865.5 | 357.0 | 2.42× faster |
| Array protocol: iter | 1,024 int64 elements | 28,926.5 | 11,930.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,529.0 | 2,278.5 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,257.0 | 517.5 | 2.43× faster |
| isscalar | 1,024 elements | 691.1 | 284.3 | 2.43× faster |
| shape | 1,024 elements | 203.5 | 83.7 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,242.0 | 510.0 | 2.44× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 890.9 | 365.7 | 2.44× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,430.5 | 997.6 | 2.44× faster |
| shape | 3 elements | 203.3 | 83.4 | 2.44× faster |
| logical not | 3 elements | 336.1 | 137.8 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,390.0 | 569.0 | 2.44× faster |
| transpose | 1 × 3 | 366.1 | 149.7 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,052.0 | 9,407.5 | 2.45× faster |
| integer operator.add | 3 elements, int64 | 394.6 | 161.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,984.0 | 9,375.5 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,980.5 | 1,619.0 | 2.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,930.5 | 1,191.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,213.5 | 493.0 | 2.46× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,089.4 | 846.8 | 2.47× faster |
| integer operator.power | 3 elements, int64 | 386.5 | 156.6 | 2.47× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,395.0 | 565.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,654.5 | 1,885.0 | 2.47× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,332.9 | 539.6 | 2.47× faster |
| unravel index | 3 elements | 774.2 | 313.3 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,887.5 | 3,190.5 | 2.47× faster |
| operator.floordiv | 3 elements | 430.2 | 174.0 | 2.47× faster |
| result type | 1,024 elements | 183.5 | 74.0 | 2.48× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,441.0 | 580.5 | 2.48× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,531.7 | 1,019.8 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,333.5 | 537.0 | 2.48× faster |
| invert | 3 elements | 329.7 | 132.7 | 2.48× faster |
| in-place right shift | 1,024 elements | 1,319.5 | 531.0 | 2.48× faster |
| reshape | 1,024 elements | 622.5 | 250.1 | 2.49× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,312.9 | 526.9 | 2.49× faster |
| result type | 3 elements | 183.5 | 73.6 | 2.49× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,203.5 | 482.0 | 2.50× faster |
| interp.unordered | 3 elements | 790.2 | 316.3 | 2.50× faster |
| operator.right shift | 3 elements | 404.0 | 161.7 | 2.50× faster |
| bitwise not | 3 elements | 329.6 | 131.9 | 2.50× faster |
| bitwise invert | 3 elements | 329.8 | 131.8 | 2.50× faster |
| arctan | 1,024 elements | 6,225.3 | 2,487.3 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,273.0 | 508.0 | 2.51× faster |
| nonzero | 3 elements | 530.9 | 211.4 | 2.51× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,416.5 | 562.5 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,580.5 | 1,818.5 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,376.5 | 1,737.0 | 2.52× faster |
| log1p | 1,024 elements | 8,338.0 | 3,309.2 | 2.52× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,869.6 | 741.7 | 2.52× faster |
| arcsin | 1,024 elements | 6,183.3 | 2,451.9 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,607.5 | 1,827.0 | 2.52× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 1,187.5 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,272.0 | 503.5 | 2.53× faster |
| integer positive | 3 elements, int64 | 334.1 | 132.2 | 2.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,817.0 | 718.0 | 2.53× faster |
| positive | 3 elements | 334.7 | 132.2 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 583.1 | 230.3 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,260.0 | 497.5 | 2.53× faster |
| integer operator.bitwise or | 3 elements, int64 | 402.1 | 158.6 | 2.54× faster |
| integer operator.bitwise and | 3 elements, int64 | 402.7 | 158.8 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,920.0 | 3,516.4 | 2.54× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,854.5 | 1,124.5 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,987.5 | 1,570.0 | 2.54× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,961.0 | 1,165.5 | 2.54× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,362.5 | 535.5 | 2.54× faster |
| integer negative | 3 elements, int64 | 339.5 | 133.4 | 2.54× faster |
| Output reuse: round | 8 × 3, float64 | 930.7 | 365.3 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,004.0 | 9,023.5 | 2.55× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,327.5 | 520.5 | 2.55× faster |
| Arguments: tobytes order | 8 × 3, float64 | 385.6 | 151.1 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,322.0 | 1,691.5 | 2.56× faster |
| Output reuse: hypot | 8 × 3, float64 | 847.5 | 331.6 | 2.56× faster |
| sign | 3 elements | 341.3 | 133.5 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,492.0 | 582.5 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,439.0 | 1,730.5 | 2.57× faster |
| diff | 1,024 elements | 2,322.3 | 902.9 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 892.0 | 346.5 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,041.5 | 1,180.0 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,373.0 | 9,054.0 | 2.58× faster |
| integer maximum | 3 elements, int64 | 373.3 | 144.6 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,446.0 | 1,721.0 | 2.58× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,368.5 | 529.0 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,367.0 | 528.0 | 2.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,483.5 | 1,731.5 | 2.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,302.5 | 503.0 | 2.59× faster |
| Output reuse: vecdot | 8 × 3, float64 | 976.2 | 376.7 | 2.59× faster |
| interp | 3 elements | 790.3 | 304.9 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,495.0 | 1,734.0 | 2.59× faster |
| integer absolute | 3 elements, int64 | 330.6 | 127.5 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,960.5 | 1,527.0 | 2.59× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,217.5 | 8,176.0 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.0 | 1,715.5 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,342.5 | 516.0 | 2.60× faster |
| integer abs | 3 elements, int64 | 331.9 | 127.4 | 2.61× faster |
| operator.xor | 3 elements | 416.4 | 159.8 | 2.61× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 697.5 | 267.5 | 2.61× faster |
| matmul | 1,024 elements | 892.5 | 342.0 | 2.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,752.0 | 2,968.5 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,449.0 | 1,701.0 | 2.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,053.0 | 6,901.5 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,886.5 | 1,867.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,484.0 | 1,713.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,415.0 | 2,068.5 | 2.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,512.5 | 577.0 | 2.62× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,392.0 | 531.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,486.0 | 1,711.0 | 2.62× faster |
| log2 | 1,024 elements | 7,412.6 | 2,824.7 | 2.62× faster |
| integer operator.positive | 3 elements, int64 | 351.7 | 134.0 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.5 | 571.5 | 2.63× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,510.0 | 574.5 | 2.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,080.0 | 1,550.5 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,892.0 | 9,456.5 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.5 | 1,424.5 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,278.0 | 9,593.5 | 2.63× faster |
| integer operator.power | 1,024 elements, int64 | 2,590.3 | 982.6 | 2.64× faster |
| count nonzero | 3 elements | 267.6 | 101.5 | 2.64× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,423.0 | 538.5 | 2.64× faster |
| in-place mod | 3 elements | 885.5 | 335.0 | 2.64× faster |
| integer operator.subtract | 3 elements, int64 | 392.4 | 148.3 | 2.65× faster |
| operator.left shift | 1,024 elements | 742.4 | 280.4 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,457.0 | 2,060.0 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,141.5 | 430.5 | 2.65× faster |
| frombuffer.offset | 1,024 elements | 476.1 | 179.2 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,306.5 | 1,243.0 | 2.66× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,197.3 | 3,457.3 | 2.66× faster |
| integer operator.multiply | 3 elements, int64 | 395.0 | 148.4 | 2.66× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,559.5 | 6,959.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,341.5 | 1,251.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,491.0 | 557.5 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,789.5 | 1,414.5 | 2.68× faster |
| integer operator.equal | 3 elements, int64 | 423.8 | 158.1 | 2.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,712.0 | 6,980.0 | 2.68× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,310.0 | 487.5 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,169.0 | 1,179.0 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,798.0 | 1,412.5 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,775.0 | 1,403.5 | 2.69× faster |
| integer operator.greater equal | 3 elements, int64 | 424.8 | 157.9 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,186.5 | 1,184.0 | 2.69× faster |
| 2D vector unary plus | pre-existing rows | 367.7 | 136.6 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,537.5 | 2,056.5 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,285.5 | 477.0 | 2.69× faster |
| isneginf | 1,024 elements | 1,805.2 | 669.8 | 2.70× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,826.0 | 4,757.6 | 2.70× faster |
| integer operator.not equal | 3 elements, int64 | 423.3 | 157.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.5 | 1,406.0 | 2.70× faster |
| integer operator.greater | 3 elements, int64 | 421.2 | 156.1 | 2.70× faster |
| integer operator.less | 3 elements, int64 | 422.7 | 156.6 | 2.70× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,048.0 | 7,055.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,380.0 | 1,621.5 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,382.0 | 511.5 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,309.5 | 484.5 | 2.70× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,841.3 | 4,010.9 | 2.70× faster |
| integer operator.less equal | 3 elements, int64 | 425.7 | 157.4 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,382.0 | 510.5 | 2.71× faster |
| nonzero | 1,024 elements | 2,911.8 | 1,074.2 | 2.71× faster |
| 3D vector unary plus | pre-existing rows | 368.2 | 135.8 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,804.5 | 1,403.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,568.0 | 2,053.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,267.5 | 465.5 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,401.5 | 1,616.0 | 2.72× faster |
| sqrt | 3 elements | 327.1 | 120.0 | 2.73× faster |
| integer true divide | 3 elements, int64 | 836.3 | 306.8 | 2.73× faster |
| around.decimals | 3 elements | 2,429.8 | 891.3 | 2.73× faster |
| frombuffer.offset | 3 elements | 484.9 | 177.7 | 2.73× faster |
| array equal | 1,024 elements | 1,630.2 | 597.4 | 2.73× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 406.6 | 149.0 | 2.73× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,507.5 | 551.5 | 2.73× faster |
| array equiv | 1,024 elements | 1,898.7 | 694.5 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,381.5 | 504.5 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,915.0 | 1,429.5 | 2.74× faster |
| integer minimum | 3 elements, int64 | 395.3 | 144.1 | 2.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,075.5 | 4,758.0 | 2.75× faster |
| integer divide | 3 elements, int64 | 838.4 | 304.9 | 2.75× faster |
| arccos | 1,024 elements | 6,341.8 | 2,298.2 | 2.76× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,961.5 | 710.5 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,842.0 | 1,391.5 | 2.76× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,278.5 | 463.0 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,887.0 | 1,406.0 | 2.76× faster |
| round.decimals | 3 elements | 2,451.4 | 885.8 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,554.5 | 560.0 | 2.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,538.0 | 1,993.0 | 2.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,508.5 | 1,621.5 | 2.78× faster |
| operator.left shift | 3 elements | 444.1 | 159.7 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,391.0 | 499.5 | 2.78× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,558.0 | 559.0 | 2.79× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,110.0 | 3,267.1 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,516.0 | 1,616.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,448.5 | 2,305.5 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,391.0 | 496.0 | 2.80× faster |
| ones | 1,024 elements | 1,068.7 | 380.9 | 2.81× faster |
| negative | 3 elements | 344.5 | 122.7 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 341.9 | 121.7 | 2.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,188.5 | 2,202.5 | 2.81× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,074.0 | 6,788.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,088.0 | 2,166.5 | 2.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,366.5 | 486.0 | 2.81× faster |
| reshape | 3 elements | 647.3 | 230.0 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,633.0 | 2,000.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,420.5 | 1,213.5 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,610.5 | 1,988.5 | 2.82× faster |
| integer operator.invert | 3 elements, int64 | 349.3 | 123.8 | 2.82× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 775.5 | 274.5 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,590.5 | 2,330.5 | 2.83× faster |
| column stack | 3 elements | 1,611.0 | 569.4 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,645.5 | 1,994.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,425.5 | 2,267.5 | 2.83× faster |
| in-place floor divide | 3 elements | 933.0 | 329.0 | 2.84× faster |
| Arguments: index range | 512 × 3, float64 | 27,031.1 | 9,508.6 | 2.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,596.5 | 1,616.5 | 2.84× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,561.2 | 3,359.1 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 357.4 | 125.5 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,405.5 | 493.0 | 2.85× faster |
| dot | 1,024 elements | 659.4 | 230.9 | 2.86× faster |
| absolute | 3 elements | 349.3 | 122.3 | 2.86× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,363.1 | 4,328.1 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,486.0 | 1,220.0 | 2.86× faster |
| stack | 1,024 elements | 2,555.2 | 894.1 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,354.0 | 473.5 | 2.86× faster |
| abs | 3 elements | 349.3 | 122.1 | 2.86× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,402.2 | 490.1 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,521.0 | 531.5 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,386.5 | 484.5 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,630.5 | 2,314.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,501.0 | 1,221.0 | 2.87× faster |
| diag | 3 elements | 998.2 | 347.4 | 2.87× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,490.5 | 518.5 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,313.5 | 455.5 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,312.5 | 454.0 | 2.89× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,613.0 | 1,249.0 | 2.89× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,866.1 | 645.1 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,407.5 | 1,176.5 | 2.90× faster |
| random.randint | 1,024 elements | 11,390.5 | 3,930.9 | 2.90× faster |
| broadcast arrays | 3 elements | 1,051.9 | 363.0 | 2.90× faster |
| integer positive | 1,024 elements, int64 | 571.5 | 196.9 | 2.90× faster |
| fliplr | 3 elements | 354.3 | 122.0 | 2.90× faster |
| broadcast arrays | 1,024 elements | 1,053.9 | 362.9 | 2.90× faster |
| sort | 3 elements, non-monotonic | 812.5 | 279.7 | 2.90× faster |
| fliplr | 1,024 elements | 355.4 | 122.2 | 2.91× faster |
| 3D vector absolute value | pre-existing rows | 355.3 | 122.0 | 2.91× faster |
| integer operator.absolute | 3 elements, int64 | 350.5 | 120.3 | 2.91× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,528.0 | 522.5 | 2.92× faster |
| flatnonzero | 1,024 elements | 3,409.8 | 1,163.8 | 2.93× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,636.0 | 1,239.5 | 2.93× faster |
| squared length | 1,024 elements | 675.4 | 229.1 | 2.95× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,410.5 | 478.0 | 2.95× faster |
| vstack | 3 elements | 1,773.1 | 599.6 | 2.96× faster |
| operator.matmul | 1,024 elements | 888.1 | 300.3 | 2.96× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,136.5 | 721.6 | 2.96× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,166.9 | 731.8 | 2.96× faster |
| in-place bitwise xor | 1,024 elements | 1,182.5 | 399.0 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,343.5 | 452.5 | 2.97× faster |
| integer operator.true divide | 3 elements, int64 | 869.2 | 292.5 | 2.97× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,162.1 | 727.1 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,381.0 | 462.0 | 2.99× faster |
| linspace: dtype=int64 | 512 samples | 6,724.5 | 2,249.0 | 2.99× faster |
| linspace: dtype=bool | 512 samples | 5,928.2 | 1,976.1 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,747.0 | 1,578.5 | 3.01× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,040.0 | 345.4 | 3.01× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,547.0 | 513.5 | 3.01× faster |
| diag | 32 elements | 1,330.2 | 441.2 | 3.01× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 621.9 | 205.3 | 3.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,464.2 | 1,803.3 | 3.03× faster |
| inner | 1,024 elements | 872.7 | 288.0 | 3.03× faster |
| bool | scalar 1,024 | 255.2 | 84.1 | 3.03× faster |
| isposinf | 1,024 elements | 2,232.6 | 733.6 | 3.04× faster |
| argmin | 1,024 elements | 1,127.7 | 370.2 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,346.5 | 442.0 | 3.05× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,425.0 | 5,060.0 | 3.05× faster |
| expm1 | 1,024 elements | 7,452.5 | 2,440.8 | 3.05× faster |
| array equal | 3 elements | 1,276.3 | 417.8 | 3.05× faster |
| Output reuse: maximum | 8 × 3, float64 | 675.7 | 220.9 | 3.06× faster |
| distance | 1,024 elements | 2,492.2 | 812.9 | 3.07× faster |
| bool | scalar 3 | 255.5 | 83.3 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,766.0 | 4,814.0 | 3.07× faster |
| Output reuse: clip | 8 × 3, float64 | 1,888.3 | 615.3 | 3.07× faster |
| moveaxis | 1 × 3 | 2,059.5 | 670.3 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,637.5 | 5,089.0 | 3.07× faster |
| Output reuse: stack | 8 × 3, float64 | 2,257.2 | 733.2 | 3.08× faster |
| round | 1,024 elements | 1,240.5 | 402.9 | 3.08× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,542.0 | 825.2 | 3.08× faster |
| Arguments: unique equal nan | 512 elements | 11,196.6 | 3,632.6 | 3.08× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,762.0 | 4,779.0 | 3.09× faster |
| Array method: prod | 3 elements | 649.3 | 210.2 | 3.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 684.2 | 221.4 | 3.09× faster |
| array equiv | 3 elements | 1,527.3 | 494.0 | 3.09× faster |
| ptp | 1,024 elements | 2,434.5 | 785.6 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,296.5 | 418.0 | 3.10× faster |
| eye | 2 × 2 | 1,031.3 | 332.2 | 3.10× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,335.0 | 430.0 | 3.10× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,057.3 | 983.6 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,567.5 | 6,938.0 | 3.11× faster |
| flatnonzero | 3 elements | 923.9 | 297.2 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,411.5 | 6,886.5 | 3.11× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,820.2 | 585.0 | 3.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,297.8 | 416.8 | 3.11× faster |
| random.rand | 3 elements | 543.4 | 174.4 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,728.0 | 1,517.0 | 3.12× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,991.4 | 638.5 | 3.12× faster |
| moveaxis | 16 × 64 | 2,102.4 | 673.1 | 3.12× faster |
| linspace: dtype=float64 | 512 samples | 5,367.2 | 1,713.7 | 3.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,331.5 | 424.5 | 3.14× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 675.3 | 214.5 | 3.15× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,542.8 | 486.7 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,971.5 | 1,252.0 | 3.17× faster |
| Arguments: searchsorted right | 512 elements | 948.8 | 297.8 | 3.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,723.5 | 1,476.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,650.5 | 1,451.0 | 3.21× faster |
| deg2rad | 1,024 elements | 1,727.7 | 538.9 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,366.5 | 425.5 | 3.21× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 837.0 | 260.5 | 3.21× faster |
| Arguments: index range | 8 × 3, float64 | 2,115.8 | 658.5 | 3.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,178.0 | 1,611.5 | 3.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,323.0 | 410.5 | 3.22× faster |
| Array protocol: contains | 1,024 int64 elements | 1,767.3 | 547.4 | 3.23× faster |
| Output reuse: fmin | 8 × 3, float64 | 682.4 | 211.3 | 3.23× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,199.0 | 371.0 | 3.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,638.0 | 1,435.0 | 3.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,376.0 | 425.5 | 3.23× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,501.5 | 464.2 | 3.23× faster |
| nanmax | 1,024 elements, finite/NaN | 2,903.0 | 896.7 | 3.24× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 668.3 | 205.5 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,103.0 | 1,261.0 | 3.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,371.5 | 421.5 | 3.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,660.5 | 1,432.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,110.5 | 1,263.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,404.0 | 3,504.0 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,697.5 | 1,748.5 | 3.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,124.0 | 1,265.5 | 3.26× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,857.9 | 876.8 | 3.26× faster |
| radians | 1,024 elements | 1,753.4 | 537.7 | 3.26× faster |
| trace | 32 × 32 | 1,010.7 | 309.7 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,191.5 | 1,284.0 | 3.26× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 373.2 | 114.3 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,271.5 | 3,451.5 | 3.27× faster |
| integer operator.positive | 1,024 elements, int64 | 603.5 | 184.7 | 3.27× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,448.5 | 442.0 | 3.28× faster |
| ones like | 1,024 elements | 1,360.2 | 414.5 | 3.28× faster |
| cumsum | 1,024 elements | 3,826.9 | 1,165.9 | 3.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,466.8 | 446.3 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,967.0 | 1,205.5 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,696.5 | 1,427.0 | 3.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,690.5 | 1,424.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.5 | 1,417.0 | 3.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,871.7 | 871.8 | 3.29× faster |
| log10 | 1,024 elements | 9,349.1 | 2,835.5 | 3.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,085.0 | 934.2 | 3.30× faster |
| diff | 3 elements | 1,757.5 | 532.2 | 3.30× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,174.0 | 355.5 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,336.0 | 3,428.0 | 3.31× faster |
| 3D vector negation | pre-existing rows | 376.3 | 113.7 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,639.5 | 3,819.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,744.0 | 1,734.5 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,732.5 | 1,428.5 | 3.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,695.5 | 1,415.5 | 3.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,684.0 | 1,713.0 | 3.32× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,493.4 | 450.0 | 3.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,921.0 | 578.5 | 3.32× faster |
| Array method: any | 3 elements | 1,092.9 | 329.1 | 3.32× faster |
| full like | 1,024 elements | 1,137.6 | 342.3 | 3.32× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,479.3 | 445.0 | 3.32× faster |
| 2D vector negation | pre-existing rows | 376.6 | 113.2 | 3.33× faster |
| Output reuse: not equal | 8 × 3, float64 | 650.4 | 195.4 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,105.5 | 1,533.0 | 3.33× faster |
| Array method: sum | 1,024 elements | 766.5 | 230.1 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,487.5 | 1,345.0 | 3.34× faster |
| around | 1,024 elements | 1,481.2 | 443.6 | 3.34× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,575.3 | 3,458.3 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,732.5 | 1,712.5 | 3.35× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,412.1 | 718.3 | 3.36× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,676.5 | 4,065.9 | 3.36× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,218.9 | 2,144.6 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,258.5 | 3,344.5 | 3.37× faster |
| full | 1,024 elements | 1,001.4 | 297.3 | 3.37× faster |
| in-place power | 3 elements | 465.0 | 138.0 | 3.37× faster |
| Output reuse: fmax | 8 × 3, float64 | 693.0 | 205.1 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 714.3 | 211.3 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,353.0 | 3,652.5 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,253.0 | 1,257.5 | 3.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,524.2 | 1,041.3 | 3.38× faster |
| linspace: retstep=True | 512 samples | 4,874.9 | 1,439.7 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,418.5 | 3,658.5 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,357.0 | 3,640.0 | 3.39× faster |
| in-place left shift | 1,024 elements | 1,177.0 | 346.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,162.5 | 341.0 | 3.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,168.5 | 1,222.0 | 3.41× faster |
| in-place bitwise and | 1,024 elements | 1,195.0 | 350.0 | 3.41× faster |
| rollaxis | 1 × 3 | 615.5 | 179.9 | 3.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,612.0 | 1,639.0 | 3.42× faster |
| Output reuse: greater equal | 8 × 3, float64 | 646.6 | 188.6 | 3.43× faster |
| where(condition): 2d | 512 × 2 | 5,455.0 | 1,588.4 | 3.43× faster |
| Output reuse: argmax | 8 × 3, float64 | 904.0 | 263.1 | 3.44× faster |
| Output reuse: positive | 512 × 3, float64 | 1,016.9 | 295.8 | 3.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,617.6 | 1,052.2 | 3.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,904.5 | 553.0 | 3.44× faster |
| ix  | 1,024 elements | 1,859.6 | 538.7 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,861.0 | 3,141.5 | 3.46× faster |
| Output reuse: less | 8 × 3, float64 | 650.4 | 188.0 | 3.46× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,092.9 | 1,760.7 | 3.46× faster |
| eye | 32 × 32 | 1,470.4 | 424.1 | 3.47× faster |
| rollaxis | 16 × 64 | 611.6 | 176.3 | 3.47× faster |
| trace | 1 × 3 | 1,002.4 | 288.9 | 3.47× faster |
| take | 3 elements | 849.2 | 244.7 | 3.47× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,445.5 | 416.0 | 3.47× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,584.5 | 7,938.5 | 3.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,621.5 | 1,617.0 | 3.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,371.0 | 394.0 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,891.5 | 3,414.5 | 3.48× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,178.5 | 911.9 | 3.49× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,014.5 | 6,018.0 | 3.49× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,457.9 | 703.5 | 3.49× faster |
| in-place bitwise or | 1,024 elements | 1,149.0 | 328.5 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,095.0 | 3,172.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,848.0 | 3,387.0 | 3.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 662.2 | 189.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,281.0 | 1,221.0 | 3.51× faster |
| stack | 3 elements | 1,773.5 | 505.8 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,029.0 | 3,145.0 | 3.51× faster |
| Output reuse: equal | 8 × 3, float64 | 659.5 | 187.9 | 3.51× faster |
| Array method: max | 3 elements | 573.3 | 163.1 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,700.5 | 3,328.5 | 3.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,595.5 | 5,573.5 | 3.52× faster |
| Array method: min | 3 elements | 572.8 | 162.9 | 3.52× faster |
| Output reuse: argmin | 8 × 3, float64 | 904.6 | 256.5 | 3.53× faster |
| ravel multi index | 3 elements | 921.2 | 260.7 | 3.53× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,364.5 | 386.0 | 3.53× faster |
| linspace: endpoint=False | 512 samples | 4,457.0 | 1,260.7 | 3.54× faster |
| sin out | 512 elements | 4,046.1 | 1,141.0 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,193.5 | 3,718.5 | 3.55× faster |
| int64 | scalar 3 | 289.5 | 81.5 | 3.55× faster |
| Output reuse: sum | 512 × 3, float64 | 8,843.8 | 2,486.2 | 3.56× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,493.0 | 6,038.0 | 3.56× faster |
| nanmin | 1,024 elements, finite/NaN | 2,901.0 | 814.3 | 3.56× faster |
| ix  | 3 elements | 1,856.8 | 521.1 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,881.5 | 3,053.0 | 3.56× faster |
| cross | 1,024 × 3 | 22,863.9 | 6,396.9 | 3.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,378.0 | 385.5 | 3.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,889.5 | 5,561.5 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,321.0 | 3,164.5 | 3.58× faster |
| Output reuse: cos | 512 × 3, float64 | 10,699.8 | 2,987.5 | 3.58× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,206.0 | 894.1 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,104.5 | 3,369.5 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,604.0 | 1,280.0 | 3.60× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.9 | 186.5 | 3.60× faster |
| hstack | 1,024 elements | 1,935.8 | 537.3 | 3.60× faster |
| Output reuse: greater | 8 × 3, float64 | 684.7 | 190.0 | 3.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,940.0 | 6,084.0 | 3.61× faster |
| sin | 1,024 elements | 6,830.6 | 1,892.1 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,450.0 | 3,722.5 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,741.0 | 1,311.5 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,197.0 | 3,097.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,269.5 | 350.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,338.5 | 3,669.5 | 3.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,557.0 | 1,803.0 | 3.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,592.3 | 986.2 | 3.64× faster |
| argwhere | 1,024 elements | 5,156.4 | 1,412.7 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 807.1 | 221.1 | 3.65× faster |
| int64 | scalar 1,024 | 297.8 | 81.3 | 3.66× faster |
| Output reuse: radians | 512 × 3, float64 | 2,953.5 | 805.5 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,734.0 | 1,835.5 | 3.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,493.0 | 1,765.5 | 3.68× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,938.2 | 525.4 | 3.69× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,584.8 | 428.9 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,185.5 | 3,559.0 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,531.5 | 3,377.5 | 3.71× faster |
| right shift | 1,024 elements | 1,335.7 | 359.9 | 3.71× faster |
| cos | 1,024 elements | 7,607.6 | 2,047.5 | 3.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,609.2 | 971.3 | 3.72× faster |
| 2D vector addition | indexed row, tuple as left operand | 837.6 | 225.0 | 3.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,668.0 | 5,807.0 | 3.73× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,609.9 | 430.9 | 3.74× faster |
| Array protocol: iter | 3 int64 elements | 572.8 | 152.9 | 3.75× faster |
| Output reuse: sin | 512 × 3, float64 | 10,393.5 | 2,757.6 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,816.5 | 2,867.0 | 3.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 833.9 | 220.0 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 852.3 | 224.4 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,718.0 | 3,342.5 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,235.0 | 324.5 | 3.81× faster |
| expand dims | 3 elements | 1,249.6 | 327.5 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 865.4 | 226.7 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,821.0 | 1,261.5 | 3.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 861.9 | 225.0 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,775.0 | 3,327.5 | 3.84× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 840.1 | 218.8 | 3.84× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,518.0 | 394.0 | 3.85× faster |
| Output reuse: tan | 512 × 3, float64 | 11,049.9 | 2,865.4 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,905.0 | 2,826.5 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,637.5 | 1,202.0 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 834.8 | 216.3 | 3.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,144.0 | 555.5 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,948.5 | 1,022.0 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 861.2 | 222.8 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,012.0 | 3,364.5 | 3.87× faster |
| intp | scalar 3 | 315.0 | 81.2 | 3.88× faster |
| intp | scalar 1,024 | 315.5 | 81.0 | 3.90× faster |
| unique: return index | 512 elements | 14,507.5 | 3,723.7 | 3.90× faster |
| degrees | 1,024 elements | 1,755.6 | 450.6 | 3.90× faster |
| outer | 1,024 elements | 12,088.2 | 3,102.3 | 3.90× faster |
| 3D vector addition | indexed row, tuple as left operand | 889.6 | 227.5 | 3.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,774.0 | 1,475.0 | 3.91× faster |
| Arguments: searchsorted right | 8 elements | 934.3 | 238.4 | 3.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,023.0 | 1,025.5 | 3.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,980.5 | 1,523.5 | 3.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 888.9 | 226.2 | 3.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,856.5 | 1,487.0 | 3.94× faster |
| expand dims | 1,024 elements | 1,289.8 | 327.1 | 3.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,201.0 | 1,063.5 | 3.95× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,613.5 | 660.5 | 3.96× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,438.3 | 2,380.9 | 3.96× faster |
| rad2deg | 1,024 elements | 1,757.6 | 439.9 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,037.5 | 1,259.5 | 4.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,519.3 | 2,379.1 | 4.00× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,108.0 | 276.4 | 4.01× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,859.5 | 1,460.5 | 4.01× faster |
| 3D vector addition | indexed row, tuple as right operand | 890.8 | 221.7 | 4.02× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,202.5 | 1,045.5 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 879.6 | 218.4 | 4.03× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,329.0 | 329.5 | 4.03× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 893.2 | 221.4 | 4.03× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,467.5 | 611.5 | 4.04× faster |
| full like | 3 elements | 844.7 | 209.3 | 4.04× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,274.0 | 563.0 | 4.04× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,301.5 | 568.5 | 4.05× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,346.5 | 332.5 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,169.5 | 1,276.0 | 4.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,411.5 | 1,581.0 | 4.06× faster |
| identity | 2 × 2 | 1,437.0 | 353.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,206.5 | 1,275.0 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,507.5 | 614.0 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,234.0 | 545.0 | 4.10× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,229.8 | 3,225.2 | 4.10× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,488.0 | 606.5 | 4.10× faster |
| full | 3 elements | 682.5 | 166.2 | 4.11× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,144.2 | 278.0 | 4.12× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 903.2 | 218.9 | 4.13× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,225.3 | 539.0 | 4.13× faster |
| fabs | 1,024 elements | 1,755.2 | 425.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,284.5 | 1,279.0 | 4.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,840.9 | 687.4 | 4.13× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,845.2 | 446.1 | 4.14× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,739.6 | 2,110.7 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,539.0 | 613.0 | 4.14× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,157.7 | 278.9 | 4.15× faster |
| tan | 1,024 elements | 8,148.6 | 1,962.3 | 4.15× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,384.0 | 573.0 | 4.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,151.0 | 1,237.0 | 4.16× faster |
| repeat | 3 elements | 830.9 | 199.3 | 4.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,360.0 | 1,285.5 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,177.5 | 521.5 | 4.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 926.4 | 221.7 | 4.18× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,499.5 | 598.0 | 4.18× faster |
| broadcast shapes | 1,024 elements | 1,139.4 | 270.8 | 4.21× faster |
| amax | 1,024 elements | 1,484.1 | 352.2 | 4.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,605.0 | 618.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,272.5 | 1,249.5 | 4.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,431.0 | 575.0 | 4.23× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,257.0 | 533.0 | 4.23× faster |
| clip | 1,024 elements | 2,367.9 | 558.1 | 4.24× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,338.0 | 551.0 | 4.24× faster |
| amin | 1,024 elements | 1,479.6 | 348.6 | 4.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,432.5 | 572.5 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,385.5 | 560.5 | 4.26× faster |
| Output reuse: mean | 512 × 3, float64 | 11,062.5 | 2,595.5 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,391.5 | 560.0 | 4.27× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,343.0 | 548.5 | 4.27× faster |
| identity | 32 × 32 | 1,897.4 | 444.1 | 4.27× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,464.6 | 1,975.6 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,502.5 | 583.5 | 4.29× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 776.5 | 181.0 | 4.29× faster |
| broadcast shapes | 3 elements | 1,162.0 | 270.7 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,033.0 | 1,169.5 | 4.30× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,197.5 | 510.5 | 4.30× faster |
| broadcast to | 3 elements | 2,061.5 | 478.9 | 4.30× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,703.7 | 395.0 | 4.31× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,996.0 | 5,790.5 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,513.0 | 582.0 | 4.32× faster |
| meshgrid | two 32-element vectors | 11,201.0 | 2,585.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,504.5 | 577.0 | 4.34× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,857.2 | 427.3 | 4.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,974.5 | 1,374.0 | 4.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,480.5 | 569.0 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,383.0 | 546.5 | 4.36× faster |
| Output reuse: std | 512 × 3, float64 | 29,136.8 | 6,680.4 | 4.36× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,556.5 | 586.0 | 4.36× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 938.5 | 215.0 | 4.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,750.7 | 630.1 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,508.5 | 573.5 | 4.37× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,709.8 | 5,874.9 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,212.0 | 1,189.5 | 4.38× faster |
| Array method: any | 1,024 elements | 1,428.1 | 325.8 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,612.5 | 595.0 | 4.39× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 650.0 | 148.0 | 4.39× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,261.0 | 514.5 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,189.5 | 1,178.5 | 4.40× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,446.0 | 554.5 | 4.41× faster |
| positive | 1,024 elements | 838.4 | 189.8 | 4.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,576.0 | 583.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,470.0 | 1,237.5 | 4.42× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,447.0 | 553.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,490.0 | 562.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,586.0 | 583.5 | 4.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,374.8 | 760.8 | 4.44× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 920.5 | 206.5 | 4.46× faster |
| Arguments: std correction | 512 × 3, float64 | 29,251.5 | 6,556.6 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,629.5 | 589.0 | 4.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,318.7 | 743.0 | 4.47× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,533.0 | 567.0 | 4.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,192.3 | 6,523.4 | 4.48× faster |
| 2D vector addition | existing row, tuple as left operand | 672.1 | 149.9 | 4.48× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,289.0 | 510.0 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,294.0 | 510.5 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,404.0 | 534.5 | 4.50× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,783.5 | 6,395.5 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,775.5 | 1,061.0 | 4.50× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,813.0 | 6,401.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,551.5 | 566.5 | 4.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,839.9 | 630.1 | 4.51× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 920.0 | 204.0 | 4.51× faster |
| vecdot | 3 elements | 704.1 | 156.1 | 4.51× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,468.0 | 546.0 | 4.52× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,369.0 | 524.0 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,165.5 | 257.5 | 4.53× faster |
| broadcast to | 1,024 elements | 2,075.4 | 458.5 | 4.53× faster |
| determinant | 32 × 32 | 9,826.9 | 2,170.9 | 4.53× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,605.0 | 575.0 | 4.53× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,250.4 | 6,449.5 | 4.54× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,399.5 | 529.0 | 4.54× faster |
| matmul | 3 elements | 782.1 | 172.4 | 4.54× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,377.6 | 1,625.7 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,252.0 | 1,156.5 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,167.5 | 257.0 | 4.54× faster |
| Output reuse: var | 512 × 3, float64 | 28,051.8 | 6,166.8 | 4.55× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 935.0 | 205.5 | 4.55× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,571.5 | 564.5 | 4.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,333.0 | 512.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,235.0 | 490.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,461.0 | 539.5 | 4.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,426.0 | 531.5 | 4.56× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 667.0 | 146.1 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,214.5 | 485.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,481.0 | 542.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,534.0 | 554.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,593.0 | 565.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,310.5 | 1,158.0 | 4.59× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 685.1 | 149.3 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,367.0 | 1,169.0 | 4.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,433.5 | 529.5 | 4.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,379.5 | 517.5 | 4.60× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,463.0 | 535.5 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,685.5 | 1,018.5 | 4.60× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,684.0 | 583.0 | 4.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,457.0 | 533.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,524.5 | 547.5 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,508.5 | 544.0 | 4.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,804.6 | 608.1 | 4.61× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,306.1 | 716.8 | 4.61× faster |
| linalg.det | 32 × 32 | 9,845.0 | 2,134.5 | 4.61× faster |
| 2D vector subtraction | existing row, tuple as left operand | 689.6 | 149.2 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,186.0 | 256.5 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,144.5 | 4.63× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,449.5 | 528.5 | 4.63× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 660.6 | 142.5 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,491.0 | 537.0 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,176.0 | 253.5 | 4.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,385.0 | 514.0 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,292.5 | 494.0 | 4.64× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,094.6 | 1,097.7 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,144.0 | 1,107.5 | 4.64× faster |
| 2D vector subtraction | existing row, tuple as right operand | 683.3 | 146.6 | 4.66× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,646.0 | 567.5 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,126.0 | 1,097.5 | 4.67× faster |
| 3D vector subtraction | existing row, tuple as right operand | 696.5 | 149.0 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,891.5 | 618.5 | 4.68× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,291.0 | 490.0 | 4.68× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,494.5 | 533.0 | 4.68× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,605.0 | 556.5 | 4.68× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,444.0 | 522.0 | 4.68× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,437.0 | 520.5 | 4.68× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,641.2 | 563.2 | 4.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 694.1 | 148.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,535.5 | 967.0 | 4.69× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 990.0 | 211.0 | 4.69× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,586.5 | 551.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,527.0 | 538.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,785.5 | 1,017.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,522.0 | 1,383.0 | 4.72× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,291.4 | 1,969.3 | 4.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,369.0 | 290.0 | 4.72× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,413.0 | 510.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,804.0 | 1,016.0 | 4.73× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,150.9 | 1,088.6 | 4.73× faster |
| 2D vector addition | existing row, tuple as right operand | 693.4 | 146.4 | 4.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,433.0 | 1,147.0 | 4.74× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,194.0 | 463.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,565.0 | 541.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,324.0 | 489.0 | 4.75× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,101.1 | 5,912.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,527.5 | 531.5 | 4.76× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,904.5 | 610.0 | 4.76× faster |
| 3D vector subtraction | existing row, tuple as left operand | 724.9 | 152.2 | 4.76× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,269.0 | 475.5 | 4.77× faster |
| Arguments: var correction | 512 × 3, float64 | 28,280.6 | 5,924.6 | 4.77× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,642.5 | 553.5 | 4.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,752.5 | 576.0 | 4.78× faster |
| 3D vector addition | existing row, tuple as left operand | 726.9 | 152.0 | 4.78× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.5 | 251.0 | 4.78× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,177.0 | 246.0 | 4.78× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,359.0 | 284.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,460.0 | 514.0 | 4.79× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,180.5 | 246.5 | 4.79× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,171.5 | 244.5 | 4.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,431.0 | 507.0 | 4.79× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,304.5 | 271.5 | 4.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,350.0 | 488.5 | 4.81× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,611.5 | 542.5 | 4.81× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,348.2 | 5,887.1 | 4.82× faster |
| where | 3 elements | 809.0 | 168.0 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,538.0 | 526.5 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,301.5 | 476.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,224.0 | 1,081.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,630.5 | 544.0 | 4.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 728.5 | 150.6 | 4.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,207.0 | 456.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,544.5 | 1,145.0 | 4.84× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,559.0 | 528.0 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,183.0 | 243.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,477.5 | 508.5 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,357.5 | 483.5 | 4.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,515.5 | 515.5 | 4.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,405.7 | 697.9 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 722.7 | 147.9 | 4.89× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,339.0 | 478.5 | 4.89× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,624.9 | 535.8 | 4.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,234.5 | 456.0 | 4.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,629.5 | 536.5 | 4.90× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,601.5 | 530.5 | 4.90× faster |
| 3D vector addition | existing row, tuple as right operand | 724.8 | 147.5 | 4.91× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 708.1 | 143.9 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,480.5 | 504.0 | 4.92× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,022.0 | 207.5 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,519.5 | 511.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,615.5 | 530.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,598.5 | 526.0 | 4.94× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,408.0 | 485.5 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,587.5 | 520.0 | 4.98× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,314.0 | 465.0 | 4.98× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,385.5 | 479.0 | 4.98× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,367.0 | 475.0 | 4.98× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,133.5 | 1,030.0 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,356.5 | 472.5 | 4.99× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,288.0 | 458.0 | 5.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,023.6 | 204.8 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,535.0 | 506.0 | 5.01× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,926.5 | 1,182.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,459.5 | 490.5 | 5.01× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,588.5 | 516.0 | 5.02× faster |
| outer | 3 elements | 1,759.6 | 350.6 | 5.02× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,950.6 | 786.7 | 5.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,323.5 | 1,060.0 | 5.02× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,289.1 | 3,641.4 | 5.02× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,356.8 | 269.9 | 5.03× faster |
| array split | 1,024 elements | 5,827.6 | 1,155.5 | 5.04× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,564.5 | 506.5 | 5.06× faster |
| split | 1,024 elements | 6,341.8 | 1,252.3 | 5.06× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,111.5 | 1,206.0 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,582.5 | 509.5 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,656.5 | 524.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,699.0 | 531.0 | 5.08× faster |
| interp.unordered | 1,024 elements | 61,543.0 | 12,102.4 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,346.5 | 460.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,760.0 | 932.5 | 5.10× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,445.5 | 478.0 | 5.12× faster |
| zeros like: dtype=bool | 8 elements | 1,028.7 | 200.8 | 5.12× faster |
| Array method: mean | 1,024 elements | 2,240.8 | 436.0 | 5.14× faster |
| integer operator.matmul | 3 elements, int64 | 761.3 | 148.1 | 5.14× faster |
| linspace | 1,024 elements | 5,115.9 | 995.1 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,550.0 | 495.5 | 5.15× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,530.5 | 491.5 | 5.15× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,791.1 | 539.7 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,012.5 | 1,161.5 | 5.18× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,522.5 | 486.0 | 5.19× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,550.0 | 491.0 | 5.19× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,340.0 | 258.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,675.5 | 515.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,805.5 | 923.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,425.5 | 465.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,613.0 | 500.0 | 5.23× faster |
| Array method: sum | 3 elements | 545.1 | 104.3 | 5.23× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,399.5 | 1,032.4 | 5.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,632.0 | 502.5 | 5.24× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,392.5 | 454.5 | 5.26× faster |
| zeros like: dtype=bool | 512 elements | 1,122.8 | 212.7 | 5.28× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,458.0 | 465.5 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,562.5 | 483.0 | 5.31× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,251.0 | 4,567.0 | 5.31× faster |
| Array protocol: repr | 1,024 int64 elements | 30,246.0 | 5,682.0 | 5.32× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,560.5 | 481.0 | 5.32× faster |
| meshgrid | two 3-element vectors | 10,173.7 | 1,910.2 | 5.33× faster |
| arctan2 | 1,024 elements | 16,664.1 | 3,128.6 | 5.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,249.0 | 7,736.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,507.0 | 468.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,570.0 | 478.5 | 5.37× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,644.0 | 863.5 | 5.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,587.5 | 480.5 | 5.39× faster |
| searchsorted | 3 elements | 888.3 | 164.4 | 5.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,644.0 | 488.5 | 5.41× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,621.0 | 484.0 | 5.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,413.9 | 445.5 | 5.42× faster |
| array | 1,024 elements | 30,258.5 | 5,579.9 | 5.42× faster |
| sinh | 1,024 elements | 13,891.2 | 2,560.8 | 5.42× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,993.2 | 734.1 | 5.44× faster |
| zeros like: dtype=float | 8 elements | 1,018.0 | 186.6 | 5.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,926.0 | 1,084.0 | 5.47× faster |
| zeros like: dtype=int | 8 elements | 1,021.8 | 185.8 | 5.50× faster |
| array split | 3 elements | 5,107.3 | 922.0 | 5.54× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,676.2 | 1,564.3 | 5.55× faster |
| split | 3 elements | 5,674.8 | 1,016.9 | 5.58× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,565.5 | 459.0 | 5.59× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,653.0 | 472.0 | 5.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,483.0 | 441.5 | 5.62× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,635.0 | 467.5 | 5.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,814.0 | 7,230.0 | 5.65× faster |
| Arguments: interp period | 8 elements | 9,382.7 | 1,658.2 | 5.66× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,657.6 | 11,790.8 | 5.74× faster |
| argsort | 3 elements, non-monotonic | 1,180.5 | 204.9 | 5.76× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,538.0 | 440.0 | 5.77× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,408.0 | 416.5 | 5.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,449.5 | 423.5 | 5.78× faster |
| in-place bitwise xor | 3 elements | 874.5 | 151.0 | 5.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,309.0 | 398.0 | 5.80× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,063.6 | 3,627.4 | 5.81× faster |
| argmax | 3 elements | 895.2 | 153.6 | 5.83× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,104.7 | 872.5 | 5.85× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,187.4 | 11,654.0 | 5.85× faster |
| Array method: all | 3 elements | 1,030.9 | 176.1 | 5.85× faster |
| operator.matmul | 3 elements | 765.8 | 130.6 | 5.86× faster |
| argmin | 3 elements | 899.1 | 153.0 | 5.88× faster |
| in-place bitwise and | 3 elements | 885.5 | 150.0 | 5.90× faster |
| zeros like: dtype=int | 512 elements | 1,280.2 | 216.6 | 5.91× faster |
| zeros like: dtype=float | 512 elements | 1,279.3 | 216.0 | 5.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,600.5 | 607.0 | 5.93× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,925.1 | 1,673.0 | 5.93× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,973.0 | 3,865.0 | 5.94× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,859.9 | 478.5 | 5.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,553.0 | 590.0 | 6.02× faster |
| isclose | 1,024 elements | 16,952.7 | 2,810.9 | 6.03× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,072.3 | 1,001.6 | 6.06× faster |
| 2D vector cross product | pre-existing rows | 447.2 | 73.7 | 6.07× faster |
| inner | 3 elements | 736.8 | 121.1 | 6.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,622.5 | 593.5 | 6.10× faster |
| interp.periodic | 3 elements | 9,182.7 | 1,502.2 | 6.11× faster |
| Array method: mean | 3 elements | 1,853.9 | 302.6 | 6.13× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,980.2 | 646.9 | 6.15× faster |
| around | 3 elements | 1,076.8 | 174.2 | 6.18× faster |
| hstack | 3 elements | 1,187.6 | 191.7 | 6.20× faster |
| in-place right shift | 3 elements | 883.0 | 142.0 | 6.22× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,472.6 | 9,877.9 | 6.22× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,761.9 | 2,050.5 | 6.22× faster |
| tile | 1,024 elements | 2,739.2 | 437.7 | 6.26× faster |
| in-place bitwise or | 3 elements | 878.5 | 139.0 | 6.32× faster |
| in-place left shift | 3 elements | 907.0 | 143.0 | 6.34× faster |
| ones like | 3 elements | 1,033.1 | 161.6 | 6.39× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,570.5 | 400.9 | 6.41× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,000.6 | 9,812.1 | 6.42× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,076.2 | 633.5 | 6.43× faster |
| ptp | 3 elements | 1,984.9 | 307.1 | 6.46× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,251.3 | 347.3 | 6.48× faster |
| std | 1,024 elements | 11,108.0 | 1,711.9 | 6.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,155.0 | 1,703.0 | 6.55× faster |
| round | 3 elements | 873.2 | 133.3 | 6.55× faster |
| sum | 1,024 elements | 1,587.6 | 241.4 | 6.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,322.5 | 352.0 | 6.60× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,738.3 | 2,958.8 | 6.67× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,809.0 | 270.4 | 6.69× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,677.8 | 5,407.1 | 6.78× faster |
| Output reuse: all | 512 × 3, float64 | 8,408.5 | 1,237.6 | 6.79× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,814.4 | 2,892.6 | 6.85× faster |
| ravel multi index | 1,024 elements | 5,747.4 | 838.8 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,884.5 | 417.5 | 6.91× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,420.5 | 347.5 | 6.97× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,215.5 | 604.1 | 6.98× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,976.1 | 4,581.9 | 6.98× faster |
| cumsum | 3 elements | 1,286.4 | 184.3 | 6.98× faster |
| zeros like | 1,024 elements | 1,254.1 | 179.6 | 6.98× faster |
| Arguments: unique options | 512 elements | 31,102.3 | 4,452.1 | 6.99× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,236.1 | 176.9 | 6.99× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,723.7 | 244.9 | 7.04× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,723.2 | 242.8 | 7.10× faster |
| Output reuse: sum | 8 × 3, float64 | 1,917.4 | 269.9 | 7.10× faster |
| linspace: dtype=int64 | 8 samples | 5,448.7 | 766.8 | 7.11× faster |
| nansum | 1,024 elements, finite/NaN | 7,088.2 | 996.0 | 7.12× faster |
| indices | 2 × 2 | 2,216.1 | 310.6 | 7.13× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,517.4 | 633.0 | 7.14× faster |
| allclose | 1,024 elements | 18,718.9 | 2,605.1 | 7.19× faster |
| ones | 3 elements | 795.3 | 109.7 | 7.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,628.0 | 2,153.0 | 7.26× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,410.5 | 331.0 | 7.28× faster |
| isneginf | 3 elements | 1,224.8 | 167.7 | 7.30× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,479.1 | 202.4 | 7.31× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,197.1 | 573.3 | 7.32× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,422.5 | 330.5 | 7.33× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,805.7 | 244.0 | 7.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,543.0 | 336.0 | 7.57× faster |
| Output reuse: prod | 8 × 3, float64 | 1,851.8 | 244.3 | 7.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,325.0 | 305.5 | 7.61× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,621.9 | 212.6 | 7.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,605.5 | 338.5 | 7.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,344.5 | 303.0 | 7.74× faster |
| zeros like | 3 elements | 913.0 | 117.9 | 7.74× faster |
| random.uniform | 3 elements | 1,698.0 | 218.0 | 7.79× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,624.9 | 591.7 | 7.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,272.5 | 1,949.0 | 7.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,487.5 | 316.0 | 7.87× faster |
| clip | 3 elements | 1,745.3 | 221.7 | 7.87× faster |
| Output reuse: amin | 8 × 3, float64 | 2,087.9 | 264.1 | 7.91× faster |
| Output reuse: amax | 8 × 3, float64 | 2,091.7 | 264.5 | 7.91× faster |
| diagflat | 32 elements | 4,160.9 | 525.3 | 7.92× faster |
| mean | 1,024 elements | 2,484.4 | 313.4 | 7.93× faster |
| Output reuse: all | 8 × 3, float64 | 1,948.9 | 244.1 | 7.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,531.5 | 317.0 | 7.99× faster |
| Output reuse: amin | 512 × 3, float64 | 18,838.4 | 2,341.8 | 8.04× faster |
| 3D vector dot product | pre-existing rows | 551.6 | 68.4 | 8.06× faster |
| dot | 3 elements | 554.3 | 68.5 | 8.09× faster |
| prod | 3 elements | 1,256.4 | 155.1 | 8.10× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,371.0 | 290.0 | 8.18× faster |
| 2D vector dot product | pre-existing rows | 553.0 | 67.6 | 8.18× faster |
| Output reuse: any | 8 × 3, float64 | 1,952.9 | 237.2 | 8.23× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,706.4 | 569.4 | 8.27× faster |
| unique: return index | 8 elements | 4,562.7 | 549.9 | 8.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,555.5 | 307.5 | 8.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,452.7 | 174.5 | 8.32× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,528.5 | 301.5 | 8.39× faster |
| any | 3 elements | 1,800.2 | 212.8 | 8.46× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,538.5 | 299.5 | 8.48× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,131.5 | 2,367.8 | 8.50× faster |
| diagflat | 3 elements | 3,644.1 | 428.2 | 8.51× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,948.0 | 3,119.0 | 8.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,540.5 | 288.0 | 8.82× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,721.7 | 530.0 | 8.91× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,137.5 | 3,269.5 | 8.91× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,656.4 | 185.7 | 8.92× faster |
| cumprod | 3 elements | 1,240.8 | 139.0 | 8.93× faster |
| linspace: dtype=bool | 8 samples | 5,061.4 | 563.0 | 8.99× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,653.7 | 2,295.6 | 9.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,608.2 | 178.7 | 9.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,056.9 | 2,227.8 | 9.00× faster |
| Output reuse: amax | 512 × 3, float64 | 18,835.0 | 2,090.3 | 9.01× faster |
| linspace: dtype=float64 | 8 samples | 4,657.6 | 515.3 | 9.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,007.9 | 2,206.0 | 9.07× faster |
| linalg.det | 3 × 3 | 2,423.6 | 267.0 | 9.08× faster |
| 3D vector squared length | pre-existing rows | 598.5 | 65.4 | 9.15× faster |
| 2D vector squared length | pre-existing rows | 596.4 | 65.1 | 9.16× faster |
| determinant | 3 × 3 | 2,468.7 | 266.7 | 9.26× faster |
| squared length | 3 elements | 603.6 | 65.0 | 9.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,267.0 | 1,600.0 | 9.54× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,883.2 | 196.3 | 9.59× faster |
| isposinf | 3 elements | 1,601.9 | 165.8 | 9.66× faster |
| Output reuse: prod | 512 × 3, float64 | 8,575.5 | 877.6 | 9.77× faster |
| any | 1,024 elements | 2,093.7 | 212.7 | 9.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,408.0 | 1,563.5 | 9.85× faster |
| linspace: endpoint=False | 8 samples | 3,833.1 | 387.9 | 9.88× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,935.8 | 902.3 | 9.90× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,830.6 | 181.2 | 10.10× faster |
| linspace: retstep=True | 8 samples | 4,227.0 | 415.5 | 10.17× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,794.3 | 273.5 | 10.22× faster |
| Output reuse: any | 512 × 3, float64 | 7,591.8 | 735.7 | 10.32× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,004.4 | 191.1 | 10.49× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,768.1 | 255.6 | 10.83× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,942.9 | 270.3 | 10.89× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,773.6 | 345.0 | 10.94× faster |
| sum | 3 elements | 1,288.7 | 115.3 | 11.18× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,843.3 | 342.1 | 11.23× faster |
| unravel index | 1,024 elements | 15,375.8 | 1,356.8 | 11.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,490.0 | 5,313.8 | 11.38× faster |
| amin | 3 elements | 1,268.0 | 111.1 | 11.41× faster |
| amax | 3 elements | 1,277.4 | 111.9 | 11.42× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,556.3 | 5,232.5 | 11.57× faster |
| mean | 3 elements | 2,180.1 | 188.3 | 11.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,564.0 | 5,267.2 | 11.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,137.2 | 5,349.9 | 11.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,117.0 | 1,273.0 | 11.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,322.5 | 1,286.5 | 11.91× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,317.5 | 5,294.1 | 11.96× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,753.6 | 5,300.9 | 12.03× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,894.6 | 1,320.9 | 12.03× faster |
| tile | 3 elements | 2,288.0 | 189.3 | 12.09× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,244.0 | 2,335.0 | 12.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,494.5 | 1,031.5 | 12.11× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,099.5 | 5,225.9 | 12.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,146.5 | 989.0 | 12.28× faster |
| nansum | 3 elements, finite/NaN | 3,653.4 | 295.8 | 12.35× faster |
| roll | 1,024 elements | 6,080.4 | 485.2 | 12.53× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,205.1 | 21,651.8 | 12.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,420.5 | 984.5 | 12.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,096.0 | 948.0 | 12.76× faster |
| argwhere | 3 elements | 1,869.0 | 145.4 | 12.85× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,303.0 | 2,046.0 | 12.86× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,324.0 | 4,716.1 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,101.0 | 991.5 | 13.21× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,155.1 | 4,621.4 | 13.23× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,937.4 | 220.1 | 13.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,176.0 | 983.5 | 13.40× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,253.2 | 4,626.0 | 13.46× faster |
| Output reuse: mean | 8 × 3, float64 | 3,679.8 | 272.6 | 13.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,725.0 | 350.0 | 13.50× faster |
| unique: axis=0, return counts | 512 × 2 | 195,340.6 | 14,426.4 | 13.54× faster |
| all | 3 elements | 1,721.3 | 126.8 | 13.57× faster |
| linalg.norm | 3 elements | 1,075.2 | 79.1 | 13.59× faster |
| random.seed | seed value | 1,371.6 | 100.8 | 13.61× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,385.4 | 4,545.3 | 13.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,055.5 | 942.0 | 13.86× faster |
| 2D vector length (norm) | pre-existing rows | 1,083.9 | 78.2 | 13.86× faster |
| 3D vector distance | pre-existing rows | 1,621.3 | 116.6 | 13.90× faster |
| 3D vector length (norm) | pre-existing rows | 1,100.6 | 79.1 | 13.91× faster |
| 2D vector squared distance | pre-existing rows | 1,034.1 | 74.2 | 13.94× faster |
| distance | 3 elements | 1,627.3 | 116.5 | 13.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,266.0 | 937.5 | 14.15× faster |
| 2D vector distance | pre-existing rows | 1,639.5 | 115.3 | 14.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,202.8 | 5,194.1 | 14.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,534.5 | 314.0 | 14.44× faster |
| 3D vector squared distance | pre-existing rows | 1,065.6 | 73.1 | 14.58× faster |
| unique: axis=0, return index | 512 × 2 | 206,363.0 | 14,148.3 | 14.59× faster |
| roll | 3 elements | 5,446.2 | 369.2 | 14.75× faster |
| squared distance | 3 elements | 1,081.2 | 73.0 | 14.81× faster |
| random.randint | 3 elements | 4,018.0 | 270.9 | 14.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,975.5 | 783.5 | 15.28× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,836.3 | 14,892.8 | 15.30× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,603.8 | 3,825.8 | 15.32× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,557.7 | 165.9 | 15.42× faster |
| normalize | 3 elements | 1,872.9 | 119.0 | 15.74× faster |
| 2D vector normalization | pre-existing rows | 1,860.3 | 118.0 | 15.77× faster |
| linspace | 3 elements | 3,949.1 | 250.2 | 15.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,696.0 | 731.5 | 15.99× faster |
| 3D vector normalization | pre-existing rows | 1,927.4 | 119.4 | 16.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,629.0 | 704.5 | 16.51× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,113.4 | 187.8 | 16.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,036.5 | 725.0 | 16.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,423.5 | 739.0 | 16.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,518.0 | 730.5 | 17.14× faster |
| Output reuse: var | 8 × 3, float64 | 9,588.7 | 557.1 | 17.21× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,706.1 | 266.0 | 17.69× faster |
| nanmin | 3 elements, finite/NaN | 2,518.8 | 141.2 | 17.84× faster |
| nanmax | 3 elements, finite/NaN | 2,498.8 | 139.6 | 17.90× faster |
| Output reuse: std | 8 × 3, float64 | 10,155.2 | 562.4 | 18.06× faster |
| unique: return counts | 8 elements | 8,816.1 | 486.1 | 18.14× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,800.4 | 809.0 | 18.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,619.5 | 687.0 | 18.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,790.5 | 680.5 | 18.80× faster |
| Arguments: unique equal nan | 8 elements | 8,634.5 | 458.0 | 18.85× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,510.7 | 2,829.3 | 20.33× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,552.5 | 2,745.8 | 20.96× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,955.8 | 468.3 | 21.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,938.5 | 506.0 | 21.62× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,355.1 | 477.0 | 21.71× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,021.4 | 2,680.2 | 22.02× faster |
| Arguments: var correction | 8 × 3, float64 | 9,700.9 | 436.7 | 22.21× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,684.4 | 789.0 | 22.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,755.0 | 478.0 | 22.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,297.0 | 498.0 | 22.68× faster |
| Array protocol: contains | 3 int64 elements | 1,456.8 | 64.2 | 22.69× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,795.0 | 417.8 | 23.44× faster |
| Arguments: unique options | 8 elements | 17,620.5 | 742.7 | 23.72× faster |
| Arguments: std correction | 8 × 3, float64 | 10,259.3 | 429.1 | 23.91× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,276.0 | 421.1 | 24.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,309.5 | 458.5 | 24.67× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,141.5 | 479.5 | 25.32× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,269.0 | 480.5 | 25.53× faster |
| isclose | 3 elements | 13,202.0 | 507.6 | 26.01× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,771.5 | 501.5 | 27.46× faster |
| unique | 3 elements | 7,797.0 | 281.1 | 27.74× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,870.5 | 486.5 | 28.51× faster |
| std | 3 elements | 9,375.6 | 279.5 | 33.54× faster |
| allclose | 3 elements | 15,035.4 | 350.4 | 42.91× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,083.7 | 876.7 | 48.00× faster |
| unique: axis=0, return index | 8 × 2 | 31,990.0 | 643.8 | 49.69× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,915.9 | 919.7 | 55.36× faster |
| unique: axis=0, return counts | 8 × 2 | 38,975.1 | 661.4 | 58.93× faster |
| 3D vector cross product | pre-existing rows | 14,669.7 | 125.4 | 116.98× faster |
| cross | 3 elements | 14,807.2 | 125.9 | 117.61× faster |
| Array protocol: repr | 3 int64 elements | 19,894.4 | 101.6 | 195.81× faster |
| coplanar | 4 points | 19,803.2 | 69.9 | 283.31× faster |
| coplanar | 1,024 points | 1,085,390.7 | 1,697.6 | 639.37× faster |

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

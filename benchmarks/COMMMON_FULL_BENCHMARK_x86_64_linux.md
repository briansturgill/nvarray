# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 17:37 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1875/1997**
Median nvarray vs NumPy: **2.44× faster** · Average nvarray vs NumPy: **4.18× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 765.9 | 3,004.2 | 3.92× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 758.3 | 2,873.2 | 3.79× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 765.1 | 2,879.7 | 3.76× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 752.1 | 2,507.0 | 3.33× slower |
| trunc **NumPy wins** | 1,024 elements | 649.5 | 2,108.8 | 3.25× slower |
| ceil **NumPy wins** | 1,024 elements | 597.1 | 1,924.7 | 3.22× slower |
| around **NumPy wins** | 1,024 elements | 2,122.8 | 6,011.8 | 2.83× slower |
| floor **NumPy wins** | 1,024 elements | 596.6 | 1,654.8 | 2.77× slower |
| rint **NumPy wins** | 1,024 elements | 625.1 | 1,705.4 | 2.73× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,410.9 | 3,378.8 | 2.39× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,384.6 | 3,169.4 | 2.29× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,108.5 | 9,145.0 | 2.23× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,141.5 | 8,950.0 | 2.16× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,372.7 | 2,944.4 | 2.14× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,602.0 | 3,247.2 | 2.03× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,170.6 | 12,436.2 | 2.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,746.5 | 8,901.5 | 1.88× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,825.0 | 8,980.0 | 1.86× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,785.5 | 3,310.0 | 1.85× slower |
| true divide **NumPy wins** | 1,024 elements | 939.5 | 1,740.0 | 1.85× slower |
| divide **NumPy wins** | 1,024 elements | 939.8 | 1,740.0 | 1.85× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,818.1 | 12,542.8 | 1.60× slower |
| Array method: min **NumPy wins** | 1,024 elements | 701.5 | 1,090.6 | 1.55× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 633.2 | 968.1 | 1.53× slower |
| Array method: max **NumPy wins** | 1,024 elements | 713.6 | 1,085.7 | 1.52× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,248.5 | 6,441.5 | 1.52× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 769.1 | 1,162.2 | 1.51× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,250.0 | 6,384.0 | 1.50× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,705.6 | 4,017.3 | 1.48× slower |
| right shift **NumPy wins** | 1,024 elements | 793.9 | 1,173.3 | 1.48× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 686.6 | 976.3 | 1.42× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 831.3 | 1,180.4 | 1.42× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,046.2 | 2,889.3 | 1.41× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,197.0 | 1,680.5 | 1.40× slower |
| count nonzero **NumPy wins** | 1,024 elements | 790.7 | 1,103.8 | 1.40× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 668.5 | 928.7 | 1.39× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,041.2 | 5,600.7 | 1.39× slower |
| not equal **NumPy wins** | 1,024 elements | 547.8 | 751.1 | 1.37× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,740.0 | 6,468.0 | 1.36× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 829.2 | 1,123.5 | 1.35× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,074.0 | 2,788.5 | 1.34× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,847.0 | 6,515.5 | 1.34× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,079.6 | 4,071.1 | 1.32× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,586.3 | 2,086.8 | 1.32× slower |
| less **NumPy wins** | 1,024 elements | 529.6 | 696.0 | 1.31× slower |
| maximum **NumPy wins** | 1,024 elements | 645.7 | 842.7 | 1.31× slower |
| equal **NumPy wins** | 1,024 elements | 577.0 | 749.4 | 1.30× slower |
| round.decimals **NumPy wins** | 1,024 elements | 7,871.5 | 10,060.2 | 1.28× slower |
| greater **NumPy wins** | 1,024 elements | 545.2 | 696.3 | 1.28× slower |
| 3D vector component-wise multiplication **NumPy wins** | pre-existing rows | 399.7 | 506.0 | 1.27× slower |
| fmin.different **NumPy wins** | 1,024 elements | 688.8 | 870.5 | 1.26× slower |
| fmax **NumPy wins** | 1,024 elements | 742.6 | 936.4 | 1.26× slower |
| round **NumPy wins** | 1,024 elements | 1,307.7 | 1,642.2 | 1.26× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 4,275.0 | 5,357.0 | 1.25× slower |
| argmax **NumPy wins** | 1,024 elements | 1,126.8 | 1,411.3 | 1.25× slower |
| isnan **NumPy wins** | 1,024 elements | 560.7 | 700.5 | 1.25× slower |
| fmin **NumPy wins** | 1,024 elements | 745.7 | 917.0 | 1.23× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,153.0 | 14,890.3 | 1.23× slower |
| left shift **NumPy wins** | 1,024 elements | 662.5 | 804.6 | 1.21× slower |
| greater equal **NumPy wins** | 1,024 elements | 557.1 | 676.5 | 1.21× slower |
| logical or **NumPy wins** | 1,024 elements | 1,607.3 | 1,936.1 | 1.20× slower |
| vecdot **NumPy wins** | 1,024 elements | 766.8 | 913.5 | 1.19× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,509.6 | 1,787.1 | 1.18× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,642.9 | 1,942.3 | 1.18× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,150.2 | 1,358.0 | 1.18× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,202.4 | 1,415.8 | 1.18× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 823.1 | 964.9 | 1.17× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,645.0 | 15,986.2 | 1.17× slower |
| isfinite **NumPy wins** | 1,024 elements | 598.5 | 701.0 | 1.17× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,644.9 | 4,258.9 | 1.17× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,443.1 | 2,845.6 | 1.16× slower |
| less equal **NumPy wins** | 1,024 elements | 543.8 | 628.2 | 1.16× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,773.5 | 5,476.5 | 1.15× slower |
| isinf **NumPy wins** | 1,024 elements | 585.7 | 671.9 | 1.15× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,655.5 | 5,329.5 | 1.14× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,718.5 | 5,393.0 | 1.14× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,680.5 | 5,327.5 | 1.14× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 586.1 | 666.2 | 1.14× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 825.4 | 935.9 | 1.13× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 854.1 | 965.9 | 1.13× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 704.2 | 792.7 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,436.0 | 20,663.0 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,820.0 | 18,799.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,898.5 | 18,853.0 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,943.5 | 18,853.5 | 1.11× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,967.8 | 69,904.2 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,902.5 | 18,759.0 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,097.0 | 28,915.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,050.5 | 21,019.5 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,073.0 | 28,554.5 | 1.10× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 609.7 | 666.2 | 1.09× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,907.1 | 69,748.6 | 1.09× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, reversed | 4,893.5 | 5,330.5 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 26,927.5 | 29,244.5 | 1.09× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 612.3 | 659.9 | 1.08× slower |
| logical and **NumPy wins** | 1,024 elements | 1,608.0 | 1,732.1 | 1.08× slower |
| unique **NumPy wins** | 1,024 elements | 10,369.2 | 11,168.1 | 1.08× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,380.7 | 2,554.0 | 1.07× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,846.4 | 15,799.5 | 1.06× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 10,363.8 | 11,002.2 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,597.5 | 20,615.0 | 1.05× slower |
| logical not **NumPy wins** | 1,024 elements | 1,076.9 | 1,132.1 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,410.0 | 28,745.0 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,787.0 | 18,515.5 | 1.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,758.5 | 18,481.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.9 | 86.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.2 | 86.3 | 1.04× slower |
| remainder **NumPy wins** | 1,024 elements | 8,049.9 | 8,311.1 | 1.03× slower |
| argmin **NumPy wins** | 1,024 elements | 1,128.4 | 1,164.9 | 1.03× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 638.9 | 659.1 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,179.5 | 5,329.0 | 1.03× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,711.5 | 20,257.5 | 1.03× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 650.0 | 666.7 | 1.03× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,503.1 | 69,868.8 | 1.02× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,262.5 | 5,348.0 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 656.1 | 665.7 | 1.01× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 659.5 | 666.3 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 661.3 | 666.5 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,337.0 | 5,362.5 | 1.00× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,577.0 | 19,654.5 | 1.00× slower |
| asarray **NumPy wins** | 1,024 elements | 86.2 | 86.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.7 | 47.8 | 1.00× slower |
| Output reuse: left shift | 512 × 3, int64 | 1,102.9 | 1,102.6 | 1.00× faster |
| sqrt out | 512 elements | 787.9 | 787.2 | 1.00× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,152.6 | 2,150.4 | 1.00× faster |
| asarray | 3 elements | 87.4 | 87.2 | 1.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,028.7 | 20,921.3 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,795.0 | 40,477.5 | 1.01× faster |
| Output reuse: log | 512 × 3, float64 | 8,837.3 | 8,755.7 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,190.5 | 17,013.5 | 1.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,664.1 | 69,929.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,500.1 | 26,192.8 | 1.01× faster |
| mod | 3 elements | 482.0 | 475.2 | 1.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,153.5 | 17,849.5 | 1.02× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,897.8 | 8,748.7 | 1.02× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,812.0 | 1,779.5 | 1.02× faster |
| arcsinh | 1,024 elements | 17,037.3 | 16,731.6 | 1.02× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,585.5 | 1,557.0 | 1.02× faster |
| sinh | 1,024 elements | 13,894.8 | 13,644.5 | 1.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,426.5 | 5,322.0 | 1.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,193.0 | 17,840.5 | 1.02× faster |
| mod | 1,024 elements | 8,407.5 | 8,242.1 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,108.0 | 49,109.5 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,286.0 | 40,461.5 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 47.7 | 46.7 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,554.5 | 11,307.7 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,821.4 | 12,526.6 | 1.02× faster |
| log | 1,024 elements | 6,066.8 | 5,923.2 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,673.6 | 22,123.0 | 1.02× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 952.5 | 928.5 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,412.5 | 20,835.0 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,443.5 | 49,076.5 | 1.03× faster |
| power | 1,024 elements | 16,827.2 | 16,358.6 | 1.03× faster |
| pow | 1,024 elements | 16,820.7 | 16,326.4 | 1.03× faster |
| expm1 | 1,024 elements | 7,471.4 | 7,248.5 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,574.0 | 20,852.0 | 1.03× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,406.8 | 8,121.6 | 1.04× faster |
| integer operator.greater | 1,024 elements, int64 | 682.6 | 659.1 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,657.5 | 17,032.5 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 11,076.8 | 10,673.8 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,973.0 | 24,029.5 | 1.04× faster |
| sin | 1,024 elements | 6,822.1 | 6,561.1 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,450.7 | 8,123.5 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,452.0 | 8,120.9 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 25,369.6 | 24,374.0 | 1.04× faster |
| sin out | 512 elements | 4,042.5 | 3,882.8 | 1.04× faster |
| integer operator.greater equal | 1,024 elements, int64 | 686.9 | 659.4 | 1.04× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 888.0 | 852.0 | 1.04× faster |
| log1p | 1,024 elements | 8,370.2 | 8,030.8 | 1.04× faster |
| Output reuse: greater equal | 512 × 3, float64 | 802.3 | 769.4 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,271.0 | 24,223.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,693.5 | 26,497.5 | 1.05× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,109.0 | 1,061.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,731.1 | 59,993.6 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,762.5 | 20,812.5 | 1.05× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,229.6 | 8,826.1 | 1.05× faster |
| arctan | 1,024 elements | 6,206.4 | 5,932.4 | 1.05× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,058.5 | 1,011.7 | 1.05× faster |
| arctan2 | 1,024 elements | 16,696.7 | 15,956.4 | 1.05× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,614.1 | 9,181.2 | 1.05× faster |
| integer operator.less equal | 1,024 elements, int64 | 691.7 | 659.8 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,950.0 | 19,022.0 | 1.05× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,219.0 | 1,162.0 | 1.05× faster |
| tan | 1,024 elements | 8,099.3 | 7,716.9 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,883.5 | 17,006.5 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 218.8 | 208.0 | 1.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,293.5 | 5,029.0 | 1.05× faster |
| sign | 1,024 elements | 1,346.8 | 1,279.5 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,995.0 | 20,890.5 | 1.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,235.5 | 4,971.0 | 1.05× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,689.9 | 12,991.9 | 1.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,244.5 | 4,968.0 | 1.06× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 992.5 | 939.0 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,818.4 | 10,211.5 | 1.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,310.0 | 5,012.0 | 1.06× faster |
| floor divide | 1,024 elements | 9,080.1 | 8,569.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,533.0 | 17,470.5 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,016.0 | 16,972.0 | 1.06× faster |
| log10 | 1,024 elements | 9,362.4 | 8,812.8 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,244.0 | 19,990.0 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,060.0 | 17,923.5 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,043.0 | 17,888.0 | 1.06× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 918.5 | 862.0 | 1.07× faster |
| linalg.norm | 1,024 elements | 1,099.7 | 1,029.3 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,715.0 | 17,500.0 | 1.07× faster |
| Output reuse: log | 8 × 3, float64 | 501.3 | 468.2 | 1.07× faster |
| integer operator.multiply | 1,024 elements, int64 | 794.8 | 742.3 | 1.07× faster |
| minimum | 1,024 elements | 724.8 | 676.8 | 1.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,445.5 | 20,018.5 | 1.07× faster |
| in-place mod | 1,024 elements | 9,050.5 | 8,431.5 | 1.07× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 910.5 | 848.0 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,105.5 | 26,158.5 | 1.07× faster |
| arcsin | 1,024 elements | 6,231.6 | 5,780.3 | 1.08× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.9 | 724.1 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,891.7 | 12,873.2 | 1.08× faster |
| log2 | 1,024 elements | 7,461.7 | 6,910.8 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 288.0 | 266.4 | 1.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,578.5 | 3,296.0 | 1.09× faster |
| divide | 3 elements | 356.4 | 326.5 | 1.09× faster |
| Output reuse: sinh | 8 × 3, float64 | 700.7 | 640.9 | 1.09× faster |
| ptp | 1,024 elements | 2,365.4 | 2,163.5 | 1.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,593.0 | 3,283.3 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,015.5 | 19,204.0 | 1.09× faster |
| Array method: tolist | 3 elements | 124.8 | 113.7 | 1.10× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,229.6 | 1,115.9 | 1.10× faster |
| power | 3 elements | 412.3 | 372.4 | 1.11× faster |
| Output reuse: cos | 512 × 3, float64 | 10,693.9 | 9,658.1 | 1.11× faster |
| pow | 3 elements | 412.5 | 372.2 | 1.11× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,048.0 | 4,548.8 | 1.11× faster |
| normalize | 1,024 elements | 2,671.5 | 2,393.3 | 1.12× faster |
| bincount | 1,024 elements | 1,285.7 | 1,150.3 | 1.12× faster |
| Output reuse: expm1 | 8 × 3, float64 | 544.4 | 486.8 | 1.12× faster |
| arccos | 1,024 elements | 6,613.4 | 5,899.5 | 1.12× faster |
| cos | 1,024 elements | 7,630.4 | 6,797.5 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,553.5 | 19,191.0 | 1.12× faster |
| Output reuse: log1p | 8 × 3, float64 | 563.5 | 500.9 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 895.5 | 795.0 | 1.13× faster |
| Output reuse: log10 | 8 × 3, float64 | 592.0 | 520.9 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.7 | 122.5 | 1.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,300.0 | 7,263.5 | 1.14× faster |
| divmod | 1,024 elements | 9,985.8 | 8,736.7 | 1.14× faster |
| Output reuse: exp | 512 × 3, float64 | 8,653.3 | 7,568.8 | 1.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,994.5 | 14,861.5 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.8 | 119.6 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.9 | 119.6 | 1.14× faster |
| Output reuse: arctan | 8 × 3, float64 | 512.5 | 447.1 | 1.15× faster |
| Output reuse: signbit | 512 × 3, float64 | 601.3 | 524.2 | 1.15× faster |
| interp | 1,024 elements | 7,340.1 | 6,382.5 | 1.15× faster |
| integer operator.less | 1,024 elements, int64 | 759.3 | 659.5 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 122.9 | 1.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 398.0 | 344.8 | 1.15× faster |
| Output reuse: trunc | 8 × 3, float64 | 389.7 | 336.4 | 1.16× faster |
| Output reuse: log2 | 8 × 3, float64 | 532.4 | 458.9 | 1.16× faster |
| remainder | 3 elements | 392.5 | 338.1 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.5 | 153.7 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 141.1 | 121.4 | 1.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,730.0 | 1,479.5 | 1.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,170.5 | 3,563.0 | 1.17× faster |
| exp | 1,024 elements | 6,053.9 | 5,165.6 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,621.5 | 3,088.5 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,578.0 | 3,051.0 | 1.17× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,445.5 | 14,863.0 | 1.17× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,253.0 | 15,522.9 | 1.18× faster |
| Array method: transpose | 3 elements | 241.8 | 205.2 | 1.18× faster |
| minimum | 3 elements | 445.5 | 377.5 | 1.18× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,533.6 | 2,144.4 | 1.18× faster |
| Output reuse: exp | 8 × 3, float64 | 500.4 | 423.5 | 1.18× faster |
| Output reuse: arcsin | 8 × 3, float64 | 542.4 | 456.5 | 1.19× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,144.5 | 5,170.5 | 1.19× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,371.2 | 1,153.8 | 1.19× faster |
| frombuffer | 1,024 elements | 713.4 | 599.5 | 1.19× faster |
| Array method: astype | 1,024 elements | 904.3 | 758.6 | 1.19× faster |
| Array method: transpose | 1,024 elements | 242.2 | 202.7 | 1.19× faster |
| operator.divmod | 1,024 elements | 10,091.2 | 8,444.7 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,747.0 | 3,123.5 | 1.20× faster |
| integer divmod | 1,024 elements, int64 | 10,087.3 | 8,393.5 | 1.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,125.0 | 5,093.5 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,552.5 | 7,103.0 | 1.20× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,153.8 | 1,786.2 | 1.21× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,135.5 | 2,589.5 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.0 | 88.2 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,232.0 | 3,480.5 | 1.22× faster |
| frombuffer.writable | 1,024 elements | 271.4 | 223.1 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 939.5 | 772.0 | 1.22× faster |
| square | 3 elements | 376.2 | 307.1 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 385.2 | 312.7 | 1.23× faster |
| Output reuse: square | 512 × 3, float64 | 753.0 | 611.1 | 1.23× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,203.5 | 1,785.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,844.0 | 3,110.5 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,283.0 | 5,082.5 | 1.24× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,023.9 | 16,162.5 | 1.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,604.5 | 2,899.5 | 1.24× faster |
| multiply | 1,024 elements | 632.7 | 508.9 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,228.0 | 5,006.5 | 1.24× faster |
| trunc | 3 elements | 390.3 | 313.4 | 1.25× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,065.2 | 67,497.3 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 968.0 | 777.0 | 1.25× faster |
| Arguments: bincount weights | 512 elements | 1,012.3 | 812.1 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 962.0 | 768.5 | 1.25× faster |
| floor divide | 3 elements | 395.5 | 315.7 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,301.5 | 5,022.0 | 1.25× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 506.3 | 402.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,357.0 | 5,026.0 | 1.26× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,985.5 | 1,565.5 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,977.8 | 51,124.7 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,558.0 | 9,878.2 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,779.5 | 2,960.5 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,596.8 | 45,863.9 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,622.6 | 9,838.5 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,529.0 | 9,754.9 | 1.28× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,317.7 | 1,025.3 | 1.29× faster |
| random.randint | 1,024 elements | 11,417.5 | 8,868.9 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,733.5 | 2,896.5 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,057.5 | 817.5 | 1.29× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,597.6 | 13,589.1 | 1.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,986.1 | 2,298.1 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,863.0 | 2,200.5 | 1.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,829.5 | 2,165.0 | 1.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,744.5 | 2,845.0 | 1.32× faster |
| Output reuse: invert | 512 × 3, int64 | 720.8 | 546.9 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,902.5 | 2,945.0 | 1.33× faster |
| Arguments: astype dtype | 8 × 3, float64 | 354.1 | 266.4 | 1.33× faster |
| Array method: reshape | 1,024 elements | 206.6 | 155.3 | 1.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,975.5 | 2,984.0 | 1.33× faster |
| integer absolute | 1,024 elements, int64 | 596.6 | 444.2 | 1.34× faster |
| integer abs | 1,024 elements, int64 | 598.1 | 444.8 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.4 | 116.3 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,330.5 | 6,139.0 | 1.36× faster |
| amin | 1,024 elements | 1,407.7 | 1,036.3 | 1.36× faster |
| square | 1,024 elements | 630.0 | 463.7 | 1.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.9 | 277.6 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.5 | 115.4 | 1.36× faster |
| amax | 1,024 elements | 1,413.5 | 1,035.1 | 1.37× faster |
| signbit | 1,024 elements | 539.9 | 394.9 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,476.3 | 1,077.1 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,471.5 | 1,071.5 | 1.37× faster |
| Output reuse: floor divide | 8 × 3, float64 | 801.7 | 581.5 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,042.0 | 2,200.5 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,314.5 | 6,003.5 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,514.0 | 1,093.0 | 1.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,464.3 | 1,054.2 | 1.39× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,523.5 | 1,095.0 | 1.39× faster |
| squeeze | 1 × 3 | 281.2 | 201.8 | 1.39× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,965.5 | 2,843.5 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 733.8 | 525.9 | 1.40× faster |
| hypot | 1,024 elements | 9,111.4 | 6,525.6 | 1.40× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,362.0 | 972.5 | 1.40× faster |
| frombuffer | 3 elements | 690.6 | 492.7 | 1.40× faster |
| Array method: ravel | 1,024 elements | 137.7 | 98.2 | 1.40× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,390.5 | 991.5 | 1.40× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,332.5 | 950.0 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,103.5 | 2,922.5 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,506.5 | 15,278.5 | 1.41× faster |
| integer multiply | 1,024 elements, int64 | 754.9 | 535.0 | 1.41× faster |
| add | 1,024 elements | 726.9 | 514.6 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,962.0 | 6,341.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,394.0 | 15,126.0 | 1.41× faster |
| Array method: ravel | 3 elements | 137.7 | 97.3 | 1.42× faster |
| take | 1,024 elements | 2,194.1 | 1,549.7 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,624.0 | 1,147.0 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,997.5 | 14,815.5 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,331.0 | 3,052.5 | 1.42× faster |
| random.seed | seed value | 1,386.8 | 977.2 | 1.42× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 520.0 | 366.2 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,169.5 | 5,746.5 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,875.0 | 14,674.0 | 1.42× faster |
| interp.periodic | 1,024 elements | 38,412.8 | 26,988.1 | 1.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,934.0 | 6,260.5 | 1.43× faster |
| operator.floordiv | 1,024 elements | 8,304.5 | 5,813.6 | 1.43× faster |
| Array method: prod | 1,024 elements | 1,712.1 | 1,197.5 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,339.5 | 935.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,344.5 | 937.5 | 1.43× faster |
| subtract | 1,024 elements | 738.8 | 514.9 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 8,354.1 | 5,819.6 | 1.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,190.4 | 828.7 | 1.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 781.7 | 543.7 | 1.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 630.8 | 438.4 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,140.5 | 2,180.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,356.5 | 940.5 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,360.0 | 942.0 | 1.44× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,187.8 | 819.8 | 1.45× faster |
| Arguments: take clip | 8 × 3, float64 | 991.0 | 683.3 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,869.0 | 1,975.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,763.5 | 2,580.0 | 1.46× faster |
| float64 | scalar 3 | 132.0 | 90.4 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,755.5 | 3,255.5 | 1.46× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,599.0 | 2,463.5 | 1.46× faster |
| fromiter | 1,024 elements | 19,870.1 | 13,565.8 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,639.5 | 2,484.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,473.5 | 5,782.0 | 1.47× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,244.5 | 848.0 | 1.47× faster |
| float64 | scalar 1,024 | 132.5 | 90.2 | 1.47× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,625.5 | 2,463.6 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,792.0 | 2,576.0 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,376.5 | 934.0 | 1.47× faster |
| iterable | 3 elements | 124.3 | 84.3 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,569.0 | 3,092.5 | 1.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,320.2 | 17,136.1 | 1.48× faster |
| iterable | 1,024 elements | 124.8 | 84.3 | 1.48× faster |
| Output reuse: power | 8 × 3, float64 | 1,033.5 | 697.5 | 1.48× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,269.0 | 856.0 | 1.48× faster |
| Arguments: fromiter count | 512 Python integers | 10,360.5 | 6,980.7 | 1.48× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,494.9 | 17,171.8 | 1.48× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,590.5 | 1,070.0 | 1.49× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,592.5 | 1,070.5 | 1.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,724.0 | 2,502.5 | 1.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,815.5 | 2,559.5 | 1.49× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,012.9 | 17,427.0 | 1.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,691.0 | 2,472.5 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,457.0 | 975.5 | 1.49× faster |
| integer maximum | 1,024 elements, int64 | 753.3 | 504.1 | 1.49× faster |
| Output reuse: negative | 512 × 3, float64 | 668.1 | 447.0 | 1.49× faster |
| Array method: reshape | 3 elements | 206.7 | 138.2 | 1.50× faster |
| atleast 1d | 1,024 elements | 245.0 | 163.4 | 1.50× faster |
| concatenate | 1,024 elements | 980.5 | 652.3 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,593.0 | 3,054.0 | 1.50× faster |
| atleast 1d | 3 elements | 245.5 | 163.1 | 1.51× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,429.5 | 949.5 | 1.51× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,427.0 | 947.5 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,267.4 | 3,486.8 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,437.5 | 13,528.5 | 1.51× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.0 | 933.5 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,786.0 | 13,736.0 | 1.51× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,475.0 | 974.5 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,812.5 | 3,173.5 | 1.52× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 825.6 | 542.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,465.5 | 2,933.0 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,147.3 | 750.6 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,442.5 | 14,018.0 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,562.5 | 14,089.5 | 1.53× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,432.5 | 935.5 | 1.53× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,116.9 | 727.8 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,843.0 | 3,154.5 | 1.54× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,155.5 | 752.0 | 1.54× faster |
| clip | 1,024 elements | 2,282.6 | 1,478.6 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,406.0 | 11,256.5 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 465.2 | 299.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,465.0 | 2,874.5 | 1.55× faster |
| concatenate | 3 elements | 578.1 | 371.7 | 1.56× faster |
| integer true divide | 1,024 elements, int64 | 2,422.7 | 1,556.2 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 769.6 | 493.9 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.3 | 298.8 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 678.5 | 434.6 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,333.0 | 853.0 | 1.56× faster |
| Arguments: take wrap | 8 × 3, float64 | 996.3 | 637.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,025.0 | 1,931.0 | 1.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,215.0 | 2,051.0 | 1.57× faster |
| Output reuse: tan | 8 × 3, float64 | 543.3 | 346.4 | 1.57× faster |
| integer add | 1,024 elements, int64 | 680.2 | 433.5 | 1.57× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,226.5 | 781.5 | 1.57× faster |
| integer divide | 1,024 elements, int64 | 2,450.8 | 1,559.5 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,244.0 | 10,968.5 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,822.0 | 11,972.0 | 1.57× faster |
| nvarray | 3 elements | 169.6 | 107.7 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,166.5 | 12,149.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,963.0 | 11,379.5 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,403.0 | 12,286.5 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,707.0 | 4,238.0 | 1.58× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,172.0 | 740.5 | 1.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,846.0 | 3,059.0 | 1.58× faster |
| frombuffer.writable | 3 elements | 288.6 | 182.1 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,352.5 | 11,575.5 | 1.59× faster |
| Output reuse: cos | 8 × 3, float64 | 521.5 | 328.7 | 1.59× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,148.5 | 723.5 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,711.0 | 4,225.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,795.5 | 11,819.0 | 1.59× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,458.5 | 1,545.8 | 1.59× faster |
| Output reuse: sin | 8 × 3, float64 | 545.8 | 342.7 | 1.59× faster |
| flip | 3 elements | 412.5 | 258.1 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,142.5 | 714.0 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 715.0 | 445.9 | 1.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,085.2 | 676.5 | 1.60× faster |
| flip | 1,024 elements | 414.4 | 258.1 | 1.61× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,220.5 | 759.5 | 1.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 409.6 | 254.7 | 1.61× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,162.0 | 722.5 | 1.61× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.0 | 729.0 | 1.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 757.5 | 1.62× faster |
| array equal | 1,024 elements | 1,612.2 | 994.7 | 1.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,197.5 | 738.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.6 | 240.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,179.0 | 723.5 | 1.63× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.5 | 245.1 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.5 | 653.5 | 1.63× faster |
| zeros | 3 elements | 169.7 | 103.8 | 1.63× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,226.5 | 747.5 | 1.64× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,002.9 | 610.4 | 1.64× faster |
| Arguments: take clip | 512 × 3, float64 | 2,400.6 | 1,460.3 | 1.64× faster |
| in-place right shift | 1,024 elements | 1,343.0 | 816.0 | 1.65× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,013.6 | 613.6 | 1.65× faster |
| integer operator.add | 1,024 elements, int64 | 704.2 | 425.6 | 1.65× faster |
| Output reuse: add | 512 × 3, float64 | 1,028.7 | 620.8 | 1.66× faster |
| indices | 32 × 32 | 3,069.4 | 1,850.1 | 1.66× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,417.0 | 851.8 | 1.66× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,617.0 | 971.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 724.0 | 1.67× faster |
| empty | 3 elements | 167.8 | 100.6 | 1.67× faster |
| integer negative | 1,024 elements, int64 | 544.9 | 326.0 | 1.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 713.4 | 426.4 | 1.67× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,417.7 | 844.2 | 1.68× faster |
| var | 1,024 elements | 10,481.0 | 6,235.7 | 1.68× faster |
| where(condition): 1d | 8 elements | 377.7 | 224.4 | 1.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.5 | 717.5 | 1.69× faster |
| ndim | 3 elements | 180.8 | 106.8 | 1.69× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,314.5 | 776.0 | 1.69× faster |
| ndim | 1,024 elements | 181.0 | 106.7 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,109.0 | 4,773.5 | 1.70× faster |
| empty | 1,024 elements | 198.3 | 116.5 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,263.0 | 740.0 | 1.71× faster |
| Output reuse: arccos | 8 × 3, float64 | 553.1 | 324.0 | 1.71× faster |
| fromiter | 3 elements | 532.7 | 312.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,020.0 | 597.0 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,350.0 | 789.0 | 1.71× faster |
| Output reuse: ceil | 8 × 3, float64 | 385.3 | 224.5 | 1.72× faster |
| in-place power | 1,024 elements | 796.5 | 464.0 | 1.72× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,397.0 | 1,976.5 | 1.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,258.0 | 731.0 | 1.72× faster |
| copysign | 3 elements | 397.9 | 231.0 | 1.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,494.2 | 866.9 | 1.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,482.0 | 14,199.0 | 1.72× faster |
| array equiv | 1,024 elements | 1,906.7 | 1,102.6 | 1.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,127.5 | 4,697.5 | 1.73× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,423.5 | 822.0 | 1.73× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,285.5 | 742.0 | 1.73× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,087.0 | 626.4 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 415.0 | 239.0 | 1.74× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,236.1 | 1,286.7 | 1.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,763.0 | 2,163.0 | 1.74× faster |
| nvarray | 1,024 elements | 293.0 | 168.3 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,564.0 | 3,764.5 | 1.74× faster |
| var | 3 elements | 8,572.5 | 4,915.0 | 1.74× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,285.5 | 736.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,046.5 | 2,887.5 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,694.5 | 1,541.5 | 1.75× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,086.5 | 1,765.6 | 1.75× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 440.0 | 251.6 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.0 | 733.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,265.5 | 723.5 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,555.5 | 2,032.0 | 1.75× faster |
| in-place floor divide | 1,024 elements | 2,109.0 | 1,205.0 | 1.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,787.5 | 2,159.0 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,008.9 | 3,423.7 | 1.76× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,222.5 | 696.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,146.5 | 2,926.0 | 1.76× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,263.0 | 718.0 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,451.5 | 10,472.0 | 1.76× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,221.5 | 693.0 | 1.76× faster |
| array | 3 elements | 325.1 | 184.2 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,050.5 | 2,861.5 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,309.0 | 3,574.5 | 1.77× faster |
| diagonal | 32 × 32 | 629.2 | 356.3 | 1.77× faster |
| diagonal | 1 × 3 | 632.6 | 358.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,236.0 | 1,830.5 | 1.77× faster |
| zeros | 1,024 elements | 323.0 | 182.7 | 1.77× faster |
| integer operator.negative | 1,024 elements, int64 | 561.1 | 316.9 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,687.0 | 2,080.0 | 1.77× faster |
| abs | 1,024 elements | 593.0 | 334.5 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,863.6 | 1,050.7 | 1.77× faster |
| absolute | 1,024 elements | 593.3 | 334.4 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,041.0 | 586.5 | 1.77× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 417.5 | 235.0 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 2,891.1 | 1,627.3 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,256.0 | 706.5 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,451.5 | 14,310.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,121.0 | 629.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,034.0 | 2,821.5 | 1.78× faster |
| Output reuse: stack | 512 × 3, float64 | 7,209.1 | 4,034.9 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,041.0 | 12,875.5 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,099.5 | 14,008.5 | 1.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,159.0 | 2,879.0 | 1.79× faster |
| Arguments: tobytes order | 512 × 3, float64 | 919.1 | 512.1 | 1.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 852.8 | 475.1 | 1.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,047.0 | 2,810.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,048.5 | 10,602.5 | 1.80× faster |
| size | 3 elements | 217.2 | 120.8 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,657.5 | 2,033.5 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 434.2 | 241.3 | 1.80× faster |
| subtract | 3 elements | 371.6 | 206.5 | 1.80× faster |
| negative | 1,024 elements | 537.3 | 298.1 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 397.3 | 220.3 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,899.5 | 2,161.0 | 1.80× faster |
| fmin | 3 elements | 429.3 | 237.7 | 1.81× faster |
| add | 3 elements | 373.0 | 206.5 | 1.81× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,223.0 | 1,230.0 | 1.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,875.5 | 2,144.0 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 503.5 | 278.2 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,083.5 | 9,988.5 | 1.81× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 997.0 | 550.5 | 1.81× faster |
| fmax | 3 elements | 427.5 | 236.0 | 1.81× faster |
| multiply | 3 elements | 376.0 | 207.2 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,088.0 | 599.5 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,267.5 | 698.0 | 1.82× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 406.0 | 223.5 | 1.82× faster |
| 3D vector subtraction | pre-existing rows | 396.7 | 218.3 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 973.6 | 535.6 | 1.82× faster |
| fabs | 3 elements | 361.1 | 198.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,639.5 | 2,549.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,541.0 | 2,495.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,277.0 | 701.0 | 1.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,048.5 | 13,735.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,310.0 | 11,663.0 | 1.83× faster |
| atleast 2d | 1,024 elements | 467.4 | 255.8 | 1.83× faster |
| size | 1,024 elements | 219.1 | 119.8 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,074.0 | 2,227.5 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,141.0 | 9,913.5 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.5 | 573.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,078.5 | 2,224.5 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,289.5 | 703.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,485.0 | 2,442.0 | 1.84× faster |
| bincount | 3 elements | 349.7 | 190.4 | 1.84× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 415.5 | 226.0 | 1.84× faster |
| empty like | 3 elements | 284.8 | 154.9 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,356.5 | 12,155.5 | 1.84× faster |
| bitwise xor | 1,024 elements | 671.3 | 364.4 | 1.84× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 667.9 | 362.3 | 1.84× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 979.0 | 531.0 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.0 | 704.0 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 373.2 | 202.4 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,630.5 | 4,679.0 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,229.5 | 12,589.0 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 411.5 | 223.0 | 1.85× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,357.5 | 735.5 | 1.85× faster |
| Output reuse: divide | 8 × 3, float64 | 606.6 | 328.5 | 1.85× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,580.8 | 14,375.7 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,550.5 | 4,624.0 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.5 | 2,037.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,291.0 | 1,777.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,298.5 | 12,036.5 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,914.5 | 2,111.5 | 1.85× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,039.0 | 2,178.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,950.5 | 4,826.0 | 1.85× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,027.5 | 2,171.5 | 1.85× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,050.8 | 2,722.7 | 1.86× faster |
| column stack | 1,024 elements | 2,633.5 | 1,418.3 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,207.0 | 4,956.5 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,111.0 | 598.0 | 1.86× faster |
| bitwise and | 1,024 elements | 673.6 | 362.5 | 1.86× faster |
| atleast 2d | 3 elements | 476.4 | 256.0 | 1.86× faster |
| sinh | 3 elements | 398.4 | 214.0 | 1.86× faster |
| bitwise or | 1,024 elements | 675.2 | 362.5 | 1.86× faster |
| Array method: astype | 3 elements | 318.9 | 171.2 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,033.0 | 554.5 | 1.86× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 443.5 | 238.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,080.0 | 578.5 | 1.87× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 730.3 | 391.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,497.5 | 3,476.5 | 1.87× faster |
| Output reuse: floor | 8 × 3, float64 | 389.4 | 208.3 | 1.87× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 456.0 | 243.4 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,325.5 | 3,375.5 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,267.0 | 12,382.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,061.0 | 564.5 | 1.88× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 682.8 | 363.2 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,481.0 | 11,421.5 | 1.88× faster |
| bitwise invert | 1,024 elements | 565.6 | 299.9 | 1.89× faster |
| bitwise not | 1,024 elements | 565.0 | 299.4 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,056.0 | 559.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,214.0 | 2,229.5 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,444.0 | 2,350.0 | 1.89× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,428.7 | 755.3 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,863.5 | 1,510.5 | 1.90× faster |
| arcsinh | 3 elements | 407.5 | 214.7 | 1.90× faster |
| sin out | 8 elements | 426.2 | 224.3 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,561.0 | 2,397.5 | 1.90× faster |
| operator.xor | 1,024 elements | 680.9 | 357.7 | 1.90× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,418.7 | 745.2 | 1.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,630.0 | 2,956.5 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,939.5 | 2,591.5 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 286.3 | 150.2 | 1.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,063.5 | 557.5 | 1.91× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,133.0 | 593.0 | 1.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,066.5 | 558.0 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,216.0 | 12,144.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,837.0 | 1,482.0 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,094.5 | 2,137.0 | 1.92× faster |
| invert | 1,024 elements | 573.4 | 298.8 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,660.5 | 2,949.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,572.5 | 2,903.0 | 1.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,126.5 | 2,146.5 | 1.92× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,054.0 | 548.0 | 1.92× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,052.3 | 546.9 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,256.0 | 1,172.0 | 1.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,203.5 | 624.0 | 1.93× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.5 | 556.5 | 1.93× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,291.0 | 667.0 | 1.94× faster |
| Array method: flatten | 3 elements | 246.8 | 127.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,857.0 | 2,508.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,035.0 | 2,599.5 | 1.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 614.5 | 317.1 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,577.5 | 813.5 | 1.94× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,304.0 | 672.0 | 1.94× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.5 | 551.5 | 1.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,297.0 | 667.0 | 1.94× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 711.5 | 365.8 | 1.95× faster |
| fmin.different | 3 elements | 389.2 | 199.9 | 1.95× faster |
| frombuffer.offset | 1,024 elements | 589.0 | 302.3 | 1.95× faster |
| where(condition): 2d | 8 × 2 | 639.8 | 328.2 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,134.0 | 1,607.0 | 1.95× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.0 | 553.0 | 1.95× faster |
| Output reuse: sqrt | 8 × 3, float64 | 374.3 | 191.4 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,164.0 | 595.0 | 1.96× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,258.0 | 642.5 | 1.96× faster |
| Array method: copy | 3 elements | 247.2 | 126.1 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,170.0 | 1,616.5 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,543.0 | 2,824.0 | 1.96× faster |
| expm1 | 3 elements | 376.5 | 191.6 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,924.5 | 3,520.5 | 1.97× faster |
| array split | 1,024 elements | 5,492.6 | 2,791.7 | 1.97× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,865.0 | 1,455.5 | 1.97× faster |
| 3D vector addition | pre-existing rows | 399.6 | 202.9 | 1.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,326.5 | 673.0 | 1.97× faster |
| log1p | 3 elements | 386.7 | 195.9 | 1.97× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,003.5 | 1,521.5 | 1.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.0 | 548.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,501.0 | 2,279.0 | 1.97× faster |
| rint | 3 elements | 358.8 | 181.4 | 1.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,055.0 | 532.0 | 1.98× faster |
| logical xor | 3 elements | 383.2 | 193.2 | 1.98× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,075.0 | 1,550.0 | 1.98× faster |
| log10 | 3 elements | 386.1 | 194.1 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,828.0 | 10,973.0 | 1.99× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,162.0 | 584.0 | 1.99× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,373.4 | 2,700.2 | 1.99× faster |
| Output reuse: add | 8 × 3, float64 | 641.0 | 322.1 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,644.0 | 2,329.5 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 395.9 | 198.5 | 1.99× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,904.0 | 2,957.5 | 2.00× faster |
| arange | 1,024 elements | 662.1 | 331.5 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,398.5 | 1,699.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,895.0 | 2,947.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,137.5 | 568.5 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,370.0 | 684.5 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,015.5 | 2,503.5 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,099.5 | 2,545.0 | 2.00× faster |
| 2D vector addition | pre-existing rows | 399.4 | 199.3 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,979.0 | 2,482.0 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,958.5 | 2,470.5 | 2.01× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,766.0 | 1,378.0 | 2.01× faster |
| Output reuse: maximum | 8 × 3, float64 | 627.8 | 312.4 | 2.01× faster |
| true divide | 3 elements | 357.1 | 177.3 | 2.01× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,063.0 | 527.5 | 2.02× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,010.5 | 2,484.0 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 735.8 | 364.2 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,396.0 | 1,679.5 | 2.02× faster |
| degrees | 3 elements | 329.0 | 162.7 | 2.02× faster |
| rad2deg | 3 elements | 329.5 | 162.9 | 2.02× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,151.0 | 569.0 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,687.0 | 2,309.5 | 2.03× faster |
| logical or | 3 elements | 380.8 | 187.6 | 2.03× faster |
| log | 3 elements | 372.1 | 183.3 | 2.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,017.6 | 1,977.2 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,291.5 | 2,110.5 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,753.0 | 862.0 | 2.03× faster |
| arctan2 | 3 elements | 401.4 | 197.3 | 2.03× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,065.5 | 523.5 | 2.04× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.5 | 529.5 | 2.04× faster |
| log2 | 3 elements | 377.5 | 185.1 | 2.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,546.9 | 2,719.3 | 2.04× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,886.0 | 1,414.5 | 2.04× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,062.0 | 520.5 | 2.04× faster |
| arcsin | 3 elements | 374.7 | 183.5 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,922.0 | 2,896.5 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,303.0 | 636.5 | 2.05× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.5 | 1,807.5 | 2.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,593.5 | 3,709.0 | 2.05× faster |
| arctan | 3 elements | 375.9 | 183.6 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,447.0 | 2,172.0 | 2.05× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,433.5 | 2,652.5 | 2.05× faster |
| Output reuse: multiply | 8 × 3, float64 | 646.3 | 315.2 | 2.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,430.0 | 2,160.5 | 2.05× faster |
| Output reuse: sign | 8 × 3, float64 | 403.3 | 196.5 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,337.0 | 10,881.0 | 2.05× faster |
| empty like | 1,024 elements | 316.9 | 154.3 | 2.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,865.5 | 2,854.0 | 2.06× faster |
| radians | 3 elements | 329.5 | 160.3 | 2.06× faster |
| prod | 1,024 elements | 2,368.6 | 1,151.7 | 2.06× faster |
| deg2rad | 3 elements | 329.0 | 159.8 | 2.06× faster |
| cumprod | 1,024 elements | 5,221.5 | 2,533.8 | 2.06× faster |
| exp | 3 elements | 376.0 | 182.4 | 2.06× faster |
| arange | 3 elements | 354.7 | 171.6 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,359.5 | 2,106.0 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,574.0 | 760.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,667.0 | 10,460.5 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,446.5 | 1,663.5 | 2.07× faster |
| integer divmod | 3 elements, int64 | 934.2 | 450.7 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,922.0 | 927.0 | 2.07× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,205.0 | 581.0 | 2.07× faster |
| Output reuse: minimum | 8 × 3, float64 | 650.9 | 313.8 | 2.07× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,990.2 | 958.1 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,198.0 | 1,538.5 | 2.08× faster |
| integer operator.less | 3 elements, int64 | 433.9 | 208.7 | 2.08× faster |
| Arguments: interp period | 512 elements | 16,362.2 | 7,866.8 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,492.5 | 10,325.0 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,871.0 | 1,859.0 | 2.08× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,153.0 | 553.5 | 2.08× faster |
| isneginf | 1,024 elements | 1,725.3 | 828.2 | 2.08× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,238.5 | 594.5 | 2.08× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,450.5 | 2,613.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,507.0 | 2,161.0 | 2.09× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 709.5 | 339.5 | 2.09× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,158.5 | 554.0 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,284.0 | 614.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,514.0 | 2,158.5 | 2.09× faster |
| operator.divmod | 3 elements | 1,019.3 | 487.4 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,394.5 | 2,100.5 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,496.5 | 3,577.0 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.0 | 568.0 | 2.10× faster |
| split | 1,024 elements | 6,078.7 | 2,895.7 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,205.0 | 574.0 | 2.10× faster |
| nonzero | 1,024 elements | 2,920.4 | 1,389.7 | 2.10× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,004.5 | 953.5 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,336.0 | 1,583.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,962.0 | 931.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 521.0 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,626.0 | 1,720.5 | 2.11× faster |
| Output reuse: concatenate | 8 × 3, float64 | 802.4 | 380.6 | 2.11× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,357.9 | 1,117.5 | 2.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,060.5 | 502.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,465.0 | 2,105.5 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 384.8 | 180.9 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,190.0 | 559.0 | 2.13× faster |
| integer mod | 3 elements, int64 | 384.8 | 180.5 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,180.0 | 1,491.5 | 2.13× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,586.3 | 5,433.9 | 2.13× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.5 | 547.5 | 2.13× faster |
| integer remainder | 3 elements, int64 | 385.0 | 180.5 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,172.5 | 549.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,686.5 | 1,724.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,704.5 | 2,200.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,233.5 | 576.5 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,261.0 | 588.5 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,802.0 | 2,236.5 | 2.15× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,157.0 | 538.5 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,263.5 | 1,517.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,748.5 | 2,202.0 | 2.16× faster |
| signbit | 3 elements | 366.2 | 169.7 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 729.5 | 338.0 | 2.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,065.5 | 493.5 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,273.5 | 1,979.0 | 2.16× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,319.5 | 12,172.9 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,278.5 | 1,515.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,788.5 | 2,208.5 | 2.17× faster |
| copy | 3 elements | 430.6 | 198.5 | 2.17× faster |
| sqrt out | 8 elements | 368.6 | 169.9 | 2.17× faster |
| Output reuse: signbit | 8 × 3, float64 | 377.9 | 174.1 | 2.17× faster |
| Output reuse: isnan | 8 × 3, float64 | 391.6 | 180.3 | 2.17× faster |
| integer operator.invert | 1,024 elements, int64 | 633.5 | 291.5 | 2.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,142.7 | 1,445.3 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,468.0 | 5,731.5 | 2.18× faster |
| Output reuse: take | 512 × 3, float64 | 3,509.2 | 1,613.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,693.5 | 2,157.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,190.0 | 1,466.0 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 729.0 | 335.0 | 2.18× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,183.0 | 543.5 | 2.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 715.8 | 328.1 | 2.18× faster |
| copy | 1,024 elements | 632.3 | 289.7 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,674.0 | 2,140.5 | 2.18× faster |
| Output reuse: isfinite | 8 × 3, float64 | 392.1 | 179.4 | 2.19× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,249.0 | 571.0 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,194.5 | 546.0 | 2.19× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,255.5 | 573.5 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,830.5 | 1,749.5 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.0 | 494.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,710.5 | 1,692.5 | 2.19× faster |
| Output reuse: isinf | 8 × 3, float64 | 393.9 | 179.4 | 2.20× faster |
| unique: return counts | 512 elements | 11,977.8 | 5,452.6 | 2.20× faster |
| Output reuse: round | 8 × 3, float64 | 923.9 | 420.3 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.0 | 558.5 | 2.20× faster |
| bitwise xor | 3 elements | 364.1 | 165.4 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 839.0 | 381.0 | 2.20× faster |
| bitwise or | 3 elements | 364.3 | 165.2 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,247.5 | 1,472.5 | 2.21× faster |
| searchsorted | 1,024 elements | 13,586.5 | 6,159.4 | 2.21× faster |
| right shift | 3 elements | 367.0 | 166.2 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,803.0 | 816.5 | 2.21× faster |
| Array method: flatten | 1,024 elements | 424.9 | 192.2 | 2.21× faster |
| array split | 3 elements | 4,918.0 | 2,223.6 | 2.21× faster |
| integer less | 3 elements, int64 | 366.4 | 165.6 | 2.21× faster |
| bitwise and | 3 elements | 363.6 | 164.3 | 2.21× faster |
| integer not equal | 3 elements, int64 | 366.0 | 165.2 | 2.22× faster |
| integer equal | 3 elements, int64 | 366.2 | 165.1 | 2.22× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,420.5 | 5,599.4 | 2.22× faster |
| 3D vector component-wise division | pre-existing rows | 393.2 | 177.2 | 2.22× faster |
| where(condition): 1d | 512 elements | 1,450.4 | 652.3 | 2.22× faster |
| integer greater | 3 elements, int64 | 367.4 | 165.2 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,697.5 | 763.0 | 2.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,523.0 | 2,032.5 | 2.23× faster |
| left shift | 3 elements | 368.3 | 165.5 | 2.23× faster |
| Output reuse: right shift | 8 × 3, int64 | 736.7 | 330.8 | 2.23× faster |
| integer less equal | 3 elements, int64 | 365.7 | 164.2 | 2.23× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,644.0 | 1,187.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,899.0 | 1,750.0 | 2.23× faster |
| Output reuse: invert | 8 × 3, int64 | 376.4 | 168.8 | 2.23× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,700.5 | 1,211.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,719.0 | 8,366.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,971.5 | 8,024.0 | 2.24× faster |
| where | 1,024 elements | 1,716.0 | 765.8 | 2.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,271.0 | 567.0 | 2.24× faster |
| integer greater equal | 3 elements, int64 | 368.6 | 164.4 | 2.24× faster |
| squared distance | 1,024 elements | 1,602.3 | 713.7 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,214.0 | 540.5 | 2.25× faster |
| isnan | 3 elements | 376.4 | 167.4 | 2.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,766.0 | 1,228.0 | 2.25× faster |
| not equal | 3 elements | 375.7 | 166.7 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 376.5 | 2.26× faster |
| Output reuse: abs | 8 × 3, float64 | 387.6 | 171.6 | 2.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,169.4 | 1,403.1 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,729.0 | 8,283.5 | 2.26× faster |
| isinf | 3 elements | 379.3 | 167.7 | 2.26× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.0 | 492.5 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,389.0 | 613.5 | 2.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,680.0 | 1,624.5 | 2.27× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 818.6 | 361.2 | 2.27× faster |
| integer power | 3 elements, int64 | 369.7 | 163.0 | 2.27× faster |
| Array method: copy | 1,024 elements | 426.4 | 187.9 | 2.27× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,169.7 | 955.1 | 2.27× faster |
| Output reuse: positive | 8 × 3, float64 | 385.5 | 169.6 | 2.27× faster |
| isfinite | 3 elements | 377.7 | 166.0 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,240.5 | 545.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,839.0 | 7,837.0 | 2.28× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,919.7 | 1,720.2 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,927.5 | 2,161.5 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,245.5 | 545.5 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,918.5 | 2,153.5 | 2.28× faster |
| greater equal | 3 elements | 377.8 | 165.4 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,838.5 | 1,242.5 | 2.28× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,941.0 | 2,159.0 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 875.5 | 382.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,397.5 | 609.5 | 2.29× faster |
| 2D vector component-wise division | pre-existing rows | 385.6 | 168.1 | 2.29× faster |
| floor | 3 elements | 338.2 | 147.4 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,245.0 | 542.5 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,317.5 | 574.0 | 2.30× faster |
| copysign | 1,024 elements | 1,248.0 | 543.6 | 2.30× faster |
| equal | 3 elements | 379.8 | 165.4 | 2.30× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,878.5 | 1,688.0 | 2.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 544.0 | 2.30× faster |
| Output reuse: vecdot | 8 × 3, float64 | 883.4 | 384.4 | 2.30× faster |
| less | 3 elements | 378.3 | 164.6 | 2.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,951.5 | 1,716.0 | 2.30× faster |
| Output reuse: negative | 8 × 3, float64 | 390.2 | 169.4 | 2.30× faster |
| less equal | 3 elements | 377.6 | 163.8 | 2.31× faster |
| split | 3 elements | 5,352.6 | 2,320.0 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,449.5 | 627.5 | 2.31× faster |
| flatnonzero | 1,024 elements | 3,430.1 | 1,483.9 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,767.5 | 1,195.5 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,690.0 | 11,052.0 | 2.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,797.5 | 1,631.5 | 2.33× faster |
| linspace: dtype=int64 | 512 samples | 7,210.8 | 3,094.9 | 2.33× faster |
| tan | 3 elements | 341.3 | 146.4 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,634.5 | 10,548.0 | 2.34× faster |
| greater | 3 elements | 385.0 | 164.8 | 2.34× faster |
| Array protocol: pickle | 3 int64 elements | 4,177.4 | 1,784.8 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 836.5 | 357.0 | 2.34× faster |
| operator.floordiv | 3 elements | 412.6 | 176.0 | 2.34× faster |
| ceil | 3 elements | 338.5 | 144.3 | 2.35× faster |
| integer subtract | 3 elements, int64 | 363.0 | 154.7 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,220.5 | 520.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,801.5 | 2,044.5 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,141.0 | 11,127.0 | 2.35× faster |
| integer operator.remainder | 3 elements, int64 | 407.0 | 173.2 | 2.35× faster |
| integer add | 3 elements, int64 | 364.0 | 154.7 | 2.35× faster |
| Output reuse: fabs | 8 × 3, float64 | 398.0 | 168.8 | 2.36× faster |
| integer pow | 3 elements, int64 | 384.1 | 162.9 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,838.0 | 1,200.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 894.0 | 378.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,258.5 | 531.0 | 2.37× faster |
| integer multiply | 3 elements, int64 | 367.7 | 154.9 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,197.0 | 10,604.5 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,080.0 | 1,295.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,279.0 | 537.5 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,905.5 | 1,220.0 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,254.5 | 526.5 | 2.38× faster |
| cos | 3 elements | 342.0 | 143.3 | 2.39× faster |
| hypot | 3 elements | 400.9 | 167.7 | 2.39× faster |
| sin | 3 elements | 341.5 | 142.7 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 862.5 | 360.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 728.0 | 303.5 | 2.40× faster |
| integer power | 1,024 elements, int64 | 2,358.3 | 982.9 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,215.0 | 506.0 | 2.40× faster |
| transpose | 16 × 64 | 372.6 | 155.1 | 2.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,718.5 | 1,546.5 | 2.40× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 682.2 | 283.0 | 2.41× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,785.3 | 740.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 915.5 | 379.5 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 653.0 | 270.5 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,206.0 | 499.0 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,863.0 | 1,184.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 906.0 | 374.5 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,600.5 | 1,488.0 | 2.42× faster |
| shape | 3 elements | 203.1 | 83.9 | 2.42× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 557.1 | 229.8 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,483.0 | 1,848.0 | 2.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 649.0 | 267.5 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,240.0 | 511.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,032.5 | 1,249.0 | 2.43× faster |
| logical and | 3 elements | 379.2 | 156.0 | 2.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,410.3 | 989.9 | 2.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,319.5 | 1,774.0 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,207.5 | 2,138.0 | 2.44× faster |
| transpose | 1 × 3 | 374.0 | 153.4 | 2.44× faster |
| Array protocol: iter | 1,024 int64 elements | 29,509.4 | 12,085.5 | 2.44× faster |
| shape | 1,024 elements | 203.4 | 83.3 | 2.44× faster |
| integer operator.power | 3 elements, int64 | 386.2 | 158.1 | 2.44× faster |
| integer pow | 1,024 elements, int64 | 2,401.8 | 982.9 | 2.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,322.5 | 2,175.0 | 2.45× faster |
| unravel index | 3 elements | 772.4 | 315.1 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 807.5 | 328.9 | 2.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,378.5 | 561.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,291.5 | 525.5 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 657.5 | 267.5 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,217.5 | 1,309.0 | 2.46× faster |
| integer operator.power | 1,024 elements, int64 | 2,394.9 | 973.4 | 2.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,715.0 | 697.0 | 2.46× faster |
| arccos | 3 elements | 337.0 | 136.9 | 2.46× faster |
| nonzero | 3 elements | 516.8 | 209.9 | 2.46× faster |
| repeat | 1,024 elements | 2,831.4 | 1,149.8 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,986.5 | 1,212.5 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,188.0 | 3,324.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,378.0 | 2,183.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,354.5 | 1,358.0 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 653.5 | 264.5 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 374.3 | 151.4 | 2.47× faster |
| maximum | 3 elements | 394.9 | 159.7 | 2.47× faster |
| integer operator.equal | 3 elements, int64 | 394.4 | 159.3 | 2.48× faster |
| operator.right shift | 3 elements | 392.0 | 158.3 | 2.48× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 701.0 | 283.0 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,249.5 | 1,308.5 | 2.48× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,306.0 | 525.5 | 2.49× faster |
| integer operator.greater | 3 elements, int64 | 395.2 | 158.9 | 2.49× faster |
| integer operator.not equal | 3 elements, int64 | 394.7 | 158.6 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,117.0 | 3,260.5 | 2.49× faster |
| bitwise not | 3 elements | 329.7 | 132.3 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 660.5 | 265.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 890.0 | 357.0 | 2.49× faster |
| isscalar | 3 elements | 676.6 | 271.3 | 2.49× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,109.3 | 845.5 | 2.49× faster |
| isscalar | 1,024 elements | 678.2 | 271.8 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,320.0 | 529.0 | 2.50× faster |
| integer operator.greater equal | 3 elements, int64 | 396.1 | 158.7 | 2.50× faster |
| operator.xor | 3 elements | 394.7 | 158.0 | 2.50× faster |
| reshape | 1,024 elements | 624.0 | 249.5 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,262.5 | 504.5 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 744.5 | 297.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 906.0 | 362.0 | 2.50× faster |
| invert | 3 elements | 330.5 | 131.9 | 2.51× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,319.4 | 526.5 | 2.51× faster |
| matmul | 1,024 elements | 846.0 | 337.5 | 2.51× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,044.5 | 1,214.0 | 2.51× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 908.6 | 362.2 | 2.51× faster |
| bitwise invert | 3 elements | 329.9 | 131.4 | 2.51× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.5 | 560.0 | 2.52× faster |
| operator.left shift | 3 elements | 397.0 | 157.7 | 2.52× faster |
| integer operator.bitwise or | 3 elements, int64 | 399.1 | 158.4 | 2.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.5 | 536.0 | 2.52× faster |
| linspace: dtype=float64 | 512 samples | 5,704.6 | 2,263.0 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.0 | 535.0 | 2.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,740.0 | 1,879.0 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,526.0 | 1,794.0 | 2.52× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,375.5 | 545.0 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 756.0 | 299.5 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,228.0 | 9,588.0 | 2.53× faster |
| result type | 1,024 elements | 184.3 | 72.9 | 2.53× faster |
| result type | 3 elements | 185.1 | 73.1 | 2.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,375.0 | 543.0 | 2.53× faster |
| divmod | 3 elements | 963.1 | 380.1 | 2.53× faster |
| vstack | 1,024 elements | 2,334.7 | 920.8 | 2.54× faster |
| sign | 3 elements | 341.8 | 134.6 | 2.54× faster |
| random.rand | 3 elements | 507.9 | 199.9 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,348.0 | 530.5 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,564.0 | 9,658.5 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,388.5 | 545.5 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 832.5 | 327.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,772.0 | 2,659.5 | 2.55× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 829.5 | 325.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,848.5 | 2,680.0 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,376.0 | 9,132.5 | 2.56× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 568.1 | 221.5 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,330.5 | 518.5 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,379.0 | 537.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,349.0 | 525.0 | 2.57× faster |
| positive | 3 elements | 334.3 | 130.0 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 915.5 | 356.0 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 704.0 | 273.5 | 2.57× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,415.4 | 549.5 | 2.58× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,283.5 | 1,269.5 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,341.5 | 518.5 | 2.59× faster |
| integer minimum | 3 elements, int64 | 372.7 | 144.0 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,621.5 | 1,397.5 | 2.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,267.0 | 1,645.5 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,316.5 | 507.5 | 2.59× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 676.0 | 260.5 | 2.60× faster |
| integer abs | 3 elements, int64 | 331.0 | 127.5 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,028.5 | 5,018.0 | 2.60× faster |
| integer absolute | 3 elements, int64 | 331.9 | 127.5 | 2.60× faster |
| integer operator.bitwise and | 3 elements, int64 | 414.6 | 159.2 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,471.0 | 1,716.5 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,249.0 | 479.5 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,626.5 | 2,159.0 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,360.5 | 521.5 | 2.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,637.0 | 1,394.0 | 2.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,443.5 | 553.0 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,356.0 | 1,285.0 | 2.61× faster |
| integer maximum | 3 elements, int64 | 372.7 | 142.7 | 2.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,376.5 | 527.0 | 2.61× faster |
| interp.unordered | 3 elements | 820.1 | 313.7 | 2.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,355.0 | 517.0 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,409.0 | 537.5 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,691.5 | 2,933.0 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,695.0 | 2,928.5 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,777.5 | 9,031.0 | 2.63× faster |
| integer negative | 3 elements, int64 | 349.3 | 132.6 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,277.5 | 1,243.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,634.5 | 1,378.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,065.5 | 403.0 | 2.64× faster |
| logical not | 3 elements | 347.7 | 131.5 | 2.64× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,915.4 | 1,857.9 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,302.5 | 491.5 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,290.0 | 485.5 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,557.5 | 2,090.5 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,555.5 | 2,084.5 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,764.0 | 1,412.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,266.0 | 1,222.0 | 2.67× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,500.6 | 935.6 | 2.67× faster |
| integer operator.subtract | 3 elements, int64 | 393.1 | 147.0 | 2.67× faster |
| integer operator.add | 3 elements, int64 | 395.2 | 147.7 | 2.68× faster |
| dot | 1,024 elements | 634.0 | 236.8 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,312.0 | 489.5 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,615.0 | 2,094.5 | 2.68× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,185.9 | 4,535.1 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,626.5 | 2,087.5 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,295.0 | 1,591.5 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 405.5 | 150.2 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.0 | 1,395.5 | 2.70× faster |
| integer operator.multiply | 3 elements, int64 | 394.9 | 146.1 | 2.70× faster |
| count nonzero | 3 elements | 273.7 | 100.6 | 2.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,348.0 | 1,598.0 | 2.72× faster |
| integer positive | 3 elements, int64 | 354.5 | 130.2 | 2.72× faster |
| Output reuse: clip | 8 × 3, float64 | 1,796.4 | 659.2 | 2.73× faster |
| sqrt | 3 elements | 326.8 | 119.9 | 2.73× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,888.5 | 9,858.0 | 2.73× faster |
| diff | 1,024 elements | 2,307.5 | 844.7 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,834.0 | 1,402.0 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.5 | 2,138.0 | 2.74× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 839.0 | 306.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,303.0 | 1,567.5 | 2.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 708.5 | 258.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,774.5 | 1,372.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,279.5 | 463.0 | 2.76× faster |
| reshape | 3 elements | 647.1 | 233.8 | 2.77× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,440.0 | 1,602.0 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,329.0 | 479.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,367.0 | 491.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,432.0 | 514.0 | 2.79× faster |
| around | 3 elements | 1,346.5 | 483.0 | 2.79× faster |
| integer operator.invert | 3 elements, int64 | 349.8 | 125.4 | 2.79× faster |
| integer true divide | 3 elements, int64 | 826.7 | 296.1 | 2.79× faster |
| integer divide | 3 elements, int64 | 828.8 | 296.3 | 2.80× faster |
| interp | 3 elements | 852.5 | 304.6 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,386.5 | 1,209.5 | 2.80× faster |
| fliplr | 3 elements | 348.7 | 124.4 | 2.80× faster |
| Arguments: index range | 512 × 3, float64 | 26,772.1 | 9,550.9 | 2.80× faster |
| inner | 1,024 elements | 809.1 | 288.5 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,445.5 | 1,228.0 | 2.81× faster |
| distance | 1,024 elements | 2,138.3 | 761.9 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,639.5 | 1,296.0 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 343.5 | 122.2 | 2.81× faster |
| fliplr | 1,024 elements | 351.4 | 125.0 | 2.81× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,180.8 | 419.3 | 2.82× faster |
| Array method: all | 1,024 elements | 3,222.5 | 1,143.0 | 2.82× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,355.5 | 480.5 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,837.5 | 1,360.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,630.5 | 1,286.0 | 2.82× faster |
| integer operator.positive | 3 elements, int64 | 348.7 | 123.5 | 2.82× faster |
| sort | 3 elements, non-monotonic | 785.1 | 277.9 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,341.0 | 474.5 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,227.5 | 1,495.5 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,405.5 | 497.0 | 2.83× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,425.0 | 5,448.5 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,380.0 | 486.5 | 2.84× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,326.5 | 1,172.5 | 2.84× faster |
| absolute | 3 elements | 342.3 | 120.3 | 2.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,080.0 | 4,592.5 | 2.85× faster |
| in-place mod | 3 elements | 920.5 | 323.0 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 343.7 | 120.6 | 2.85× faster |
| abs | 3 elements | 343.0 | 120.3 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,292.0 | 452.5 | 2.86× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,704.5 | 5,139.5 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,448.0 | 1,554.0 | 2.86× faster |
| vstack | 3 elements | 1,776.9 | 619.8 | 2.87× faster |
| negative | 3 elements | 344.1 | 120.0 | 2.87× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,282.6 | 3,236.2 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,248.0 | 2,178.0 | 2.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,414.5 | 493.0 | 2.87× faster |
| 3D vector unary plus | pre-existing rows | 355.2 | 123.7 | 2.87× faster |
| diag | 3 elements | 1,029.3 | 357.7 | 2.88× faster |
| 2D vector unary plus | pre-existing rows | 355.1 | 123.3 | 2.88× faster |
| integer operator.absolute | 3 elements, int64 | 350.9 | 121.8 | 2.88× faster |
| in-place bitwise and | 1,024 elements | 1,184.0 | 410.0 | 2.89× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,956.3 | 677.3 | 2.89× faster |
| Arguments: unique equal nan | 512 elements | 10,610.5 | 3,661.3 | 2.90× faster |
| linspace: dtype=bool | 512 samples | 6,454.1 | 2,224.5 | 2.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,538.5 | 2,252.5 | 2.90× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,485.0 | 511.0 | 2.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,661.0 | 1,256.0 | 2.91× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,061.6 | 363.8 | 2.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,878.5 | 1,328.0 | 2.92× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,851.2 | 633.6 | 2.92× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,816.3 | 620.4 | 2.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,872.5 | 1,662.0 | 2.93× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,168.9 | 739.7 | 2.93× faster |
| broadcast arrays | 3 elements | 1,063.5 | 362.1 | 2.94× faster |
| integer operator.true divide | 3 elements, int64 | 834.4 | 283.9 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,827.0 | 1,301.5 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,942.0 | 1,678.5 | 2.94× faster |
| column stack | 3 elements | 1,663.7 | 564.5 | 2.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,906.5 | 1,324.5 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,393.0 | 1,486.0 | 2.96× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,760.5 | 1,270.0 | 2.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,847.5 | 2,649.0 | 2.96× faster |
| where(condition): 2d | 512 × 2 | 5,443.1 | 1,825.4 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,324.5 | 444.0 | 2.98× faster |
| Output reuse: radians | 512 × 3, float64 | 2,400.8 | 804.2 | 2.99× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,024.1 | 1,011.7 | 2.99× faster |
| broadcast arrays | 1,024 elements | 1,072.6 | 358.8 | 2.99× faster |
| integer operator.negative | 3 elements, int64 | 375.5 | 125.4 | 2.99× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,167.9 | 723.6 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,319.0 | 440.0 | 3.00× faster |
| integer positive | 1,024 elements, int64 | 574.1 | 191.3 | 3.00× faster |
| flatnonzero | 3 elements | 896.9 | 298.4 | 3.01× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,188.2 | 728.0 | 3.01× faster |
| isposinf | 1,024 elements | 2,182.6 | 724.0 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,362.0 | 451.5 | 3.02× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,848.0 | 1,273.0 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,390.5 | 460.0 | 3.02× faster |
| operator.matmul | 1,024 elements | 911.3 | 301.2 | 3.03× faster |
| diag | 32 elements | 1,369.1 | 452.4 | 3.03× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,980.0 | 9,542.0 | 3.04× faster |
| array equiv | 3 elements | 1,504.7 | 494.4 | 3.04× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,350.0 | 5,043.5 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,818.5 | 1,254.0 | 3.05× faster |
| frombuffer.offset | 3 elements | 648.2 | 212.4 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,016.5 | 1,316.0 | 3.05× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 649.0 | 212.4 | 3.06× faster |
| bool | scalar 3 | 255.7 | 83.6 | 3.06× faster |
| all | 1,024 elements | 1,942.5 | 634.3 | 3.06× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,498.8 | 1,791.4 | 3.07× faster |
| Output reuse: argmax | 8 × 3, float64 | 891.9 | 290.5 | 3.07× faster |
| 3D vector negation | pre-existing rows | 365.7 | 118.9 | 3.08× faster |
| bool | scalar 1,024 | 255.8 | 83.1 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,214.5 | 1,368.5 | 3.08× faster |
| Output reuse: fmax | 8 × 3, float64 | 652.9 | 211.9 | 3.08× faster |
| Output reuse: fmin | 8 × 3, float64 | 653.6 | 212.1 | 3.08× faster |
| Output reuse: stack | 8 × 3, float64 | 2,204.0 | 714.5 | 3.08× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,324.0 | 429.0 | 3.09× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 655.1 | 212.1 | 3.09× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,766.0 | 4,774.0 | 3.09× faster |
| squared length | 1,024 elements | 727.4 | 234.2 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,546.5 | 3,713.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,060.5 | 1,301.0 | 3.12× faster |
| in-place floor divide | 3 elements | 965.5 | 308.0 | 3.13× faster |
| eye | 2 × 2 | 1,036.1 | 330.3 | 3.14× faster |
| Arguments: searchsorted right | 512 elements | 940.6 | 299.8 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,419.0 | 452.0 | 3.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,296.5 | 411.5 | 3.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,369.0 | 434.5 | 3.15× faster |
| linspace: retstep=True | 512 samples | 5,419.3 | 1,718.4 | 3.15× faster |
| integer operator.positive | 1,024 elements, int64 | 599.2 | 189.8 | 3.16× faster |
| array equal | 3 elements | 1,260.9 | 399.0 | 3.16× faster |
| moveaxis | 1 × 3 | 2,086.1 | 659.8 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,251.5 | 3,549.5 | 3.17× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 365.0 | 115.1 | 3.17× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,505.0 | 474.0 | 3.18× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,259.8 | 2,284.9 | 3.18× faster |
| moveaxis | 16 × 64 | 2,099.1 | 660.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,889.0 | 1,537.0 | 3.18× faster |
| integer operator.less equal | 3 elements, int64 | 601.0 | 188.9 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,364.5 | 3,880.0 | 3.19× faster |
| Output reuse: copysign | 8 × 3, float64 | 606.9 | 189.8 | 3.20× faster |
| Array method: prod | 3 elements | 657.5 | 205.5 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,695.0 | 3,655.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,539.5 | 1,418.5 | 3.20× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,543.8 | 482.3 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,440.5 | 3,564.5 | 3.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,954.5 | 1,232.0 | 3.21× faster |
| stack | 1,024 elements | 2,566.6 | 799.4 | 3.21× faster |
| Output reuse: not equal | 8 × 3, float64 | 616.5 | 191.9 | 3.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,301.5 | 1,337.5 | 3.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,541.6 | 479.3 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,786.5 | 3,349.0 | 3.22× faster |
| Array protocol: contains | 1,024 int64 elements | 1,766.4 | 548.4 | 3.22× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,345.0 | 1,346.0 | 3.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,332.5 | 412.5 | 3.23× faster |
| radians | 1,024 elements | 1,734.0 | 536.5 | 3.23× faster |
| deg2rad | 1,024 elements | 1,732.4 | 535.8 | 3.23× faster |
| Output reuse: less equal | 8 × 3, float64 | 614.1 | 189.8 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,551.0 | 1,406.5 | 3.24× faster |
| 2D vector negation | pre-existing rows | 365.9 | 113.0 | 3.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,762.0 | 1,470.5 | 3.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,515.5 | 1,394.0 | 3.24× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,929.1 | 595.0 | 3.24× faster |
| Array method: min | 3 elements | 537.0 | 165.4 | 3.25× faster |
| full | 1,024 elements | 970.7 | 298.9 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,242.5 | 3,767.5 | 3.25× faster |
| full like | 1,024 elements | 1,115.0 | 343.1 | 3.25× faster |
| cumsum | 1,024 elements | 3,804.5 | 1,169.0 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,321.0 | 3.26× faster |
| trace | 32 × 32 | 1,007.8 | 309.3 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,044.5 | 3,385.5 | 3.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,905.1 | 583.3 | 3.27× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,883.7 | 576.2 | 3.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,561.5 | 1,394.5 | 3.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,892.2 | 882.5 | 3.28× faster |
| Array method: max | 3 elements | 537.0 | 163.5 | 3.28× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,119.0 | 339.0 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,637.0 | 1,404.5 | 3.30× faster |
| Array method: sum | 1,024 elements | 761.8 | 230.5 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,572.5 | 1,383.5 | 3.31× faster |
| Output reuse: argmin | 8 × 3, float64 | 881.3 | 266.4 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,340.5 | 403.5 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,953.5 | 3,287.0 | 3.33× faster |
| nanmax | 1,024 elements, finite/NaN | 2,872.8 | 860.3 | 3.34× faster |
| Output reuse: greater equal | 8 × 3, float64 | 618.4 | 185.1 | 3.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,432.5 | 1,323.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,414.0 | 1,310.5 | 3.37× faster |
| diff | 3 elements | 1,766.0 | 524.3 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,442.5 | 3,693.5 | 3.37× faster |
| eye | 32 × 32 | 1,440.1 | 427.2 | 3.37× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,965.8 | 878.8 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,896.5 | 3,524.0 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,666.0 | 3,751.0 | 3.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,789.5 | 1,416.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,399.0 | 1,298.5 | 3.39× faster |
| in-place bitwise xor | 1,024 elements | 1,168.5 | 344.5 | 3.39× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,231.5 | 363.0 | 3.39× faster |
| Output reuse: less | 8 × 3, float64 | 640.0 | 188.4 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,903.0 | 3,209.5 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,344.5 | 395.5 | 3.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,089.5 | 908.7 | 3.40× faster |
| Output reuse: positive | 512 × 3, float64 | 1,036.3 | 304.5 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,459.0 | 1,310.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,333.0 | 391.5 | 3.40× faster |
| Output reuse: equal | 8 × 3, float64 | 645.7 | 189.6 | 3.41× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,610.0 | 3,409.0 | 3.41× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 1,835.0 | 3.41× faster |
| hstack | 1,024 elements | 1,902.2 | 558.3 | 3.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,980.5 | 3,515.0 | 3.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,721.5 | 1,384.5 | 3.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,521.3 | 1,031.7 | 3.41× faster |
| take | 3 elements | 844.1 | 247.2 | 3.41× faster |
| trace | 1 × 3 | 999.0 | 292.4 | 3.42× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,483.1 | 2,768.7 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,402.5 | 3,325.0 | 3.43× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,443.5 | 420.0 | 3.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,601.5 | 1,045.4 | 3.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,168.5 | 1,209.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,169.0 | 3,525.5 | 3.45× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,202.0 | 347.0 | 3.46× faster |
| in-place bitwise or | 1,024 elements | 1,145.5 | 329.0 | 3.48× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,578.0 | 1,601.5 | 3.48× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,213.5 | 1,782.0 | 3.49× faster |
| nanmin | 1,024 elements, finite/NaN | 2,801.5 | 803.1 | 3.49× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 846.0 | 242.5 | 3.49× faster |
| ix  | 1,024 elements | 1,874.7 | 534.9 | 3.50× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,518.8 | 718.6 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,472.0 | 3,842.5 | 3.51× faster |
| in-place power | 3 elements | 480.5 | 137.0 | 3.51× faster |
| cross | 1,024 × 3 | 22,445.2 | 6,394.3 | 3.51× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,195.2 | 909.8 | 3.51× faster |
| Arguments: index range | 8 × 3, float64 | 2,155.9 | 612.8 | 3.52× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,035.0 | 578.0 | 3.52× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,196.0 | 1,758.0 | 3.52× faster |
| outer | 1,024 elements | 12,194.6 | 3,458.9 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,855.0 | 1,091.5 | 3.53× faster |
| Output reuse: greater | 8 × 3, float64 | 661.8 | 187.3 | 3.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,627.5 | 1,591.0 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,667.0 | 3,858.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,179.0 | 3,153.0 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,329.5 | 3,759.5 | 3.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,464.5 | 1,259.0 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,776.5 | 3,037.0 | 3.55× faster |
| expand dims | 3 elements | 1,275.8 | 359.4 | 3.55× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,331.0 | 374.5 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,943.0 | 1,388.5 | 3.56× faster |
| rollaxis | 1 × 3 | 632.1 | 177.3 | 3.57× faster |
| intp | scalar 3 | 289.9 | 81.3 | 3.57× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,398.3 | 672.4 | 3.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,176.0 | 329.0 | 3.57× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,559.3 | 994.7 | 3.58× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,469.0 | 410.0 | 3.58× faster |
| intp | scalar 1,024 | 290.1 | 80.9 | 3.59× faster |
| Array method: any | 3 elements | 1,145.7 | 319.5 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 841.3 | 234.6 | 3.59× faster |
| int64 | scalar 1,024 | 290.4 | 80.9 | 3.59× faster |
| ix  | 3 elements | 1,866.2 | 518.9 | 3.60× faster |
| Output reuse: vecdot | 512 × 3, float64 | 8,869.5 | 2,464.5 | 3.60× faster |
| Output reuse: sum | 512 × 3, float64 | 8,810.5 | 2,442.1 | 3.61× faster |
| rollaxis | 16 × 64 | 634.1 | 175.7 | 3.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,055.0 | 7,217.4 | 3.61× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,771.5 | 1,319.0 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,901.5 | 1,078.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,797.0 | 1,047.5 | 3.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,404.0 | 1,211.0 | 3.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,329.0 | 1,189.0 | 3.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,578.5 | 1,532.0 | 3.64× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,813.0 | 1,044.5 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,597.0 | 1,259.0 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,523.5 | 3,693.5 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,995.0 | 1,363.0 | 3.66× faster |
| 2D vector addition | indexed row, tuple as left operand | 818.3 | 223.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 812.2 | 221.2 | 3.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 823.5 | 222.9 | 3.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,553.0 | 1,497.0 | 3.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,864.5 | 3,455.5 | 3.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,621.3 | 972.5 | 3.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,687.5 | 1,526.0 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 838.3 | 224.0 | 3.74× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,171.5 | 580.0 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 839.2 | 224.1 | 3.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,005.0 | 3,460.0 | 3.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,957.5 | 3,443.5 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 817.6 | 216.6 | 3.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,864.5 | 1,553.5 | 3.78× faster |
| argwhere | 1,024 elements | 5,217.3 | 1,378.9 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,175.5 | 310.5 | 3.79× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,229.0 | 588.5 | 3.79× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,015.0 | 531.0 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 846.6 | 222.6 | 3.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,698.3 | 3,332.4 | 3.81× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,446.5 | 641.5 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,900.0 | 2,857.5 | 3.81× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,449.5 | 642.0 | 3.82× faster |
| Array protocol: iter | 3 int64 elements | 585.5 | 153.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,617.5 | 1,467.0 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,086.5 | 3,415.5 | 3.83× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 845.7 | 220.6 | 3.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,487.5 | 648.5 | 3.84× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,708.5 | 1,747.0 | 3.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,980.0 | 1,295.5 | 3.84× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,431.0 | 632.0 | 3.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,425.5 | 630.5 | 3.85× faster |
| degrees | 1,024 elements | 1,729.7 | 449.4 | 3.85× faster |
| round.decimals | 3 elements | 6,172.8 | 1,602.6 | 3.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,429.5 | 630.5 | 3.85× faster |
| Arguments: searchsorted right | 8 elements | 927.7 | 240.7 | 3.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,429.5 | 630.0 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,321.5 | 342.5 | 3.86× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,371.0 | 1,389.5 | 3.87× faster |
| linspace: endpoint=False | 512 samples | 4,868.7 | 1,258.8 | 3.87× faster |
| 3D vector addition | indexed row, tuple as left operand | 872.1 | 224.8 | 3.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,405.5 | 620.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,390.5 | 613.5 | 3.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,318.5 | 1,364.0 | 3.90× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,077.7 | 532.1 | 3.90× faster |
| rad2deg | 1,024 elements | 1,733.6 | 443.4 | 3.91× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,105.5 | 538.5 | 3.91× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,379.5 | 608.5 | 3.91× faster |
| expand dims | 1,024 elements | 1,275.1 | 325.8 | 3.91× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,239.0 | 572.0 | 3.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,357.5 | 1,367.0 | 3.92× faster |
| int64 | scalar 3 | 319.5 | 81.3 | 3.93× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,564.5 | 398.0 | 3.93× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 858.7 | 218.3 | 3.93× faster |
| stack | 3 elements | 1,900.6 | 482.9 | 3.94× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,421.0 | 613.0 | 3.95× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,321.0 | 587.5 | 3.95× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,215.7 | 307.0 | 3.96× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,428.0 | 613.0 | 3.96× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,614.7 | 407.4 | 3.96× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,273.5 | 573.0 | 3.97× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,467.0 | 621.5 | 3.97× faster |
| full like | 3 elements | 845.0 | 212.7 | 3.97× faster |
| identity | 2 × 2 | 1,414.2 | 355.7 | 3.98× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,205.0 | 302.9 | 3.98× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,427.5 | 610.0 | 3.98× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,621.7 | 407.2 | 3.98× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,309.5 | 579.5 | 3.99× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,313.5 | 580.5 | 3.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,386.5 | 598.5 | 3.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,292.5 | 574.5 | 3.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,027.0 | 1,256.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,480.5 | 619.5 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,365.5 | 590.0 | 4.01× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,228.3 | 306.3 | 4.01× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,476.5 | 617.0 | 4.01× faster |
| full | 3 elements | 676.7 | 168.2 | 4.02× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,450.5 | 608.5 | 4.03× faster |
| ravel multi index | 3 elements | 1,052.3 | 261.3 | 4.03× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,309.0 | 572.5 | 4.03× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,415.0 | 598.0 | 4.04× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,270.0 | 562.0 | 4.04× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,421.5 | 599.5 | 4.04× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,335.0 | 577.5 | 4.04× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,287.0 | 565.5 | 4.04× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,292.0 | 566.5 | 4.05× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,218.5 | 300.5 | 4.05× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,246.5 | 554.0 | 4.06× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,123.0 | 523.5 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 684.1 | 168.6 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,165.5 | 533.5 | 4.06× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,429.0 | 598.0 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,276.0 | 560.0 | 4.06× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,477.0 | 608.0 | 4.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,453.0 | 602.0 | 4.07× faster |
| broadcast shapes | 1,024 elements | 1,112.5 | 273.0 | 4.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,447.5 | 598.5 | 4.09× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,402.5 | 586.5 | 4.10× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,573.0 | 626.0 | 4.11× faster |
| unique: return index | 512 elements | 14,476.2 | 3,521.4 | 4.11× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,596.5 | 631.5 | 4.11× faster |
| 3D vector addition | existing row, tuple as left operand | 723.5 | 175.9 | 4.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,365.5 | 575.0 | 4.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,448.0 | 594.5 | 4.12× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,822.6 | 441.6 | 4.13× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 912.5 | 220.4 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,306.0 | 556.0 | 4.15× faster |
| broadcast shapes | 3 elements | 1,132.8 | 272.9 | 4.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,453.0 | 590.0 | 4.16× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,317.5 | 316.5 | 4.16× faster |
| identity | 32 × 32 | 1,867.0 | 447.8 | 4.17× faster |
| Output reuse: var | 512 × 3, float64 | 28,057.2 | 6,728.3 | 4.17× faster |
| meshgrid | two 32-element vectors | 11,066.4 | 2,651.3 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,306.5 | 552.5 | 4.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,287.0 | 547.5 | 4.18× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,837.8 | 439.7 | 4.18× faster |
| positive | 1,024 elements | 806.1 | 192.8 | 4.18× faster |
| Output reuse: std | 512 × 3, float64 | 29,108.2 | 6,943.2 | 4.19× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,158.5 | 512.5 | 4.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,225.5 | 528.0 | 4.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,527.0 | 1,071.0 | 4.23× faster |
| ones | 1,024 elements | 1,088.7 | 257.4 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,577.5 | 1,316.0 | 4.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,925.7 | 688.2 | 4.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,969.0 | 1,404.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,275.5 | 534.5 | 4.26× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,327.0 | 546.5 | 4.26× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,280.5 | 535.5 | 4.26× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,322.0 | 545.0 | 4.26× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,158.0 | 506.5 | 4.26× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,507.5 | 588.5 | 4.26× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 946.9 | 222.2 | 4.26× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,358.0 | 553.0 | 4.26× faster |
| vecdot | 3 elements | 664.8 | 155.8 | 4.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,488.5 | 1,051.5 | 4.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,636.5 | 1,319.5 | 4.27× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,415.5 | 563.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,248.5 | 524.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,446.0 | 570.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,118.0 | 493.5 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,513.0 | 1,284.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,478.5 | 575.5 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,335.0 | 541.5 | 4.31× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,904.1 | 1,133.7 | 4.33× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,480.7 | 2,189.6 | 4.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,690.6 | 6,618.1 | 4.34× faster |
| Arguments: var correction | 512 × 3, float64 | 28,199.1 | 6,504.7 | 4.34× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,091.7 | 6,705.6 | 4.34× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,314.0 | 1,453.5 | 4.34× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,329.5 | 536.0 | 4.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,475.5 | 569.5 | 4.35× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,330.5 | 536.0 | 4.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,166.0 | 6,474.2 | 4.35× faster |
| repeat | 3 elements | 848.5 | 194.7 | 4.36× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,454.9 | 1,709.9 | 4.36× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,217.5 | 279.0 | 4.36× faster |
| Arguments: std correction | 512 × 3, float64 | 29,389.6 | 6,728.8 | 4.37× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,463.5 | 563.5 | 4.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,456.0 | 1,247.5 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,294.5 | 524.5 | 4.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,267.7 | 745.1 | 4.39× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,347.6 | 762.6 | 4.39× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,774.8 | 6,778.0 | 4.39× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,460.7 | 559.9 | 4.39× faster |
| linalg.det | 32 × 32 | 9,494.4 | 2,160.3 | 4.39× faster |
| Array method: any | 1,024 elements | 1,438.6 | 327.3 | 4.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,396.0 | 545.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,367.0 | 1,220.5 | 4.40× faster |
| determinant | 32 × 32 | 9,537.4 | 2,168.8 | 4.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,177.5 | 495.0 | 4.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,315.0 | 526.0 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,403.0 | 545.0 | 4.41× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,415.0 | 547.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,092.0 | 473.5 | 4.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,554.5 | 578.0 | 4.42× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,335.0 | 526.5 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,387.0 | 538.0 | 4.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,524.0 | 568.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,341.0 | 526.5 | 4.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,507.0 | 1,238.5 | 4.45× faster |
| 2D vector addition | existing row, tuple as left operand | 686.0 | 154.0 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,166.0 | 261.5 | 4.46× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,488.5 | 557.5 | 4.46× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,723.7 | 384.9 | 4.48× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,448.0 | 546.5 | 4.48× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,483.0 | 1,223.5 | 4.48× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,295.0 | 511.5 | 4.49× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,368.4 | 750.3 | 4.49× faster |
| broadcast to | 3 elements | 2,093.1 | 466.0 | 4.49× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,064.6 | 1,127.3 | 4.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,038.5 | 231.1 | 4.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,347.5 | 522.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,276.5 | 506.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,269.5 | 503.5 | 4.51× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 667.3 | 147.9 | 4.51× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,194.0 | 1,151.0 | 4.51× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,570.5 | 569.5 | 4.51× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,360.5 | 522.5 | 4.52× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,316.0 | 512.5 | 4.52× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,624.2 | 580.6 | 4.52× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 686.6 | 151.7 | 4.53× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,421.0 | 534.5 | 4.53× faster |
| broadcast to | 1,024 elements | 2,106.4 | 465.0 | 4.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,678.0 | 591.1 | 4.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,463.0 | 1,204.0 | 4.54× faster |
| ones like | 1,024 elements | 1,333.8 | 293.9 | 4.54× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,876.7 | 633.4 | 4.54× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,346.0 | 516.5 | 4.54× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,862.2 | 630.1 | 4.54× faster |
| matmul | 3 elements | 753.6 | 165.9 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,196.0 | 483.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,414.5 | 1,190.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,379.5 | 1,182.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,407.0 | 1,187.0 | 4.56× faster |
| 3D vector subtraction | existing row, tuple as left operand | 717.2 | 157.4 | 4.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,340.5 | 513.5 | 4.56× faster |
| where | 3 elements | 806.8 | 176.9 | 4.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,473.5 | 542.0 | 4.56× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,346.0 | 514.0 | 4.56× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,168.5 | 256.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,885.5 | 1,070.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,540.0 | 555.5 | 4.57× faster |
| Output reuse: mean | 512 × 3, float64 | 11,213.6 | 2,452.1 | 4.57× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 889.5 | 194.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,371.5 | 518.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,509.5 | 548.5 | 4.58× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 886.0 | 193.5 | 4.58× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,242.0 | 489.5 | 4.58× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,174.5 | 2,002.8 | 4.58× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,449.5 | 534.0 | 4.59× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,572.1 | 560.1 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,749.0 | 597.5 | 4.60× faster |
| ravel multi index | 1,024 elements | 5,826.7 | 1,265.9 | 4.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,325.0 | 505.0 | 4.60× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,914.0 | 2,150.6 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,313.0 | 501.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,235.0 | 1,134.5 | 4.61× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,373.5 | 514.0 | 4.62× faster |
| 2D vector subtraction | existing row, tuple as right operand | 674.9 | 146.1 | 4.62× faster |
| 2D vector addition | existing row, tuple as right operand | 680.3 | 147.1 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,407.0 | 1,169.0 | 4.63× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,409.0 | 520.5 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,342.5 | 505.5 | 4.63× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 681.1 | 146.9 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,320.0 | 500.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,295.0 | 494.5 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,868.5 | 1,048.0 | 4.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,996.5 | 1,074.0 | 4.65× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,768.5 | 594.0 | 4.66× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,405.0 | 516.0 | 4.66× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,114.5 | 453.5 | 4.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,393.5 | 512.5 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,438.0 | 521.5 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,377.0 | 508.0 | 4.68× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,409.0 | 514.5 | 4.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,436.0 | 1,374.0 | 4.68× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,356.5 | 503.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,248.5 | 1,119.5 | 4.69× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,322.5 | 495.0 | 4.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,491.5 | 531.0 | 4.69× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,313.5 | 493.0 | 4.69× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 892.0 | 190.0 | 4.69× faster |
| fabs | 1,024 elements | 1,772.5 | 377.4 | 4.70× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,108.0 | 448.5 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,114.5 | 237.0 | 4.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,042.1 | 221.1 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,469.0 | 523.5 | 4.72× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 700.6 | 148.5 | 4.72× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,465.5 | 522.5 | 4.72× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,551.0 | 538.0 | 4.74× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,268.8 | 267.4 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,361.5 | 1,129.5 | 4.75× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 718.2 | 151.3 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,533.0 | 1,164.5 | 4.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,421.5 | 509.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,535.5 | 1,164.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,306.5 | 484.5 | 4.76× faster |
| Array protocol: repr | 1,024 int64 elements | 30,003.0 | 6,298.3 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,119.0 | 234.5 | 4.77× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,821.0 | 6,016.5 | 4.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,327.5 | 485.5 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,505.0 | 521.5 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,359.5 | 491.0 | 4.81× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,302.5 | 478.5 | 4.81× faster |
| 3D vector subtraction | existing row, tuple as right operand | 709.8 | 147.4 | 4.82× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,768.8 | 782.5 | 4.82× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,486.5 | 516.0 | 4.82× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,142.0 | 236.5 | 4.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,873.0 | 5,969.5 | 4.84× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,406.7 | 702.7 | 4.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 715.8 | 147.6 | 4.85× faster |
| 3D vector addition | existing row, tuple as right operand | 717.7 | 147.8 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,382.0 | 490.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,446.0 | 503.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,472.0 | 508.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,531.0 | 519.5 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,155.5 | 236.5 | 4.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,624.0 | 1,150.5 | 4.89× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,566.5 | 522.5 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,007.0 | 1,016.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,469.5 | 501.0 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,160.5 | 234.5 | 4.95× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 701.7 | 141.7 | 4.95× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,591.5 | 1,734.8 | 4.95× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,147.0 | 231.0 | 4.97× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,771.5 | 555.3 | 4.99× faster |
| Array method: mean | 1,024 elements | 2,206.7 | 441.6 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,750.5 | 950.5 | 5.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 712.8 | 142.6 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,808.5 | 960.5 | 5.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,147.0 | 229.0 | 5.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,844.4 | 767.4 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,403.0 | 478.5 | 5.02× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,427.0 | 481.5 | 5.04× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,102.9 | 218.0 | 5.06× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 932.0 | 184.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,439.5 | 480.0 | 5.08× faster |
| Array method: sum | 3 elements | 532.4 | 104.4 | 5.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,252.0 | 245.0 | 5.11× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,415.4 | 470.5 | 5.13× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 971.5 | 188.0 | 5.17× faster |
| interp.unordered | 1,024 elements | 62,486.3 | 12,060.7 | 5.18× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,942.5 | 4,788.0 | 5.21× faster |
| std | 1,024 elements | 11,017.0 | 2,106.8 | 5.23× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,353.0 | 1,022.4 | 5.24× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,190.5 | 226.0 | 5.27× faster |
| nansum | 1,024 elements, finite/NaN | 7,107.5 | 1,346.3 | 5.28× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 967.0 | 183.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,841.0 | 910.5 | 5.32× faster |
| searchsorted | 3 elements | 894.3 | 168.1 | 5.32× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,305.0 | 4,561.5 | 5.33× faster |
| integer operator.matmul | 3 elements, int64 | 765.9 | 143.4 | 5.34× faster |
| meshgrid | two 3-element vectors | 10,162.9 | 1,899.6 | 5.35× faster |
| Array method: all | 3 elements | 978.8 | 180.4 | 5.43× faster |
| outer | 3 elements | 1,885.6 | 347.2 | 5.43× faster |
| zeros like: dtype=bool | 8 elements | 1,093.2 | 201.1 | 5.44× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,817.8 | 884.2 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,727.0 | 867.5 | 5.45× faster |
| Arguments: interp period | 8 elements | 9,088.2 | 1,646.7 | 5.52× faster |
| Array method: mean | 3 elements | 1,832.5 | 327.0 | 5.60× faster |
| argsort | 3 elements, non-monotonic | 1,125.6 | 200.3 | 5.62× faster |
| zeros like: dtype=bool | 512 elements | 1,137.3 | 201.1 | 5.66× faster |
| argmax | 3 elements | 895.7 | 157.1 | 5.70× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,445.3 | 11,807.1 | 5.71× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,190.5 | 382.4 | 5.73× faster |
| inner | 3 elements | 700.8 | 122.0 | 5.74× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,363.5 | 3,892.7 | 5.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,647.0 | 2,024.0 | 5.75× faster |
| array | 1,024 elements | 30,722.0 | 5,327.9 | 5.77× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,364.7 | 1,449.3 | 5.77× faster |
| isclose | 1,024 elements | 16,482.9 | 2,809.0 | 5.87× faster |
| around.decimals | 3 elements | 5,546.9 | 944.2 | 5.87× faster |
| zeros like: dtype=int | 8 elements | 1,103.4 | 187.7 | 5.88× faster |
| zeros like: dtype=float | 8 elements | 1,102.9 | 187.1 | 5.89× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,732.8 | 6,224.5 | 5.90× faster |
| operator.matmul | 3 elements | 791.9 | 134.0 | 5.91× faster |
| zeros like: dtype=float | 512 elements | 1,308.3 | 220.3 | 5.94× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,484.0 | 417.0 | 5.96× faster |
| zeros like: dtype=int | 512 elements | 1,295.7 | 217.0 | 5.97× faster |
| interp.periodic | 3 elements | 8,866.2 | 1,484.8 | 5.97× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 70,217.4 | 11,744.4 | 5.98× faster |
| argmin | 3 elements | 907.9 | 151.6 | 5.99× faster |
| sum | 1,024 elements | 1,479.5 | 244.9 | 6.04× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,205.6 | 692.8 | 6.07× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,733.2 | 2,096.3 | 6.07× faster |
| in-place bitwise and | 3 elements | 919.5 | 151.0 | 6.09× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,523.1 | 10,059.5 | 6.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,036.0 | 981.7 | 6.15× faster |
| 2D vector cross product | pre-existing rows | 481.8 | 78.1 | 6.17× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,796.8 | 291.2 | 6.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,359.0 | 381.5 | 6.18× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,459.6 | 394.2 | 6.24× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,510.5 | 402.0 | 6.25× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,687.2 | 9,960.2 | 6.29× faster |
| hstack | 3 elements | 1,218.7 | 191.6 | 6.36× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,748.5 | 274.1 | 6.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,699.0 | 575.0 | 6.43× faster |
| tile | 1,024 elements | 2,790.9 | 432.9 | 6.45× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,327.6 | 670.3 | 6.46× faster |
| in-place bitwise xor | 3 elements | 904.0 | 140.0 | 6.46× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,382.5 | 367.5 | 6.48× faster |
| ones like | 3 elements | 1,049.4 | 161.4 | 6.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,687.0 | 258.5 | 6.53× faster |
| ptp | 3 elements | 2,010.8 | 307.3 | 6.54× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,227.8 | 645.4 | 6.55× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,966.0 | 601.0 | 6.60× faster |
| in-place right shift | 3 elements | 915.5 | 138.0 | 6.63× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,150.5 | 322.0 | 6.68× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,975.0 | 591.0 | 6.73× faster |
| in-place bitwise or | 3 elements | 930.0 | 138.0 | 6.74× faster |
| Output reuse: all | 512 × 3, float64 | 8,354.3 | 1,237.6 | 6.75× faster |
| random.uniform | 3 elements | 1,657.7 | 245.1 | 6.76× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,689.1 | 248.8 | 6.79× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,350.3 | 640.1 | 6.80× faster |
| in-place left shift | 3 elements | 956.5 | 140.5 | 6.81× faster |
| Output reuse: sum | 8 × 3, float64 | 1,850.5 | 270.8 | 6.83× faster |
| Output reuse: amin | 512 × 3, float64 | 18,793.4 | 2,704.8 | 6.95× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,257.5 | 178.9 | 7.03× faster |
| zeros like | 1,024 elements | 1,250.6 | 177.8 | 7.03× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,408.5 | 199.5 | 7.06× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,343.0 | 331.0 | 7.08× faster |
| round | 3 elements | 919.1 | 129.7 | 7.09× faster |
| indices | 2 × 2 | 2,191.6 | 308.3 | 7.11× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,068.9 | 1,271.4 | 7.13× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,914.5 | 4,467.3 | 7.14× faster |
| Arguments: unique options | 512 elements | 31,053.4 | 4,311.2 | 7.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,382.0 | 330.5 | 7.21× faster |
| cumsum | 3 elements | 1,327.2 | 183.0 | 7.25× faster |
| isneginf | 3 elements | 1,252.3 | 171.2 | 7.31× faster |
| linspace: dtype=int64 | 8 samples | 5,803.4 | 790.9 | 7.34× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,186.5 | 430.5 | 7.40× faster |
| linspace | 1,024 elements | 5,589.3 | 750.2 | 7.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,474.5 | 332.0 | 7.45× faster |
| Output reuse: amax | 8 × 3, float64 | 2,011.3 | 269.8 | 7.45× faster |
| ones | 3 elements | 812.1 | 108.5 | 7.48× faster |
| Output reuse: all | 8 × 3, float64 | 1,822.5 | 242.6 | 7.51× faster |
| 2D vector dot product | pre-existing rows | 541.8 | 71.8 | 7.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,347.0 | 309.5 | 7.58× faster |
| Output reuse: amin | 8 × 3, float64 | 2,054.0 | 270.0 | 7.61× faster |
| Output reuse: any | 8 × 3, float64 | 1,836.0 | 239.8 | 7.66× faster |
| diagflat | 32 elements | 4,111.0 | 535.8 | 7.67× faster |
| Output reuse: amax | 512 × 3, float64 | 18,791.6 | 2,448.0 | 7.68× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,822.6 | 628.0 | 7.68× faster |
| clip | 3 elements | 1,699.5 | 221.3 | 7.68× faster |
| dot | 3 elements | 540.9 | 70.4 | 7.68× faster |
| Output reuse: prod | 8 × 3, float64 | 1,854.4 | 241.0 | 7.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,395.0 | 310.0 | 7.73× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,311.9 | 7,544.6 | 7.73× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,800.6 | 2,546.7 | 7.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,865.3 | 623.2 | 7.81× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,654.0 | 211.5 | 7.82× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,299.0 | 289.5 | 7.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,516.5 | 1,945.0 | 7.98× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,590.5 | 1,072.8 | 8.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,298.0 | 286.0 | 8.03× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,505.0 | 311.0 | 8.05× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,878.3 | 602.4 | 8.10× faster |
| zeros like | 3 elements | 958.5 | 117.4 | 8.16× faster |
| mean | 1,024 elements | 2,575.5 | 313.8 | 8.21× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,285.5 | 278.0 | 8.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,904.5 | 1,803.0 | 8.27× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,424.5 | 172.3 | 8.27× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,942.0 | 3,238.0 | 8.32× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,263.5 | 1,833.5 | 8.32× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,236.5 | 1,828.5 | 8.33× faster |
| diagflat | 3 elements | 3,642.3 | 435.4 | 8.37× faster |
| prod | 3 elements | 1,287.5 | 153.9 | 8.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,150.0 | 1,801.5 | 8.41× faster |
| unique: return index | 8 elements | 4,705.6 | 553.9 | 8.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,426.0 | 285.5 | 8.50× faster |
| linalg.det | 3 × 3 | 2,273.8 | 266.2 | 8.54× faster |
| squared length | 3 elements | 579.0 | 67.7 | 8.55× faster |
| any | 3 elements | 1,841.8 | 214.8 | 8.57× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,027.2 | 586.0 | 8.58× faster |
| determinant | 3 × 3 | 2,288.9 | 266.4 | 8.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,314.5 | 3,351.5 | 8.75× faster |
| 2D vector squared length | pre-existing rows | 584.4 | 66.8 | 8.75× faster |
| 3D vector squared length | pre-existing rows | 587.9 | 67.0 | 8.77× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,209.9 | 6,931.7 | 8.83× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,356.4 | 6,904.4 | 8.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,429.4 | 2,291.8 | 8.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,200.0 | 1,694.5 | 8.97× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,599.5 | 178.1 | 8.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,862.4 | 2,203.0 | 9.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,164.2 | 2,221.5 | 9.08× faster |
| linspace: dtype=float64 | 8 samples | 4,913.3 | 538.8 | 9.12× faster |
| cumprod | 3 elements | 1,249.7 | 136.6 | 9.15× faster |
| isposinf | 3 elements | 1,596.2 | 171.3 | 9.32× faster |
| mean function: out | 512 × 4 × 3, float64 | 63,906.0 | 6,858.0 | 9.32× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 64,363.1 | 6,858.8 | 9.38× faster |
| Output reuse: prod | 512 × 3, float64 | 8,597.1 | 899.1 | 9.56× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,653.2 | 171.5 | 9.64× faster |
| linspace: dtype=bool | 8 samples | 5,342.7 | 545.5 | 9.79× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,737.2 | 177.0 | 9.81× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,957.5 | 197.6 | 9.91× faster |
| any | 1,024 elements | 2,152.8 | 215.4 | 9.99× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,837.9 | 1,958.9 | 10.13× faster |
| allclose | 1,024 elements | 18,654.6 | 1,811.6 | 10.30× faster |
| linspace: endpoint=False | 8 samples | 4,047.1 | 389.9 | 10.38× faster |
| amin | 3 elements | 1,220.7 | 115.4 | 10.58× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,356.7 | 5,399.2 | 10.62× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,844.2 | 267.7 | 10.62× faster |
| amax | 3 elements | 1,222.6 | 115.0 | 10.63× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,055.9 | 193.1 | 10.65× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,925.0 | 5,382.8 | 10.76× faster |
| sum | 3 elements | 1,236.4 | 114.6 | 10.79× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,949.1 | 272.6 | 10.82× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,791.5 | 346.9 | 10.93× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,780.1 | 252.7 | 11.00× faster |
| linspace: retstep=True | 8 samples | 4,610.1 | 418.5 | 11.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,405.7 | 5,470.5 | 11.04× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,799.1 | 343.6 | 11.06× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,909.5 | 5,308.9 | 11.10× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,468.7 | 5,384.5 | 11.23× faster |
| mean | 3 elements | 2,115.5 | 186.6 | 11.34× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,079.4 | 6,357.3 | 11.34× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,333.6 | 5,393.9 | 11.37× faster |
| 3D vector distance | pre-existing rows | 1,544.7 | 135.4 | 11.41× faster |
| 2D vector distance | pre-existing rows | 1,506.6 | 131.0 | 11.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,180.7 | 5,493.1 | 11.50× faster |
| nansum | 3 elements, finite/NaN | 3,483.9 | 299.9 | 11.62× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,419.5 | 5,424.4 | 11.69× faster |
| 3D vector squared distance | pre-existing rows | 1,071.3 | 90.8 | 11.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,690.2 | 5,430.1 | 12.10× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,248.8 | 1,342.2 | 12.11× faster |
| tile | 3 elements | 2,291.5 | 189.2 | 12.11× faster |
| squared distance | 3 elements | 1,001.0 | 82.4 | 12.15× faster |
| distance | 3 elements | 1,517.3 | 124.7 | 12.17× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,940.6 | 5,394.0 | 12.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,656.5 | 1,024.0 | 12.36× faster |
| roll | 1,024 elements | 6,118.6 | 491.2 | 12.46× faster |
| linalg.norm | 3 elements | 1,008.6 | 80.9 | 12.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,291.0 | 985.0 | 12.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,259.5 | 978.5 | 12.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,168.5 | 952.5 | 12.78× faster |
| all | 3 elements | 1,668.4 | 128.5 | 12.98× faster |
| Output reuse: any | 512 × 3, float64 | 7,521.8 | 579.2 | 12.99× faster |
| argwhere | 3 elements | 1,918.7 | 146.5 | 13.10× faster |
| 2D vector squared distance | pre-existing rows | 1,102.0 | 84.0 | 13.12× faster |
| 3D vector length (norm) | pre-existing rows | 1,080.6 | 82.3 | 13.13× faster |
| 3D vector dot product | pre-existing rows | 988.8 | 74.9 | 13.20× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,893.4 | 218.8 | 13.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,517.0 | 1,009.5 | 13.39× faster |
| unique: axis=0, return counts | 512 × 2 | 194,964.1 | 14,516.4 | 13.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,811.5 | 354.5 | 13.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,747.5 | 1,008.5 | 13.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,282.5 | 968.0 | 13.72× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 270,570.5 | 19,637.5 | 13.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,483.0 | 953.0 | 14.15× faster |
| Output reuse: mean | 8 × 3, float64 | 3,877.5 | 273.2 | 14.19× faster |
| unique: axis=0, return index | 512 × 2 | 206,090.1 | 14,297.8 | 14.41× faster |
| unravel index | 1,024 elements | 15,394.6 | 1,067.5 | 14.42× faster |
| random.randint | 3 elements | 4,119.1 | 285.0 | 14.45× faster |
| normalize | 3 elements | 1,760.0 | 120.7 | 14.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,665.5 | 319.5 | 14.60× faster |
| roll | 3 elements | 5,393.1 | 363.5 | 14.84× faster |
| 2D vector normalization | pre-existing rows | 1,812.0 | 120.6 | 15.02× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,397.6 | 14,962.3 | 15.20× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,514.0 | 164.0 | 15.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,446.5 | 742.0 | 15.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,801.0 | 753.5 | 15.66× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,318.5 | 873.6 | 16.39× faster |
| unique: return counts | 8 elements | 8,449.2 | 514.5 | 16.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,557.0 | 693.5 | 16.66× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,131.7 | 186.9 | 16.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,951.0 | 706.5 | 16.92× faster |
| Arguments: unique equal nan | 8 elements | 8,186.6 | 483.4 | 16.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,811.0 | 754.5 | 16.98× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,543.3 | 267.1 | 17.01× faster |
| Output reuse: var | 8 × 3, float64 | 9,537.4 | 558.9 | 17.06× faster |
| linspace | 3 elements | 4,282.3 | 250.8 | 17.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,746.5 | 740.0 | 17.22× faster |
| nanmin | 3 elements, finite/NaN | 2,428.8 | 138.5 | 17.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,532.0 | 709.5 | 17.66× faster |
| nanmax | 3 elements, finite/NaN | 2,466.8 | 137.8 | 17.90× faster |
| Output reuse: std | 8 × 3, float64 | 10,117.7 | 563.3 | 17.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,062.0 | 700.0 | 18.66× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,783.4 | 472.5 | 20.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,749.5 | 497.5 | 21.61× faster |
| Array protocol: contains | 3 int64 elements | 1,424.9 | 65.8 | 21.66× faster |
| Arguments: var correction | 8 × 3, float64 | 9,565.2 | 441.2 | 21.68× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,341.4 | 468.4 | 22.08× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,001.1 | 802.1 | 22.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,334.5 | 501.5 | 22.60× faster |
| 2D vector length (norm) | pre-existing rows | 1,898.7 | 83.7 | 22.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,784.5 | 468.0 | 23.04× faster |
| Arguments: std correction | 8 × 3, float64 | 9,983.0 | 430.7 | 23.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,079.5 | 477.0 | 23.23× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,795.0 | 420.4 | 23.30× faster |
| Arguments: unique options | 8 elements | 17,506.5 | 745.2 | 23.49× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,201.9 | 419.8 | 24.30× faster |
| isclose | 3 elements | 12,669.8 | 503.2 | 25.18× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,644.5 | 496.0 | 25.49× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,736.5 | 494.5 | 25.76× faster |
| unique | 3 elements | 7,510.0 | 274.8 | 27.33× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,208.0 | 509.5 | 27.89× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,110.5 | 506.0 | 27.89× faster |
| 3D vector normalization | pre-existing rows | 3,815.6 | 134.3 | 28.41× faster |
| std | 3 elements | 9,221.1 | 280.4 | 32.89× faster |
| allclose | 3 elements | 14,621.6 | 351.3 | 41.62× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,511.2 | 908.0 | 45.72× faster |
| unique: axis=0, return index | 8 × 2 | 31,816.5 | 671.8 | 47.36× faster |
| unique: axis=0, return counts | 8 × 2 | 38,226.3 | 708.8 | 53.93× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,834.8 | 923.1 | 55.07× faster |
| 3D vector cross product | pre-existing rows | 14,802.5 | 133.0 | 111.30× faster |
| cross | 3 elements | 14,489.5 | 127.3 | 113.82× faster |
| Array protocol: repr | 3 int64 elements | 19,253.2 | 102.2 | 188.39× faster |
| coplanar | 4 points | 20,226.6 | 69.0 | 293.14× faster |
| coplanar | 1,024 points | 1,095,002.3 | 2,333.6 | 469.23× faster |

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

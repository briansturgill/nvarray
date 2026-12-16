# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 18:24 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1872/1997**
Median nvarray vs NumPy: **2.51× faster** · Average nvarray vs NumPy: **4.30× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 786.8 | 2,991.7 | 3.80× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 763.9 | 2,868.6 | 3.76× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 766.5 | 2,868.3 | 3.74× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 777.1 | 2,870.1 | 3.69× slower |
| trunc **NumPy wins** | 1,024 elements | 646.5 | 2,120.0 | 3.28× slower |
| ceil **NumPy wins** | 1,024 elements | 613.0 | 1,906.5 | 3.11× slower |
| floor **NumPy wins** | 1,024 elements | 608.8 | 1,655.5 | 2.72× slower |
| rint **NumPy wins** | 1,024 elements | 638.5 | 1,703.7 | 2.67× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,422.9 | 2,994.4 | 2.10× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,398.6 | 2,931.6 | 2.10× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,426.2 | 2,965.0 | 2.08× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,589.6 | 3,189.7 | 2.01× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,298.5 | 12,559.4 | 1.99× slower |
| true divide **NumPy wins** | 1,024 elements | 940.2 | 1,745.3 | 1.86× slower |
| divide **NumPy wins** | 1,024 elements | 945.1 | 1,753.6 | 1.86× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,852.0 | 3,331.0 | 1.80× slower |
| right shift **NumPy wins** | 1,024 elements | 737.0 | 1,231.5 | 1.67× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,725.8 | 4,532.6 | 1.66× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,851.9 | 12,673.6 | 1.61× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,466.5 | 7,174.0 | 1.61× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,578.5 | 7,273.5 | 1.59× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 636.9 | 976.8 | 1.53× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 672.0 | 1,017.6 | 1.51× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,178.2 | 3,260.2 | 1.50× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,584.4 | 2,351.6 | 1.48× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 687.5 | 989.1 | 1.44× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,044.0 | 7,244.0 | 1.44× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 859.8 | 1,223.1 | 1.42× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,175.5 | 7,329.0 | 1.42× slower |
| not equal **NumPy wins** | 1,024 elements | 535.4 | 747.2 | 1.40× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,079.4 | 5,663.3 | 1.39× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 844.2 | 1,171.5 | 1.39× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 837.7 | 1,161.3 | 1.39× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 668.9 | 924.8 | 1.38× slower |
| bincount **NumPy wins** | 1,024 elements | 1,278.5 | 1,751.3 | 1.37× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,548.0 | 6,151.0 | 1.35× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,149.4 | 1,541.8 | 1.34× slower |
| equal **NumPy wins** | 1,024 elements | 565.4 | 747.0 | 1.32× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,673.5 | 6,165.0 | 1.32× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,112.0 | 2,774.0 | 1.31× slower |
| Array method: min **NumPy wins** | 1,024 elements | 828.3 | 1,087.0 | 1.31× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,932.8 | 19,569.8 | 1.31× slower |
| Array method: max **NumPy wins** | 1,024 elements | 832.6 | 1,083.4 | 1.30× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,165.7 | 4,071.7 | 1.29× slower |
| less **NumPy wins** | 1,024 elements | 543.9 | 694.3 | 1.28× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 693.3 | 882.7 | 1.27× slower |
| fmin.different **NumPy wins** | 1,024 elements | 693.3 | 875.3 | 1.26× slower |
| around **NumPy wins** | 1,024 elements | 1,347.6 | 1,693.3 | 1.26× slower |
| sum method: dtype=bool **NumPy wins** | 8 × 4 × 3, float64 | 2,452.2 | 3,070.1 | 1.25× slower |
| fmin **NumPy wins** | 1,024 elements | 736.4 | 921.4 | 1.25× slower |
| isnan **NumPy wins** | 1,024 elements | 563.2 | 703.9 | 1.25× slower |
| round **NumPy wins** | 1,024 elements | 1,321.2 | 1,634.9 | 1.24× slower |
| greater **NumPy wins** | 1,024 elements | 559.3 | 690.9 | 1.24× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,348.5 | 1,651.0 | 1.22× slower |
| log10 **NumPy wins** | 1,024 elements | 9,360.4 | 11,390.6 | 1.22× slower |
| logical or **NumPy wins** | 1,024 elements | 1,596.0 | 1,936.4 | 1.21× slower |
| left shift **NumPy wins** | 1,024 elements | 660.8 | 798.1 | 1.21× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,131.0 | 6,153.5 | 1.20× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,696.7 | 16,364.2 | 1.19× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,667.1 | 3,185.2 | 1.19× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,676.5 | 4,349.5 | 1.18× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,677.4 | 4,330.1 | 1.18× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,285.5 | 6,223.0 | 1.18× slower |
| greater equal **NumPy wins** | 1,024 elements | 570.4 | 669.5 | 1.17× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 4,514.0 | 5,258.5 | 1.16× slower |
| isfinite **NumPy wins** | 1,024 elements | 601.2 | 699.7 | 1.16× slower |
| isinf **NumPy wins** | 1,024 elements | 581.9 | 673.3 | 1.16× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,503.9 | 1,737.8 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,432.5 | 21,258.0 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,672.0 | 18,961.0 | 1.14× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,254.5 | 1,426.3 | 1.14× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 842.4 | 955.9 | 1.13× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 585.7 | 662.7 | 1.13× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 856.7 | 961.7 | 1.12× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,705.0 | 5,274.0 | 1.12× slower |
| sqrt out **NumPy wins** | 512 elements | 783.8 | 877.4 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,991.5 | 18,999.5 | 1.12× slower |
| fmax **NumPy wins** | 1,024 elements | 776.0 | 864.7 | 1.11× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,716.7 | 1,911.5 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,139.0 | 21,275.5 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,119.5 | 28,875.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,879.5 | 18,652.5 | 1.11× slower |
| less equal **NumPy wins** | 1,024 elements | 562.7 | 620.5 | 1.10× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 849.4 | 935.6 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,967.5 | 18,663.5 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,018.5 | 28,597.5 | 1.10× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 10,351.8 | 11,323.1 | 1.09× slower |
| minimum **NumPy wins** | 1,024 elements | 671.4 | 734.3 | 1.09× slower |
| logical and **NumPy wins** | 1,024 elements | 1,593.7 | 1,729.5 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,810.0 | 19,313.0 | 1.08× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 611.8 | 663.4 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,816.5 | 19,253.5 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 26,971.0 | 29,109.0 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,696.5 | 21,244.0 | 1.08× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,935.5 | 5,320.5 | 1.08× slower |
| sign **NumPy wins** | 1,024 elements | 1,172.7 | 1,260.8 | 1.08× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,010.5 | 5,366.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.1 | 88.8 | 1.07× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,984.5 | 5,319.5 | 1.07× slower |
| vecdot **NumPy wins** | 1,024 elements | 819.6 | 874.1 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,758.0 | 21,057.0 | 1.07× slower |
| maximum **NumPy wins** | 1,024 elements | 677.0 | 721.2 | 1.07× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,145.4 | 12,931.2 | 1.06× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,085.0 | 1,154.9 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 88.5 | 1.06× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 65,744.7 | 69,697.6 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 81.9 | 86.8 | 1.06× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 748.6 | 790.4 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 86.6 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,358.0 | 28,689.5 | 1.05× slower |
| argmax **NumPy wins** | 1,024 elements | 1,121.6 | 1,172.3 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,243.5 | 19,052.0 | 1.04× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 630.8 | 656.8 | 1.04× slower |
| divmod **NumPy wins** | 1,024 elements | 10,209.8 | 10,620.3 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,315.5 | 18,959.0 | 1.04× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,337.0 | 3,438.5 | 1.03× slower |
| logical not **NumPy wins** | 1,024 elements | 1,070.1 | 1,101.4 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, reversed | 5,156.0 | 5,303.5 | 1.03× slower |
| argmin **NumPy wins** | 1,024 elements | 1,136.0 | 1,167.2 | 1.03× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,465.2 | 69,780.4 | 1.02× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,276.0 | 5,327.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.0 | 47.4 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.0 | 47.3 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 659.5 | 662.3 | 1.00× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,468.8 | 69,707.5 | 1.00× slower |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 69,954.7 | 69,737.1 | 1.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,053.4 | 20,901.2 | 1.01× faster |
| sin out | 512 elements | 4,015.4 | 3,979.1 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,819.5 | 40,430.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,494.7 | 26,233.1 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,896.7 | 8,805.8 | 1.01× faster |
| integer less | 1,024 elements, int64 | 670.7 | 662.3 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,215.5 | 16,997.5 | 1.01× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,712.5 | 19,388.5 | 1.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,455.5 | 5,362.5 | 1.02× faster |
| arcsinh | 1,024 elements | 17,036.7 | 16,738.0 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,545.2 | 11,335.2 | 1.02× faster |
| sinh | 1,024 elements | 13,918.0 | 13,664.3 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,214.0 | 40,437.0 | 1.02× faster |
| integer operator.not equal | 1,024 elements, int64 | 670.5 | 657.8 | 1.02× faster |
| Output reuse: log | 512 × 3, float64 | 8,838.0 | 8,664.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,180.0 | 49,077.0 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,667.7 | 22,124.3 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,888.7 | 12,537.3 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,533.0 | 49,109.5 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,914.0 | 19,343.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,652.0 | 26,855.5 | 1.03× faster |
| Output reuse: tan | 512 × 3, float64 | 11,081.3 | 10,757.6 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,088.3 | 24,343.7 | 1.03× faster |
| expm1 | 1,024 elements | 7,467.9 | 7,246.2 | 1.03× faster |
| integer remainder | 1,024 elements, int64 | 8,368.4 | 8,117.1 | 1.03× faster |
| integer mod | 1,024 elements, int64 | 8,371.9 | 8,118.5 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,521.5 | 20,864.5 | 1.03× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,370.8 | 8,113.1 | 1.03× faster |
| pow | 1,024 elements | 16,921.5 | 16,370.0 | 1.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 5,320.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,617.0 | 20,909.0 | 1.03× faster |
| sin | 1,024 elements | 6,787.4 | 6,563.7 | 1.03× faster |
| power | 1,024 elements | 16,939.0 | 16,374.9 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,217.8 | 8,904.7 | 1.04× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,132.6 | 1,094.0 | 1.04× faster |
| log | 1,024 elements | 6,084.1 | 5,867.4 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,042.5 | 24,057.5 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,982.0 | 60,454.2 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,686.5 | 16,971.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,697.5 | 20,813.5 | 1.04× faster |
| floor divide | 1,024 elements | 8,988.0 | 8,614.7 | 1.04× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,631.3 | 13,064.9 | 1.04× faster |
| arctan | 1,024 elements | 6,195.2 | 5,933.7 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,304.5 | 24,228.5 | 1.04× faster |
| arctan2 | 1,024 elements | 16,635.9 | 15,924.9 | 1.04× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,704.5 | 3,545.5 | 1.04× faster |
| log1p | 1,024 elements | 8,360.6 | 8,001.4 | 1.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,612.0 | 5,370.5 | 1.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,674.0 | 5,427.0 | 1.05× faster |
| integer operator.greater | 1,024 elements, int64 | 685.3 | 655.1 | 1.05× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,085.5 | 26,837.5 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,849.0 | 17,041.5 | 1.05× faster |
| integer operator.less | 1,024 elements, int64 | 687.7 | 655.4 | 1.05× faster |
| integer operator.greater equal | 1,024 elements, int64 | 689.1 | 656.5 | 1.05× faster |
| integer operator.less equal | 1,024 elements, int64 | 690.7 | 656.4 | 1.05× faster |
| linalg.norm | 1,024 elements | 1,300.8 | 1,235.4 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,015.0 | 20,891.0 | 1.05× faster |
| tan | 1,024 elements | 8,140.2 | 7,718.9 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,863.0 | 1,766.5 | 1.05× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,806.3 | 10,226.9 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,759.0 | 17,749.0 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,148.0 | 19,996.5 | 1.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,660.5 | 5,352.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,672.0 | 17,619.0 | 1.06× faster |
| arcsin | 1,024 elements | 6,223.4 | 5,863.6 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,099.5 | 17,018.0 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,526.6 | 8,950.5 | 1.06× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,658.2 | 16,539.9 | 1.07× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,653.0 | 1,545.5 | 1.07× faster |
| arccos | 1,024 elements | 6,316.9 | 5,900.7 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,021.5 | 17,735.5 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 212.2 | 197.6 | 1.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,620.0 | 20,019.0 | 1.08× faster |
| unique | 1,024 elements | 10,884.1 | 10,067.5 | 1.08× faster |
| multiply | 1,024 elements | 649.4 | 600.6 | 1.08× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,128.5 | 1,043.5 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 8,664.3 | 7,988.5 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,648.3 | 65,093.7 | 1.09× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,004.5 | 924.5 | 1.09× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 786.8 | 723.7 | 1.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,123.5 | 17,542.5 | 1.09× faster |
| log2 | 1,024 elements | 7,510.1 | 6,889.1 | 1.09× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,495.0 | 5,025.0 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,033.0 | 15,570.5 | 1.09× faster |
| in-place mod | 1,024 elements | 9,219.0 | 8,415.5 | 1.10× faster |
| normalize | 1,024 elements | 2,858.6 | 2,605.3 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,065.0 | 19,193.5 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 287.6 | 261.4 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,862.9 | 12,575.7 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 915.0 | 830.0 | 1.10× faster |
| Output reuse: sinh | 8 × 3, float64 | 704.7 | 639.0 | 1.10× faster |
| Output reuse: cos | 512 × 3, float64 | 10,669.2 | 9,640.0 | 1.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,634.4 | 3,280.5 | 1.11× faster |
| mod | 1,024 elements | 8,042.2 | 7,256.1 | 1.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,891.5 | 3,507.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 947.5 | 853.0 | 1.11× faster |
| Output reuse: greater equal | 512 × 3, float64 | 852.9 | 766.8 | 1.11× faster |
| Array method: tolist | 3 elements | 124.8 | 112.0 | 1.11× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,030.0 | 923.5 | 1.12× faster |
| cos | 1,024 elements | 7,584.7 | 6,795.8 | 1.12× faster |
| power | 3 elements | 418.9 | 375.0 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 961.0 | 860.0 | 1.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,412.0 | 15,575.0 | 1.12× faster |
| exp | 1,024 elements | 6,014.5 | 5,365.3 | 1.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,282.5 | 1,144.0 | 1.12× faster |
| pow | 3 elements | 419.3 | 373.9 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,592.5 | 19,226.5 | 1.12× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,839.7 | 2,524.4 | 1.12× faster |
| Array method: transpose | 1,024 elements | 238.4 | 211.5 | 1.13× faster |
| Output reuse: expm1 | 8 × 3, float64 | 547.6 | 485.1 | 1.13× faster |
| Output reuse: log1p | 8 × 3, float64 | 566.2 | 501.5 | 1.13× faster |
| Output reuse: log10 | 8 × 3, float64 | 594.0 | 522.8 | 1.14× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,485.8 | 2,185.0 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.2 | 120.4 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.0 | 121.9 | 1.14× faster |
| ptp | 1,024 elements | 2,479.1 | 2,172.2 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,683.0 | 4,974.5 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.1 | 120.0 | 1.14× faster |
| Array method: transpose | 3 elements | 238.4 | 206.9 | 1.15× faster |
| Output reuse: arctan | 8 × 3, float64 | 513.7 | 445.6 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.7 | 125.4 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.8 | 121.1 | 1.15× faster |
| mod | 3 elements | 397.8 | 344.3 | 1.16× faster |
| subtract | 1,024 elements | 660.5 | 569.7 | 1.16× faster |
| Output reuse: degrees | 8 × 3, float64 | 404.3 | 348.2 | 1.16× faster |
| remainder | 1,024 elements | 8,447.8 | 7,266.8 | 1.16× faster |
| Output reuse: log2 | 8 × 3, float64 | 535.0 | 459.8 | 1.16× faster |
| remainder | 3 elements | 397.1 | 341.1 | 1.16× faster |
| Output reuse: log | 8 × 3, float64 | 509.8 | 437.3 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.8 | 152.1 | 1.17× faster |
| Output reuse: signbit | 512 × 3, float64 | 610.5 | 521.5 | 1.17× faster |
| Output reuse: arcsin | 8 × 3, float64 | 536.4 | 456.0 | 1.18× faster |
| Output reuse: trunc | 8 × 3, float64 | 396.0 | 336.4 | 1.18× faster |
| Output reuse: exp | 8 × 3, float64 | 500.4 | 424.8 | 1.18× faster |
| trunc | 3 elements | 375.1 | 316.2 | 1.19× faster |
| integer minimum | 1,024 elements, int64 | 634.7 | 530.7 | 1.20× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 944.5 | 788.5 | 1.20× faster |
| integer divmod | 1,024 elements, int64 | 10,046.0 | 8,368.7 | 1.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,146.0 | 5,104.5 | 1.20× faster |
| operator.divmod | 1,024 elements | 10,184.3 | 8,431.7 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.1 | 88.4 | 1.21× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,262.7 | 2,686.8 | 1.21× faster |
| integer maximum | 1,024 elements, int64 | 634.3 | 521.7 | 1.22× faster |
| square | 3 elements | 374.2 | 306.4 | 1.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,171.0 | 5,045.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,807.5 | 3,079.5 | 1.24× faster |
| Output reuse: square | 8 × 3, float64 | 385.0 | 310.9 | 1.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,781.5 | 3,050.5 | 1.24× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,209.5 | 1,778.0 | 1.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,842.5 | 3,087.0 | 1.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,864.0 | 3,101.5 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,472.3 | 52,505.3 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,811.0 | 2,243.0 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,974.5 | 1,559.5 | 1.27× faster |
| floor divide | 3 elements | 400.2 | 315.8 | 1.27× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,479.4 | 1,159.8 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,673.7 | 45,960.8 | 1.28× faster |
| in-place power | 1,024 elements | 822.0 | 643.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,616.5 | 6,739.5 | 1.28× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,665.0 | 2,862.5 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,585.0 | 9,810.3 | 1.28× faster |
| count nonzero | 1,024 elements | 786.8 | 612.1 | 1.29× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,339.0 | 1,035.8 | 1.29× faster |
| Array method: astype | 1,024 elements | 828.1 | 639.5 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,618.0 | 5,106.0 | 1.30× faster |
| Output reuse: square | 512 × 3, float64 | 772.6 | 593.5 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,860.2 | 9,869.5 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,817.5 | 2,926.5 | 1.30× faster |
| random.randint | 1,024 elements | 11,572.5 | 8,861.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,709.5 | 2,836.5 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,584.0 | 5,027.0 | 1.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,604.0 | 3,514.5 | 1.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,829.5 | 2,158.5 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,701.0 | 6,632.0 | 1.31× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 989.5 | 752.0 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,874.8 | 9,752.3 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,489.0 | 6,426.5 | 1.32× faster |
| Array method: reshape | 1,024 elements | 206.3 | 155.7 | 1.32× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,132.4 | 852.4 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,803.0 | 2,861.0 | 1.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,923.5 | 2,951.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,940.5 | 2,961.5 | 1.33× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,429.0 | 1,073.2 | 1.33× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,423.3 | 1,067.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.3 | 117.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,823.0 | 6,591.0 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.1 | 117.2 | 1.34× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,804.5 | 5,066.0 | 1.34× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 718.2 | 532.6 | 1.35× faster |
| integer abs | 1,024 elements, int64 | 601.2 | 445.8 | 1.35× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 971.0 | 719.5 | 1.35× faster |
| integer absolute | 1,024 elements, int64 | 603.8 | 445.9 | 1.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,807.5 | 3,546.5 | 1.36× faster |
| integer negative | 1,024 elements, int64 | 521.9 | 384.2 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,892.0 | 5,058.5 | 1.36× faster |
| squeeze | 1 × 3 | 282.8 | 207.0 | 1.37× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,598.5 | 1,169.5 | 1.37× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,415.7 | 1,035.2 | 1.37× faster |
| integer multiply | 1,024 elements, int64 | 729.3 | 531.5 | 1.37× faster |
| integer divide | 1,024 elements, int64 | 2,460.7 | 1,792.7 | 1.37× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,447.7 | 1,782.5 | 1.37× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 378.3 | 274.9 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,480.3 | 1,075.2 | 1.38× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,433.3 | 1,040.3 | 1.38× faster |
| square | 1,024 elements | 641.6 | 465.4 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,406.0 | 3,192.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,113.0 | 806.0 | 1.38× faster |
| add | 1,024 elements | 785.2 | 567.2 | 1.38× faster |
| Array method: all | 1,024 elements | 1,285.2 | 927.6 | 1.39× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,332.8 | 961.8 | 1.39× faster |
| signbit | 1,024 elements | 546.0 | 393.6 | 1.39× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,545.5 | 1,113.0 | 1.39× faster |
| hypot | 1,024 elements | 9,069.3 | 6,517.2 | 1.39× faster |
| operator.floordiv | 1,024 elements | 8,277.2 | 5,941.2 | 1.39× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,064.5 | 761.0 | 1.40× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,113.1 | 3,652.4 | 1.40× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,558.5 | 1,110.5 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,152.5 | 2,950.5 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,894.0 | 3,477.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,297.5 | 15,113.5 | 1.41× faster |
| Array method: ravel | 3 elements | 138.0 | 97.9 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 8,382.7 | 5,942.2 | 1.41× faster |
| Array method: ravel | 1,024 elements | 138.0 | 97.6 | 1.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,199.3 | 848.1 | 1.41× faster |
| integer true divide | 1,024 elements, int64 | 2,537.0 | 1,791.5 | 1.42× faster |
| random.seed | seed value | 1,382.4 | 975.7 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,780.0 | 1,250.5 | 1.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,121.5 | 6,404.5 | 1.42× faster |
| fromiter | 1,024 elements | 19,977.9 | 13,987.2 | 1.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,974.0 | 2,778.0 | 1.43× faster |
| Arguments: fromiter count | 512 Python integers | 10,304.9 | 7,197.3 | 1.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,217.7 | 849.3 | 1.43× faster |
| atleast 1d | 3 elements | 245.9 | 171.4 | 1.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,740.5 | 3,301.4 | 1.44× faster |
| nonzero | 1,024 elements | 2,909.9 | 2,025.7 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,372.5 | 955.0 | 1.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 574.3 | 399.5 | 1.44× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,558.7 | 1,779.7 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,531.0 | 1,064.0 | 1.44× faster |
| frombuffer.writable | 1,024 elements | 242.1 | 168.2 | 1.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 632.7 | 439.3 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,443.5 | 999.5 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,360.0 | 940.0 | 1.45× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,088.0 | 751.9 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,386.0 | 6,486.5 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,704.0 | 14,965.5 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,041.5 | 14,504.0 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,625.0 | 1,118.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,419.0 | 975.5 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,454.0 | 999.0 | 1.46× faster |
| float64 | scalar 3 | 132.1 | 90.7 | 1.46× faster |
| clip | 1,024 elements | 2,513.3 | 1,719.2 | 1.46× faster |
| Output reuse: floor divide | 8 × 3, float64 | 858.5 | 586.7 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,532.9 | 1,047.2 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,190.0 | 2,178.0 | 1.46× faster |
| float64 | scalar 1,024 | 132.5 | 90.4 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,550.0 | 15,381.5 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,099.0 | 2,794.5 | 1.47× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,438.0 | 978.5 | 1.47× faster |
| Array method: prod | 1,024 elements | 1,760.5 | 1,196.2 | 1.47× faster |
| take | 1,024 elements | 2,298.5 | 1,557.2 | 1.48× faster |
| integer operator.negative | 1,024 elements, int64 | 558.6 | 378.1 | 1.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,763.5 | 14,727.5 | 1.48× faster |
| frombuffer | 1,024 elements | 247.7 | 166.8 | 1.49× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,684.5 | 2,480.5 | 1.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,412.0 | 948.0 | 1.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,173.5 | 2,128.0 | 1.49× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,636.0 | 1,096.5 | 1.49× faster |
| frombuffer.writable | 3 elements | 248.9 | 166.6 | 1.49× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,237.0 | 2,835.0 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,535.5 | 15,072.0 | 1.50× faster |
| interp | 1,024 elements | 7,440.7 | 4,970.4 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,644.5 | 3,102.5 | 1.50× faster |
| integer subtract | 1,024 elements, int64 | 649.9 | 433.7 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,803.0 | 11,867.5 | 1.50× faster |
| Array method: reshape | 3 elements | 207.1 | 137.7 | 1.50× faster |
| integer operator.multiply | 1,024 elements, int64 | 788.4 | 523.5 | 1.51× faster |
| atleast 1d | 1,024 elements | 245.1 | 162.6 | 1.51× faster |
| amin | 1,024 elements | 1,560.5 | 1,034.0 | 1.51× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,415.0 | 936.5 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,188.0 | 2,770.0 | 1.51× faster |
| Output reuse: power | 8 × 3, float64 | 1,054.0 | 696.8 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,640.0 | 3,059.0 | 1.52× faster |
| Output reuse: invert | 512 × 3, int64 | 668.3 | 439.9 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,813.0 | 14,334.5 | 1.52× faster |
| frombuffer | 3 elements | 249.6 | 164.0 | 1.52× faster |
| bitwise and | 1,024 elements | 1,028.9 | 676.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,536.5 | 14,802.0 | 1.52× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,446.0 | 949.5 | 1.52× faster |
| Output reuse: negative | 512 × 3, float64 | 677.4 | 443.8 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 1,069.8 | 699.9 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,779.0 | 3,124.5 | 1.53× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,163.5 | 760.5 | 1.53× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 267.4 | 1.53× faster |
| concatenate | 1,024 elements | 1,047.3 | 682.9 | 1.53× faster |
| amax | 1,024 elements | 1,584.0 | 1,032.1 | 1.53× faster |
| Output reuse: abs | 512 × 3, float64 | 765.1 | 497.8 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,499.5 | 975.5 | 1.54× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,410.8 | 17,172.7 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,534.5 | 993.5 | 1.54× faster |
| concatenate | 3 elements | 576.9 | 372.6 | 1.55× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,276.5 | 824.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,163.5 | 3,332.5 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,162.5 | 750.0 | 1.55× faster |
| Output reuse: remainder | 8 × 3, float64 | 829.9 | 534.8 | 1.55× faster |
| iterable | 1,024 elements | 130.9 | 84.3 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 740.5 | 1.55× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,610.8 | 17,120.9 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,176.5 | 756.5 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,190.0 | 764.5 | 1.56× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,331.5 | 855.0 | 1.56× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,105.0 | 1,350.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,771.5 | 11,395.5 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,979.0 | 11,524.0 | 1.56× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,077.1 | 690.2 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 477.6 | 305.9 | 1.56× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,031.6 | 17,282.4 | 1.56× faster |
| Arguments: take clip | 8 × 3, float64 | 1,091.1 | 695.9 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,035.5 | 2,573.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,763.0 | 11,952.5 | 1.57× faster |
| integer add | 1,024 elements, int64 | 683.7 | 435.0 | 1.57× faster |
| array equal | 1,024 elements | 1,556.0 | 989.7 | 1.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,853.5 | 3,084.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,476.5 | 937.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,494.5 | 947.5 | 1.58× faster |
| Output reuse: sin | 8 × 3, float64 | 546.0 | 345.9 | 1.58× faster |
| Output reuse: tan | 8 × 3, float64 | 547.2 | 346.6 | 1.58× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,339.8 | 2,115.2 | 1.58× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,357.5 | 859.5 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,218.5 | 2,664.5 | 1.58× faster |
| flatnonzero | 1,024 elements | 3,391.0 | 2,136.7 | 1.59× faster |
| indices | 32 × 32 | 3,149.9 | 1,983.7 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,073.0 | 2,559.0 | 1.59× faster |
| flip | 1,024 elements | 415.4 | 260.8 | 1.59× faster |
| empty like | 3 elements | 279.2 | 175.1 | 1.59× faster |
| flip | 3 elements | 415.9 | 260.4 | 1.60× faster |
| Arguments: transpose axes | 8 × 3, float64 | 481.0 | 301.1 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,185.0 | 741.0 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,515.0 | 946.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,183.5 | 738.5 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,712.0 | 5,426.5 | 1.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 406.2 | 252.5 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,163.0 | 2,587.5 | 1.61× faster |
| integer operator.add | 1,024 elements, int64 | 678.4 | 421.2 | 1.61× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.5 | 738.5 | 1.61× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,277.5 | 790.5 | 1.62× faster |
| iterable | 3 elements | 136.3 | 84.2 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,479.5 | 12,031.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,442.5 | 3,351.5 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,182.5 | 728.0 | 1.62× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,087.7 | 663.6 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,259.5 | 11,744.5 | 1.64× faster |
| arange | 1,024 elements | 695.5 | 422.2 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,805.5 | 12,020.5 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,754.5 | 5,305.5 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,354.0 | 2,637.5 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,715.0 | 2,854.0 | 1.65× faster |
| array equiv | 1,024 elements | 1,822.9 | 1,103.1 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,759.5 | 2,880.0 | 1.65× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,092.8 | 661.1 | 1.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,247.5 | 754.5 | 1.65× faster |
| Output reuse: cos | 8 × 3, float64 | 528.6 | 319.6 | 1.65× faster |
| negative | 1,024 elements | 636.6 | 384.8 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,990.0 | 11,464.0 | 1.66× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,260.5 | 759.5 | 1.66× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,214.0 | 730.5 | 1.66× faster |
| Arguments: fromiter count | 8 Python integers | 751.3 | 450.9 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.0 | 736.0 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 608.3 | 364.1 | 1.67× faster |
| Output reuse: arccos | 8 × 3, float64 | 535.0 | 319.9 | 1.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 725.5 | 433.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,177.5 | 2,490.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,744.4 | 1,633.6 | 1.68× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,318.0 | 784.5 | 1.68× faster |
| fromiter | 3 elements | 528.8 | 314.2 | 1.68× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,733.8 | 3,406.4 | 1.68× faster |
| diagonal | 1 × 3 | 605.9 | 359.6 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,691.5 | 2,778.5 | 1.69× faster |
| ndim | 1,024 elements | 179.0 | 106.0 | 1.69× faster |
| integer operator.subtract | 1,024 elements, int64 | 714.0 | 422.3 | 1.69× faster |
| interp.periodic | 1,024 elements | 38,808.6 | 22,888.9 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,303.0 | 768.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,204.5 | 4,829.0 | 1.70× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,248.0 | 734.5 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,283.0 | 754.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,733.0 | 2,778.5 | 1.70× faster |
| empty | 3 elements | 171.2 | 100.5 | 1.70× faster |
| diagonal | 32 × 32 | 610.4 | 358.3 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,276.5 | 749.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,311.5 | 2,529.5 | 1.70× faster |
| ndim | 3 elements | 180.2 | 105.5 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,238.0 | 724.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,335.5 | 4,861.5 | 1.71× faster |
| Arguments: take clip | 512 × 3, float64 | 2,563.7 | 1,494.7 | 1.72× faster |
| copysign | 3 elements | 396.3 | 230.8 | 1.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 716.0 | 1.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,801.5 | 2,794.0 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,226.5 | 713.0 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 653.5 | 1.72× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,451.5 | 843.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,755.5 | 5,082.5 | 1.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,282.0 | 742.5 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,565.5 | 2,063.0 | 1.73× faster |
| zeros | 3 elements | 181.0 | 104.7 | 1.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,816.0 | 2,204.5 | 1.73× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,264.5 | 730.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.5 | 646.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,968.5 | 2,867.0 | 1.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,599.0 | 14,189.0 | 1.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,047.5 | 14,359.5 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,297.5 | 743.5 | 1.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,879.5 | 14,828.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,834.0 | 3,341.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,707.0 | 4,985.0 | 1.75× faster |
| 3D vector subtraction | pre-existing rows | 401.8 | 229.6 | 1.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,787.5 | 14,702.0 | 1.75× faster |
| zeros | 1,024 elements | 323.7 | 184.5 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,273.0 | 723.0 | 1.76× faster |
| array | 3 elements | 324.6 | 184.1 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,436.5 | 2,514.5 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 427.8 | 242.4 | 1.76× faster |
| 2D vector subtraction | pre-existing rows | 403.1 | 228.1 | 1.77× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,329.8 | 1,318.1 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,539.5 | 2,001.0 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,279.5 | 722.0 | 1.77× faster |
| abs | 1,024 elements | 599.8 | 338.4 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,968.5 | 2,802.5 | 1.77× faster |
| where(condition): 1d | 8 elements | 398.5 | 224.6 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,277.0 | 718.0 | 1.78× faster |
| fmax | 3 elements | 427.4 | 240.0 | 1.78× faster |
| nvarray | 1,024 elements | 303.8 | 170.5 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,017.0 | 3,373.5 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,560.0 | 2,554.0 | 1.79× faster |
| Arguments: tobytes order | 512 × 3, float64 | 920.6 | 515.4 | 1.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,859.5 | 2,155.5 | 1.79× faster |
| add | 3 elements | 377.7 | 210.7 | 1.79× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,750.5 | 976.0 | 1.79× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,368.5 | 761.5 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,268.5 | 1,818.5 | 1.80× faster |
| multiply | 3 elements | 378.0 | 209.9 | 1.80× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,067.6 | 592.1 | 1.80× faster |
| size | 1,024 elements | 218.6 | 120.9 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,753.5 | 2,074.5 | 1.81× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 432.5 | 239.0 | 1.81× faster |
| subtract | 3 elements | 376.6 | 207.8 | 1.81× faster |
| size | 3 elements | 220.5 | 121.5 | 1.81× faster |
| fmin | 3 elements | 428.1 | 235.8 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,127.1 | 620.6 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.5 | 581.5 | 1.82× faster |
| Output reuse: radians | 8 × 3, float64 | 406.3 | 223.6 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,021.5 | 2,210.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,087.5 | 597.5 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,048.0 | 575.5 | 1.82× faster |
| bincount | 3 elements | 355.3 | 194.9 | 1.82× faster |
| fabs | 3 elements | 363.3 | 199.2 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,080.5 | 592.0 | 1.83× faster |
| var | 1,024 elements | 10,621.6 | 5,812.2 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,436.5 | 786.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,063.5 | 4,959.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,096.5 | 599.0 | 1.83× faster |
| Output reuse: floor | 8 × 3, float64 | 387.2 | 211.4 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,057.0 | 577.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.0 | 585.5 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,258.0 | 13,233.5 | 1.83× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 950.9 | 518.3 | 1.83× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 465.9 | 253.7 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,858.5 | 2,642.5 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,499.5 | 12,776.0 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,048.0 | 10,346.0 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 447.8 | 243.2 | 1.84× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,933.5 | 2,136.0 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,001.5 | 10,315.0 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,088.0 | 12,532.0 | 1.84× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,087.0 | 590.0 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 378.5 | 204.7 | 1.85× faster |
| sinh | 3 elements | 397.1 | 214.4 | 1.85× faster |
| atleast 2d | 3 elements | 470.8 | 254.1 | 1.85× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,124.0 | 2,224.5 | 1.85× faster |
| in-place floor divide | 1,024 elements | 2,191.5 | 1,182.0 | 1.85× faster |
| atleast 2d | 1,024 elements | 470.8 | 253.6 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,544.5 | 3,524.5 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,301.5 | 1,778.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,947.5 | 3,740.0 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,494.5 | 13,175.5 | 1.86× faster |
| invert | 1,024 elements | 562.2 | 302.2 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,788.5 | 2,035.5 | 1.86× faster |
| Output reuse: stack | 512 × 3, float64 | 7,546.1 | 4,054.0 | 1.86× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,073.3 | 576.1 | 1.86× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,959.8 | 1,051.9 | 1.86× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,274.0 | 683.5 | 1.86× faster |
| bitwise invert | 1,024 elements | 562.7 | 301.8 | 1.86× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 416.5 | 223.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,978.0 | 2,127.0 | 1.87× faster |
| arcsinh | 3 elements | 405.3 | 216.3 | 1.87× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,316.5 | 701.5 | 1.88× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,696.9 | 2,501.3 | 1.88× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,138.3 | 2,202.8 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,413.0 | 5,002.5 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,434.0 | 9,794.0 | 1.88× faster |
| bitwise not | 1,024 elements | 565.9 | 300.6 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,003.0 | 532.7 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,573.0 | 9,837.0 | 1.89× faster |
| bitwise xor | 1,024 elements | 753.8 | 398.8 | 1.89× faster |
| var | 3 elements | 8,798.7 | 4,650.1 | 1.89× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,360.5 | 719.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,512.0 | 3,435.5 | 1.90× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 1,730.4 | 1.90× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 424.0 | 223.0 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,315.0 | 691.5 | 1.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.5 | 575.5 | 1.90× faster |
| empty | 1,024 elements | 221.4 | 116.0 | 1.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 680.5 | 1.91× faster |
| nvarray | 3 elements | 222.4 | 116.2 | 1.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 395.7 | 206.6 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,772.5 | 3,534.0 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,666.5 | 2,951.5 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 288.5 | 150.2 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,127.0 | 2,145.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,088.5 | 1,605.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,042.5 | 2,619.0 | 1.93× faster |
| arcsin | 3 elements | 378.0 | 196.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,159.5 | 2,154.5 | 1.93× faster |
| operator.xor | 1,024 elements | 684.6 | 353.8 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,567.0 | 2,356.5 | 1.94× faster |
| logical xor | 3 elements | 378.9 | 195.5 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,718.0 | 2,949.5 | 1.94× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,024.3 | 527.8 | 1.94× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.0 | 577.0 | 1.94× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,627.4 | 1,352.2 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,205.5 | 2,675.5 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,347.5 | 2,232.5 | 1.95× faster |
| searchsorted | 1,024 elements | 13,579.5 | 6,968.3 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,335.5 | 685.0 | 1.95× faster |
| sin out | 8 elements | 435.1 | 223.0 | 1.95× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.0 | 572.5 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,336.0 | 682.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,593.5 | 11,492.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,782.0 | 11,571.0 | 1.97× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 442.0 | 224.0 | 1.97× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 440.5 | 223.0 | 1.98× faster |
| expm1 | 3 elements | 376.4 | 190.5 | 1.98× faster |
| bitwise or | 3 elements | 377.2 | 190.9 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,077.0 | 2,566.5 | 1.98× faster |
| log10 | 3 elements | 383.8 | 193.8 | 1.98× faster |
| bitwise and | 3 elements | 372.4 | 188.0 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,202.0 | 2,121.0 | 1.98× faster |
| integer operator.invert | 1,024 elements, int64 | 583.1 | 294.2 | 1.98× faster |
| rint | 3 elements | 363.6 | 183.4 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,321.0 | 2,682.0 | 1.98× faster |
| fmin.different | 3 elements | 391.4 | 197.2 | 1.98× faster |
| Output reuse: sqrt | 8 × 3, float64 | 380.8 | 191.6 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,869.5 | 1,443.5 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,430.0 | 2,226.5 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,918.5 | 11,006.5 | 1.99× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,947.0 | 2,483.0 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,227.0 | 1,619.5 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 406.9 | 204.2 | 1.99× faster |
| true divide | 3 elements | 358.3 | 179.7 | 1.99× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,058.5 | 2,536.5 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,645.0 | 2,329.0 | 1.99× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,028.5 | 3,022.0 | 1.99× faster |
| column stack | 1,024 elements | 2,651.3 | 1,326.9 | 2.00× faster |
| arctan2 | 3 elements | 411.5 | 205.8 | 2.00× faster |
| log1p | 3 elements | 383.9 | 191.9 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.0 | 541.0 | 2.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,438.1 | 13,674.9 | 2.01× faster |
| absolute | 1,024 elements | 598.7 | 298.2 | 2.01× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,088.5 | 3,032.5 | 2.01× faster |
| rad2deg | 3 elements | 335.3 | 166.9 | 2.01× faster |
| logical or | 3 elements | 384.4 | 190.8 | 2.01× faster |
| Output reuse: divide | 8 × 3, float64 | 658.0 | 326.6 | 2.01× faster |
| empty like | 1,024 elements | 313.3 | 155.4 | 2.02× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,140.0 | 2,548.0 | 2.02× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,097.5 | 544.0 | 2.02× faster |
| 3D vector addition | pre-existing rows | 405.5 | 200.7 | 2.02× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.5 | 545.0 | 2.02× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,225.0 | 605.5 | 2.02× faster |
| bitwise or | 1,024 elements | 744.6 | 368.0 | 2.02× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,281.0 | 1,621.5 | 2.02× faster |
| 2D vector addition | pre-existing rows | 406.1 | 200.3 | 2.03× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,089.5 | 536.5 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,921.0 | 11,281.5 | 2.03× faster |
| Arguments: bincount weights | 8 elements | 566.7 | 278.9 | 2.03× faster |
| exp | 3 elements | 374.6 | 184.0 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 406.7 | 199.7 | 2.04× faster |
| log2 | 3 elements | 378.6 | 185.9 | 2.04× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,355.0 | 1,155.5 | 2.04× faster |
| Arguments: empty like shape | 512 × 3, float64 | 491.8 | 241.3 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,472.0 | 1,703.5 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,474.5 | 2,194.5 | 2.04× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 768.5 | 376.5 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,265.0 | 2,579.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,586.0 | 1,755.5 | 2.04× faster |
| divide | 3 elements | 365.3 | 178.8 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,223.5 | 2,064.0 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,686.5 | 2,290.0 | 2.05× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 455.5 | 222.5 | 2.05× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,212.0 | 591.0 | 2.05× faster |
| log | 3 elements | 374.1 | 182.4 | 2.05× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 535.5 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,148.5 | 10,789.0 | 2.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,974.5 | 5,831.9 | 2.05× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,203.5 | 585.5 | 2.06× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,422.5 | 1,178.5 | 2.06× faster |
| array split | 1,024 elements | 5,704.3 | 2,773.1 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,136.5 | 1,524.5 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,534.5 | 2,203.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,799.5 | 3,775.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,320.5 | 1,607.0 | 2.07× faster |
| degrees | 3 elements | 336.7 | 162.7 | 2.07× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 765.2 | 369.4 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,403.5 | 10,809.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,866.0 | 11,028.0 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,837.5 | 885.0 | 2.08× faster |
| radians | 3 elements | 336.1 | 161.8 | 2.08× faster |
| cumprod | 1,024 elements | 5,270.1 | 2,536.3 | 2.08× faster |
| integer divmod | 3 elements, int64 | 930.5 | 447.4 | 2.08× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 770.4 | 370.3 | 2.08× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,274.5 | 612.5 | 2.08× faster |
| Output reuse: add | 8 × 3, float64 | 666.5 | 320.2 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,237.5 | 1,553.5 | 2.08× faster |
| arctan | 3 elements | 375.8 | 180.3 | 2.08× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,871.0 | 1,856.0 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,567.5 | 6,025.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,285.5 | 10,682.0 | 2.09× faster |
| Output reuse: take | 8 × 3, float64 | 1,781.2 | 853.7 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,049.5 | 1,461.5 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,469.5 | 1,662.5 | 2.09× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 640.5 | 306.5 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,922.0 | 3,308.5 | 2.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.5 | 526.0 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,346.5 | 643.5 | 2.09× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,221.5 | 583.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,097.0 | 1,477.5 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,584.5 | 2,664.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,909.0 | 2,340.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,605.5 | 1,718.5 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 789.7 | 376.2 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,819.0 | 3,248.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,633.0 | 2,682.5 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,778.5 | 3,228.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 410.9 | 195.5 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,687.5 | 802.5 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 708.0 | 336.5 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.5 | 574.0 | 2.11× faster |
| prod | 1,024 elements | 2,412.4 | 1,143.9 | 2.11× faster |
| deg2rad | 3 elements | 336.7 | 159.3 | 2.11× faster |
| isneginf | 1,024 elements | 1,759.5 | 832.1 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,233.0 | 583.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.0 | 516.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,719.5 | 2,228.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,554.0 | 3,565.5 | 2.12× faster |
| split | 1,024 elements | 6,114.2 | 2,875.9 | 2.13× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,214.0 | 571.0 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,134.5 | 533.0 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,356.0 | 637.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,213.5 | 570.0 | 2.13× faster |
| Output reuse: multiply | 8 × 3, float64 | 673.9 | 316.0 | 2.13× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,229.0 | 575.0 | 2.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,940.5 | 2,304.7 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.5 | 563.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,839.0 | 2,256.0 | 2.14× faster |
| operator.divmod | 3 elements | 1,007.3 | 469.1 | 2.15× faster |
| 2D vector component-wise division | pre-existing rows | 393.1 | 182.7 | 2.15× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.5 | 524.0 | 2.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,186.3 | 1,476.5 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,200.5 | 1,482.0 | 2.16× faster |
| signbit | 3 elements | 370.4 | 171.1 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,219.5 | 1,486.5 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,027.0 | 2,320.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.0 | 514.5 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,327.5 | 612.5 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,868.5 | 2,243.5 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,121.5 | 516.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 505.0 | 2.17× faster |
| sqrt out | 8 elements | 372.2 | 171.1 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,266.5 | 582.0 | 2.18× faster |
| integer remainder | 3 elements, int64 | 390.4 | 179.3 | 2.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,026.0 | 2,767.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 392.5 | 180.2 | 2.18× faster |
| copy | 3 elements | 428.2 | 196.5 | 2.18× faster |
| where(condition): 2d | 8 × 2 | 709.3 | 325.4 | 2.18× faster |
| integer mod | 3 elements, int64 | 391.8 | 179.4 | 2.18× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,270.5 | 581.5 | 2.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,132.0 | 2,806.5 | 2.18× faster |
| Array method: flatten | 3 elements | 284.3 | 130.1 | 2.19× faster |
| Output reuse: subtract | 8 × 3, float64 | 687.9 | 314.6 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 718.5 | 328.5 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,158.5 | 529.5 | 2.19× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,194.5 | 545.5 | 2.19× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,473.5 | 1,129.4 | 2.19× faster |
| Output reuse: maximum | 8 × 3, float64 | 683.5 | 311.5 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,244.0 | 1,477.5 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.5 | 591.0 | 2.20× faster |
| isnan | 3 elements | 377.8 | 171.6 | 2.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,523.5 | 5,687.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.5 | 608.5 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,333.0 | 604.5 | 2.21× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,299.5 | 589.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,295.5 | 1,493.5 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,265.5 | 573.5 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 394.1 | 178.5 | 2.21× faster |
| Output reuse: minimum | 8 × 3, float64 | 691.2 | 312.8 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.5 | 1,445.0 | 2.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.0 | 505.5 | 2.22× faster |
| Output reuse: isfinite | 8 × 3, float64 | 398.8 | 179.6 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,823.5 | 1,721.5 | 2.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,129.5 | 1,403.5 | 2.23× faster |
| squared distance | 1,024 elements | 1,701.2 | 762.8 | 2.23× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,847.5 | 2,172.0 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,371.5 | 614.0 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,390.5 | 622.5 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,177.5 | 1,422.5 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,723.0 | 771.0 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,322.5 | 591.5 | 2.24× faster |
| right shift | 3 elements | 372.3 | 166.3 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,921.0 | 1,303.5 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,787.0 | 1,686.0 | 2.25× faster |
| Output reuse: invert | 8 × 3, int64 | 379.5 | 168.6 | 2.25× faster |
| Array method: copy | 3 elements | 290.5 | 129.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,453.0 | 645.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,918.5 | 2,179.5 | 2.26× faster |
| isfinite | 3 elements | 380.1 | 168.4 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,346.5 | 596.0 | 2.26× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,356.5 | 600.0 | 2.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,813.0 | 1,686.0 | 2.26× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,150.0 | 507.5 | 2.27× faster |
| Output reuse: isinf | 8 × 3, float64 | 405.3 | 178.8 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,104.0 | 927.5 | 2.27× faster |
| copysign | 1,024 elements | 1,261.4 | 555.3 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,968.0 | 2,186.5 | 2.27× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,290.0 | 567.5 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,917.0 | 1,721.5 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,059.0 | 904.5 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,745.5 | 7,793.5 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,338.0 | 587.5 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,887.0 | 828.0 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,292.5 | 567.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,454.0 | 11,160.0 | 2.28× faster |
| arange | 3 elements | 374.2 | 164.0 | 2.28× faster |
| Output reuse: abs | 8 × 3, float64 | 392.1 | 171.8 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,912.0 | 1,714.0 | 2.28× faster |
| integer power | 3 elements, int64 | 372.4 | 163.1 | 2.28× faster |
| where(condition): 1d | 512 elements | 1,496.3 | 654.9 | 2.28× faster |
| left shift | 3 elements | 376.8 | 164.8 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,748.0 | 2,075.5 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 737.0 | 322.0 | 2.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,605.4 | 2,448.3 | 2.29× faster |
| array split | 3 elements | 4,995.7 | 2,181.8 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,631.5 | 11,191.5 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,306.0 | 1,442.5 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 655.5 | 286.0 | 2.29× faster |
| Output reuse: right shift | 8 × 3, int64 | 772.8 | 337.0 | 2.29× faster |
| isinf | 3 elements | 389.2 | 169.7 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,863.0 | 2,120.0 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 389.4 | 169.7 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,309.5 | 570.0 | 2.30× faster |
| hypot | 3 elements | 385.1 | 167.6 | 2.30× faster |
| integer not equal | 3 elements, int64 | 373.4 | 162.4 | 2.30× faster |
| integer pow | 3 elements, int64 | 370.3 | 160.9 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,298.5 | 564.0 | 2.30× faster |
| Array protocol: pickle | 3 int64 elements | 4,188.6 | 1,817.0 | 2.31× faster |
| integer equal | 3 elements, int64 | 373.7 | 162.0 | 2.31× faster |
| integer less equal | 3 elements, int64 | 374.3 | 162.1 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,805.0 | 1,647.0 | 2.31× faster |
| bitwise xor | 3 elements | 377.5 | 163.4 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,140.0 | 1,359.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,462.0 | 1,496.0 | 2.31× faster |
| not equal | 3 elements | 386.0 | 166.7 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,808.5 | 781.0 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,028.5 | 2,168.0 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,769.5 | 1,192.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,005.0 | 2,153.5 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,020.5 | 2,159.5 | 2.32× faster |
| floor | 3 elements | 345.5 | 148.6 | 2.33× faster |
| less equal | 3 elements | 386.0 | 165.8 | 2.33× faster |
| equal | 3 elements | 386.9 | 166.1 | 2.33× faster |
| unravel index | 3 elements | 740.8 | 317.3 | 2.33× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,027.8 | 1,724.8 | 2.34× faster |
| all | 1,024 elements | 2,058.6 | 879.1 | 2.34× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,165.5 | 497.5 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,930.0 | 1,250.5 | 2.34× faster |
| greater | 3 elements | 386.8 | 164.9 | 2.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,306.2 | 556.8 | 2.35× faster |
| greater equal | 3 elements | 387.0 | 164.9 | 2.35× faster |
| Arguments: interp period | 512 elements | 17,539.6 | 7,473.4 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,827.5 | 2,054.0 | 2.35× faster |
| less | 3 elements | 386.7 | 164.5 | 2.35× faster |
| ceil | 3 elements | 346.1 | 147.2 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,889.0 | 1,228.5 | 2.35× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 668.5 | 284.0 | 2.35× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 690.0 | 293.0 | 2.35× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,732.3 | 2,433.0 | 2.36× faster |
| Output reuse: left shift | 8 × 3, int64 | 779.0 | 330.5 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 393.3 | 166.8 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,244.0 | 2,223.5 | 2.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,294.5 | 548.5 | 2.36× faster |
| integer less | 3 elements, int64 | 383.9 | 162.6 | 2.36× faster |
| tan | 3 elements | 349.7 | 148.0 | 2.36× faster |
| integer add | 3 elements, int64 | 368.2 | 155.8 | 2.36× faster |
| Output reuse: signbit | 8 × 3, float64 | 415.5 | 175.8 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,227.0 | 8,125.0 | 2.37× faster |
| vstack | 1,024 elements | 2,304.2 | 972.9 | 2.37× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,182.5 | 920.5 | 2.37× faster |
| logical and | 3 elements | 380.9 | 160.1 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,448.0 | 8,169.0 | 2.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 740.5 | 311.0 | 2.38× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,245.9 | 1,363.1 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,368.6 | 994.4 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,257.5 | 527.5 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,202.0 | 2,182.0 | 2.38× faster |
| split | 3 elements | 5,452.8 | 2,286.1 | 2.39× faster |
| integer subtract | 3 elements, int64 | 369.0 | 154.5 | 2.39× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,364.0 | 570.5 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,379.0 | 7,687.0 | 2.39× faster |
| nonzero | 3 elements | 500.7 | 208.9 | 2.40× faster |
| cos | 3 elements | 349.6 | 145.8 | 2.40× faster |
| integer multiply | 3 elements, int64 | 369.8 | 154.0 | 2.40× faster |
| minimum | 3 elements | 390.2 | 162.4 | 2.40× faster |
| Output reuse: fabs | 8 × 3, float64 | 409.0 | 170.2 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,350.0 | 561.5 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,346.5 | 2,222.5 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,244.0 | 517.0 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 413.4 | 171.8 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,594.5 | 11,050.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,371.0 | 10,531.0 | 2.41× faster |
| 3D vector negation | pre-existing rows | 373.2 | 154.9 | 2.41× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,524.0 | 632.5 | 2.41× faster |
| sin | 3 elements | 349.0 | 144.8 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,966.6 | 1,229.0 | 2.41× faster |
| transpose | 1 × 3 | 361.6 | 149.7 | 2.42× faster |
| Output reuse: negative | 8 × 3, float64 | 410.3 | 169.7 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,361.0 | 2,217.0 | 2.42× faster |
| transpose | 16 × 64 | 363.3 | 150.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,244.0 | 1,338.5 | 2.42× faster |
| divmod | 3 elements | 934.0 | 385.2 | 2.42× faster |
| operator.floordiv | 3 elements | 420.9 | 173.5 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,324.5 | 545.5 | 2.43× faster |
| Output reuse: vecdot | 8 × 3, float64 | 922.7 | 379.6 | 2.43× faster |
| Output reuse: round | 8 × 3, float64 | 951.1 | 391.1 | 2.43× faster |
| integer pow | 1,024 elements, int64 | 2,351.1 | 965.4 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 788.0 | 323.5 | 2.44× faster |
| shape | 1,024 elements | 204.4 | 83.7 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.5 | 1,869.0 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,203.5 | 1,719.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,779.5 | 726.5 | 2.45× faster |
| Array method: copy | 1,024 elements | 459.8 | 187.6 | 2.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,353.0 | 551.0 | 2.46× faster |
| result type | 1,024 elements | 183.4 | 74.6 | 2.46× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,550.8 | 1,037.3 | 2.46× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 686.0 | 278.9 | 2.46× faster |
| result type | 3 elements | 184.5 | 74.8 | 2.47× faster |
| arccos | 3 elements | 344.5 | 139.6 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 682.0 | 276.0 | 2.47× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,569.0 | 1,848.5 | 2.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,360.0 | 550.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,926.0 | 1,182.5 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 768.0 | 309.5 | 2.48× faster |
| isscalar | 3 elements | 684.4 | 275.6 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 682.5 | 274.5 | 2.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,004.0 | 1,206.5 | 2.49× faster |
| shape | 3 elements | 204.8 | 82.1 | 2.49× faster |
| isscalar | 1,024 elements | 685.7 | 274.6 | 2.50× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 901.8 | 360.9 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,010.5 | 1,204.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.5 | 560.0 | 2.50× faster |
| interp.unordered | 3 elements | 784.7 | 313.7 | 2.50× faster |
| integer operator.power | 1,024 elements, int64 | 2,401.4 | 959.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,298.5 | 518.5 | 2.50× faster |
| Array method: flatten | 1,024 elements | 466.0 | 186.0 | 2.51× faster |
| integer operator.power | 3 elements, int64 | 391.3 | 156.1 | 2.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,050.0 | 1,615.5 | 2.51× faster |
| maximum | 3 elements | 404.1 | 161.1 | 2.51× faster |
| diff | 1,024 elements | 2,295.1 | 910.4 | 2.52× faster |
| reshape | 1,024 elements | 628.7 | 249.2 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,614.0 | 3,409.5 | 2.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,973.5 | 1,571.0 | 2.53× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,299.6 | 10,397.2 | 2.53× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,342.5 | 530.5 | 2.53× faster |
| Array method: astype | 3 elements | 363.4 | 143.4 | 2.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.5 | 562.5 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,376.0 | 3,303.5 | 2.54× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 704.0 | 277.5 | 2.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,125.5 | 3,201.5 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,457.5 | 573.0 | 2.54× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,007.9 | 789.0 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,368.5 | 537.0 | 2.55× faster |
| operator.right shift | 3 elements | 401.5 | 157.3 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,305.0 | 511.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,547.0 | 1,780.0 | 2.55× faster |
| integer operator.bitwise or | 3 elements, int64 | 402.1 | 157.4 | 2.55× faster |
| operator.xor | 3 elements | 402.1 | 157.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,638.0 | 1,420.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,894.0 | 1,129.5 | 2.56× faster |
| bitwise not | 3 elements | 340.5 | 132.7 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,693.0 | 1,439.0 | 2.57× faster |
| bitwise invert | 3 elements | 340.6 | 132.7 | 2.57× faster |
| integer positive | 3 elements, int64 | 338.6 | 131.9 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,261.0 | 1,270.0 | 2.57× faster |
| unique: return counts | 512 elements | 13,256.4 | 5,162.6 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,367.5 | 531.5 | 2.57× faster |
| invert | 3 elements | 340.4 | 132.3 | 2.57× faster |
| Output reuse: hypot | 8 × 3, float64 | 845.6 | 328.6 | 2.57× faster |
| integer operator.equal | 3 elements, int64 | 401.8 | 156.1 | 2.57× faster |
| repeat | 1,024 elements | 2,818.5 | 1,094.3 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,335.0 | 518.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,274.0 | 9,413.5 | 2.58× faster |
| integer operator.bitwise and | 3 elements, int64 | 400.0 | 155.1 | 2.58× faster |
| logical not | 3 elements | 344.3 | 133.5 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,670.0 | 1,423.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,146.0 | 1,219.5 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,722.0 | 2,217.5 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,273.5 | 493.5 | 2.58× faster |
| integer operator.less | 3 elements, int64 | 402.5 | 155.9 | 2.58× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 965.9 | 374.0 | 2.58× faster |
| integer operator.greater equal | 3 elements, int64 | 401.5 | 155.4 | 2.58× faster |
| integer operator.not equal | 3 elements, int64 | 402.2 | 155.6 | 2.58× faster |
| matmul | 1,024 elements | 870.6 | 336.6 | 2.59× faster |
| 2D vector unary plus | pre-existing rows | 360.9 | 139.5 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,345.5 | 1,679.5 | 2.59× faster |
| copy | 1,024 elements | 683.5 | 264.1 | 2.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,606.0 | 2,165.5 | 2.59× faster |
| positive | 3 elements | 341.4 | 131.8 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,417.0 | 9,038.5 | 2.59× faster |
| integer operator.greater | 3 elements, int64 | 401.5 | 154.9 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,671.5 | 1,415.5 | 2.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,354.0 | 521.5 | 2.60× faster |
| full like | 3 elements | 877.6 | 338.0 | 2.60× faster |
| operator.left shift | 3 elements | 405.6 | 156.1 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,759.5 | 2,215.5 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,710.5 | 1,426.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,976.5 | 9,597.0 | 2.60× faster |
| sign | 3 elements | 348.7 | 133.9 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,318.0 | 506.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,069.0 | 1,560.5 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,284.0 | 492.0 | 2.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,410.0 | 539.0 | 2.62× faster |
| integer negative | 3 elements, int64 | 346.4 | 132.4 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,728.5 | 2,951.0 | 2.62× faster |
| interp | 3 elements | 805.1 | 306.7 | 2.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,748.5 | 2,951.0 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 5,488.5 | 2,090.2 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,651.5 | 2,152.0 | 2.63× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,247.5 | 1,236.5 | 2.63× faster |
| integer abs | 3 elements, int64 | 338.4 | 128.8 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,706.5 | 1,409.0 | 2.63× faster |
| integer absolute | 3 elements, int64 | 338.9 | 128.6 | 2.64× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,511.0 | 573.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,024.5 | 1,525.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,389.0 | 526.0 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 685.5 | 259.5 | 2.64× faster |
| where | 1,024 elements | 1,791.7 | 677.5 | 2.64× faster |
| linspace: dtype=int64 | 512 samples | 8,071.5 | 3,049.6 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,407.0 | 531.5 | 2.65× faster |
| integer operator.less equal | 3 elements, int64 | 412.8 | 155.9 | 2.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,028.0 | 2,653.0 | 2.65× faster |
| around.decimals | 3 elements | 2,297.4 | 867.1 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,368.0 | 1,647.5 | 2.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,119.5 | 2,685.0 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 690.0 | 260.0 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,403.0 | 1,658.0 | 2.66× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 614.7 | 231.3 | 2.66× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.2 | 150.2 | 2.66× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,355.5 | 1,632.0 | 2.67× faster |
| frombuffer.offset | 1,024 elements | 478.1 | 179.1 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,333.0 | 499.0 | 2.67× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,975.9 | 739.1 | 2.67× faster |
| frombuffer.offset | 3 elements | 476.5 | 178.2 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,182.0 | 1,189.5 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,805.5 | 1,420.5 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,930.0 | 2,212.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,365.0 | 9,078.5 | 2.68× faster |
| Output reuse: take | 512 × 3, float64 | 3,826.4 | 1,425.1 | 2.69× faster |
| integer operator.subtract | 3 elements, int64 | 394.9 | 146.9 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,917.0 | 2,198.0 | 2.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,027.5 | 4,836.0 | 2.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,275.0 | 473.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,779.0 | 1,401.5 | 2.70× faster |
| round.decimals | 3 elements | 2,320.8 | 859.2 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 413.4 | 152.9 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,325.0 | 490.0 | 2.70× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 895.5 | 331.0 | 2.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,009.0 | 372.0 | 2.71× faster |
| integer minimum | 3 elements, int64 | 382.1 | 140.6 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,285.0 | 1,206.5 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,332.5 | 488.5 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 999.0 | 366.0 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,020.5 | 373.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 365.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,411.0 | 1,244.0 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,352.0 | 492.5 | 2.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,407.5 | 512.5 | 2.75× faster |
| integer operator.multiply | 3 elements, int64 | 401.4 | 146.1 | 2.75× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,132.3 | 776.1 | 2.75× faster |
| integer operator.add | 3 elements, int64 | 405.2 | 147.4 | 2.75× faster |
| integer maximum | 3 elements, int64 | 381.9 | 138.9 | 2.75× faster |
| 2D vector negation | pre-existing rows | 372.8 | 135.3 | 2.76× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,412.7 | 875.4 | 2.76× faster |
| linspace: dtype=float64 | 512 samples | 6,224.1 | 2,256.8 | 2.76× faster |
| count nonzero | 3 elements | 272.4 | 98.6 | 2.76× faster |
| 3D vector absolute value | pre-existing rows | 349.7 | 126.2 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,244.0 | 1,170.5 | 2.77× faster |
| sqrt | 3 elements | 335.1 | 120.5 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,026.5 | 368.5 | 2.79× faster |
| fliplr | 1,024 elements | 352.0 | 126.1 | 2.79× faster |
| abs | 3 elements | 342.9 | 122.8 | 2.79× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,485.3 | 529.5 | 2.81× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,435.0 | 510.5 | 2.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,026.5 | 365.0 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,982.5 | 5,326.5 | 2.81× faster |
| vstack | 3 elements | 1,765.3 | 627.0 | 2.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 997.0 | 354.0 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,376.5 | 488.5 | 2.82× faster |
| reshape | 3 elements | 652.5 | 231.4 | 2.82× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,346.5 | 477.0 | 2.82× faster |
| fliplr | 3 elements | 347.9 | 123.2 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,471.5 | 1,229.0 | 2.82× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 915.5 | 323.5 | 2.83× faster |
| Arguments: unique equal nan | 512 elements | 11,725.3 | 4,138.0 | 2.83× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,907.0 | 5,611.0 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 347.3 | 122.5 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,390.5 | 1,195.5 | 2.84× faster |
| Array protocol: iter | 1,024 int64 elements | 29,530.5 | 10,389.3 | 2.84× faster |
| absolute | 3 elements | 349.9 | 122.7 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,395.0 | 1,190.5 | 2.85× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,007.0 | 353.0 | 2.85× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 986.5 | 345.5 | 2.86× faster |
| diag | 3 elements | 1,001.8 | 350.7 | 2.86× faster |
| sort | 3 elements, non-monotonic | 796.5 | 278.7 | 2.86× faster |
| integer operator.invert | 3 elements, int64 | 360.3 | 125.9 | 2.86× faster |
| Arguments: index range | 512 × 3, float64 | 26,991.3 | 9,429.8 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,382.5 | 482.5 | 2.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,362.5 | 475.5 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 996.5 | 347.5 | 2.87× faster |
| integer operator.positive | 3 elements, int64 | 359.2 | 124.9 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,306.5 | 1,495.5 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,328.5 | 461.0 | 2.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 981.5 | 340.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,362.0 | 1,509.5 | 2.89× faster |
| integer operator.negative | 3 elements, int64 | 365.8 | 126.5 | 2.89× faster |
| diag | 32 elements | 1,304.8 | 451.0 | 2.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,577.0 | 1,580.5 | 2.90× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,225.0 | 422.2 | 2.90× faster |
| 3D vector unary plus | pre-existing rows | 361.9 | 124.6 | 2.90× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,791.9 | 615.5 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,018.5 | 1,380.0 | 2.91× faster |
| negative | 3 elements | 351.0 | 120.5 | 2.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,514.0 | 1,547.0 | 2.92× faster |
| inner | 1,024 elements | 839.7 | 287.6 | 2.92× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,609.5 | 551.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,851.0 | 1,317.0 | 2.92× faster |
| integer positive | 1,024 elements, int64 | 588.4 | 201.2 | 2.92× faster |
| integer operator.absolute | 3 elements, int64 | 358.3 | 122.5 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,344.0 | 1,484.5 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,356.0 | 1,488.5 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 594.6 | 202.9 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,483.0 | 1,188.0 | 2.93× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,413.4 | 3,207.7 | 2.93× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,042.5 | 354.5 | 2.94× faster |
| column stack | 3 elements | 1,666.0 | 566.5 | 2.94× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,603.3 | 543.7 | 2.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,631.5 | 1,230.5 | 2.95× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,222.5 | 5,155.0 | 2.95× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,798.0 | 5,349.0 | 2.95× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,371.0 | 463.5 | 2.96× faster |
| integer divide | 3 elements, int64 | 873.0 | 294.3 | 2.97× faster |
| dot | 1,024 elements | 701.3 | 236.0 | 2.97× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,575.5 | 530.0 | 2.97× faster |
| argwhere | 1,024 elements | 5,578.4 | 1,874.1 | 2.98× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,637.5 | 1,222.0 | 2.98× faster |
| flatnonzero | 3 elements | 889.9 | 298.8 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,420.5 | 476.5 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,369.0 | 459.0 | 2.98× faster |
| eye | 2 × 2 | 1,025.1 | 343.1 | 2.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,125.5 | 4,385.5 | 2.99× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,201.7 | 4,410.5 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,353.5 | 452.0 | 2.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,304.5 | 435.5 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,265.9 | 756.1 | 3.00× faster |
| array equiv | 3 elements | 1,474.2 | 491.2 | 3.00× faster |
| Output reuse: radians | 512 × 3, float64 | 2,418.1 | 805.2 | 3.00× faster |
| operator.matmul | 1,024 elements | 897.7 | 297.5 | 3.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,369.0 | 453.0 | 3.02× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,771.0 | 1,578.5 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,373.5 | 454.0 | 3.03× faster |
| integer true divide | 3 elements, int64 | 891.4 | 294.4 | 3.03× faster |
| random.rand | 3 elements | 606.8 | 199.8 | 3.04× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,284.8 | 749.1 | 3.05× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,622.1 | 531.7 | 3.05× faster |
| bool | scalar 3 | 255.7 | 83.7 | 3.05× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,637.5 | 2,172.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,402.0 | 458.5 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,312.5 | 428.5 | 3.06× faster |
| broadcast arrays | 3 elements | 1,092.7 | 356.7 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.5 | 1,338.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,709.5 | 1,536.0 | 3.07× faster |
| isposinf | 1,024 elements | 2,205.8 | 718.7 | 3.07× faster |
| linspace: dtype=bool | 512 samples | 6,749.6 | 2,198.3 | 3.07× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,651.5 | 537.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,958.5 | 2,258.5 | 3.08× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,643.9 | 533.2 | 3.08× faster |
| bool | scalar 1,024 | 255.7 | 82.8 | 3.09× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,993.4 | 642.9 | 3.10× faster |
| integer operator.positive | 1,024 elements, int64 | 606.1 | 195.1 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,109.5 | 1,321.5 | 3.11× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,604.5 | 515.5 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,044.0 | 1,296.0 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,014.5 | 1,285.0 | 3.12× faster |
| broadcast arrays | 1,024 elements | 1,118.7 | 357.7 | 3.13× faster |
| array equal | 3 elements | 1,242.7 | 396.4 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,411.5 | 450.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,558.5 | 1,448.5 | 3.15× faster |
| integer greater | 3 elements, int64 | 533.9 | 168.9 | 3.16× faster |
| deg2rad | 1,024 elements | 1,725.2 | 545.5 | 3.16× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,791.0 | 1,196.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,386.5 | 436.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,964.0 | 1,246.5 | 3.18× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,534.0 | 1,425.5 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,397.0 | 1,379.5 | 3.19× faster |
| Output reuse: clip | 8 × 3, float64 | 2,002.7 | 627.7 | 3.19× faster |
| stack | 1,024 elements | 2,909.6 | 911.2 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,331.0 | 1,355.5 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,569.5 | 1,430.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,915.5 | 3,724.5 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,592.0 | 1,434.5 | 3.20× faster |
| integer operator.true divide | 3 elements, int64 | 910.1 | 284.2 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,548.0 | 1,417.0 | 3.21× faster |
| Output reuse: stack | 8 × 3, float64 | 2,404.8 | 748.9 | 3.21× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,667.5 | 519.0 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,106.5 | 1,278.0 | 3.21× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,592.5 | 1,426.5 | 3.22× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,607.7 | 498.7 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,176.5 | 1,294.5 | 3.23× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,192.3 | 2,229.1 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,051.5 | 1,561.0 | 3.24× faster |
| cumsum | 1,024 elements | 3,798.5 | 1,173.0 | 3.24× faster |
| squared length | 1,024 elements | 742.9 | 229.3 | 3.24× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,644.0 | 505.5 | 3.25× faster |
| nanmax | 1,024 elements, finite/NaN | 2,913.5 | 894.6 | 3.26× faster |
| in-place mod | 3 elements | 1,046.0 | 321.0 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,158.5 | 1,276.0 | 3.26× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,552.4 | 783.0 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,167.5 | 1,278.0 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,372.0 | 1,340.5 | 3.26× faster |
| radians | 1,024 elements | 1,752.7 | 536.0 | 3.27× faster |
| in-place bitwise or | 1,024 elements | 1,312.0 | 401.0 | 3.27× faster |
| moveaxis | 1 × 3 | 2,116.4 | 646.8 | 3.27× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 677.6 | 206.6 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,892.0 | 3,927.5 | 3.28× faster |
| distance | 1,024 elements | 2,654.6 | 808.4 | 3.28× faster |
| Arguments: index range | 8 × 3, float64 | 2,124.9 | 646.4 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,403.5 | 1,337.5 | 3.29× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 376.0 | 114.2 | 3.29× faster |
| trace | 32 × 32 | 1,027.9 | 311.9 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,847.5 | 1,468.5 | 3.30× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,846.9 | 1,770.1 | 3.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,097.0 | 1,238.5 | 3.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 682.8 | 206.2 | 3.31× faster |
| diff | 3 elements | 1,727.9 | 521.8 | 3.31× faster |
| linspace: retstep=True | 512 samples | 5,619.8 | 1,695.1 | 3.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,269.9 | 985.9 | 3.32× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,905.3 | 574.2 | 3.32× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,075.5 | 1,227.0 | 3.32× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,721.5 | 1,420.0 | 3.33× faster |
| full like | 1,024 elements | 1,137.4 | 341.2 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,254.5 | 1,574.5 | 3.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,681.5 | 1,402.0 | 3.34× faster |
| Output reuse: fmax | 8 × 3, float64 | 682.6 | 204.4 | 3.34× faster |
| Array method: prod | 3 elements | 698.0 | 209.0 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,812.5 | 3,835.5 | 3.34× faster |
| Output reuse: fmin | 8 × 3, float64 | 680.9 | 203.8 | 3.34× faster |
| moveaxis | 16 × 64 | 2,112.8 | 631.7 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,146.5 | 3,631.0 | 3.35× faster |
| in-place floor divide | 3 elements | 1,067.5 | 319.0 | 3.35× faster |
| Output reuse: positive | 512 × 3, float64 | 1,008.9 | 301.3 | 3.35× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,175.2 | 350.3 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,881.5 | 3,540.0 | 3.36× faster |
| ones like | 1,024 elements | 1,396.8 | 416.1 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,522.0 | 1,343.5 | 3.37× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,165.5 | 1,237.5 | 3.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,532.5 | 1,344.5 | 3.37× faster |
| full | 1,024 elements | 989.3 | 293.4 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,130.0 | 3,890.0 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,991.1 | 883.6 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,978.0 | 3,523.5 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,238.0 | 3,599.5 | 3.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,945.0 | 571.1 | 3.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,205.5 | 353.5 | 3.41× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,498.0 | 438.0 | 3.42× faster |
| Array method: any | 3 elements | 1,149.2 | 335.0 | 3.43× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,026.0 | 879.4 | 3.44× faster |
| outer | 1,024 elements | 12,000.6 | 3,476.9 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,364.5 | 395.0 | 3.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 924.2 | 267.5 | 3.45× faster |
| trace | 1 × 3 | 1,015.7 | 293.4 | 3.46× faster |
| ravel multi index | 3 elements | 905.9 | 260.5 | 3.48× faster |
| Array method: sum | 1,024 elements | 851.8 | 244.8 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,624.5 | 3,335.5 | 3.49× faster |
| eye | 32 × 32 | 1,495.2 | 428.8 | 3.49× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,362.5 | 1,248.5 | 3.49× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,246.0 | 356.5 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 918.2 | 262.5 | 3.50× faster |
| in-place power | 3 elements | 495.0 | 141.5 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,281.5 | 3,795.0 | 3.50× faster |
| int64 | scalar 3 | 291.7 | 83.3 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,289.5 | 3,502.5 | 3.51× faster |
| Output reuse: equal | 8 × 3, float64 | 668.3 | 190.3 | 3.51× faster |
| Output reuse: less equal | 8 × 3, float64 | 666.1 | 189.3 | 3.52× faster |
| Output reuse: greater | 8 × 3, float64 | 661.0 | 187.8 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,513.0 | 3,268.5 | 3.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,414.5 | 401.0 | 3.53× faster |
| take | 3 elements | 880.8 | 249.7 | 3.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,434.5 | 406.0 | 3.53× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,401.3 | 679.2 | 3.54× faster |
| Arguments: searchsorted right | 512 elements | 1,065.4 | 301.3 | 3.54× faster |
| int64 | scalar 1,024 | 292.2 | 82.6 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,055.0 | 3,403.5 | 3.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,685.0 | 1,039.6 | 3.54× faster |
| Output reuse: copysign | 8 × 3, float64 | 660.9 | 186.0 | 3.55× faster |
| intp | scalar 1,024 | 289.8 | 81.4 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,301.8 | 926.8 | 3.56× faster |
| intp | scalar 3 | 289.7 | 81.3 | 3.56× faster |
| Output reuse: less | 8 × 3, float64 | 668.1 | 187.3 | 3.57× faster |
| Output reuse: greater equal | 8 × 3, float64 | 662.7 | 185.5 | 3.57× faster |
| ones | 1,024 elements | 1,376.9 | 384.9 | 3.58× faster |
| Output reuse: not equal | 8 × 3, float64 | 683.1 | 190.8 | 3.58× faster |
| rollaxis | 16 × 64 | 625.7 | 174.6 | 3.58× faster |
| rollaxis | 1 × 3 | 625.2 | 174.1 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,440.0 | 3,462.0 | 3.59× faster |
| nanmin | 1,024 elements, finite/NaN | 2,877.2 | 799.3 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,723.5 | 1,311.5 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,631.5 | 3,496.0 | 3.61× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,584.3 | 715.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,029.5 | 3,873.0 | 3.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,585.0 | 1,810.5 | 3.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,346.5 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,639.5 | 1,273.5 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,587.0 | 3,179.0 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,166.0 | 3,885.5 | 3.65× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 883.0 | 242.0 | 3.65× faster |
| ix  | 1,024 elements | 1,971.7 | 540.3 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,518.5 | 3,421.5 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,901.5 | 3,797.5 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,122.5 | 3,854.5 | 3.66× faster |
| in-place bitwise xor | 1,024 elements | 1,288.5 | 351.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,669.0 | 1,816.5 | 3.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,693.5 | 1,823.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,580.5 | 3,153.5 | 3.67× faster |
| cross | 1,024 × 3 | 23,731.2 | 6,439.6 | 3.69× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,561.2 | 422.8 | 3.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,940.5 | 1,332.0 | 3.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,641.0 | 1,517.0 | 3.72× faster |
| integer greater equal | 3 elements, int64 | 953.2 | 256.0 | 3.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,381.5 | 1,441.5 | 3.73× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,497.2 | 1,734.5 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,629.0 | 1,232.0 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,793.5 | 1,271.0 | 3.77× faster |
| ix  | 3 elements | 1,969.1 | 520.1 | 3.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,761.5 | 992.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,465.0 | 3,023.5 | 3.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,940.5 | 1,038.5 | 3.79× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,012.2 | 1,056.1 | 3.80× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,370.5 | 1,411.5 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,653.5 | 3,577.5 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,076.5 | 1,067.5 | 3.82× faster |
| Array protocol: iter | 3 int64 elements | 578.2 | 151.3 | 3.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,640.0 | 1,473.5 | 3.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,804.5 | 6,997.9 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,470.5 | 3,514.5 | 3.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.5 | 1,407.0 | 3.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,495.1 | 909.9 | 3.84× faster |
| rad2deg | 1,024 elements | 1,735.9 | 451.4 | 3.85× faster |
| Array method: min | 3 elements | 627.8 | 163.1 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,384.0 | 3,470.0 | 3.86× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,472.0 | 381.5 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,363.0 | 2,938.0 | 3.87× faster |
| degrees | 1,024 elements | 1,734.3 | 448.4 | 3.87× faster |
| in-place bitwise and | 1,024 elements | 1,290.0 | 332.0 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,408.0 | 3,441.5 | 3.90× faster |
| linspace: endpoint=False | 512 samples | 4,895.9 | 1,253.1 | 3.91× faster |
| identity | 2 × 2 | 1,441.2 | 367.3 | 3.92× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,600.3 | 407.4 | 3.93× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 874.7 | 222.4 | 3.93× faster |
| Array method: max | 3 elements | 650.6 | 165.4 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,323.0 | 1,606.5 | 3.94× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,399.5 | 355.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,143.0 | 1,304.0 | 3.94× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,267.0 | 320.0 | 3.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,514.0 | 1,392.5 | 3.96× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,390.0 | 351.0 | 3.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,166.0 | 1,301.0 | 3.97× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,284.0 | 1,076.5 | 3.98× faster |
| expand dims | 3 elements | 1,288.4 | 323.7 | 3.98× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,849.0 | 1,468.5 | 3.98× faster |
| identity | 32 × 32 | 1,924.2 | 482.1 | 3.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 948.8 | 237.5 | 3.99× faster |
| expand dims | 1,024 elements | 1,296.0 | 324.1 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,317.5 | 579.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,301.0 | 574.5 | 4.01× faster |
| 2D vector addition | indexed row, tuple as right operand | 882.8 | 220.0 | 4.01× faster |
| stack | 3 elements | 2,011.2 | 501.2 | 4.01× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 884.9 | 219.2 | 4.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,792.5 | 1,433.5 | 4.04× faster |
| broadcast shapes | 3 elements | 1,127.6 | 278.8 | 4.04× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,275.0 | 1,056.5 | 4.05× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 903.7 | 223.2 | 4.05× faster |
| positive | 1,024 elements | 810.3 | 200.1 | 4.05× faster |
| Output reuse: sum | 512 × 3, float64 | 8,861.6 | 2,185.7 | 4.05× faster |
| broadcast shapes | 1,024 elements | 1,133.8 | 278.9 | 4.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,190.5 | 1,273.5 | 4.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,415.5 | 592.5 | 4.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 878.5 | 215.3 | 4.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,980.0 | 973.5 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 903.4 | 220.7 | 4.09× faster |
| 2D vector addition | indexed row, tuple as left operand | 906.7 | 221.3 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,968.0 | 1,455.0 | 4.10× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,405.0 | 586.0 | 4.10× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,195.0 | 534.5 | 4.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,430.0 | 591.0 | 4.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,372.5 | 576.5 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,479.0 | 602.0 | 4.12× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,756.9 | 2,369.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,104.5 | 1,480.5 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 911.1 | 220.9 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,415.0 | 585.0 | 4.13× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,643.0 | 1,366.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,283.5 | 552.0 | 4.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,602.0 | 1,354.0 | 4.14× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 903.3 | 218.3 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,396.0 | 579.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,596.5 | 625.5 | 4.15× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,481.0 | 597.0 | 4.16× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,548.5 | 610.0 | 4.18× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 588.0 | 4.18× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,717.2 | 2,081.0 | 4.19× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 922.6 | 220.2 | 4.19× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,541.0 | 605.0 | 4.20× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,938.9 | 2,365.2 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 935.4 | 222.1 | 4.21× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,597.0 | 378.0 | 4.22× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,510.5 | 593.5 | 4.23× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,744.0 | 411.5 | 4.24× faster |
| determinant | 32 × 32 | 9,708.3 | 2,289.0 | 4.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,246.0 | 1,236.0 | 4.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,351.5 | 554.0 | 4.24× faster |
| ones | 3 elements | 955.5 | 225.1 | 4.24× faster |
| 3D vector addition | indexed row, tuple as right operand | 935.6 | 220.1 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,465.0 | 343.5 | 4.26× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,286.5 | 536.0 | 4.27× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,775.5 | 416.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,750.5 | 1,346.5 | 4.27× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,523.0 | 590.0 | 4.28× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,442.0 | 571.0 | 4.28× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,310.0 | 540.1 | 4.28× faster |
| linalg.det | 32 × 32 | 9,770.4 | 2,282.8 | 4.28× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 926.1 | 216.1 | 4.29× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 940.8 | 219.3 | 4.29× faster |
| hstack | 1,024 elements | 2,306.2 | 536.7 | 4.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,517.5 | 585.5 | 4.30× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,467.8 | 3,130.9 | 4.30× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,315.5 | 538.0 | 4.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,360.5 | 548.0 | 4.31× faster |
| repeat | 3 elements | 847.8 | 196.8 | 4.31× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,912.0 | 6,708.0 | 4.31× faster |
| 3D vector addition | indexed row, tuple as left operand | 955.8 | 221.5 | 4.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,502.0 | 579.5 | 4.32× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,615.0 | 605.5 | 4.32× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,883.5 | 6,686.5 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,611.0 | 604.0 | 4.32× faster |
| meshgrid | two 32-element vectors | 11,439.7 | 2,642.7 | 4.33× faster |
| Arguments: searchsorted right | 8 elements | 1,039.9 | 240.1 | 4.33× faster |
| broadcast to | 3 elements | 2,069.5 | 477.7 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,398.0 | 322.5 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,763.0 | 637.0 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,450.0 | 563.5 | 4.35× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,394.0 | 549.5 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,594.0 | 595.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,795.5 | 1,327.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,792.5 | 639.0 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,441.0 | 558.5 | 4.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,438.5 | 557.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,584.5 | 589.5 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,699.0 | 615.0 | 4.39× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,690.5 | 613.0 | 4.39× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,817.2 | 413.9 | 4.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,510.0 | 1,254.5 | 4.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,326.0 | 529.5 | 4.39× faster |
| full | 3 elements | 721.6 | 164.0 | 4.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,462.0 | 559.5 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,601.0 | 1,272.0 | 4.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,446.0 | 555.0 | 4.41× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,030.5 | 687.6 | 4.41× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,270.5 | 515.0 | 4.41× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,456.0 | 557.0 | 4.41× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,507.0 | 568.0 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,440.0 | 1,230.5 | 4.42× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,538.0 | 574.0 | 4.42× faster |
| Array method: any | 1,024 elements | 1,468.2 | 331.4 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,683.5 | 605.5 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,596.5 | 585.0 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,838.0 | 1,089.5 | 4.44× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,666.0 | 600.0 | 4.44× faster |
| vecdot | 3 elements | 705.2 | 158.7 | 4.44× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,610.8 | 1,937.1 | 4.45× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,456.5 | 552.0 | 4.45× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,852.9 | 416.3 | 4.45× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,847.0 | 639.0 | 4.46× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,215.0 | 497.0 | 4.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,674.5 | 1,048.5 | 4.46× faster |
| broadcast to | 1,024 elements | 2,135.5 | 478.7 | 4.46× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 594.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,453.0 | 549.5 | 4.46× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,289.0 | 512.5 | 4.47× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,276.0 | 509.5 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,770.0 | 620.0 | 4.47× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,706.5 | 605.5 | 4.47× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,605.0 | 581.5 | 4.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,552.5 | 568.5 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,750.0 | 1,280.5 | 4.49× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,299.4 | 288.9 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,462.5 | 546.5 | 4.51× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,354.5 | 521.0 | 4.52× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,737.0 | 605.0 | 4.52× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,402.5 | 310.0 | 4.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,882.9 | 636.8 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,254.0 | 276.5 | 4.54× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 857.5 | 189.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,489.5 | 548.5 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,555.5 | 563.0 | 4.54× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,370.0 | 522.0 | 4.54× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,402.5 | 529.0 | 4.54× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,578.0 | 567.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,304.0 | 506.5 | 4.55× faster |
| matmul | 3 elements | 764.7 | 168.1 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,690.5 | 1,250.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,327.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,684.5 | 1,246.0 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,206.5 | 264.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,454.0 | 536.5 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,493.0 | 545.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,608.0 | 570.0 | 4.58× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,636.0 | 576.0 | 4.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,335.5 | 509.5 | 4.58× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,723.0 | 594.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,533.5 | 552.0 | 4.59× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,504.0 | 545.5 | 4.59× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,427.0 | 528.5 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,240.5 | 270.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,666.5 | 1,232.0 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,706.5 | 587.5 | 4.61× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,674.8 | 580.4 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,636.0 | 571.5 | 4.61× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,382.5 | 516.5 | 4.61× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,527.5 | 547.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,509.5 | 542.5 | 4.63× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,521.5 | 545.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,400.0 | 517.5 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,660.0 | 1,219.5 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,309.5 | 497.0 | 4.65× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,285.3 | 276.3 | 4.65× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,530.0 | 543.5 | 4.66× faster |
| Output reuse: std | 512 × 3, float64 | 29,389.9 | 6,310.5 | 4.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,578.5 | 553.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,384.0 | 511.5 | 4.66× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 949.4 | 203.3 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,224.0 | 262.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,663.5 | 569.5 | 4.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,406.0 | 514.0 | 4.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,774.4 | 592.4 | 4.68× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,311.1 | 279.6 | 4.69× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,664.0 | 567.5 | 4.69× faster |
| fabs | 1,024 elements | 1,762.7 | 375.0 | 4.70× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 889.5 | 189.0 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,238.0 | 263.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,335.5 | 496.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,673.0 | 567.5 | 4.71× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,456.5 | 1,158.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,569.0 | 544.5 | 4.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,509.6 | 743.5 | 4.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 944.5 | 199.5 | 4.73× faster |
| interp.unordered | 1,024 elements | 61,525.3 | 12,992.2 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 706.1 | 149.1 | 4.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,994.7 | 632.1 | 4.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,517.0 | 742.3 | 4.74× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 895.5 | 189.0 | 4.74× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,671.0 | 563.0 | 4.74× faster |
| 2D vector addition | existing row, tuple as right operand | 701.7 | 147.5 | 4.76× faster |
| where | 3 elements | 845.5 | 177.7 | 4.76× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,513.0 | 528.0 | 4.76× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,385.5 | 291.0 | 4.76× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,560.5 | 536.5 | 4.77× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,460.3 | 1,143.6 | 4.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 700.1 | 146.6 | 4.78× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,889.9 | 395.7 | 4.78× faster |
| 2D vector subtraction | existing row, tuple as right operand | 698.7 | 146.2 | 4.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,453.5 | 513.0 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,626.5 | 549.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,848.0 | 1,220.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,674.0 | 1,184.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,477.0 | 516.5 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,762.5 | 576.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,588.5 | 539.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,706.5 | 563.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,666.5 | 555.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,698.0 | 561.5 | 4.80× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 710.8 | 147.9 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,865.0 | 1,218.0 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,746.5 | 1,191.0 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,895.5 | 1,218.5 | 4.84× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,716.0 | 561.0 | 4.84× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,109.5 | 5,184.0 | 4.84× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 970.5 | 200.0 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,216.0 | 250.5 | 4.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,986.0 | 820.7 | 4.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,732.6 | 766.9 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,502.5 | 514.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,204.5 | 1,067.5 | 4.88× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,313.5 | 474.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,928.5 | 1,214.5 | 4.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,518.0 | 515.0 | 4.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,165.5 | 1,259.0 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,210.5 | 247.0 | 4.90× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,772.0 | 565.5 | 4.90× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,611.0 | 532.5 | 4.90× faster |
| 2D vector addition | existing row, tuple as left operand | 734.8 | 149.8 | 4.91× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,691.5 | 547.5 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,688.5 | 546.5 | 4.92× faster |
| 2D vector subtraction | existing row, tuple as left operand | 730.1 | 148.3 | 4.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,776.0 | 563.0 | 4.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,460.0 | 498.5 | 4.93× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,858.0 | 6,050.4 | 4.93× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,535.8 | 1,932.0 | 4.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,391.5 | 1,090.5 | 4.94× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,668.0 | 539.5 | 4.95× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 962.5 | 194.5 | 4.95× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,487.0 | 502.5 | 4.95× faster |
| outer | 3 elements | 1,715.5 | 346.6 | 4.95× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,753.5 | 556.0 | 4.95× faster |
| unique: return index | 512 elements | 14,893.6 | 3,003.7 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as right operand | 728.2 | 146.7 | 4.96× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,321.5 | 3,690.8 | 4.96× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,160.0 | 1,039.0 | 4.97× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,577.0 | 518.5 | 4.97× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,296.5 | 260.5 | 4.98× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,821.7 | 5,985.9 | 4.98× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,631.0 | 528.0 | 4.98× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,233.5 | 247.0 | 4.99× faster |
| std | 1,024 elements | 11,058.1 | 2,210.6 | 5.00× faster |
| Output reuse: mean | 512 × 3, float64 | 11,543.0 | 2,304.5 | 5.01× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,348.5 | 1,067.5 | 5.01× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 716.9 | 143.0 | 5.01× faster |
| Arguments: std correction | 512 × 3, float64 | 29,874.5 | 5,957.8 | 5.01× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,510.0 | 500.5 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,503.0 | 499.0 | 5.02× faster |
| Output reuse: var | 512 × 3, float64 | 28,274.9 | 5,633.3 | 5.02× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,602.5 | 518.0 | 5.02× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 747.8 | 148.8 | 5.03× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,612.0 | 519.5 | 5.03× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,574.5 | 511.5 | 5.03× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,175.5 | 630.0 | 5.04× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,525.5 | 501.0 | 5.04× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,627.5 | 521.0 | 5.04× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,363.0 | 468.0 | 5.05× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,484.5 | 490.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,583.5 | 510.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,731.0 | 538.5 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,720.0 | 536.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,643.5 | 520.5 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,672.5 | 526.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,710.5 | 533.0 | 5.09× faster |
| 3D vector addition | existing row, tuple as left operand | 768.4 | 151.0 | 5.09× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,644.0 | 518.5 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,993.5 | 978.5 | 5.10× faster |
| meshgrid | two 3-element vectors | 10,052.3 | 1,967.1 | 5.11× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,627.0 | 513.5 | 5.12× faster |
| Array method: mean | 1,024 elements | 2,392.2 | 467.2 | 5.12× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,345.5 | 262.5 | 5.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 761.7 | 148.5 | 5.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,046.0 | 982.5 | 5.14× faster |
| 3D vector addition | existing row, tuple as right operand | 761.8 | 148.1 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,581.5 | 501.5 | 5.15× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,768.2 | 537.2 | 5.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 769.1 | 149.1 | 5.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 759.5 | 146.9 | 5.17× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 748.3 | 144.1 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 759.6 | 145.3 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,173.5 | 988.0 | 5.24× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,648.0 | 504.0 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,230.5 | 614.5 | 5.26× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,278.5 | 243.0 | 5.26× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,821.3 | 536.2 | 5.26× faster |
| searchsorted | 3 elements | 880.2 | 167.2 | 5.26× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,580.0 | 490.0 | 5.27× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,341.0 | 254.5 | 5.27× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,413.0 | 4,630.0 | 5.27× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,884.8 | 544.4 | 5.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,660.5 | 501.5 | 5.31× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,865.6 | 5,429.4 | 5.32× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,364.4 | 256.5 | 5.32× faster |
| Arguments: var correction | 512 × 3, float64 | 29,031.8 | 5,456.7 | 5.32× faster |
| array | 1,024 elements | 30,085.7 | 5,652.5 | 5.32× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,291.4 | 5,481.8 | 5.34× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,742.6 | 699.7 | 5.35× faster |
| nansum | 1,024 elements, finite/NaN | 7,260.2 | 1,353.3 | 5.36× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,409.9 | 445.4 | 5.41× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,512.5 | 461.0 | 5.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,778.5 | 1,241.0 | 5.46× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,475.1 | 1,366.6 | 5.47× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,554.0 | 466.5 | 5.47× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,627.1 | 1,566.6 | 5.51× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,087.5 | 916.0 | 5.55× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,954.4 | 531.9 | 5.55× faster |
| around | 3 elements | 946.9 | 169.8 | 5.58× faster |
| argmax | 3 elements | 888.2 | 156.6 | 5.67× faster |
| argsort | 3 elements, non-monotonic | 1,159.1 | 202.0 | 5.74× faster |
| operator.matmul | 3 elements | 769.0 | 131.9 | 5.83× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,771.4 | 981.7 | 5.88× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 4,143.5 | 701.5 | 5.91× faster |
| argmin | 3 elements | 904.4 | 152.9 | 5.91× faster |
| Array method: all | 3 elements | 1,041.9 | 176.1 | 5.92× faster |
| inner | 3 elements | 726.5 | 121.6 | 5.97× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,783.9 | 11,286.9 | 6.01× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,410.2 | 398.9 | 6.04× faster |
| Array method: mean | 3 elements | 1,966.5 | 324.0 | 6.07× faster |
| Array method: sum | 3 elements | 622.1 | 102.1 | 6.09× faster |
| interp.periodic | 3 elements | 9,256.7 | 1,517.5 | 6.10× faster |
| Arguments: interp period | 8 elements | 10,294.8 | 1,685.8 | 6.11× faster |
| isclose | 1,024 elements | 17,289.5 | 2,827.0 | 6.12× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,496.3 | 11,192.9 | 6.12× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,475.0 | 881.1 | 6.21× faster |
| zeros like: dtype=bool | 8 elements | 1,245.3 | 200.2 | 6.22× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 73,226.2 | 11,703.8 | 6.26× faster |
| Array protocol: repr | 1,024 int64 elements | 31,076.6 | 4,956.3 | 6.27× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,512.7 | 3,890.3 | 6.30× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,447.7 | 1,656.2 | 6.31× faster |
| ptp | 3 elements | 1,966.0 | 311.1 | 6.32× faster |
| zeros like: dtype=bool | 512 elements | 1,277.2 | 201.3 | 6.34× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,980.3 | 5,782.7 | 6.39× faster |
| 2D vector cross product | pre-existing rows | 471.9 | 73.4 | 6.43× faster |
| sum | 1,024 elements | 1,664.8 | 257.4 | 6.47× faster |
| tile | 1,024 elements | 2,883.8 | 443.1 | 6.51× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,885.0 | 596.5 | 6.51× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,023.5 | 615.5 | 6.54× faster |
| sum method: out | 512 × 4 × 3, float64 | 60,854.9 | 9,283.4 | 6.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,506.5 | 1,748.5 | 6.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,090.5 | 620.5 | 6.59× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,780.5 | 420.5 | 6.61× faster |
| zeros like: dtype=float | 8 elements | 1,227.6 | 185.6 | 6.61× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,346.9 | 2,012.5 | 6.63× faster |
| zeros like: dtype=float | 512 elements | 1,442.7 | 217.1 | 6.65× faster |
| in-place bitwise xor | 3 elements | 1,036.0 | 155.5 | 6.66× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,726.8 | 258.5 | 6.68× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,832.2 | 9,396.8 | 6.69× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,603.0 | 388.5 | 6.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,459.5 | 367.0 | 6.70× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,486.4 | 966.6 | 6.71× faster |
| zeros like: dtype=int | 8 elements | 1,250.2 | 186.0 | 6.72× faster |
| Output reuse: all | 512 × 3, float64 | 8,308.8 | 1,235.5 | 6.73× faster |
| ones like | 3 elements | 1,099.4 | 163.2 | 6.74× faster |
| zeros like: dtype=int | 512 elements | 1,475.1 | 218.0 | 6.77× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,726.9 | 253.9 | 6.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,045.1 | 2,945.1 | 6.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,514.1 | 661.2 | 6.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,793.5 | 408.5 | 6.84× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,539.0 | 662.1 | 6.86× faster |
| ravel multi index | 1,024 elements | 5,741.2 | 831.3 | 6.91× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,430.0 | 349.5 | 6.95× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,604.0 | 372.5 | 6.99× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,879.1 | 268.0 | 7.01× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,820.3 | 401.6 | 7.02× faster |
| Output reuse: sum | 8 × 3, float64 | 1,878.3 | 266.8 | 7.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,559.5 | 2,203.5 | 7.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,923.7 | 1,262.7 | 7.07× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,131.7 | 2,848.2 | 7.07× faster |
| in-place bitwise or | 3 elements | 1,006.0 | 141.0 | 7.13× faster |
| random.uniform | 3 elements | 1,748.1 | 243.3 | 7.18× faster |
| round | 3 elements | 941.9 | 130.5 | 7.22× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,982.8 | 274.0 | 7.24× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,308.9 | 180.5 | 7.25× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,496.7 | 618.4 | 7.27× faster |
| cumsum | 3 elements | 1,341.2 | 184.3 | 7.28× faster |
| in-place right shift | 3 elements | 1,028.0 | 140.5 | 7.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,272.5 | 2,079.5 | 7.34× faster |
| indices | 2 × 2 | 2,272.1 | 308.5 | 7.36× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,433.0 | 330.0 | 7.37× faster |
| hstack | 3 elements | 1,403.2 | 190.3 | 7.37× faster |
| isneginf | 3 elements | 1,243.0 | 167.7 | 7.41× faster |
| in-place bitwise and | 3 elements | 1,025.0 | 138.0 | 7.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,536.0 | 341.0 | 7.44× faster |
| Output reuse: amin | 512 × 3, float64 | 18,901.5 | 2,541.3 | 7.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,359.5 | 317.0 | 7.44× faster |
| Output reuse: prod | 8 × 3, float64 | 1,813.4 | 243.2 | 7.46× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,583.7 | 609.7 | 7.52× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,396.5 | 317.5 | 7.55× faster |
| mean | 1,024 elements | 2,627.3 | 345.7 | 7.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,196.0 | 416.5 | 7.67× faster |
| in-place left shift | 3 elements | 1,091.5 | 141.5 | 7.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,561.5 | 331.0 | 7.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,356.5 | 304.5 | 7.74× faster |
| linspace | 1,024 elements | 5,797.1 | 747.0 | 7.76× faster |
| Output reuse: amax | 512 × 3, float64 | 18,890.4 | 2,426.3 | 7.79× faster |
| linspace: dtype=int64 | 8 samples | 6,255.1 | 802.7 | 7.79× faster |
| Output reuse: all | 8 × 3, float64 | 1,893.7 | 242.7 | 7.80× faster |
| zeros like | 1,024 elements | 1,408.9 | 179.6 | 7.84× faster |
| dot | 3 elements | 558.2 | 70.9 | 7.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,406.5 | 305.0 | 7.89× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,580.3 | 199.9 | 7.91× faster |
| Output reuse: amax | 8 × 3, float64 | 2,141.3 | 269.9 | 7.93× faster |
| Output reuse: any | 8 × 3, float64 | 1,888.8 | 238.0 | 7.94× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,674.1 | 210.8 | 7.94× faster |
| Output reuse: amin | 8 × 3, float64 | 2,161.4 | 270.9 | 7.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,436.0 | 302.0 | 8.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,097.2 | 622.9 | 8.18× faster |
| any | 3 elements | 1,764.1 | 215.0 | 8.21× faster |
| 3D vector dot product | pre-existing rows | 563.8 | 68.6 | 8.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,152.9 | 625.5 | 8.24× faster |
| diagflat | 32 elements | 4,406.0 | 531.6 | 8.29× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,266.8 | 4,001.9 | 8.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,601.9 | 7,363.4 | 8.37× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,635.5 | 3,293.0 | 8.39× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,155.7 | 2,385.1 | 8.45× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,558.5 | 299.5 | 8.54× faster |
| Arguments: unique options | 512 elements | 33,045.0 | 3,843.8 | 8.60× faster |
| 2D vector dot product | pre-existing rows | 592.5 | 68.8 | 8.61× faster |
| clip | 3 elements | 1,917.3 | 221.6 | 8.65× faster |
| prod | 3 elements | 1,350.0 | 154.5 | 8.74× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,246.2 | 6,953.7 | 8.81× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,062.5 | 570.8 | 8.87× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,367.3 | 6,900.4 | 8.89× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,955.4 | 6,930.1 | 8.94× faster |
| diagflat | 3 elements | 3,895.6 | 433.7 | 8.98× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,551.4 | 172.5 | 8.99× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,782.8 | 197.7 | 9.02× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,095.0 | 3,329.5 | 9.04× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,150.1 | 565.6 | 9.11× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,073.2 | 6,796.9 | 9.13× faster |
| unique: return index | 8 elements | 5,128.2 | 555.1 | 9.24× faster |
| 2D vector squared length | pre-existing rows | 604.5 | 65.3 | 9.26× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,694.9 | 181.8 | 9.32× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,713.4 | 2,220.5 | 9.33× faster |
| zeros like | 3 elements | 1,093.3 | 117.2 | 9.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,855.7 | 2,233.4 | 9.34× faster |
| isposinf | 3 elements | 1,578.5 | 167.7 | 9.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,657.8 | 2,294.1 | 9.44× faster |
| cumprod | 3 elements | 1,294.0 | 136.8 | 9.46× faster |
| determinant | 3 × 3 | 2,492.8 | 261.1 | 9.55× faster |
| squared length | 3 elements | 637.2 | 66.5 | 9.58× faster |
| 3D vector squared length | pre-existing rows | 629.5 | 65.4 | 9.63× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,609.6 | 167.0 | 9.64× faster |
| linalg.det | 3 × 3 | 2,526.3 | 261.5 | 9.66× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,203.5 | 1,562.5 | 9.73× faster |
| Output reuse: prod | 512 × 3, float64 | 8,629.4 | 884.7 | 9.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,351.0 | 1,569.5 | 9.78× faster |
| Output reuse: any | 512 × 3, float64 | 7,452.2 | 757.5 | 9.84× faster |
| any | 1,024 elements | 2,112.3 | 214.2 | 9.86× faster |
| allclose | 1,024 elements | 18,994.7 | 1,881.6 | 10.09× faster |
| linspace: dtype=float64 | 8 samples | 5,381.2 | 512.1 | 10.51× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,192.5 | 2,585.5 | 10.52× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 67,911.3 | 6,293.2 | 10.79× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,984.8 | 181.0 | 10.97× faster |
| linspace: dtype=bool | 8 samples | 5,914.3 | 537.4 | 11.01× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,920.9 | 5,297.5 | 11.12× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,128.4 | 191.3 | 11.13× faster |
| mean | 3 elements | 2,229.5 | 200.0 | 11.15× faster |
| linspace: endpoint=False | 8 samples | 4,263.1 | 379.2 | 11.24× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,296.2 | 5,340.2 | 11.29× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,142.4 | 277.6 | 11.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,025.2 | 5,870.4 | 11.42× faster |
| unravel index | 1,024 elements | 15,592.7 | 1,356.8 | 11.49× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,554.2 | 5,330.6 | 11.55× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,576.1 | 5,489.2 | 11.58× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,018.9 | 344.9 | 11.65× faster |
| amin | 3 elements | 1,331.4 | 113.4 | 11.74× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,729.8 | 5,426.6 | 11.74× faster |
| linspace: retstep=True | 8 samples | 4,811.1 | 409.0 | 11.76× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,222.9 | 273.8 | 11.77× faster |
| nansum | 3 elements, finite/NaN | 3,495.5 | 296.8 | 11.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,236.0 | 1,292.5 | 11.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,079.4 | 5,423.9 | 11.81× faster |
| amax | 3 elements | 1,359.3 | 113.9 | 11.93× faster |
| sum | 3 elements | 1,379.0 | 115.5 | 11.94× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,511.5 | 2,471.5 | 11.94× faster |
| tile | 3 elements | 2,293.4 | 191.6 | 11.97× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 76,161.5 | 6,357.5 | 11.98× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,179.4 | 5,350.9 | 11.99× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,512.5 | 1,293.0 | 12.00× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,091.8 | 340.8 | 12.01× faster |
| roll | 1,024 elements | 6,159.7 | 490.7 | 12.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,177.7 | 1,353.1 | 12.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,013.0 | 1,011.5 | 12.87× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,374.0 | 1,030.0 | 12.98× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,317.7 | 248.9 | 13.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,725.5 | 953.0 | 13.35× faster |
| unique: axis=0, return counts | 512 × 2 | 197,306.1 | 14,697.2 | 13.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,092.0 | 974.0 | 13.44× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,949.4 | 215.9 | 13.66× faster |
| linalg.norm | 3 elements | 1,130.2 | 81.5 | 13.87× faster |
| 3D vector length (norm) | pre-existing rows | 1,131.3 | 81.4 | 13.90× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 274,459.3 | 19,745.9 | 13.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,164.5 | 1,015.5 | 13.95× faster |
| all | 3 elements | 1,778.0 | 126.7 | 14.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,940.5 | 991.5 | 14.06× faster |
| 2D vector length (norm) | pre-existing rows | 1,128.6 | 80.1 | 14.09× faster |
| unique: axis=0, return index | 512 × 2 | 206,506.5 | 14,450.3 | 14.29× faster |
| random.randint | 3 elements | 4,204.5 | 292.1 | 14.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,950.5 | 969.0 | 14.40× faster |
| roll | 3 elements | 5,414.1 | 367.9 | 14.72× faster |
| 3D vector distance | pre-existing rows | 1,778.9 | 120.8 | 14.73× faster |
| squared distance | 3 elements | 1,124.0 | 76.0 | 14.79× faster |
| distance | 3 elements | 1,815.8 | 122.4 | 14.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,960.5 | 941.0 | 14.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,115.0 | 343.5 | 14.89× faster |
| 3D vector squared distance | pre-existing rows | 1,136.2 | 75.8 | 14.99× faster |
| 2D vector squared distance | pre-existing rows | 1,120.9 | 74.4 | 15.07× faster |
| Output reuse: mean | 8 × 3, float64 | 4,128.8 | 273.3 | 15.11× faster |
| 2D vector distance | pre-existing rows | 1,803.4 | 119.3 | 15.12× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 231,691.7 | 15,080.8 | 15.36× faster |
| argwhere | 3 elements | 2,287.8 | 146.1 | 15.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,074.0 | 312.0 | 16.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,491.0 | 743.0 | 16.81× faster |
| normalize | 3 elements | 2,028.3 | 120.6 | 16.82× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,812.6 | 166.1 | 16.93× faster |
| 3D vector normalization | pre-existing rows | 2,032.1 | 119.8 | 16.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,313.0 | 722.0 | 17.05× faster |
| 2D vector normalization | pre-existing rows | 2,039.9 | 118.4 | 17.23× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,242.5 | 709.5 | 17.26× faster |
| nanmax | 3 elements, finite/NaN | 2,419.2 | 139.2 | 17.38× faster |
| Output reuse: var | 8 × 3, float64 | 10,104.5 | 576.7 | 17.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,342.0 | 701.0 | 17.61× faster |
| nanmin | 3 elements, finite/NaN | 2,447.1 | 137.3 | 17.82× faster |
| Output reuse: std | 8 × 3, float64 | 10,583.5 | 582.2 | 18.18× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,407.2 | 185.3 | 18.39× faster |
| linspace | 3 elements | 4,546.2 | 246.4 | 18.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,344.0 | 713.0 | 18.72× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,704.6 | 835.1 | 18.81× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,960.9 | 263.2 | 18.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,524.5 | 717.0 | 18.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,659.0 | 721.5 | 18.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,960.0 | 683.0 | 18.98× faster |
| unique: return counts | 8 elements | 9,739.2 | 486.0 | 20.04× faster |
| Arguments: unique equal nan | 8 elements | 9,596.1 | 461.0 | 20.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,343.5 | 533.5 | 21.26× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,656.0 | 480.6 | 22.17× faster |
| Arguments: var correction | 8 × 3, float64 | 10,428.8 | 466.9 | 22.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,779.5 | 519.5 | 22.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,306.5 | 491.5 | 23.00× faster |
| Array protocol: contains | 3 int64 elements | 1,588.2 | 69.0 | 23.02× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,459.4 | 440.9 | 23.72× faster |
| Arguments: std correction | 8 × 3, float64 | 10,932.3 | 456.1 | 23.97× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,355.0 | 800.5 | 24.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,799.5 | 481.0 | 24.53× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,296.1 | 454.8 | 24.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,048.0 | 518.0 | 25.19× faster |
| Arguments: unique options | 8 elements | 19,352.5 | 751.0 | 25.77× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,276.0 | 513.0 | 25.88× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,974.4 | 416.6 | 26.34× faster |
| isclose | 3 elements | 13,657.4 | 517.9 | 26.37× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,809.0 | 538.5 | 27.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,126.5 | 534.0 | 28.33× faster |
| unique | 3 elements | 7,738.0 | 263.3 | 29.39× faster |
| std | 3 elements | 9,513.8 | 279.1 | 34.09× faster |
| allclose | 3 elements | 15,193.5 | 351.3 | 43.25× faster |
| unique: axis=0, return index | 8 × 2 | 33,996.9 | 688.8 | 49.36× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,263.4 | 892.7 | 49.58× faster |
| unique: axis=0, return counts | 8 × 2 | 40,428.3 | 695.8 | 58.10× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,846.3 | 922.7 | 58.36× faster |
| 3D vector cross product | pre-existing rows | 15,001.9 | 126.2 | 118.87× faster |
| cross | 3 elements | 15,349.4 | 126.6 | 121.24× faster |
| Array protocol: repr | 3 int64 elements | 20,244.5 | 102.2 | 198.09× faster |
| coplanar | 4 points | 20,146.4 | 70.6 | 285.36× faster |
| coplanar | 1,024 points | 1,192,124.2 | 3,077.9 | 387.32× faster |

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

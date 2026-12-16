# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 19:43 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1883/1997**
Median nvarray vs NumPy: **2.47× faster** · Average nvarray vs NumPy: **4.34× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 759.2 | 3,043.4 | 4.01× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 750.1 | 2,904.6 | 3.87× slower |
| trunc **NumPy wins** | 1,024 elements | 623.9 | 2,097.3 | 3.36× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 752.5 | 2,518.6 | 3.35× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 760.1 | 2,516.8 | 3.31× slower |
| rint **NumPy wins** | 1,024 elements | 608.0 | 1,959.9 | 3.22× slower |
| floor **NumPy wins** | 1,024 elements | 613.7 | 1,654.2 | 2.70× slower |
| ceil **NumPy wins** | 1,024 elements | 624.7 | 1,659.0 | 2.66× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,415.1 | 3,303.2 | 2.33× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,423.6 | 2,990.2 | 2.10× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,421.5 | 2,953.1 | 2.08× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,182.3 | 12,635.0 | 2.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,341.0 | 8,254.0 | 1.90× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,411.5 | 8,269.5 | 1.87× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,608.5 | 2,985.1 | 1.86× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,907.0 | 8,292.0 | 1.69× slower |
| true divide **NumPy wins** | 1,024 elements | 955.7 | 1,595.2 | 1.67× slower |
| divide **NumPy wins** | 1,024 elements | 966.8 | 1,598.1 | 1.65× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,060.0 | 8,334.5 | 1.65× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,830.9 | 12,783.6 | 1.63× slower |
| around **NumPy wins** | 1,024 elements | 2,187.4 | 3,485.0 | 1.59× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 856.0 | 1,352.2 | 1.58× slower |
| round **NumPy wins** | 1,024 elements | 1,218.3 | 1,880.8 | 1.54× slower |
| logical or **NumPy wins** | 1,024 elements | 1,614.9 | 2,476.6 | 1.53× slower |
| right shift **NumPy wins** | 1,024 elements | 760.4 | 1,164.4 | 1.53× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,909.4 | 5,952.7 | 1.52× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,509.5 | 6,827.5 | 1.51× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,509.5 | 2,210.8 | 1.46× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 831.0 | 1,172.2 | 1.41× slower |
| logical not **NumPy wins** | 1,024 elements | 1,086.2 | 1,523.5 | 1.40× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,014.0 | 2,814.0 | 1.40× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.7 | 66.1 | 1.39× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,021.5 | 6,944.5 | 1.38× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 848.9 | 1,173.5 | 1.38× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,202.5 | 1,652.0 | 1.37× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,988.0 | 6,803.0 | 1.36× slower |
| not equal **NumPy wins** | 1,024 elements | 547.4 | 746.1 | 1.36× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,085.0 | 6,838.0 | 1.34× slower |
| isnan **NumPy wins** | 1,024 elements | 562.7 | 734.0 | 1.30× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,535.0 | 4,605.9 | 1.30× slower |
| equal **NumPy wins** | 1,024 elements | 575.2 | 743.3 | 1.29× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,828.0 | 19,061.6 | 1.29× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,751.5 | 2,208.0 | 1.26× slower |
| argmax **NumPy wins** | 1,024 elements | 1,118.3 | 1,406.7 | 1.26× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,963.0 | 21,232.5 | 1.25× slower |
| greater **NumPy wins** | 1,024 elements | 557.5 | 695.4 | 1.25× slower |
| less **NumPy wins** | 1,024 elements | 550.6 | 686.2 | 1.25× slower |
| fmax **NumPy wins** | 1,024 elements | 765.5 | 930.5 | 1.22× slower |
| less equal **NumPy wins** | 1,024 elements | 565.1 | 669.0 | 1.18× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,669.9 | 16,145.8 | 1.18× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,623.8 | 1,911.9 | 1.18× slower |
| left shift **NumPy wins** | 1,024 elements | 684.0 | 798.5 | 1.17× slower |
| greater equal **NumPy wins** | 1,024 elements | 569.5 | 664.0 | 1.17× slower |
| fmin.different **NumPy wins** | 1,024 elements | 712.8 | 828.6 | 1.16× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,068.8 | 2,392.7 | 1.16× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 834.5 | 955.3 | 1.14× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 836.4 | 954.6 | 1.14× slower |
| fmin **NumPy wins** | 1,024 elements | 768.1 | 875.8 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,682.0 | 18,959.0 | 1.14× slower |
| isfinite **NumPy wins** | 1,024 elements | 598.0 | 679.4 | 1.14× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,483.1 | 2,818.1 | 1.13× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,233.5 | 1,396.5 | 1.13× slower |
| Array method: all **NumPy wins** | 1,024 elements | 1,273.2 | 1,438.9 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,023.0 | 19,201.5 | 1.13× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,843.3 | 70,871.4 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,463.0 | 20,792.0 | 1.13× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 11,580.8 | 13,036.3 | 1.13× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 831.6 | 932.8 | 1.12× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 595.0 | 665.0 | 1.12× slower |
| round.decimals **NumPy wins** | 1,024 elements | 7,971.2 | 8,783.8 | 1.10× slower |
| unique **NumPy wins** | 1,024 elements | 10,098.5 | 11,085.5 | 1.10× slower |
| vecdot **NumPy wins** | 1,024 elements | 824.6 | 904.5 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,936.0 | 18,421.5 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,552.0 | 28,813.0 | 1.09× slower |
| isinf **NumPy wins** | 1,024 elements | 584.5 | 631.3 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,580.5 | 21,127.5 | 1.08× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 733.9 | 790.8 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,514.5 | 28,445.0 | 1.07× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,000.5 | 68,554.9 | 1.07× slower |
| minimum **NumPy wins** | 1,024 elements | 781.7 | 836.4 | 1.07× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,717.6 | 2,903.1 | 1.07× slower |
| logical and **NumPy wins** | 1,024 elements | 1,617.3 | 1,725.4 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,897.0 | 21,202.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,808.5 | 18,895.5 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.3 | 87.3 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,874.0 | 18,945.0 | 1.06× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,388.5 | 29,002.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 81.9 | 86.6 | 1.06× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,110.6 | 12,801.0 | 1.06× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 10,403.9 | 10,978.4 | 1.06× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 626.0 | 660.3 | 1.05× slower |
| sign **NumPy wins** | 1,024 elements | 1,196.1 | 1,261.1 | 1.05× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 631.4 | 665.2 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,789.0 | 20,818.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.9 | 86.9 | 1.05× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 10,444.9 | 10,897.1 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.6 | 86.9 | 1.04× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 21,058.3 | 21,863.2 | 1.04× slower |
| divmod **NumPy wins** | 1,024 elements | 10,210.3 | 10,544.8 | 1.03× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 21,431.0 | 22,084.0 | 1.03× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,802.5 | 28,619.5 | 1.03× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,483.8 | 2,555.0 | 1.03× slower |
| argmin **NumPy wins** | 1,024 elements | 1,138.0 | 1,166.7 | 1.03× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 40,860.5 | 41,850.0 | 1.02× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 21,640.0 | 22,084.5 | 1.02× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,174.5 | 17,459.5 | 1.02× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 648.7 | 658.8 | 1.02× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 41,328.0 | 41,913.5 | 1.01× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 1,093.5 | 1,108.5 | 1.01× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,840.5 | 8,907.6 | 1.01× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,174.5 | 68,558.8 | 1.01× slower |
| Array protocol: reversed **NumPy wins** | 3 int64 elements | 283.8 | 285.0 | 1.00× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 884.0 | 887.5 | 1.00× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,920.1 | 8,923.5 | 1.00× slower |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,281.5 | 18,261.5 | 1.00× faster |
| integer greater | 1,024 elements, int64 | 665.1 | 664.2 | 1.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,842.7 | 68,578.9 | 1.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,323.5 | 18,224.0 | 1.01× faster |
| integer less equal | 1,024 elements, int64 | 668.0 | 664.2 | 1.01× faster |
| integer greater equal | 1,024 elements, int64 | 668.8 | 664.6 | 1.01× faster |
| integer less | 1,024 elements, int64 | 669.2 | 663.1 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,504.7 | 26,260.9 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.8 | 47.3 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,674.5 | 17,479.5 | 1.01× faster |
| sinh | 1,024 elements | 13,879.1 | 13,693.7 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,110.5 | 7,982.5 | 1.02× faster |
| log | 1,024 elements | 6,064.7 | 5,967.0 | 1.02× faster |
| arcsinh | 1,024 elements | 17,015.8 | 16,713.6 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,055.4 | 24,466.3 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,880.2 | 12,571.6 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,220.5 | 49,014.0 | 1.02× faster |
| Output reuse: tan | 512 × 3, float64 | 11,060.7 | 10,792.5 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,667.2 | 22,103.9 | 1.03× faster |
| expm1 | 1,024 elements | 7,447.8 | 7,248.4 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,452.0 | 49,069.0 | 1.03× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,580.4 | 1,535.4 | 1.03× faster |
| arctan | 1,024 elements | 6,177.8 | 5,995.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,875.5 | 19,264.5 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,863.5 | 17,280.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,761.5 | 26,852.5 | 1.03× faster |
| integer remainder | 1,024 elements, int64 | 8,376.3 | 8,099.0 | 1.03× faster |
| power | 1,024 elements | 16,907.1 | 16,333.3 | 1.04× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,633.0 | 1,576.0 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,393.8 | 8,099.4 | 1.04× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,206.7 | 8,883.1 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,936.0 | 24,055.0 | 1.04× faster |
| sin out | 512 elements | 4,019.8 | 3,872.0 | 1.04× faster |
| floor divide | 1,024 elements | 8,984.9 | 8,644.3 | 1.04× faster |
| log1p | 1,024 elements | 8,349.8 | 8,030.5 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,430.1 | 8,095.5 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,832.0 | 1,759.0 | 1.04× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,660.5 | 13,110.8 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,213.5 | 7,874.0 | 1.04× faster |
| arctan2 | 1,024 elements | 16,647.9 | 15,937.8 | 1.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,074.0 | 4,857.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,934.5 | 20,986.5 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,109.0 | 17,318.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,631.0 | 18,752.5 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,344.5 | 24,209.0 | 1.05× faster |
| log10 | 1,024 elements | 9,356.5 | 8,920.1 | 1.05× faster |
| tan | 1,024 elements | 8,133.2 | 7,742.4 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,676.0 | 17,757.0 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,059.5 | 19,997.5 | 1.05× faster |
| arcsin | 1,024 elements | 6,194.5 | 5,869.1 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,557.5 | 17,568.5 | 1.06× faster |
| integer operator.greater | 1,024 elements, int64 | 696.4 | 658.8 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,833.6 | 10,244.6 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,819.5 | 20,629.5 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,256.0 | 26,649.0 | 1.06× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,244.5 | 1,173.5 | 1.06× faster |
| integer operator.greater equal | 1,024 elements, int64 | 701.3 | 659.6 | 1.06× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 973.0 | 914.5 | 1.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 701.3 | 658.8 | 1.06× faster |
| Output reuse: expm1 | 8 × 3, float64 | 548.0 | 513.3 | 1.07× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,559.5 | 8,949.4 | 1.07× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.5 | 1,030.0 | 1.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 952.5 | 891.0 | 1.07× faster |
| log2 | 1,024 elements | 7,394.9 | 6,913.6 | 1.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,597.5 | 1,489.0 | 1.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,518.5 | 20,052.5 | 1.07× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,144.0 | 2,928.9 | 1.07× faster |
| pow | 1,024 elements | 16,923.3 | 15,757.8 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,147.5 | 17,817.0 | 1.07× faster |
| arccos | 1,024 elements | 6,335.7 | 5,891.2 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,360.0 | 4,971.0 | 1.08× faster |
| in-place mod | 1,024 elements | 9,041.5 | 8,381.5 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 8,650.8 | 8,018.5 | 1.08× faster |
| sin | 1,024 elements | 6,824.2 | 6,317.6 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 65,444.4 | 60,573.8 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,106.5 | 17,677.5 | 1.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,787.5 | 3,503.0 | 1.08× faster |
| Output reuse: sinh | 8 × 3, float64 | 710.3 | 656.7 | 1.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,271.5 | 4,872.5 | 1.08× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 783.6 | 724.2 | 1.08× faster |
| Output reuse: less equal | 512 × 3, float64 | 828.3 | 764.8 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,941.5 | 15,602.0 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,055.5 | 19,385.5 | 1.09× faster |
| Output reuse: trunc | 8 × 3, float64 | 386.0 | 355.1 | 1.09× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,014.0 | 930.5 | 1.09× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 915.0 | 839.5 | 1.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,033.6 | 16,497.9 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,397.0 | 4,920.5 | 1.10× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 892.5 | 811.5 | 1.10× faster |
| Array method: tolist | 1,024 elements | 14,029.4 | 12,743.2 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 223.9 | 202.3 | 1.11× faster |
| Output reuse: cos | 512 × 3, float64 | 10,676.5 | 9,640.1 | 1.11× faster |
| multiply | 1,024 elements | 660.8 | 596.3 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,515.5 | 4,972.0 | 1.11× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,433.5 | 15,662.0 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 126.7 | 1.12× faster |
| cos | 1,024 elements | 7,621.4 | 6,823.4 | 1.12× faster |
| pow | 3 elements | 418.1 | 374.1 | 1.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 597.0 | 534.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,553.5 | 4,959.5 | 1.12× faster |
| exp | 1,024 elements | 6,003.4 | 5,361.0 | 1.12× faster |
| Array method: tolist | 3 elements | 125.1 | 111.7 | 1.12× faster |
| power | 3 elements | 416.1 | 370.9 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,531.0 | 19,137.5 | 1.13× faster |
| Output reuse: log1p | 8 × 3, float64 | 565.0 | 501.3 | 1.13× faster |
| normalize | 1,024 elements | 2,704.9 | 2,394.8 | 1.13× faster |
| mod | 1,024 elements | 8,060.2 | 7,119.5 | 1.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,602.0 | 4,948.0 | 1.13× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,703.5 | 3,263.5 | 1.13× faster |
| Array method: transpose | 3 elements | 236.0 | 207.9 | 1.14× faster |
| bincount | 1,024 elements | 1,276.6 | 1,121.1 | 1.14× faster |
| Array method: transpose | 1,024 elements | 237.7 | 208.6 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.3 | 119.6 | 1.14× faster |
| sqrt out | 512 elements | 778.1 | 681.7 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.1 | 118.9 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.4 | 121.6 | 1.15× faster |
| remainder | 3 elements | 388.6 | 338.8 | 1.15× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.8 | 453.8 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.1 | 120.9 | 1.15× faster |
| Output reuse: signbit | 512 × 3, float64 | 603.8 | 524.2 | 1.15× faster |
| Output reuse: log | 8 × 3, float64 | 509.5 | 441.7 | 1.15× faster |
| linalg.norm | 1,024 elements | 1,192.7 | 1,031.0 | 1.16× faster |
| Output reuse: arcsin | 8 × 3, float64 | 529.1 | 456.9 | 1.16× faster |
| mod | 3 elements | 391.8 | 337.6 | 1.16× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,164.5 | 1,862.5 | 1.16× faster |
| Output reuse: log2 | 8 × 3, float64 | 538.4 | 463.0 | 1.16× faster |
| Output reuse: degrees | 8 × 3, float64 | 398.3 | 341.3 | 1.17× faster |
| maximum | 3 elements | 409.6 | 350.9 | 1.17× faster |
| Output reuse: exp | 8 × 3, float64 | 501.1 | 429.1 | 1.17× faster |
| integer minimum | 1,024 elements, int64 | 638.1 | 545.0 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,679.0 | 3,125.0 | 1.18× faster |
| sqrt | 1,024 elements | 1,169.1 | 990.5 | 1.18× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,547.0 | 2,155.5 | 1.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,193.5 | 3,514.0 | 1.19× faster |
| remainder | 1,024 elements | 8,465.3 | 7,089.9 | 1.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,860.5 | 4,903.5 | 1.20× faster |
| square | 3 elements | 370.1 | 309.3 | 1.20× faster |
| trunc | 3 elements | 372.3 | 311.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,793.5 | 3,168.5 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,739.5 | 3,114.0 | 1.20× faster |
| Array method: tobytes | 3 elements | 106.9 | 88.4 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,746.0 | 3,095.5 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,205.0 | 3,471.5 | 1.21× faster |
| Array method: astype | 1,024 elements | 786.7 | 649.0 | 1.21× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,406.6 | 1,158.8 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,156.4 | 8,317.2 | 1.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,603.0 | 2,940.5 | 1.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,296.0 | 5,117.0 | 1.23× faster |
| integer maximum | 1,024 elements, int64 | 656.6 | 533.1 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 186.9 | 151.1 | 1.24× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,230.2 | 1,799.9 | 1.24× faster |
| bitwise and | 1,024 elements | 671.1 | 541.2 | 1.24× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,295.0 | 5,070.5 | 1.24× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,059.0 | 852.4 | 1.24× faster |
| minimum | 3 elements | 386.6 | 310.5 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,793.5 | 2,238.0 | 1.25× faster |
| floor divide | 3 elements | 392.1 | 314.0 | 1.25× faster |
| Output reuse: square | 8 × 3, float64 | 389.8 | 311.2 | 1.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,280.0 | 2,617.5 | 1.25× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 504.5 | 402.5 | 1.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,249.0 | 1,789.0 | 1.26× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,323.3 | 1,843.4 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,376.0 | 5,036.0 | 1.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,010.5 | 1,581.5 | 1.27× faster |
| count nonzero | 1,024 elements | 779.1 | 611.2 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,316.0 | 6,523.5 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,559.2 | 9,824.8 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,395.0 | 4,999.5 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,171.0 | 6,387.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,152.0 | 6,371.5 | 1.28× faster |
| Arguments: bincount weights | 512 elements | 1,037.0 | 808.3 | 1.28× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,112.1 | 65,486.7 | 1.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,236.7 | 962.6 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,671.8 | 9,855.6 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,781.4 | 52,642.4 | 1.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,969.6 | 2,304.0 | 1.29× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,361.2 | 1,053.7 | 1.29× faster |
| Output reuse: square | 512 × 3, float64 | 763.8 | 590.7 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,810.0 | 2,938.5 | 1.30× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,045.5 | 806.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,540.5 | 5,038.5 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,583.5 | 3,514.5 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,740.0 | 15,885.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,573.6 | 9,612.1 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,383.0 | 6,368.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,613.0 | 5,018.0 | 1.32× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 943.0 | 715.5 | 1.32× faster |
| Array method: reshape | 1,024 elements | 206.1 | 156.3 | 1.32× faster |
| Arguments: astype dtype | 8 × 3, float64 | 353.6 | 266.5 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,905.5 | 2,179.0 | 1.33× faster |
| signbit | 1,024 elements | 532.4 | 398.9 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,024.5 | 766.5 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,974.0 | 2,968.0 | 1.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,934.5 | 2,931.0 | 1.34× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,005.0 | 748.5 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,548.5 | 16,027.5 | 1.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 637.3 | 473.4 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,015.0 | 15,584.0 | 1.35× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,824.3 | 1,350.7 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.5 | 115.8 | 1.35× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,405.1 | 1,038.0 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.0 | 115.2 | 1.35× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,405.7 | 1,037.0 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,969.0 | 15,430.0 | 1.36× faster |
| subtract | 1,024 elements | 698.1 | 512.6 | 1.36× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 63,160.5 | 46,370.4 | 1.36× faster |
| Output reuse: negative | 512 × 3, float64 | 748.1 | 548.3 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,466.3 | 1,072.0 | 1.37× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 729.5 | 532.9 | 1.37× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.8 | 284.2 | 1.37× faster |
| square | 1,024 elements | 640.5 | 466.1 | 1.37× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 381.2 | 277.3 | 1.37× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,420.0 | 1,029.2 | 1.38× faster |
| squeeze | 1 × 3 | 278.6 | 201.9 | 1.38× faster |
| interp.periodic | 1,024 elements | 38,851.4 | 28,143.5 | 1.38× faster |
| arange | 3 elements | 373.5 | 270.3 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,801.0 | 2,748.5 | 1.38× faster |
| random.randint | 1,024 elements | 11,706.6 | 8,455.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,543.0 | 6,159.5 | 1.39× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,302.5 | 939.0 | 1.39× faster |
| Array method: ravel | 1,024 elements | 137.9 | 99.4 | 1.39× faster |
| integer abs | 1,024 elements, int64 | 614.6 | 442.8 | 1.39× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,431.5 | 1,030.5 | 1.39× faster |
| integer multiply | 1,024 elements, int64 | 743.1 | 532.2 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,752.0 | 6,266.0 | 1.40× faster |
| Array method: prod | 1,024 elements | 1,691.1 | 1,209.9 | 1.40× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,073.7 | 767.6 | 1.40× faster |
| integer absolute | 1,024 elements, int64 | 620.7 | 443.0 | 1.40× faster |
| random.seed | seed value | 1,366.9 | 975.3 | 1.40× faster |
| integer negative | 1,024 elements, int64 | 548.8 | 391.1 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,587.0 | 2,555.0 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,669.0 | 1,185.5 | 1.41× faster |
| Array method: ravel | 3 elements | 138.0 | 98.0 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 8,292.7 | 5,879.9 | 1.41× faster |
| operator.floordiv | 1,024 elements | 8,283.7 | 5,871.5 | 1.41× faster |
| interp | 1,024 elements | 7,453.8 | 5,282.6 | 1.41× faster |
| frombuffer.writable | 3 elements | 275.4 | 194.2 | 1.42× faster |
| repeat | 1,024 elements | 2,850.2 | 2,008.2 | 1.42× faster |
| Output reuse: isinf | 512 × 3, float64 | 668.3 | 470.6 | 1.42× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 518.9 | 365.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,141.5 | 2,900.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,562.5 | 1,094.0 | 1.43× faster |
| Arguments: take clip | 8 × 3, float64 | 984.6 | 688.6 | 1.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,939.0 | 4,851.0 | 1.43× faster |
| hypot | 1,024 elements | 9,122.8 | 6,359.1 | 1.43× faster |
| Output reuse: subtract | 512 × 3, float64 | 990.8 | 690.4 | 1.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,057.0 | 2,826.5 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,206.5 | 2,918.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,514.5 | 1,048.5 | 1.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,612.5 | 2,499.0 | 1.45× faster |
| add | 1,024 elements | 817.9 | 565.7 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,393.0 | 14,092.5 | 1.45× faster |
| frombuffer | 3 elements | 292.1 | 201.6 | 1.45× faster |
| float64 | scalar 3 | 132.2 | 91.1 | 1.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 856.0 | 589.5 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,537.3 | 1,058.5 | 1.45× faster |
| atleast 1d | 1,024 elements | 244.1 | 168.0 | 1.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,187.0 | 816.7 | 1.45× faster |
| frombuffer.writable | 1,024 elements | 294.8 | 202.2 | 1.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,112.5 | 4,868.5 | 1.46× faster |
| float64 | scalar 1,024 | 132.0 | 90.2 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,199.6 | 818.4 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,881.5 | 1,965.5 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,454.0 | 14,614.0 | 1.47× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,427.0 | 971.5 | 1.47× faster |
| iterable | 3 elements | 124.0 | 84.4 | 1.47× faster |
| Output reuse: remainder | 8 × 3, float64 | 823.8 | 559.8 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,761.5 | 3,229.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,627.0 | 3,127.5 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,608.0 | 3,110.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,654.0 | 3,135.0 | 1.48× faster |
| invert | 1,024 elements | 571.0 | 384.6 | 1.48× faster |
| Arguments: take wrap | 8 × 3, float64 | 991.5 | 667.2 | 1.49× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,653.0 | 1,112.0 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,653.0 | 12,546.0 | 1.49× faster |
| Array method: min | 1,024 elements | 748.7 | 503.5 | 1.49× faster |
| bitwise not | 1,024 elements | 572.0 | 384.6 | 1.49× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,314.0 | 883.5 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,160.0 | 11,535.0 | 1.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 651.9 | 438.0 | 1.49× faster |
| Output reuse: sin | 8 × 3, float64 | 543.3 | 364.9 | 1.49× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,664.0 | 1,116.5 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,096.5 | 2,077.0 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,809.0 | 14,602.0 | 1.49× faster |
| Output reuse: power | 8 × 3, float64 | 1,043.9 | 698.5 | 1.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,076.0 | 2,056.0 | 1.50× faster |
| Array method: reshape | 3 elements | 205.9 | 137.6 | 1.50× faster |
| fromiter | 1,024 elements | 20,130.1 | 13,421.2 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,926.0 | 13,943.5 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 10,345.2 | 6,881.5 | 1.50× faster |
| integer operator.negative | 1,024 elements, int64 | 563.6 | 374.8 | 1.50× faster |
| bitwise invert | 1,024 elements | 578.6 | 384.6 | 1.50× faster |
| Array method: max | 1,024 elements | 757.4 | 503.4 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,409.0 | 934.0 | 1.51× faster |
| iterable | 1,024 elements | 125.2 | 82.7 | 1.51× faster |
| Output reuse: isfinite | 512 × 3, float64 | 718.2 | 474.4 | 1.51× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,372.9 | 16,717.6 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,840.0 | 3,188.5 | 1.52× faster |
| frombuffer | 1,024 elements | 300.3 | 197.8 | 1.52× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,632.5 | 1,075.0 | 1.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,401.5 | 922.5 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,355.6 | 1,550.1 | 1.52× faster |
| integer divide | 1,024 elements, int64 | 2,359.4 | 1,550.4 | 1.52× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,787.5 | 2,487.0 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,180.2 | 2,087.7 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,913.0 | 1.52× faster |
| integer operator.invert | 1,024 elements, int64 | 578.4 | 378.5 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,149.0 | 11,208.5 | 1.53× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,562.0 | 16,705.2 | 1.53× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,341.0 | 876.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,891.0 | 3,186.5 | 1.53× faster |
| atleast 1d | 3 elements | 258.0 | 168.0 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,466.0 | 12,023.5 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,418.5 | 923.5 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,039.0 | 12,386.5 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,469.5 | 956.0 | 1.54× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 836.7 | 543.9 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 463.5 | 301.1 | 1.54× faster |
| flip | 3 elements | 409.5 | 265.5 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,483.0 | 960.5 | 1.54× faster |
| flip | 1,024 elements | 410.1 | 265.3 | 1.55× faster |
| Output reuse: arccos | 8 × 3, float64 | 534.6 | 345.2 | 1.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,339.1 | 16,998.3 | 1.55× faster |
| concatenate | 1,024 elements | 1,039.4 | 670.4 | 1.55× faster |
| Arguments: empty like shape | 512 × 3, float64 | 437.9 | 282.3 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,444.5 | 930.5 | 1.55× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,351.5 | 870.5 | 1.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,339.0 | 2,790.5 | 1.55× faster |
| clip | 1,024 elements | 2,297.3 | 1,475.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,931.0 | 2,521.5 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,650.3 | 2,335.2 | 1.56× faster |
| concatenate | 3 elements | 579.1 | 370.0 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 469.8 | 299.5 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,276.6 | 3,361.1 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,295.0 | 11,016.5 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 770.0 | 490.4 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,444.0 | 919.5 | 1.57× faster |
| integer operator.multiply | 1,024 elements, int64 | 839.6 | 534.6 | 1.57× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,257.0 | 800.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,290.0 | 11,633.0 | 1.57× faster |
| arange | 1,024 elements | 689.3 | 438.3 | 1.57× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,421.9 | 1,538.6 | 1.57× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,068.1 | 677.5 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,445.5 | 11,694.5 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,527.5 | 968.0 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 412.0 | 260.4 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,527.5 | 956.5 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 548.0 | 343.0 | 1.60× faster |
| array equal | 1,024 elements | 1,568.4 | 978.5 | 1.60× faster |
| in-place right shift | 1,024 elements | 1,283.0 | 799.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,559.0 | 2,836.0 | 1.61× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,186.0 | 737.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,109.5 | 2,551.5 | 1.61× faster |
| Output reuse: multiply | 512 × 3, float64 | 976.2 | 606.1 | 1.61× faster |
| in-place floor divide | 1,024 elements | 2,006.5 | 1,245.5 | 1.61× faster |
| Output reuse: invert | 512 × 3, int64 | 704.3 | 436.9 | 1.61× faster |
| zeros | 3 elements | 169.8 | 105.2 | 1.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,070.5 | 2,517.5 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,197.0 | 740.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,052.5 | 2,504.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,499.0 | 925.5 | 1.62× faster |
| nvarray | 3 elements | 170.0 | 104.8 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,716.5 | 2,906.5 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.5 | 734.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,489.0 | 915.5 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,763.0 | 4,766.5 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 707.2 | 434.2 | 1.63× faster |
| integer add | 1,024 elements, int64 | 713.7 | 437.3 | 1.63× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,240.0 | 758.5 | 1.63× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.0 | 739.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,652.5 | 4,663.0 | 1.64× faster |
| Arguments: fromiter count | 8 Python integers | 701.1 | 426.1 | 1.65× faster |
| Arguments: take clip | 512 × 3, float64 | 2,431.6 | 1,477.5 | 1.65× faster |
| array equiv | 1,024 elements | 1,837.9 | 1,116.6 | 1.65× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,202.5 | 730.0 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 734.5 | 1.65× faster |
| Output reuse: add | 512 × 3, float64 | 978.2 | 592.1 | 1.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,499.5 | 907.0 | 1.65× faster |
| in-place power | 1,024 elements | 771.0 | 466.0 | 1.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,524.0 | 918.0 | 1.66× faster |
| empty | 3 elements | 166.9 | 100.5 | 1.66× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,597.5 | 961.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,224.0 | 2,541.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,076.0 | 2,444.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,278.5 | 4,959.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,174.0 | 2,497.0 | 1.67× faster |
| var | 1,024 elements | 10,356.2 | 6,195.1 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.0 | 719.0 | 1.68× faster |
| zeros | 1,024 elements | 303.6 | 181.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,324.5 | 4,946.5 | 1.68× faster |
| ndim | 1,024 elements | 179.8 | 106.6 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,739.6 | 1,620.8 | 1.69× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,157.1 | 1,274.5 | 1.69× faster |
| ndim | 3 elements | 179.9 | 106.2 | 1.69× faster |
| diagonal | 1 × 3 | 607.5 | 358.5 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,219.5 | 719.0 | 1.70× faster |
| diagonal | 32 × 32 | 609.7 | 358.3 | 1.70× faster |
| copysign | 3 elements | 394.4 | 231.3 | 1.71× faster |
| where(condition): 1d | 8 elements | 373.4 | 218.9 | 1.71× faster |
| indices | 32 × 32 | 3,163.2 | 1,854.2 | 1.71× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,686.1 | 2,150.6 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,254.5 | 12,364.0 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,228.5 | 2,456.5 | 1.72× faster |
| var | 3 elements | 8,670.3 | 5,029.7 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,237.0 | 717.0 | 1.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,766.0 | 14,346.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,051.0 | 12,765.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,488.5 | 2,013.0 | 1.73× faster |
| Output reuse: stack | 512 × 3, float64 | 6,989.7 | 4,031.5 | 1.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,788.5 | 2,761.0 | 1.73× faster |
| take | 1,024 elements | 2,295.2 | 1,322.5 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,361.0 | 12,295.0 | 1.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,705.5 | 13,642.5 | 1.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,302.5 | 749.5 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,086.5 | 12,704.0 | 1.74× faster |
| Output reuse: floor | 8 × 3, float64 | 387.3 | 222.5 | 1.74× faster |
| array | 3 elements | 323.6 | 185.9 | 1.74× faster |
| Output reuse: cos | 8 × 3, float64 | 552.3 | 316.9 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,195.5 | 3,554.5 | 1.74× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,323.0 | 757.0 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 748.3 | 428.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,259.5 | 719.5 | 1.75× faster |
| fabs | 3 elements | 362.2 | 206.9 | 1.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,224.5 | 13,784.5 | 1.76× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.0 | 746.0 | 1.76× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,297.0 | 738.0 | 1.76× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,830.0 | 2,176.0 | 1.76× faster |
| Output reuse: rint | 8 × 3, float64 | 379.9 | 215.7 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 392.9 | 223.0 | 1.76× faster |
| sin out | 8 elements | 433.5 | 245.8 | 1.76× faster |
| fmax | 3 elements | 425.9 | 241.2 | 1.77× faster |
| nvarray | 1,024 elements | 294.9 | 167.0 | 1.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,267.0 | 717.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,209.0 | 1,815.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,614.0 | 2,043.0 | 1.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 895.6 | 505.6 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,506.0 | 3,671.0 | 1.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,306.0 | 736.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,546.0 | 1,999.0 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,281.0 | 722.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,917.5 | 2,771.0 | 1.77× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,155.8 | 650.8 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,286.5 | 723.0 | 1.78× faster |
| empty like | 3 elements | 283.1 | 159.0 | 1.78× faster |
| size | 3 elements | 218.2 | 122.5 | 1.78× faster |
| size | 1,024 elements | 217.5 | 122.0 | 1.78× faster |
| add | 3 elements | 369.0 | 206.9 | 1.78× faster |
| Output reuse: take | 8 × 3, float64 | 1,552.7 | 870.6 | 1.78× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,472.5 | 825.0 | 1.78× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,122.8 | 1,749.2 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,220.0 | 14,120.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,407.5 | 10,301.5 | 1.79× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.5 | 602.0 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,110.9 | 619.7 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.5 | 630.0 | 1.79× faster |
| subtract | 3 elements | 367.5 | 204.6 | 1.80× faster |
| multiply | 3 elements | 368.3 | 204.7 | 1.80× faster |
| integer operator.add | 1,024 elements, int64 | 769.9 | 427.9 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 436.0 | 242.0 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 428.0 | 237.5 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,258.5 | 697.5 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,281.0 | 709.5 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,262.0 | 698.5 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,293.0 | 714.5 | 1.81× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,307.5 | 722.5 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,253.5 | 692.5 | 1.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,288.0 | 711.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,558.0 | 2,517.0 | 1.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,316.0 | 1,830.5 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,546.5 | 10,229.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,245.0 | 1,788.5 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,024.0 | 9,932.0 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 444.9 | 244.9 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,881.5 | 9,831.0 | 1.82× faster |
| sinh | 3 elements | 397.1 | 217.8 | 1.82× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 410.5 | 225.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,280.5 | 701.0 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,610.5 | 12,346.5 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,521.5 | 12,295.5 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,985.0 | 2,721.5 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,541.5 | 2,479.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,698.0 | 2,564.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,734.0 | 2,582.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,061.5 | 577.5 | 1.84× faster |
| arcsinh | 3 elements | 402.8 | 218.9 | 1.84× faster |
| abs | 1,024 elements | 612.2 | 332.6 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,636.0 | 2,518.5 | 1.84× faster |
| fromiter | 3 elements | 573.3 | 311.2 | 1.84× faster |
| bitwise or | 1,024 elements | 665.9 | 361.4 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,683.0 | 2,539.5 | 1.84× faster |
| atleast 2d | 1,024 elements | 466.4 | 252.9 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,701.5 | 12,846.5 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 449.3 | 243.4 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.9 | 530.9 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 518.9 | 280.8 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,962.0 | 2,142.5 | 1.85× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,056.5 | 2,193.0 | 1.85× faster |
| fmin | 3 elements | 437.9 | 236.5 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,260.0 | 1,219.0 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 427.5 | 230.5 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 418.0 | 225.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.0 | 623.5 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,742.0 | 1.86× faster |
| Output reuse: radians | 8 × 3, float64 | 405.1 | 217.7 | 1.86× faster |
| empty | 1,024 elements | 216.8 | 116.3 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,854.5 | 4,749.0 | 1.86× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,071.5 | 2,719.4 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,308.5 | 3,382.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,808.0 | 4,718.5 | 1.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,778.0 | 12,725.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,020.5 | 2,145.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,554.5 | 3,491.5 | 1.88× faster |
| atleast 2d | 3 elements | 475.3 | 253.1 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,062.0 | 565.5 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.5 | 586.0 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,426.0 | 759.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,450.5 | 2,899.5 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.5 | 2,179.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 590.5 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,902.5 | 2,601.0 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,066.5 | 2,155.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.5 | 585.5 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,473.5 | 2,368.5 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,079.5 | 571.0 | 1.89× faster |
| bincount | 3 elements | 362.7 | 191.8 | 1.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,227.0 | 648.5 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,482.5 | 2,366.5 | 1.89× faster |
| where | 1,024 elements | 1,734.4 | 914.4 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,106.0 | 2,687.5 | 1.90× faster |
| squeeze | 1 × 16 × 64 | 285.2 | 150.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.5 | 579.0 | 1.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,333.0 | 699.0 | 1.91× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 427.0 | 223.0 | 1.91× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,892.9 | 2,550.0 | 1.92× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,062.0 | 553.0 | 1.92× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 740.8 | 385.0 | 1.92× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,378.0 | 716.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,308.0 | 679.5 | 1.92× faster |
| column stack | 1,024 elements | 2,545.9 | 1,321.5 | 1.93× faster |
| Array method: flatten | 3 elements | 246.5 | 127.9 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,887.0 | 2,535.0 | 1.93× faster |
| Arguments: tobytes order | 512 × 3, float64 | 986.1 | 511.4 | 1.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,655.5 | 2,931.5 | 1.93× faster |
| Array method: copy | 3 elements | 245.7 | 127.3 | 1.93× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,091.5 | 565.5 | 1.93× faster |
| bitwise xor | 1,024 elements | 777.3 | 402.7 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,726.5 | 2,446.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,562.0 | 2,875.5 | 1.93× faster |
| rint | 3 elements | 358.0 | 184.9 | 1.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,962.0 | 2,044.5 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,273.0 | 1,688.0 | 1.94× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,328.5 | 684.5 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,224.0 | 3,718.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,028.0 | 11,329.5 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,515.5 | 2,322.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,314.0 | 2,731.5 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,806.5 | 3,498.0 | 1.95× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.0 | 555.0 | 1.95× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.0 | 555.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,887.5 | 2,508.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,465.5 | 2,291.0 | 1.95× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,064.9 | 546.3 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,763.0 | 3,468.5 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,213.0 | 1,645.0 | 1.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,859.5 | 1,463.5 | 1.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,174.5 | 2,136.0 | 1.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 746.9 | 381.6 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,897.5 | 2,500.5 | 1.96× faster |
| logical or | 3 elements | 373.1 | 190.3 | 1.96× faster |
| expm1 | 3 elements | 375.7 | 191.4 | 1.96× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,151.5 | 1,096.0 | 1.96× faster |
| Output reuse: sqrt | 8 × 3, float64 | 375.6 | 191.2 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,919.0 | 3,010.0 | 1.97× faster |
| log1p | 3 elements | 379.8 | 192.6 | 1.97× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 745.5 | 378.0 | 1.97× faster |
| logical xor | 3 elements | 378.8 | 192.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,183.5 | 11,243.5 | 1.97× faster |
| log10 | 3 elements | 382.1 | 193.6 | 1.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,335.0 | 674.0 | 1.98× faster |
| true divide | 3 elements | 356.7 | 179.7 | 1.98× faster |
| empty like | 1,024 elements | 310.8 | 156.5 | 1.99× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,347.5 | 678.0 | 1.99× faster |
| Output reuse: divide | 8 × 3, float64 | 647.3 | 325.3 | 1.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.5 | 545.5 | 1.99× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,040.5 | 3,033.5 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,803.0 | 1,407.0 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,041.0 | 2,529.0 | 1.99× faster |
| rad2deg | 3 elements | 327.1 | 164.1 | 1.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,220.5 | 2,116.5 | 1.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,129.5 | 3,571.5 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 396.3 | 198.5 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,342.5 | 672.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,620.0 | 2,311.0 | 2.00× faster |
| divide | 3 elements | 356.9 | 178.5 | 2.00× faster |
| fmin.different | 3 elements | 401.2 | 200.4 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,529.0 | 763.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,815.5 | 10,884.0 | 2.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,407.9 | 13,175.2 | 2.00× faster |
| 3D vector subtraction | pre-existing rows | 396.5 | 197.7 | 2.01× faster |
| log2 | 3 elements | 378.3 | 188.6 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,633.5 | 2,310.0 | 2.01× faster |
| log | 3 elements | 371.9 | 185.3 | 2.01× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.5 | 657.0 | 2.01× faster |
| operator.xor | 1,024 elements | 717.2 | 356.3 | 2.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.5 | 554.0 | 2.01× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,654.7 | 5,786.4 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,778.0 | 882.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,792.0 | 10,804.5 | 2.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 551.5 | 2.02× faster |
| arctan2 | 3 elements | 402.5 | 199.4 | 2.02× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,101.5 | 545.0 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 791.3 | 391.0 | 2.02× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,071.5 | 529.0 | 2.03× faster |
| exp | 3 elements | 373.2 | 184.2 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,172.0 | 578.0 | 2.03× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.3 | 196.9 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,235.0 | 2,578.5 | 2.03× faster |
| arcsin | 3 elements | 373.6 | 183.9 | 2.03× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.2 | 196.5 | 2.03× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,293.5 | 1,125.5 | 2.04× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,299.5 | 1,618.5 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,947.0 | 1,442.5 | 2.04× faster |
| arctan | 3 elements | 374.7 | 183.3 | 2.04× faster |
| 3D vector addition | pre-existing rows | 405.1 | 198.1 | 2.04× faster |
| Output reuse: add | 8 × 3, float64 | 651.7 | 318.4 | 2.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,816.0 | 2,841.0 | 2.05× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,481.7 | 2,676.9 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,552.0 | 756.5 | 2.05× faster |
| cumprod | 1,024 elements | 5,192.7 | 2,531.0 | 2.05× faster |
| 2D vector addition | pre-existing rows | 404.0 | 196.6 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,642.5 | 1,772.5 | 2.06× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,017.2 | 1,954.1 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,207.5 | 1,560.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,019.0 | 2,926.0 | 2.06× faster |
| absolute | 1,024 elements | 604.0 | 293.5 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 404.5 | 196.5 | 2.06× faster |
| degrees | 3 elements | 339.8 | 164.9 | 2.06× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.5 | 585.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,993.5 | 2,903.5 | 2.06× faster |
| Output reuse: multiply | 8 × 3, float64 | 649.5 | 314.4 | 2.07× faster |
| Array method: copy | 1,024 elements | 398.4 | 192.7 | 2.07× faster |
| where(condition): 2d | 8 × 2 | 663.7 | 320.9 | 2.07× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,379.5 | 666.5 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,433.5 | 1,656.5 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,343.9 | 5,954.9 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,932.5 | 1,413.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,423.5 | 2,612.5 | 2.08× faster |
| Output reuse: subtract | 8 × 3, float64 | 656.2 | 315.9 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,538.0 | 2,182.5 | 2.08× faster |
| nonzero | 1,024 elements | 2,893.1 | 1,388.4 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,388.0 | 2,585.0 | 2.08× faster |
| isneginf | 1,024 elements | 1,711.4 | 820.7 | 2.09× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.5 | 532.5 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,562.0 | 2,171.0 | 2.10× faster |
| signbit | 3 elements | 362.6 | 172.5 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.0 | 515.5 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,245.5 | 591.5 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 712.0 | 337.5 | 2.11× faster |
| prod | 1,024 elements | 2,416.8 | 1,145.4 | 2.11× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,136.0 | 1,482.5 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,708.0 | 1,751.0 | 2.12× faster |
| radians | 3 elements | 342.4 | 161.6 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.5 | 573.5 | 2.12× faster |
| deg2rad | 3 elements | 342.0 | 161.1 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,177.0 | 554.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,101.5 | 518.0 | 2.13× faster |
| copy | 3 elements | 426.1 | 200.1 | 2.13× faster |
| Output reuse: maximum | 8 × 3, float64 | 664.9 | 312.2 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,208.0 | 1,500.5 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 520.5 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,184.0 | 553.5 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.5 | 522.5 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,335.0 | 5,758.5 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,226.0 | 572.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,898.0 | 3,216.5 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,900.5 | 886.0 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,472.5 | 1,616.5 | 2.15× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.0 | 518.5 | 2.15× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,841.6 | 2,716.1 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,609.0 | 1,678.0 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,333.0 | 1,549.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,780.0 | 2,221.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,913.5 | 888.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,104.5 | 1,441.5 | 2.15× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,123.5 | 521.5 | 2.15× faster |
| integer remainder | 3 elements, int64 | 388.7 | 180.2 | 2.16× faster |
| integer mod | 3 elements, int64 | 388.1 | 179.8 | 2.16× faster |
| squared distance | 1,024 elements | 1,505.8 | 697.5 | 2.16× faster |
| isinf | 3 elements | 377.7 | 174.8 | 2.16× faster |
| integer divmod | 3 elements, int64 | 957.8 | 443.2 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,096.5 | 2,357.5 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 384.4 | 177.8 | 2.16× faster |
| Output reuse: minimum | 8 × 3, float64 | 671.4 | 310.4 | 2.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,374.0 | 635.0 | 2.16× faster |
| negative | 1,024 elements | 639.7 | 295.5 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,538.5 | 2,096.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,354.5 | 8,007.5 | 2.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,156.7 | 1,454.1 | 2.17× faster |
| isfinite | 3 elements | 376.8 | 173.5 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,854.5 | 2,235.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,932.5 | 2,265.0 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 730.0 | 335.0 | 2.18× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,228.0 | 563.5 | 2.18× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.0 | 510.5 | 2.18× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,038.2 | 1,847.7 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,547.0 | 2,079.0 | 2.19× faster |
| Output reuse: signbit | 8 × 3, float64 | 384.9 | 175.8 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,662.0 | 1,672.5 | 2.19× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,044.5 | 933.5 | 2.19× faster |
| transpose | 16 × 64 | 359.2 | 164.0 | 2.19× faster |
| Output reuse: isnan | 8 × 3, float64 | 397.3 | 181.2 | 2.19× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,238.5 | 564.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,267.0 | 1,486.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,239.0 | 563.0 | 2.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,081.4 | 1,399.8 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,840.0 | 1,744.0 | 2.20× faster |
| Output reuse: round | 8 × 3, float64 | 928.9 | 421.7 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,270.5 | 1,484.5 | 2.20× faster |
| bitwise xor | 3 elements | 363.6 | 165.0 | 2.20× faster |
| searchsorted | 1,024 elements | 13,602.3 | 6,172.1 | 2.20× faster |
| maximum | 1,024 elements | 1,592.6 | 722.6 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.5 | 567.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,223.0 | 1,460.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,840.0 | 833.0 | 2.21× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.0 | 567.0 | 2.21× faster |
| sqrt out | 8 elements | 375.8 | 169.8 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 401.0 | 181.1 | 2.21× faster |
| bitwise and | 3 elements | 363.0 | 163.7 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,645.5 | 2,093.0 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.5 | 589.0 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 728.5 | 328.0 | 2.22× faster |
| bitwise or | 3 elements | 363.7 | 163.7 | 2.22× faster |
| where(condition): 1d | 512 elements | 1,450.9 | 653.0 | 2.22× faster |
| right shift | 3 elements | 362.2 | 162.9 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,219.5 | 2,346.0 | 2.22× faster |
| integer power | 3 elements, int64 | 365.4 | 164.1 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.0 | 563.0 | 2.23× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 820.0 | 368.1 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,341.5 | 601.0 | 2.23× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,935.5 | 1,314.8 | 2.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,814.0 | 2,156.0 | 2.23× faster |
| isnan | 3 elements | 391.2 | 175.2 | 2.23× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,081.0 | 1,379.0 | 2.23× faster |
| integer pow | 3 elements, int64 | 365.3 | 163.5 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,794.5 | 1,697.5 | 2.24× faster |
| integer not equal | 3 elements, int64 | 364.8 | 163.1 | 2.24× faster |
| Output reuse: invert | 8 × 3, int64 | 374.9 | 167.6 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,765.0 | 2,130.0 | 2.24× faster |
| operator.divmod | 3 elements | 1,039.7 | 464.7 | 2.24× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,246.0 | 556.5 | 2.24× faster |
| Output reuse: take | 512 × 3, float64 | 3,591.7 | 1,602.0 | 2.24× faster |
| left shift | 3 elements | 367.8 | 164.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,521.0 | 10,915.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,366.5 | 1,495.0 | 2.25× faster |
| integer equal | 3 elements, int64 | 366.2 | 162.6 | 2.25× faster |
| integer less equal | 3 elements, int64 | 366.4 | 162.6 | 2.25× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.8 | 177.8 | 2.25× faster |
| Output reuse: negative | 8 × 3, float64 | 390.1 | 173.0 | 2.25× faster |
| linspace: dtype=int64 | 512 samples | 6,814.2 | 3,017.6 | 2.26× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,237.5 | 548.0 | 2.26× faster |
| Arguments: interp period | 512 elements | 16,530.1 | 7,315.9 | 2.26× faster |
| integer greater | 3 elements, int64 | 366.9 | 162.3 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 367.6 | 162.6 | 2.26× faster |
| hypot | 3 elements | 377.1 | 166.7 | 2.26× faster |
| integer operator.less | 3 elements, int64 | 407.6 | 179.9 | 2.27× faster |
| Array method: flatten | 1,024 elements | 416.7 | 183.7 | 2.27× faster |
| flatnonzero | 1,024 elements | 3,345.1 | 1,474.3 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,268.5 | 1,440.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,747.5 | 1,210.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,359.0 | 2,358.0 | 2.27× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.5 | 546.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,993.5 | 8,336.0 | 2.28× faster |
| integer less | 3 elements, int64 | 369.3 | 162.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,850.0 | 7,826.0 | 2.28× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,345.0 | 589.5 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,937.5 | 2,162.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,917.0 | 2,149.0 | 2.29× faster |
| Output reuse: right shift | 8 × 3, int64 | 743.4 | 324.8 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 875.5 | 382.5 | 2.29× faster |
| floor | 3 elements | 337.7 | 147.4 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 386.9 | 168.4 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,848.5 | 8,192.5 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,902.0 | 1,695.5 | 2.30× faster |
| not equal | 3 elements | 376.1 | 163.3 | 2.30× faster |
| copy | 1,024 elements | 646.9 | 280.8 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,140.5 | 495.0 | 2.30× faster |
| less equal | 3 elements | 377.2 | 163.6 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,349.5 | 585.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,886.5 | 2,118.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,903.0 | 1,691.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,988.5 | 2,160.5 | 2.31× faster |
| Output reuse: abs | 8 × 3, float64 | 394.7 | 170.9 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,875.5 | 1,244.5 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,187.5 | 513.0 | 2.31× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 656.5 | 283.5 | 2.32× faster |
| Output reuse: left shift | 8 × 3, int64 | 752.5 | 324.8 | 2.32× faster |
| greater | 3 elements | 378.6 | 163.4 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,174.0 | 506.0 | 2.32× faster |
| greater equal | 3 elements | 377.5 | 162.7 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.0 | 570.0 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,747.0 | 1,181.5 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,971.0 | 1,704.0 | 2.33× faster |
| ceil | 3 elements | 343.4 | 147.2 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 728.0 | 312.0 | 2.33× faster |
| less | 3 elements | 378.3 | 162.1 | 2.33× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 857.9 | 367.5 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,366.5 | 585.0 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,727.5 | 739.5 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,356.0 | 579.5 | 2.34× faster |
| transpose | 1 × 3 | 358.2 | 153.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,853.5 | 10,614.0 | 2.34× faster |
| integer subtract | 3 elements, int64 | 366.1 | 156.0 | 2.35× faster |
| equal | 3 elements | 382.7 | 162.9 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,749.5 | 1,170.0 | 2.35× faster |
| Output reuse: fabs | 8 × 3, float64 | 405.2 | 172.3 | 2.35× faster |
| 3D vector component-wise division | pre-existing rows | 385.7 | 163.9 | 2.35× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,272.5 | 540.5 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,006.5 | 2,126.5 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 875.5 | 371.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 870.5 | 368.5 | 2.36× faster |
| nonzero | 3 elements | 502.7 | 212.7 | 2.36× faster |
| copysign | 1,024 elements | 1,244.4 | 526.4 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 386.1 | 163.3 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,318.5 | 557.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 816.0 | 345.0 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,884.0 | 1,216.5 | 2.37× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,368.9 | 999.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,072.5 | 10,989.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,096.0 | 2,147.5 | 2.37× faster |
| sin | 3 elements | 341.3 | 143.8 | 2.37× faster |
| integer multiply | 3 elements, int64 | 367.5 | 154.7 | 2.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,317.5 | 554.0 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,358.5 | 571.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,955.5 | 10,485.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,393.0 | 1,845.5 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,839.5 | 1,612.5 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,378.0 | 578.5 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,376.9 | 996.1 | 2.39× faster |
| integer pow | 1,024 elements, int64 | 2,378.0 | 995.9 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,184.5 | 496.0 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,175.0 | 492.0 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,168.5 | 488.5 | 2.39× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,036.7 | 851.2 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 659.0 | 274.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 655.5 | 273.0 | 2.40× faster |
| logical and | 3 elements | 373.8 | 155.6 | 2.40× faster |
| vstack | 1,024 elements | 2,208.3 | 918.4 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.0 | 560.0 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,415.0 | 1,835.0 | 2.41× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,967.5 | 1,233.0 | 2.41× faster |
| Output reuse: vecdot | 8 × 3, float64 | 957.4 | 397.3 | 2.41× faster |
| operator.floordiv | 3 elements | 413.2 | 171.2 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 874.0 | 362.0 | 2.41× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,378.0 | 570.5 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 744.0 | 308.0 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,451.0 | 599.5 | 2.42× faster |
| integer operator.remainder | 3 elements, int64 | 410.1 | 169.4 | 2.42× faster |
| integer operator.power | 1,024 elements, int64 | 2,399.7 | 990.3 | 2.42× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,294.4 | 10,835.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 841.0 | 346.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,343.0 | 552.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,872.5 | 1,180.0 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,253.0 | 1,334.0 | 2.44× faster |
| linspace: dtype=float64 | 512 samples | 5,371.1 | 2,200.1 | 2.44× faster |
| integer operator.bitwise or | 3 elements, int64 | 395.5 | 161.7 | 2.45× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 531.0 | 2.45× faster |
| arccos | 3 elements | 336.6 | 137.4 | 2.45× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,371.5 | 559.0 | 2.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,330.0 | 541.5 | 2.46× faster |
| interp.unordered | 3 elements | 793.4 | 322.8 | 2.46× faster |
| shape | 3 elements | 205.3 | 83.5 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,900.0 | 3,212.5 | 2.46× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,818.6 | 739.2 | 2.46× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,386.0 | 563.0 | 2.46× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,380.5 | 560.0 | 2.47× faster |
| integer add | 3 elements, int64 | 381.2 | 154.5 | 2.47× faster |
| isscalar | 1,024 elements | 670.4 | 271.6 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,369.0 | 1,770.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,345.5 | 1,760.0 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,867.0 | 1,565.0 | 2.47× faster |
| result type | 1,024 elements | 183.4 | 74.2 | 2.47× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,091.3 | 441.5 | 2.47× faster |
| isscalar | 3 elements | 671.2 | 271.5 | 2.47× faster |
| result type | 3 elements | 183.7 | 74.3 | 2.47× faster |
| shape | 1,024 elements | 206.0 | 83.3 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,350.5 | 1,759.0 | 2.47× faster |
| ptp | 1,024 elements | 2,484.2 | 1,004.3 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 855.5 | 345.5 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 832.5 | 336.0 | 2.48× faster |
| unravel index | 3 elements | 777.3 | 313.7 | 2.48× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,951.5 | 1,997.1 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,070.5 | 3,248.5 | 2.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,454.5 | 584.5 | 2.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,856.0 | 1,546.5 | 2.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,378.0 | 552.0 | 2.50× faster |
| integer operator.equal | 3 elements, int64 | 394.3 | 157.9 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 885.0 | 354.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,607.0 | 5,042.5 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,442.5 | 2,172.5 | 2.51× faster |
| Output reuse: hypot | 8 × 3, float64 | 822.2 | 328.2 | 2.51× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,435.5 | 2,169.0 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 766.5 | 305.5 | 2.51× faster |
| matmul | 1,024 elements | 844.8 | 336.7 | 2.51× faster |
| operator.xor | 3 elements | 396.0 | 157.7 | 2.51× faster |
| integer operator.greater equal | 3 elements, int64 | 394.7 | 157.1 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,682.5 | 9,424.5 | 2.51× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,546.0 | 1,809.0 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 916.0 | 364.5 | 2.51× faster |
| integer operator.greater | 3 elements, int64 | 394.8 | 157.1 | 2.51× faster |
| integer operator.not equal | 3 elements, int64 | 394.4 | 156.8 | 2.52× faster |
| integer operator.power | 3 elements, int64 | 386.6 | 153.6 | 2.52× faster |
| integer operator.less | 1,024 elements, int64 | 1,657.9 | 658.6 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,923.0 | 9,105.5 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,356.5 | 538.5 | 2.52× faster |
| bitwise not | 3 elements | 329.6 | 130.4 | 2.53× faster |
| integer operator.less equal | 3 elements, int64 | 397.9 | 157.2 | 2.53× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,102.0 | 1,225.0 | 2.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 713.0 | 281.5 | 2.53× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 731.0 | 288.5 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,379.5 | 2,122.5 | 2.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,388.5 | 547.5 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,352.5 | 533.0 | 2.54× faster |
| operator.left shift | 3 elements | 396.9 | 156.4 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,244.0 | 490.0 | 2.54× faster |
| bitwise invert | 3 elements | 329.4 | 129.6 | 2.54× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,395.0 | 548.5 | 2.54× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 730.5 | 287.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,052.0 | 1,199.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,333.5 | 9,545.5 | 2.55× faster |
| interp | 3 elements | 790.2 | 309.8 | 2.55× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.5 | 294.0 | 2.55× faster |
| invert | 3 elements | 331.1 | 129.7 | 2.55× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,357.0 | 531.5 | 2.55× faster |
| divmod | 3 elements | 980.3 | 383.6 | 2.56× faster |
| positive | 3 elements | 334.1 | 130.7 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,350.5 | 1,310.0 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,364.5 | 533.0 | 2.56× faster |
| sign | 3 elements | 341.2 | 133.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,531.0 | 9,171.0 | 2.57× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,433.0 | 1,725.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,841.5 | 1,494.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,242.0 | 481.5 | 2.58× faster |
| round.decimals | 3 elements | 5,737.7 | 2,222.9 | 2.58× faster |
| reshape | 1,024 elements | 642.8 | 248.8 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 851.5 | 329.5 | 2.58× faster |
| Arguments: unique equal nan | 512 elements | 10,916.1 | 4,220.4 | 2.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,199.0 | 1,236.0 | 2.59× faster |
| unique: return counts | 512 elements | 12,250.0 | 4,728.1 | 2.59× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 735.0 | 283.5 | 2.59× faster |
| integer operator.bitwise and | 3 elements, int64 | 406.2 | 156.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,155.0 | 1,215.5 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,327.5 | 510.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,786.0 | 685.0 | 2.61× faster |
| operator.right shift | 3 elements | 409.8 | 156.7 | 2.62× faster |
| integer abs | 3 elements, int64 | 330.0 | 126.1 | 2.62× faster |
| integer positive | 3 elements, int64 | 342.5 | 130.8 | 2.62× faster |
| frombuffer.offset | 1,024 elements | 560.8 | 214.1 | 2.62× faster |
| integer absolute | 3 elements, int64 | 331.4 | 126.5 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,403.0 | 535.0 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,385.0 | 528.0 | 2.62× faster |
| logical not | 3 elements | 343.8 | 131.0 | 2.62× faster |
| integer minimum | 3 elements, int64 | 372.7 | 141.9 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,233.5 | 1,230.0 | 2.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 406.6 | 154.5 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,576.0 | 1,736.5 | 2.64× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,397.4 | 530.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,588.5 | 2,119.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,546.5 | 2,102.5 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,280.5 | 484.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,315.0 | 497.5 | 2.64× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 819.5 | 310.0 | 2.64× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,351.5 | 1,644.0 | 2.65× faster |
| integer maximum | 3 elements, int64 | 372.0 | 140.3 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,310.0 | 494.0 | 2.65× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,778.4 | 670.6 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 861.5 | 324.5 | 2.65× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,426.0 | 537.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,103.5 | 415.5 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,443.5 | 543.0 | 2.66× faster |
| frombuffer.offset | 3 elements | 563.1 | 211.7 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,356.5 | 509.5 | 2.66× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,725.0 | 2,146.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,731.0 | 1,398.5 | 2.67× faster |
| random.rand | 3 elements | 540.8 | 202.3 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,427.5 | 533.5 | 2.68× faster |
| integer negative | 3 elements, int64 | 348.5 | 130.2 | 2.68× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,277.5 | 477.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,227.0 | 1,204.5 | 2.68× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,393.5 | 520.0 | 2.68× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 765.5 | 285.5 | 2.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,605.5 | 1,715.0 | 2.69× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 801.0 | 298.0 | 2.69× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,466.9 | 545.7 | 2.69× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,853.3 | 689.4 | 2.69× faster |
| argwhere | 1,024 elements | 5,152.9 | 1,914.8 | 2.69× faster |
| tan | 3 elements | 392.9 | 145.8 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,321.5 | 490.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,409.0 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,313.5 | 486.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,734.0 | 1,381.0 | 2.70× faster |
| in-place mod | 3 elements | 920.0 | 340.0 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 1,385.5 | 2.71× faster |
| integer operator.subtract | 3 elements, int64 | 397.2 | 146.7 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,736.0 | 1,379.5 | 2.71× faster |
| integer operator.multiply | 3 elements, int64 | 397.1 | 146.5 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,366.5 | 1,609.5 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,768.0 | 1,388.5 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,480.0 | 545.0 | 2.72× faster |
| Arguments: index range | 512 × 3, float64 | 27,002.5 | 9,926.7 | 2.72× faster |
| linspace: dtype=bool | 512 samples | 5,972.3 | 2,181.7 | 2.74× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,327.5 | 1,214.5 | 2.74× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,000.2 | 364.7 | 2.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,746.5 | 2,094.5 | 2.74× faster |
| Array method: astype | 3 elements | 390.6 | 142.1 | 2.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,082.5 | 2,937.0 | 2.75× faster |
| count nonzero | 3 elements | 268.7 | 97.6 | 2.75× faster |
| Array protocol: iter | 1,024 int64 elements | 29,109.8 | 10,570.7 | 2.75× faster |
| fliplr | 1,024 elements | 344.8 | 125.2 | 2.75× faster |
| diff | 1,024 elements | 2,307.5 | 836.0 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,758.5 | 2,084.5 | 2.76× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,187.5 | 1,152.9 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,579.5 | 1,294.5 | 2.77× faster |
| fliplr | 3 elements | 344.9 | 124.6 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,419.5 | 1,234.5 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,293.5 | 1,189.0 | 2.77× faster |
| sort | 3 elements, non-monotonic | 774.9 | 279.7 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,338.0 | 482.5 | 2.77× faster |
| column stack | 3 elements | 1,565.3 | 563.5 | 2.78× faster |
| dot | 1,024 elements | 645.6 | 232.3 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,405.5 | 505.0 | 2.78× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 616.4 | 220.8 | 2.79× faster |
| integer true divide | 3 elements, int64 | 822.7 | 293.9 | 2.80× faster |
| cos | 3 elements | 405.4 | 144.6 | 2.80× faster |
| 3D vector absolute value | pre-existing rows | 342.7 | 122.1 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,459.5 | 1,231.5 | 2.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 765.0 | 272.0 | 2.81× faster |
| diag | 3 elements | 985.1 | 350.1 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,301.0 | 461.0 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,384.5 | 490.5 | 2.82× faster |
| abs | 3 elements | 342.6 | 121.3 | 2.82× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,317.0 | 466.0 | 2.83× faster |
| in-place bitwise or | 1,024 elements | 1,137.0 | 402.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,774.5 | 4,515.0 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 342.1 | 120.9 | 2.83× faster |
| reshape | 3 elements | 654.4 | 230.8 | 2.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,723.5 | 2,722.0 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,133.0 | 1,453.5 | 2.84× faster |
| negative | 3 elements | 348.9 | 122.7 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,299.0 | 455.5 | 2.85× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,830.0 | 5,199.5 | 2.85× faster |
| Arguments: tobytes order | 8 × 3, float64 | 428.2 | 150.0 | 2.85× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,163.9 | 2,506.1 | 2.86× faster |
| isposinf | 1,024 elements | 2,172.1 | 759.7 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,744.0 | 2,701.5 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,178.0 | 2,155.0 | 2.87× faster |
| Output reuse: clip | 8 × 3, float64 | 1,843.9 | 643.0 | 2.87× faster |
| sqrt | 3 elements | 341.6 | 118.9 | 2.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,098.0 | 2,120.5 | 2.88× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,861.4 | 646.8 | 2.88× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 657.1 | 227.8 | 2.88× faster |
| integer operator.add | 3 elements, int64 | 420.3 | 145.7 | 2.88× faster |
| Array protocol: pickle | 3 int64 elements | 5,316.6 | 1,839.3 | 2.89× faster |
| integer divide | 3 elements, int64 | 849.1 | 293.7 | 2.89× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,207.9 | 417.6 | 2.89× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,289.0 | 1,482.5 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,329.0 | 458.0 | 2.90× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,661.9 | 4,363.1 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,837.0 | 1,319.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,323.5 | 1,484.0 | 2.91× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,113.8 | 725.5 | 2.91× faster |
| integer operator.invert | 3 elements, int64 | 364.4 | 124.7 | 2.92× faster |
| 3D vector addition | indexed row, tuple as right operand | 864.3 | 295.7 | 2.92× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,807.0 | 5,400.0 | 2.93× faster |
| vstack | 3 elements | 1,761.2 | 600.1 | 2.93× faster |
| stack | 1,024 elements | 2,560.3 | 870.7 | 2.94× faster |
| absolute | 3 elements | 357.8 | 121.4 | 2.95× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,399.0 | 2,170.0 | 2.95× faster |
| flatnonzero | 3 elements | 881.7 | 298.8 | 2.95× faster |
| broadcast arrays | 3 elements | 1,059.7 | 358.5 | 2.96× faster |
| integer operator.negative | 3 elements, int64 | 368.9 | 124.8 | 2.96× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,433.1 | 3,189.4 | 2.96× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,937.0 | 654.9 | 2.96× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,037.0 | 1,363.5 | 2.96× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,302.8 | 1,789.3 | 2.96× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,172.1 | 732.2 | 2.97× faster |
| integer operator.true divide | 3 elements, int64 | 838.8 | 282.6 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,558.0 | 1,535.0 | 2.97× faster |
| broadcast arrays | 1,024 elements | 1,057.7 | 355.5 | 2.98× faster |
| Output reuse: stack | 8 × 3, float64 | 2,174.6 | 729.2 | 2.98× faster |
| 2D vector unary plus | pre-existing rows | 370.9 | 124.3 | 2.98× faster |
| where(condition): 2d | 512 × 2 | 5,459.5 | 1,827.7 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,389.5 | 464.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,164.0 | 388.5 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,217.0 | 1,401.5 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 365.6 | 121.4 | 3.01× faster |
| linspace: retstep=True | 512 samples | 5,069.0 | 1,683.1 | 3.01× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,831.0 | 1,269.0 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,374.5 | 455.0 | 3.02× faster |
| diag | 32 elements | 1,339.3 | 443.3 | 3.02× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,252.0 | 1,398.0 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,550.5 | 1,493.5 | 3.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,663.0 | 1,855.0 | 3.05× faster |
| array equiv | 3 elements | 1,481.5 | 485.2 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,198.4 | 719.8 | 3.05× faster |
| around.decimals | 3 elements | 2,576.7 | 841.2 | 3.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,352.0 | 441.0 | 3.07× faster |
| inner | 1,024 elements | 873.2 | 284.2 | 3.07× faster |
| bool | scalar 1,024 | 255.4 | 83.1 | 3.07× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,164.5 | 378.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,309.5 | 425.0 | 3.08× faster |
| bool | scalar 3 | 255.5 | 82.9 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,355.5 | 438.5 | 3.09× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,539.6 | 497.9 | 3.09× faster |
| Output reuse: greater | 8 × 3, float64 | 649.7 | 209.9 | 3.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,983.0 | 1,286.5 | 3.10× faster |
| operator.matmul | 1,024 elements | 919.9 | 296.9 | 3.10× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,043.0 | 1,303.0 | 3.10× faster |
| eye | 2 × 2 | 1,025.6 | 330.5 | 3.10× faster |
| integer positive | 1,024 elements, int64 | 589.1 | 189.7 | 3.11× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 661.2 | 212.9 | 3.11× faster |
| Output reuse: greater equal | 8 × 3, float64 | 650.4 | 209.4 | 3.11× faster |
| in-place floor divide | 3 elements | 960.0 | 309.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,233.0 | 3,932.0 | 3.11× faster |
| integer operator.positive | 3 elements, int64 | 385.1 | 123.7 | 3.11× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,522.0 | 4,982.5 | 3.12× faster |
| all | 1,024 elements | 2,003.5 | 641.0 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,978.0 | 1,272.5 | 3.13× faster |
| Output reuse: argmin | 8 × 3, float64 | 900.0 | 287.5 | 3.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 666.5 | 212.8 | 3.13× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,927.5 | 4,765.0 | 3.13× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,466.5 | 1,425.0 | 3.13× faster |
| Output reuse: fmin | 8 × 3, float64 | 665.4 | 212.0 | 3.14× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,140.5 | 1,000.3 | 3.14× faster |
| 3D vector negation | pre-existing rows | 366.1 | 116.5 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,027.0 | 1,599.5 | 3.14× faster |
| squared length | 1,024 elements | 722.2 | 229.7 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,663.0 | 1,480.0 | 3.15× faster |
| nanmin | 1,024 elements, finite/NaN | 2,774.1 | 879.9 | 3.15× faster |
| array equal | 3 elements | 1,246.0 | 395.2 | 3.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,978.0 | 1,260.0 | 3.16× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,366.0 | 432.5 | 3.16× faster |
| Output reuse: fmax | 8 × 3, float64 | 665.9 | 210.6 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,422.0 | 3,607.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,006.5 | 1,265.0 | 3.17× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,102.6 | 348.1 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,934.5 | 1,241.5 | 3.17× faster |
| diff | 3 elements | 1,652.5 | 521.4 | 3.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,779.0 | 876.1 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,341.5 | 3,888.5 | 3.17× faster |
| Array method: prod | 3 elements | 662.9 | 208.7 | 3.18× faster |
| Arguments: searchsorted right | 512 elements | 951.1 | 299.1 | 3.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,790.4 | 874.4 | 3.19× faster |
| 3D vector unary plus | pre-existing rows | 395.1 | 123.8 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,142.0 | 3,793.5 | 3.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,595.0 | 1,435.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,435.0 | 3,570.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,448.0 | 451.5 | 3.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,533.5 | 1,413.0 | 3.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,343.5 | 418.5 | 3.21× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,926.3 | 599.7 | 3.21× faster |
| moveaxis | 16 × 64 | 2,072.1 | 643.4 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,312.0 | 3,819.5 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,488.0 | 3,556.5 | 3.23× faster |
| Array protocol: contains | 1,024 int64 elements | 1,775.5 | 549.2 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,337.0 | 1,341.5 | 3.23× faster |
| Output reuse: argmax | 8 × 3, float64 | 922.6 | 285.1 | 3.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,473.7 | 455.3 | 3.24× faster |
| cumsum | 1,024 elements | 3,827.4 | 1,181.7 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 1,559.0 | 3.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,449.5 | 1,372.0 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,018.5 | 1,237.5 | 3.25× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 374.1 | 115.2 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,530.5 | 3,547.0 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,336.5 | 411.0 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,319.5 | 3.26× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,853.5 | 1,182.0 | 3.26× faster |
| full | 1,024 elements | 981.1 | 300.6 | 3.26× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,463.5 | 447.5 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,383.5 | 423.0 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.5 | 1,405.0 | 3.27× faster |
| moveaxis | 1 × 3 | 2,069.2 | 631.0 | 3.28× faster |
| amin | 1,024 elements | 1,480.0 | 451.1 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,926.5 | 1,196.0 | 3.28× faster |
| trace | 32 × 32 | 1,036.8 | 315.0 | 3.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,597.0 | 1,395.5 | 3.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,634.5 | 1,405.5 | 3.30× faster |
| amax | 1,024 elements | 1,477.7 | 447.4 | 3.30× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,475.4 | 446.7 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,586.0 | 1,388.0 | 3.30× faster |
| 2D vector negation | pre-existing rows | 380.4 | 115.0 | 3.31× faster |
| Array method: any | 3 elements | 1,095.7 | 331.2 | 3.31× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,606.5 | 3,202.5 | 3.31× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,488.5 | 3,466.5 | 3.31× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 799.5 | 241.0 | 3.32× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,890.6 | 569.7 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,603.5 | 1,385.0 | 3.32× faster |
| distance | 1,024 elements | 2,471.0 | 743.4 | 3.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,516.6 | 1,056.9 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,601.0 | 1,380.5 | 3.33× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,387.5 | 716.3 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,112.0 | 1,233.5 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,564.5 | 3,463.5 | 3.34× faster |
| integer operator.positive | 1,024 elements, int64 | 620.4 | 185.5 | 3.34× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,590.7 | 1,072.1 | 3.35× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,212.0 | 361.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,971.0 | 3,250.5 | 3.38× faster |
| Output reuse: not equal | 8 × 3, float64 | 656.8 | 194.5 | 3.38× faster |
| full like | 1,024 elements | 1,157.0 | 342.6 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,618.5 | 3,434.0 | 3.38× faster |
| ix  | 1,024 elements | 1,888.9 | 557.2 | 3.39× faster |
| eye | 32 × 32 | 1,466.0 | 432.2 | 3.39× faster |
| nanmax | 1,024 elements, finite/NaN | 2,761.1 | 812.8 | 3.40× faster |
| Output reuse: copysign | 8 × 3, float64 | 644.8 | 189.8 | 3.40× faster |
| Output reuse: positive | 512 × 3, float64 | 1,007.2 | 295.7 | 3.41× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,230.0 | 1,241.5 | 3.41× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,412.5 | 1,294.5 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,921.0 | 3,199.0 | 3.41× faster |
| Output reuse: equal | 8 × 3, float64 | 647.5 | 189.3 | 3.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,520.0 | 1,320.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,353.5 | 3,313.0 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,201.5 | 3,850.5 | 3.43× faster |
| rollaxis | 1 × 3 | 605.2 | 176.5 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,216.0 | 3,851.5 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,750.5 | 3,122.0 | 3.44× faster |
| Arguments: index range | 8 × 3, float64 | 2,117.0 | 614.4 | 3.45× faster |
| rollaxis | 16 × 64 | 609.1 | 176.6 | 3.45× faster |
| in-place bitwise xor | 1,024 elements | 1,153.5 | 333.5 | 3.46× faster |
| Output reuse: less | 8 × 3, float64 | 649.6 | 187.8 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,229.5 | 3,243.0 | 3.46× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,081.1 | 1,755.6 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,772.5 | 3,392.0 | 3.47× faster |
| trace | 1 × 3 | 1,029.1 | 296.1 | 3.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,141.9 | 903.9 | 3.48× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,456.5 | 1,857.0 | 3.48× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.5 | 1,315.0 | 3.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,334.5 | 382.5 | 3.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,423.5 | 1,267.5 | 3.49× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,502.0 | 430.0 | 3.49× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,209.5 | 3,780.0 | 3.49× faster |
| Output reuse: less equal | 8 × 3, float64 | 651.7 | 186.4 | 3.50× faster |
| Array method: min | 3 elements | 586.3 | 167.5 | 3.50× faster |
| hstack | 1,024 elements | 1,882.6 | 537.7 | 3.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,717.0 | 1,344.5 | 3.51× faster |
| in-place power | 3 elements | 484.5 | 138.0 | 3.51× faster |
| ravel multi index | 3 elements | 907.9 | 258.4 | 3.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,548.5 | 1,009.6 | 3.51× faster |
| Array method: sum | 1,024 elements | 815.1 | 231.3 | 3.52× faster |
| cross | 1,024 × 3 | 22,713.2 | 6,429.0 | 3.53× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,807.5 | 1,076.5 | 3.54× faster |
| ix  | 3 elements | 1,903.0 | 537.2 | 3.54× faster |
| take | 3 elements | 870.5 | 245.3 | 3.55× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,249.5 | 352.0 | 3.55× faster |
| int64 | scalar 3 | 289.5 | 81.4 | 3.56× faster |
| in-place bitwise and | 1,024 elements | 1,172.5 | 329.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,635.0 | 1,857.0 | 3.57× faster |
| stack | 3 elements | 1,744.7 | 487.8 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,354.0 | 3,730.0 | 3.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,432.5 | 399.5 | 3.59× faster |
| intp | scalar 3 | 291.4 | 81.1 | 3.59× faster |
| int64 | scalar 1,024 | 289.3 | 80.5 | 3.59× faster |
| Array method: max | 3 elements | 588.0 | 163.6 | 3.59× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,417.6 | 672.5 | 3.59× faster |
| intp | scalar 1,024 | 291.1 | 80.8 | 3.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,420.0 | 1,226.5 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,843.5 | 1,065.0 | 3.61× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,494.0 | 412.5 | 3.62× faster |
| Output reuse: sum | 512 × 3, float64 | 8,810.5 | 2,432.4 | 3.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,863.0 | 1,341.0 | 3.63× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,303.5 | 635.0 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,468.5 | 1,230.5 | 3.63× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,481.5 | 1,233.5 | 3.63× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,609.7 | 992.5 | 3.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,192.0 | 602.5 | 3.64× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,359.0 | 373.5 | 3.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,473.5 | 3,424.0 | 3.64× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,451.8 | 6,985.1 | 3.64× faster |
| linspace: endpoint=False | 512 samples | 4,571.9 | 1,251.8 | 3.65× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,142.0 | 586.0 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,038.5 | 1,373.0 | 3.67× faster |
| outer | 1,024 elements | 11,447.9 | 3,117.0 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,632.5 | 3,424.0 | 3.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,264.5 | 3,322.5 | 3.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,033.5 | 1,092.5 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,825.5 | 2,926.5 | 3.70× faster |
| Array protocol: pickle | 1,024 int64 elements | 11,033.9 | 2,976.9 | 3.71× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,558.3 | 420.4 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,047.0 | 1,090.0 | 3.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,333.0 | 357.0 | 3.73× faster |
| Array protocol: iter | 3 int64 elements | 570.3 | 152.6 | 3.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,738.0 | 1,267.5 | 3.74× faster |
| expand dims | 3 elements | 1,229.4 | 326.2 | 3.77× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,169.5 | 575.5 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,681.5 | 3,354.0 | 3.78× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,661.6 | 2,554.4 | 3.78× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 833.8 | 220.2 | 3.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,621.5 | 1,484.5 | 3.79× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,221.5 | 322.5 | 3.79× faster |
| 2D vector addition | indexed row, tuple as left operand | 834.6 | 220.3 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,987.0 | 1,314.5 | 3.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 604.5 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,337.0 | 613.5 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 823.2 | 215.6 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,720.0 | 1,759.5 | 3.82× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,260.5 | 587.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,948.5 | 2,841.0 | 3.85× faster |
| Arguments: searchsorted right | 8 elements | 921.3 | 239.0 | 3.85× faster |
| expand dims | 1,024 elements | 1,258.9 | 326.4 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 848.2 | 219.7 | 3.86× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,457.5 | 1,413.0 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 861.1 | 222.6 | 3.87× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 871.9 | 225.3 | 3.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,326.5 | 600.5 | 3.87× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,632.5 | 420.4 | 3.88× faster |
| 2D vector addition | indexed row, tuple as right operand | 856.7 | 220.5 | 3.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,560.0 | 657.5 | 3.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,432.5 | 1,394.0 | 3.90× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,279.0 | 582.0 | 3.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,360.0 | 601.0 | 3.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,521.0 | 642.0 | 3.93× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 856.7 | 218.1 | 3.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,364.5 | 601.5 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,474.5 | 1,392.0 | 3.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,782.0 | 1,470.0 | 3.93× faster |
| rad2deg | 1,024 elements | 1,744.0 | 443.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,987.5 | 1,266.5 | 3.94× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,426.0 | 615.0 | 3.94× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,572.5 | 652.0 | 3.95× faster |
| degrees | 1,024 elements | 1,741.9 | 441.3 | 3.95× faster |
| Output reuse: radians | 512 × 3, float64 | 2,418.6 | 611.7 | 3.95× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,353.0 | 595.0 | 3.95× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,133.5 | 539.0 | 3.96× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,276.0 | 573.5 | 3.97× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,143.4 | 539.6 | 3.97× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 883.4 | 222.3 | 3.97× faster |
| 3D vector addition | indexed row, tuple as left operand | 881.9 | 221.7 | 3.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,462.5 | 618.5 | 3.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,253.5 | 566.0 | 3.98× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,534.5 | 385.0 | 3.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,135.0 | 1,287.5 | 3.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,635.0 | 1,411.5 | 3.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 903.5 | 226.2 | 3.99× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.5 | 1,425.5 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,298.0 | 574.5 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,198.0 | 548.0 | 4.01× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,374.5 | 592.0 | 4.01× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,330.0 | 580.0 | 4.02× faster |
| linalg.det | 32 × 32 | 9,601.5 | 2,389.7 | 4.02× faster |
| nansum | 1,024 elements, finite/NaN | 7,297.1 | 1,814.9 | 4.02× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,999.5 | 1,492.0 | 4.02× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,436.5 | 605.0 | 4.03× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,495.5 | 619.0 | 4.03× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,381.5 | 342.5 | 4.03× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,828.0 | 1,440.0 | 4.05× faster |
| broadcast shapes | 1,024 elements | 1,104.1 | 272.8 | 4.05× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,299.0 | 568.0 | 4.05× faster |
| determinant | 32 × 32 | 9,577.9 | 2,366.0 | 4.05× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,472.0 | 610.0 | 4.05× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,408.0 | 594.0 | 4.05× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,408.0 | 594.0 | 4.05× faster |
| broadcast shapes | 3 elements | 1,107.4 | 272.9 | 4.06× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,181.5 | 537.0 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,185.0 | 537.5 | 4.07× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,209.5 | 542.5 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,121.5 | 519.5 | 4.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,392.5 | 585.5 | 4.09× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,374.5 | 581.0 | 4.09× faster |
| identity | 2 × 2 | 1,435.4 | 351.1 | 4.09× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,331.5 | 570.0 | 4.09× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,448.0 | 598.0 | 4.09× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,415.0 | 589.5 | 4.10× faster |
| full like | 3 elements | 876.1 | 213.8 | 4.10× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,395.5 | 584.0 | 4.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,868.3 | 699.0 | 4.10× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 878.9 | 214.1 | 4.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,296.5 | 559.0 | 4.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,395.5 | 1,556.0 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 855.7 | 207.9 | 4.12× faster |
| Array method: any | 1,024 elements | 1,372.0 | 333.2 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,295.0 | 1,285.0 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,312.5 | 318.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,469.0 | 598.0 | 4.13× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,153.7 | 279.4 | 4.13× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,160.6 | 280.9 | 4.13× faster |
| positive | 1,024 elements | 831.2 | 201.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,308.0 | 553.0 | 4.17× faster |
| Output reuse: std | 512 × 3, float64 | 28,859.9 | 6,903.7 | 4.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,171.6 | 280.0 | 4.18× faster |
| identity | 32 × 32 | 1,889.3 | 451.3 | 4.19× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,967.3 | 469.8 | 4.19× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,292.5 | 547.0 | 4.19× faster |
| full | 3 elements | 713.3 | 170.1 | 4.19× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,499.5 | 596.0 | 4.19× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,278.5 | 542.5 | 4.20× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 936.3 | 222.5 | 4.21× faster |
| ones | 1,024 elements | 1,074.8 | 255.4 | 4.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,114.0 | 502.0 | 4.21× faster |
| Output reuse: var | 512 × 3, float64 | 27,708.7 | 6,576.5 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,524.0 | 598.0 | 4.22× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,332.0 | 552.5 | 4.22× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,219.0 | 525.5 | 4.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,388.0 | 565.5 | 4.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,325.0 | 550.5 | 4.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,844.5 | 673.5 | 4.22× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,245.0 | 531.0 | 4.23× faster |
| deg2rad | 1,024 elements | 1,749.0 | 413.6 | 4.23× faster |
| radians | 1,024 elements | 1,751.4 | 413.3 | 4.24× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,342.0 | 552.0 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,291.5 | 540.0 | 4.24× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,342.5 | 552.0 | 4.24× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,555.5 | 602.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,266.0 | 1,239.0 | 4.25× faster |
| broadcast to | 1,024 elements | 2,046.8 | 481.5 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,221.0 | 522.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,444.5 | 574.5 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,283.0 | 536.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,524.0 | 592.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,313.5 | 541.0 | 4.28× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,367.0 | 552.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,324.5 | 542.5 | 4.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,715.2 | 633.2 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,564.0 | 1,063.5 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,044.0 | 476.0 | 4.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,711.4 | 631.4 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,169.5 | 504.0 | 4.30× faster |
| repeat | 3 elements | 867.2 | 201.4 | 4.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,354.0 | 545.5 | 4.32× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,359.5 | 545.5 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,370.5 | 1,241.5 | 4.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,534.5 | 585.5 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,429.0 | 561.0 | 4.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,723.5 | 1,321.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,243.5 | 517.5 | 4.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,178.0 | 271.5 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,187.5 | 1,195.5 | 4.34× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,465.5 | 568.0 | 4.34× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,420.0 | 557.5 | 4.34× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,665.0 | 1,073.5 | 4.35× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,797.1 | 412.9 | 4.35× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,596.7 | 596.1 | 4.36× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,952.4 | 6,639.4 | 4.36× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,369.5 | 542.5 | 4.37× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,081.6 | 2,990.9 | 4.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,244.0 | 513.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,526.5 | 576.5 | 4.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,133.0 | 486.5 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,351.0 | 1,220.0 | 4.39× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,815.4 | 413.7 | 4.39× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,676.7 | 609.9 | 4.39× faster |
| meshgrid | two 32-element vectors | 11,564.3 | 2,634.6 | 4.39× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,163.0 | 264.5 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,506.5 | 570.0 | 4.40× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,986.7 | 6,361.3 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,125.0 | 1,164.0 | 4.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,249.5 | 510.5 | 4.41× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,551.5 | 579.0 | 4.41× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,538.5 | 6,687.1 | 4.42× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,699.8 | 6,494.1 | 4.42× faster |
| broadcast to | 3 elements | 2,060.9 | 465.9 | 4.42× faster |
| Arguments: std correction | 512 × 3, float64 | 29,288.4 | 6,619.9 | 4.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,036.5 | 1,364.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,388.0 | 539.5 | 4.43× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,011.4 | 1,131.6 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,488.0 | 561.5 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,159.0 | 486.5 | 4.44× faster |
| Arguments: var correction | 512 × 3, float64 | 28,358.9 | 6,385.4 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,333.5 | 525.0 | 4.44× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,029.8 | 1,130.9 | 4.45× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,468.5 | 555.0 | 4.45× faster |
| std | 1,024 elements | 10,781.7 | 2,424.0 | 4.45× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,391.0 | 537.5 | 4.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,494.0 | 1,235.0 | 4.45× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,429.0 | 546.0 | 4.45× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,387.5 | 536.5 | 4.45× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,788.0 | 6,463.0 | 4.45× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,363.0 | 530.0 | 4.46× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,521.0 | 565.0 | 4.46× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,645.0 | 592.0 | 4.47× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,746.6 | 390.5 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,630.0 | 587.5 | 4.48× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,267.5 | 506.5 | 4.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,531.5 | 565.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,405.5 | 536.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,594.0 | 577.5 | 4.49× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,340.6 | 743.7 | 4.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,431.5 | 541.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,260.5 | 947.5 | 4.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,428.3 | 762.2 | 4.50× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,685.0 | 6,371.5 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,177.5 | 261.0 | 4.51× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,308.0 | 511.5 | 4.51× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,314.5 | 291.0 | 4.52× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,498.0 | 552.5 | 4.52× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,376.0 | 525.5 | 4.52× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,486.5 | 548.0 | 4.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,611.5 | 1,236.5 | 4.54× faster |
| Output reuse: mean | 512 × 3, float64 | 11,186.7 | 2,459.6 | 4.55× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,373.5 | 520.5 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,537.0 | 555.5 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,284.0 | 500.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,301.5 | 503.5 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,298.0 | 502.5 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,146.5 | 250.5 | 4.58× faster |
| vecdot | 3 elements | 698.2 | 152.3 | 4.58× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,568.5 | 560.0 | 4.59× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,474.5 | 539.5 | 4.59× faster |
| fabs | 1,024 elements | 1,755.2 | 382.2 | 4.59× faster |
| ravel multi index | 1,024 elements | 5,800.4 | 1,262.6 | 4.59× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,390.0 | 520.0 | 4.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,610.5 | 567.0 | 4.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,581.0 | 1,212.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,530.5 | 549.5 | 4.61× faster |
| matmul | 3 elements | 775.1 | 168.2 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,283.5 | 1,146.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,488.0 | 539.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,181.5 | 1,122.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,439.5 | 528.0 | 4.62× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,465.2 | 1,613.9 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,437.0 | 526.5 | 4.63× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,446.0 | 528.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,291.5 | 1,141.5 | 4.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,397.5 | 516.5 | 4.64× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 928.5 | 200.0 | 4.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,334.4 | 717.3 | 4.65× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,927.5 | 629.5 | 4.65× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,398.5 | 515.5 | 4.65× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,478.0 | 532.5 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,170.5 | 251.5 | 4.65× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,271.0 | 1,132.5 | 4.65× faster |
| where | 3 elements | 777.2 | 166.8 | 4.66× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,154.0 | 247.5 | 4.66× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,166.5 | 250.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,141.0 | 244.5 | 4.67× faster |
| ones like | 1,024 elements | 1,375.5 | 294.7 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,974.0 | 1,065.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,060.5 | 1,079.0 | 4.69× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,292.5 | 275.5 | 4.69× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,325.5 | 495.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,816.5 | 1,025.0 | 4.70× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,439.0 | 519.0 | 4.70× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,343.0 | 498.5 | 4.70× faster |
| unique: return index | 512 elements | 14,517.6 | 3,074.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,379.0 | 1,138.5 | 4.72× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,177.0 | 1,094.5 | 4.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,369.5 | 500.5 | 4.73× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,292.5 | 484.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,591.0 | 547.0 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,175.0 | 1,091.0 | 4.74× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 902.5 | 190.0 | 4.75× faster |
| 2D vector subtraction | existing row, tuple as left operand | 710.4 | 149.3 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,469.5 | 1,147.5 | 4.77× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,585.0 | 542.0 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 698.8 | 146.5 | 4.77× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,232.5 | 467.5 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,408.5 | 504.0 | 4.78× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 906.0 | 189.5 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,348.0 | 491.0 | 4.78× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,428.5 | 507.5 | 4.79× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,492.8 | 1,982.1 | 4.79× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,489.5 | 518.5 | 4.80× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,932.5 | 5,187.0 | 4.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 721.7 | 149.8 | 4.82× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 966.0 | 200.5 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,483.0 | 515.0 | 4.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 706.1 | 146.4 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 705.2 | 146.2 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,539.0 | 526.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,440.5 | 505.0 | 4.83× faster |
| array split | 1,024 elements | 5,428.1 | 1,123.2 | 4.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,379.0 | 698.9 | 4.83× faster |
| outer | 3 elements | 1,704.6 | 351.9 | 4.84× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,381.5 | 491.5 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,528.5 | 520.5 | 4.86× faster |
| 2D vector addition | existing row, tuple as left operand | 732.7 | 150.7 | 4.86× faster |
| interp.unordered | 1,024 elements | 62,204.9 | 12,767.9 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,986.5 | 1,022.5 | 4.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,484.0 | 509.0 | 4.88× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,594.0 | 530.5 | 4.89× faster |
| split | 1,024 elements | 6,050.8 | 1,235.6 | 4.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,265.5 | 1,075.0 | 4.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 731.1 | 148.9 | 4.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 10,024.0 | 2,040.0 | 4.91× faster |
| 2D vector addition | existing row, tuple as right operand | 722.8 | 146.9 | 4.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,701.5 | 1,358.5 | 4.93× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,329.6 | 269.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 695.9 | 140.6 | 4.95× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,740.9 | 553.4 | 4.95× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,366.0 | 477.5 | 4.95× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,151.0 | 231.5 | 4.97× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,926.3 | 789.5 | 4.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 752.1 | 151.1 | 4.98× faster |
| 3D vector subtraction | existing row, tuple as left operand | 746.7 | 149.9 | 4.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,670.5 | 936.5 | 4.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,729.5 | 947.0 | 4.99× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,651.7 | 530.9 | 4.99× faster |
| 3D vector addition | existing row, tuple as left operand | 759.7 | 151.9 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,418.0 | 483.0 | 5.01× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,826.8 | 564.6 | 5.01× faster |
| 3D vector subtraction | existing row, tuple as right operand | 735.8 | 146.8 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,395.5 | 477.0 | 5.02× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,020.0 | 202.5 | 5.04× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,524.5 | 500.5 | 5.04× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,021.0 | 202.0 | 5.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 748.5 | 147.6 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,491.0 | 489.5 | 5.09× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,645.2 | 1,695.8 | 5.10× faster |
| 3D vector addition | existing row, tuple as right operand | 753.6 | 147.5 | 5.11× faster |
| Array method: mean | 1,024 elements | 2,277.7 | 445.3 | 5.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,754.5 | 929.5 | 5.12× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,286.3 | 1,811.2 | 5.13× faster |
| split | 3 elements | 5,273.7 | 1,024.7 | 5.15× faster |
| array split | 3 elements | 4,796.2 | 929.7 | 5.16× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 734.0 | 142.2 | 5.16× faster |
| zeros like: dtype=bool | 8 elements | 1,055.4 | 202.2 | 5.22× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,327.5 | 4,644.0 | 5.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,274.0 | 243.0 | 5.24× faster |
| Array method: sum | 3 elements | 585.4 | 111.1 | 5.27× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,867.3 | 918.9 | 5.30× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,483.1 | 467.1 | 5.32× faster |
| searchsorted | 3 elements | 881.8 | 165.8 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,654.0 | 858.5 | 5.42× faster |
| meshgrid | two 3-element vectors | 10,255.2 | 1,890.1 | 5.43× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,278.0 | 972.7 | 5.43× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,324.5 | 241.5 | 5.48× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,947.5 | 1,793.9 | 5.55× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,414.3 | 434.0 | 5.56× faster |
| integer operator.matmul | 3 elements, int64 | 800.7 | 143.4 | 5.58× faster |
| around | 3 elements | 1,128.0 | 201.8 | 5.59× faster |
| zeros like: dtype=bool | 512 elements | 1,118.0 | 199.6 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 1,051.9 | 186.9 | 5.63× faster |
| zeros like: dtype=int | 8 elements | 1,054.9 | 187.3 | 5.63× faster |
| Arguments: interp period | 8 elements | 9,171.3 | 1,627.2 | 5.64× faster |
| array | 1,024 elements | 30,192.8 | 5,350.6 | 5.64× faster |
| in-place right shift | 3 elements | 893.5 | 157.0 | 5.69× faster |
| zeros like: dtype=int | 512 elements | 1,270.9 | 220.9 | 5.75× faster |
| zeros like: dtype=float | 512 elements | 1,282.8 | 220.8 | 5.81× faster |
| argmin | 3 elements | 887.8 | 152.5 | 5.82× faster |
| argsort | 3 elements, non-monotonic | 1,177.0 | 201.8 | 5.83× faster |
| isclose | 1,024 elements | 16,656.3 | 2,816.9 | 5.91× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,306.3 | 3,903.8 | 5.97× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,556.6 | 11,314.4 | 5.97× faster |
| argmax | 3 elements | 915.6 | 153.0 | 5.98× faster |
| 2D vector cross product | pre-existing rows | 446.1 | 74.2 | 6.01× faster |
| operator.matmul | 3 elements | 796.1 | 132.2 | 6.02× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,258.0 | 374.9 | 6.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,445.4 | 1,396.8 | 6.05× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,287.7 | 11,243.9 | 6.07× faster |
| interp.periodic | 3 elements | 9,008.7 | 1,482.3 | 6.08× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,865.8 | 2,112.3 | 6.09× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,623.5 | 430.5 | 6.09× faster |
| inner | 3 elements | 731.4 | 119.9 | 6.10× faster |
| in-place bitwise xor | 3 elements | 877.5 | 143.5 | 6.11× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,161.9 | 674.7 | 6.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,422.5 | 391.5 | 6.19× faster |
| hstack | 3 elements | 1,178.2 | 189.9 | 6.20× faster |
| ptp | 3 elements | 2,015.7 | 324.4 | 6.21× faster |
| Array protocol: repr | 1,024 int64 elements | 29,495.4 | 4,734.2 | 6.23× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,496.3 | 399.9 | 6.24× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,299.7 | 2,924.6 | 6.26× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,216.3 | 673.1 | 6.26× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,011.2 | 957.9 | 6.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,616.0 | 573.0 | 6.31× faster |
| Output reuse: sum | 8 × 3, float64 | 1,839.9 | 291.2 | 6.32× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,541.0 | 402.0 | 6.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,631.0 | 574.0 | 6.33× faster |
| in-place bitwise or | 3 elements | 886.5 | 140.0 | 6.33× faster |
| ones like | 3 elements | 1,049.1 | 165.2 | 6.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,426.0 | 381.5 | 6.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,635.5 | 571.5 | 6.36× faster |
| Array method: mean | 3 elements | 1,948.1 | 305.0 | 6.39× faster |
| tile | 1,024 elements | 2,734.9 | 422.9 | 6.47× faster |
| in-place bitwise and | 3 elements | 899.5 | 139.0 | 6.47× faster |
| sum | 1,024 elements | 1,543.1 | 238.3 | 6.48× faster |
| Array method: all | 3 elements | 1,334.8 | 204.8 | 6.52× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,290.1 | 651.7 | 6.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,708.5 | 9,518.8 | 6.59× faster |
| in-place left shift | 3 elements | 933.5 | 141.0 | 6.62× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,652.7 | 249.5 | 6.62× faster |
| cumsum | 3 elements | 1,318.4 | 196.7 | 6.70× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,829.4 | 272.9 | 6.70× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,183.2 | 624.0 | 6.70× faster |
| Output reuse: all | 512 × 3, float64 | 8,331.8 | 1,236.4 | 6.74× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,806.0 | 267.4 | 6.75× faster |
| round | 3 elements | 882.3 | 128.9 | 6.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,378.5 | 347.0 | 6.85× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,708.0 | 5,337.0 | 6.88× faster |
| random.uniform | 3 elements | 1,663.4 | 240.5 | 6.92× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,244.8 | 179.8 | 6.92× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,703.9 | 245.1 | 6.95× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,359.5 | 338.5 | 6.97× faster |
| zeros like | 1,024 elements | 1,233.2 | 176.9 | 6.97× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,429.4 | 202.6 | 7.06× faster |
| indices | 2 × 2 | 2,211.5 | 313.1 | 7.06× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,358.5 | 333.5 | 7.07× faster |
| linspace: dtype=int64 | 8 samples | 5,573.6 | 788.0 | 7.07× faster |
| linspace | 1,024 elements | 5,308.9 | 748.7 | 7.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,253.5 | 1,581.5 | 7.12× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,280.0 | 319.0 | 7.15× faster |
| isneginf | 3 elements | 1,219.6 | 169.8 | 7.18× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,374.0 | 330.5 | 7.18× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,688.1 | 651.7 | 7.19× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 69,703.6 | 9,637.8 | 7.23× faster |
| allclose | 1,024 elements | 18,987.9 | 2,612.2 | 7.27× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,682.3 | 638.9 | 7.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,376.3 | 8,365.8 | 7.34× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,427.0 | 329.5 | 7.37× faster |
| ones | 3 elements | 787.9 | 106.8 | 7.38× faster |
| Output reuse: prod | 8 × 3, float64 | 1,808.4 | 244.3 | 7.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,218.5 | 299.0 | 7.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,257.0 | 304.0 | 7.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,294.5 | 306.0 | 7.50× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,610.4 | 213.0 | 7.56× faster |
| Output reuse: amin | 512 × 3, float64 | 18,889.6 | 2,489.6 | 7.59× faster |
| 3D vector dot product | pre-existing rows | 547.9 | 72.2 | 7.59× faster |
| Output reuse: all | 8 × 3, float64 | 1,848.6 | 242.5 | 7.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,308.5 | 302.5 | 7.63× faster |
| Output reuse: amin | 8 × 3, float64 | 2,053.5 | 268.8 | 7.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,576.5 | 2,026.0 | 7.69× faster |
| dot | 3 elements | 539.5 | 70.0 | 7.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,930.0 | 380.0 | 7.71× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,720.6 | 611.2 | 7.72× faster |
| Output reuse: any | 8 × 3, float64 | 1,837.1 | 234.5 | 7.83× faster |
| Output reuse: amax | 8 × 3, float64 | 2,060.5 | 262.6 | 7.85× faster |
| diagflat | 32 elements | 4,196.9 | 530.8 | 7.91× faster |
| 2D vector dot product | pre-existing rows | 549.6 | 69.3 | 7.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,228.0 | 1,911.0 | 7.97× faster |
| Arguments: unique options | 512 elements | 31,490.3 | 3,951.7 | 7.97× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,541.4 | 2,560.9 | 8.02× faster |
| zeros like | 3 elements | 929.9 | 115.7 | 8.04× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,356.5 | 292.0 | 8.07× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,986.5 | 7,554.3 | 8.07× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,423.4 | 175.1 | 8.13× faster |
| clip | 3 elements | 1,780.9 | 218.9 | 8.14× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,270.8 | 7,529.5 | 8.14× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,715.7 | 7,580.0 | 8.14× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,434.7 | 7,536.3 | 8.15× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,721.4 | 4,008.7 | 8.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,123.1 | 2,445.7 | 8.23× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,950.5 | 3,274.5 | 8.23× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,542.1 | 1,031.0 | 8.29× faster |
| diagflat | 3 elements | 3,666.0 | 434.8 | 8.43× faster |
| mean | 1,024 elements | 2,673.9 | 316.8 | 8.44× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,895.4 | 579.0 | 8.45× faster |
| unique: return index | 8 elements | 4,677.9 | 550.2 | 8.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,588.0 | 183.6 | 8.65× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,561.3 | 180.3 | 8.66× faster |
| any | 3 elements | 1,852.8 | 213.7 | 8.67× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,226.5 | 3,366.5 | 8.68× faster |
| prod | 3 elements | 1,340.5 | 153.3 | 8.74× faster |
| determinant | 3 × 3 | 2,353.2 | 265.9 | 8.85× faster |
| linalg.det | 3 × 3 | 2,367.2 | 265.9 | 8.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,459.5 | 2,294.8 | 8.92× faster |
| 3D vector squared length | pre-existing rows | 586.2 | 65.3 | 8.98× faster |
| cumprod | 3 elements | 1,239.2 | 137.2 | 9.03× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,973.7 | 2,197.8 | 9.09× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,955.7 | 2,188.3 | 9.12× faster |
| squared length | 3 elements | 597.7 | 65.4 | 9.14× faster |
| 2D vector squared length | pre-existing rows | 598.0 | 65.4 | 9.14× faster |
| isposinf | 3 elements | 1,566.4 | 170.6 | 9.18× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,805.7 | 196.3 | 9.20× faster |
| Output reuse: amax | 512 × 3, float64 | 18,960.7 | 2,058.8 | 9.21× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,916.3 | 954.2 | 9.34× faster |
| linspace: dtype=float64 | 8 samples | 4,783.2 | 510.2 | 9.38× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,744.0 | 185.1 | 9.42× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,466.3 | 6,092.8 | 9.43× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,620.4 | 6,068.3 | 9.50× faster |
| linspace: dtype=bool | 8 samples | 5,209.3 | 544.6 | 9.57× faster |
| Output reuse: prod | 512 × 3, float64 | 8,659.6 | 905.2 | 9.57× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,416.4 | 5,983.8 | 9.76× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,865.3 | 292.2 | 9.81× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,880.0 | 6,004.0 | 9.81× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,857.4 | 288.8 | 9.89× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,848.5 | 2,697.0 | 9.95× faster |
| linspace: endpoint=False | 8 samples | 3,914.5 | 391.0 | 10.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,411.6 | 6,003.3 | 10.06× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,945.3 | 192.8 | 10.09× faster |
| any | 1,024 elements | 2,167.8 | 214.7 | 10.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,389.0 | 1,520.0 | 10.12× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,469.6 | 5,958.7 | 10.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,347.5 | 1,511.5 | 10.15× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,813.4 | 1,937.3 | 10.23× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,480.6 | 5,853.8 | 10.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,334.0 | 5,990.7 | 10.57× faster |
| linspace: retstep=True | 8 samples | 4,361.6 | 408.9 | 10.67× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,582.3 | 5,937.4 | 10.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,692.5 | 5,944.2 | 10.72× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,953.7 | 5,878.4 | 10.88× faster |
| sum | 3 elements | 1,279.1 | 117.1 | 10.92× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,824.7 | 346.8 | 11.03× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,593.5 | 2,570.5 | 11.12× faster |
| amax | 3 elements | 1,272.6 | 113.7 | 11.19× faster |
| amin | 3 elements | 1,283.9 | 114.5 | 11.21× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,833.2 | 252.2 | 11.23× faster |
| tile | 3 elements | 2,232.4 | 197.0 | 11.33× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,876.6 | 339.6 | 11.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,158.5 | 1,052.0 | 11.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,992.5 | 1,030.0 | 11.64× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,910.3 | 1,364.4 | 11.66× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,976.0 | 1,259.5 | 11.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,110.0 | 1,011.0 | 11.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,975.0 | 990.0 | 12.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,315.0 | 1,264.0 | 12.12× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,923.0 | 22,397.9 | 12.14× faster |
| mean | 3 elements | 2,309.8 | 189.1 | 12.21× faster |
| nansum | 3 elements, finite/NaN | 3,638.8 | 294.7 | 12.35× faster |
| all | 3 elements | 1,647.5 | 129.3 | 12.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,956.5 | 1,016.0 | 12.75× faster |
| roll | 1,024 elements | 6,246.9 | 484.0 | 12.91× faster |
| Output reuse: any | 512 × 3, float64 | 7,369.9 | 564.6 | 13.05× faster |
| argwhere | 3 elements | 1,914.6 | 146.1 | 13.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,143.0 | 1,001.0 | 13.13× faster |
| unique: axis=0, return counts | 512 × 2 | 196,128.6 | 14,858.7 | 13.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,186.5 | 992.0 | 13.29× faster |
| linalg.norm | 3 elements | 1,068.8 | 79.5 | 13.44× faster |
| 2D vector distance | pre-existing rows | 1,586.2 | 116.7 | 13.59× faster |
| 2D vector length (norm) | pre-existing rows | 1,072.7 | 78.7 | 13.63× faster |
| 3D vector length (norm) | pre-existing rows | 1,089.1 | 79.9 | 13.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,118.5 | 960.5 | 13.66× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,975.5 | 217.6 | 13.67× faster |
| 2D vector squared distance | pre-existing rows | 1,052.3 | 76.8 | 13.70× faster |
| distance | 3 elements | 1,586.8 | 115.7 | 13.71× faster |
| squared distance | 3 elements | 1,044.7 | 75.2 | 13.89× faster |
| unique: axis=0, return index | 512 × 2 | 205,480.9 | 14,762.9 | 13.92× faster |
| 3D vector distance | pre-existing rows | 1,622.4 | 116.2 | 13.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,678.0 | 331.5 | 14.11× faster |
| unravel index | 1,024 elements | 15,366.6 | 1,081.6 | 14.21× faster |
| Output reuse: mean | 8 × 3, float64 | 3,825.8 | 269.0 | 14.22× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,468.2 | 170.3 | 14.49× faster |
| 3D vector squared distance | pre-existing rows | 1,091.4 | 75.0 | 14.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,564.5 | 309.0 | 14.77× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,772.6 | 15,271.9 | 14.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,690.5 | 773.5 | 15.11× faster |
| random.randint | 3 elements | 4,255.8 | 280.8 | 15.16× faster |
| roll | 3 elements | 5,581.1 | 367.5 | 15.19× faster |
| normalize | 3 elements | 1,833.0 | 119.7 | 15.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,558.5 | 753.0 | 15.35× faster |
| 2D vector normalization | pre-existing rows | 1,838.2 | 118.3 | 15.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,488.5 | 730.5 | 15.73× faster |
| 3D vector normalization | pre-existing rows | 1,894.3 | 119.4 | 15.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,536.0 | 726.0 | 15.89× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,584.7 | 288.1 | 15.91× faster |
| Output reuse: var | 8 × 3, float64 | 9,573.3 | 586.8 | 16.31× faster |
| linspace | 3 elements | 4,075.6 | 247.6 | 16.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,433.5 | 743.0 | 16.73× faster |
| Output reuse: std | 8 × 3, float64 | 9,986.4 | 595.0 | 16.78× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,168.4 | 188.1 | 16.84× faster |
| nanmin | 3 elements, finite/NaN | 2,372.2 | 140.1 | 16.93× faster |
| nanmax | 3 elements, finite/NaN | 2,404.3 | 138.8 | 17.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,360.5 | 710.5 | 17.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,626.5 | 725.5 | 17.40× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,643.8 | 823.4 | 17.78× faster |
| unique: return counts | 8 elements | 8,719.7 | 489.3 | 17.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,840.5 | 691.0 | 18.58× faster |
| Arguments: unique equal nan | 8 elements | 8,672.6 | 456.4 | 19.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,658.0 | 529.0 | 20.15× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,009.8 | 476.6 | 21.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,521.0 | 498.0 | 21.13× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,548.2 | 496.3 | 21.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,063.5 | 515.0 | 21.48× faster |
| Arguments: var correction | 8 × 3, float64 | 9,671.5 | 444.6 | 21.75× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,771.8 | 440.0 | 22.21× faster |
| Array protocol: contains | 3 int64 elements | 1,491.9 | 66.4 | 22.47× faster |
| Arguments: std correction | 8 × 3, float64 | 10,322.8 | 451.1 | 22.88× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,740.8 | 792.0 | 23.66× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,273.9 | 427.3 | 24.04× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,383.5 | 493.5 | 25.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,672.0 | 544.5 | 25.11× faster |
| Arguments: unique options | 8 elements | 18,458.0 | 732.7 | 25.19× faster |
| isclose | 3 elements | 13,252.4 | 504.0 | 26.29× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,774.0 | 471.0 | 27.12× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,013.5 | 508.5 | 27.56× faster |
| unique | 3 elements | 7,492.0 | 263.2 | 28.47× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,093.0 | 485.0 | 29.06× faster |
| std | 3 elements | 9,203.0 | 280.5 | 32.81× faster |
| allclose | 3 elements | 14,996.1 | 348.9 | 42.98× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,313.4 | 895.3 | 47.26× faster |
| unique: axis=0, return index | 8 × 2 | 32,296.5 | 646.6 | 49.95× faster |
| unique: axis=0, return counts | 8 × 2 | 38,581.4 | 667.5 | 57.80× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,951.1 | 873.4 | 59.48× faster |
| 3D vector cross product | pre-existing rows | 14,417.0 | 125.7 | 114.69× faster |
| cross | 3 elements | 14,654.7 | 126.3 | 116.03× faster |
| Array protocol: repr | 3 int64 elements | 19,186.7 | 98.3 | 195.19× faster |
| coplanar | 4 points | 20,473.9 | 69.6 | 294.17× faster |
| coplanar | 1,024 points | 1,160,888.5 | 1,697.6 | 683.84× faster |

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

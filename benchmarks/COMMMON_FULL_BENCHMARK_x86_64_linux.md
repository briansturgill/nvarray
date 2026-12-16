# nvarray common-path full benchmark (x86_64, linux)

**2026-12-16 00:03 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1885/1997**
Median nvarray vs NumPy: **2.46× faster** · Average nvarray vs NumPy: **4.36× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 784.8 | 2,880.0 | 3.67× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 771.5 | 2,501.7 | 3.24× slower |
| ceil **NumPy wins** | 1,024 elements | 595.8 | 1,918.0 | 3.22× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 782.9 | 2,512.4 | 3.21× slower |
| floor **NumPy wins** | 1,024 elements | 617.1 | 1,916.3 | 3.11× slower |
| trunc **NumPy wins** | 1,024 elements | 694.1 | 1,947.4 | 2.81× slower |
| rint **NumPy wins** | 1,024 elements | 642.1 | 1,709.2 | 2.66× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,408.9 | 3,069.6 | 2.18× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,410.8 | 3,050.3 | 2.16× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,364.2 | 2,946.7 | 2.16× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,220.0 | 8,489.0 | 2.01× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,597.4 | 3,189.2 | 2.00× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,210.0 | 12,292.9 | 1.98× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,365.0 | 8,501.5 | 1.95× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,901.5 | 8,505.5 | 1.74× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,069.5 | 8,531.5 | 1.68× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,226.0 | 6,903.5 | 1.63× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.5 | 6,787.0 | 1.62× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 837.8 | 1,352.2 | 1.61× slower |
| right shift **NumPy wins** | 1,024 elements | 725.9 | 1,166.1 | 1.61× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,797.3 | 12,423.1 | 1.59× slower |
| log2 **NumPy wins** | 1,024 elements | 8,699.3 | 13,529.2 | 1.56× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 774.4 | 1,126.0 | 1.45× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,878.8 | 5,613.2 | 1.45× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,016.0 | 2,917.0 | 1.45× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 827.3 | 1,175.2 | 1.42× slower |
| not equal **NumPy wins** | 1,024 elements | 536.6 | 752.4 | 1.40× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,890.5 | 6,822.5 | 1.40× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 835.0 | 1,159.0 | 1.39× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,940.0 | 6,764.0 | 1.37× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,654.0 | 2,252.0 | 1.36× slower |
| equal **NumPy wins** | 1,024 elements | 556.0 | 750.1 | 1.35× slower |
| fmin.different **NumPy wins** | 1,024 elements | 691.1 | 927.5 | 1.34× slower |
| round **NumPy wins** | 1,024 elements | 1,239.0 | 1,646.0 | 1.33× slower |
| fmin **NumPy wins** | 1,024 elements | 737.7 | 979.0 | 1.33× slower |
| fmax **NumPy wins** | 1,024 elements | 745.9 | 979.1 | 1.31× slower |
| isnan **NumPy wins** | 1,024 elements | 578.4 | 756.1 | 1.31× slower |
| around **NumPy wins** | 1,024 elements | 1,342.1 | 1,711.1 | 1.27× slower |
| argmax **NumPy wins** | 1,024 elements | 1,110.6 | 1,409.9 | 1.27× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 619.5 | 782.6 | 1.26× slower |
| less **NumPy wins** | 1,024 elements | 554.0 | 694.7 | 1.25× slower |
| greater **NumPy wins** | 1,024 elements | 565.2 | 697.9 | 1.23× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,114.5 | 7,537.5 | 1.23× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,103.0 | 7,506.0 | 1.23× slower |
| logical or **NumPy wins** | 1,024 elements | 1,597.9 | 1,935.5 | 1.21× slower |
| vecdot **NumPy wins** | 1,024 elements | 775.3 | 937.5 | 1.21× slower |
| less equal **NumPy wins** | 1,024 elements | 551.4 | 663.3 | 1.20× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,621.5 | 4,322.4 | 1.19× slower |
| isfinite **NumPy wins** | 1,024 elements | 597.9 | 712.8 | 1.19× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 830.1 | 989.3 | 1.19× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,707.5 | 16,332.6 | 1.19× slower |
| greater equal **NumPy wins** | 1,024 elements | 560.0 | 665.2 | 1.19× slower |
| left shift **NumPy wins** | 1,024 elements | 675.2 | 800.1 | 1.18× slower |
| minimum **NumPy wins** | 1,024 elements | 714.7 | 843.4 | 1.18× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,201.5 | 1,416.0 | 1.18× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,679.2 | 4,293.6 | 1.17× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 832.8 | 965.3 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,425.5 | 21,313.5 | 1.16× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,504.5 | 1,739.1 | 1.16× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,916.5 | 17,124.7 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,717.5 | 19,177.0 | 1.15× slower |
| divide **NumPy wins** | 1,024 elements | 943.1 | 1,080.9 | 1.15× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,484.2 | 2,837.2 | 1.14× slower |
| unique **NumPy wins** | 1,024 elements | 9,922.8 | 11,324.9 | 1.14× slower |
| true divide **NumPy wins** | 1,024 elements | 947.4 | 1,075.4 | 1.14× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 824.4 | 935.1 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,944.5 | 19,158.5 | 1.13× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,720.8 | 1,944.8 | 1.13× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,246.7 | 1,403.2 | 1.13× slower |
| Arguments: ascontiguousarray dtype **NumPy wins** | 512 × 3, float64 | 1,406.8 | 1,581.0 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,955.5 | 18,828.5 | 1.11× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,429.6 | 7,108.5 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,040.5 | 18,839.5 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,150.5 | 21,171.5 | 1.11× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 10,365.2 | 11,418.9 | 1.10× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,802.3 | 69,111.7 | 1.10× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,096.4 | 2,296.9 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,521.0 | 21,304.0 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,437.0 | 28,827.5 | 1.09× slower |
| logical and **NumPy wins** | 1,024 elements | 1,591.0 | 1,729.0 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,688.5 | 21,366.0 | 1.09× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 611.7 | 663.2 | 1.08× slower |
| isinf **NumPy wins** | 1,024 elements | 598.2 | 644.9 | 1.08× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,086.9 | 69,060.2 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,478.0 | 28,508.0 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,850.0 | 19,185.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,861.0 | 19,182.0 | 1.07× slower |
| sign **NumPy wins** | 1,024 elements | 1,189.1 | 1,271.8 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.7 | 88.4 | 1.07× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,727.1 | 2,911.5 | 1.07× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 10,349.7 | 11,023.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 82.6 | 87.8 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 83.0 | 88.1 | 1.06× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,635.5 | 29,160.0 | 1.06× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,209.5 | 12,874.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.5 | 87.3 | 1.05× slower |
| maximum **NumPy wins** | 1,024 elements | 692.5 | 718.6 | 1.04× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,792.5 | 28,792.5 | 1.04× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 763.8 | 790.6 | 1.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,225.5 | 18,812.5 | 1.03× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 638.3 | 657.9 | 1.03× slower |
| sin out **NumPy wins** | 512 elements | 4,006.2 | 4,127.2 | 1.03× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,300.0 | 18,728.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.3 | 48.4 | 1.02× slower |
| logical not **NumPy wins** | 1,024 elements | 1,075.5 | 1,096.3 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 652.9 | 663.2 | 1.02× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 618.6 | 627.9 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 654.6 | 663.5 | 1.01× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 620.7 | 627.3 | 1.01× slower |
| 2D axis 1 take **NumPy wins** | 8 × 12 source, bool, transposed-strided | 1,425.0 | 1,434.0 | 1.01× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 656.8 | 658.2 | 1.00× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,962.5 | 68,980.0 | 1.00× slower |
| integer less equal | 1,024 elements, int64 | 662.7 | 662.3 | 1.00× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,923.6 | 8,916.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 48.4 | 48.1 | 1.01× faster |
| integer greater equal | 1,024 elements, int64 | 666.2 | 661.8 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,527.8 | 26,323.0 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,204.0 | 17,013.0 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,217.9 | 9,110.7 | 1.01× faster |
| sinh | 1,024 elements | 14,138.1 | 13,946.9 | 1.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,446.1 | 67,515.9 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,103.0 | 49,294.5 | 1.02× faster |
| power | 1,024 elements | 16,711.8 | 16,403.7 | 1.02× faster |
| Output reuse: log | 512 × 3, float64 | 8,851.5 | 8,676.3 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,261.0 | 40,436.5 | 1.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,908.5 | 4,807.0 | 1.02× faster |
| pow | 1,024 elements | 16,731.8 | 16,385.5 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,633.2 | 22,143.4 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,852.6 | 12,552.5 | 1.02× faster |
| exp | 1,024 elements | 6,991.7 | 6,827.6 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,100.0 | 24,498.9 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,887.0 | 19,398.0 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,507.5 | 49,193.5 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,787.0 | 17,301.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,832.5 | 24,149.0 | 1.03× faster |
| expm1 | 1,024 elements | 7,466.6 | 7,248.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,631.5 | 18,084.0 | 1.03× faster |
| log10 | 1,024 elements | 9,537.2 | 9,242.1 | 1.03× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,586.7 | 1,537.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,580.5 | 20,903.5 | 1.03× faster |
| Output reuse: tan | 512 × 3, float64 | 11,120.1 | 10,769.1 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,564.5 | 26,687.5 | 1.03× faster |
| arcsinh | 1,024 elements | 19,540.0 | 18,915.6 | 1.03× faster |
| integer operator.less | 1,024 elements, int64 | 681.5 | 657.7 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,968.5 | 16,325.5 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,844.5 | 1,774.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,953.0 | 21,115.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,667.0 | 16,980.5 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,780.5 | 18,022.5 | 1.04× faster |
| log | 1,024 elements | 6,105.2 | 5,857.8 | 1.04× faster |
| arctan2 | 1,024 elements | 16,664.9 | 15,968.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,243.7 | 60,598.2 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,346.0 | 24,278.5 | 1.04× faster |
| Output reuse: exp | 512 × 3, float64 | 8,672.1 | 8,300.1 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 42,264.0 | 40,437.0 | 1.05× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,683.6 | 13,067.0 | 1.05× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 896.0 | 855.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,110.0 | 17,259.5 | 1.05× faster |
| Output reuse: sinh | 512 × 3, float64 | 22,042.5 | 20,940.0 | 1.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,102.0 | 4,836.5 | 1.05× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,155.7 | 1,094.9 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,794.5 | 20,609.0 | 1.06× faster |
| tan | 1,024 elements | 8,114.0 | 7,663.9 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,222.0 | 20,029.0 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,276.5 | 26,681.5 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,658.0 | 18,542.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,322.5 | 7,843.5 | 1.06× faster |
| floor divide | 1,024 elements | 9,138.1 | 8,607.3 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,814.9 | 10,184.1 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,537.4 | 8,971.1 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,266.5 | 4,944.5 | 1.07× faster |
| integer operator.absolute | 1,024 elements, int64 | 664.1 | 622.1 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,291.5 | 4,950.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,132.5 | 17,879.0 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,467.0 | 16,322.5 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,559.9 | 65,928.8 | 1.07× faster |
| arccos | 1,024 elements | 6,325.9 | 5,908.8 | 1.07× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,172.0 | 2,962.7 | 1.07× faster |
| integer operator.greater | 1,024 elements, int64 | 704.6 | 657.1 | 1.07× faster |
| Output reuse: less equal | 512 × 3, float64 | 828.7 | 771.3 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,079.5 | 17,748.5 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 22,609.0 | 20,996.5 | 1.08× faster |
| normalize | 1,024 elements | 2,640.0 | 2,450.7 | 1.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,613.5 | 1,497.5 | 1.08× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.8 | 726.1 | 1.08× faster |
| integer operator.greater equal | 1,024 elements, int64 | 709.2 | 657.4 | 1.08× faster |
| integer operator.less equal | 1,024 elements, int64 | 712.4 | 658.3 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,035.5 | 19,438.0 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,244.0 | 1,149.5 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,687.5 | 20,033.0 | 1.08× faster |
| sin | 1,024 elements | 6,835.7 | 6,303.6 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,390.5 | 4,966.0 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,401.5 | 4,959.0 | 1.09× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 945.5 | 868.0 | 1.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,657.0 | 7,939.5 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,134.5 | 1,040.0 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,684.0 | 1,541.5 | 1.09× faster |
| integer remainder | 1,024 elements, int64 | 8,390.9 | 7,658.7 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,749.3 | 12,542.1 | 1.10× faster |
| in-place mod | 1,024 elements | 9,026.0 | 8,229.5 | 1.10× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,015.0 | 925.0 | 1.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 946.5 | 862.5 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,018.0 | 925.5 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 290.0 | 263.3 | 1.10× faster |
| arctan | 1,024 elements | 6,956.1 | 6,310.9 | 1.10× faster |
| pow | 3 elements | 411.5 | 373.3 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.6 | 127.5 | 1.10× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,431.6 | 7,642.2 | 1.10× faster |
| bincount | 1,024 elements | 1,276.8 | 1,155.8 | 1.10× faster |
| integer mod | 1,024 elements, int64 | 8,465.9 | 7,661.5 | 1.10× faster |
| power | 3 elements | 411.7 | 372.5 | 1.11× faster |
| Output reuse: arcsin | 8 × 3, float64 | 524.3 | 473.8 | 1.11× faster |
| Output reuse: cos | 512 × 3, float64 | 10,684.8 | 9,646.2 | 1.11× faster |
| divmod | 1,024 elements | 10,265.6 | 9,214.8 | 1.11× faster |
| bitwise not | 1,024 elements | 566.7 | 506.1 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 910.5 | 811.5 | 1.12× faster |
| Array method: transpose | 1,024 elements | 237.5 | 211.5 | 1.12× faster |
| Output reuse: log1p | 8 × 3, float64 | 566.9 | 504.3 | 1.12× faster |
| mod | 1,024 elements | 8,121.6 | 7,224.7 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,535.0 | 19,155.0 | 1.12× faster |
| Array method: tolist | 3 elements | 127.4 | 113.2 | 1.13× faster |
| remainder | 1,024 elements | 8,121.1 | 7,209.2 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.2 | 120.9 | 1.13× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,671.0 | 3,258.5 | 1.13× faster |
| cos | 1,024 elements | 7,629.4 | 6,761.4 | 1.13× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,465.7 | 2,181.4 | 1.13× faster |
| bitwise invert | 1,024 elements | 572.0 | 505.7 | 1.13× faster |
| mod | 3 elements | 398.4 | 352.0 | 1.13× faster |
| remainder | 3 elements | 398.3 | 351.6 | 1.13× faster |
| Array method: tobytes | 1,024 elements | 226.8 | 200.1 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 138.9 | 122.5 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.0 | 120.8 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 139.9 | 123.1 | 1.14× faster |
| integer maximum | 1,024 elements, int64 | 767.8 | 674.1 | 1.14× faster |
| Array method: transpose | 3 elements | 237.2 | 207.7 | 1.14× faster |
| linalg.norm | 1,024 elements | 1,195.4 | 1,045.9 | 1.14× faster |
| sqrt out | 512 elements | 778.2 | 676.4 | 1.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,642.5 | 4,903.0 | 1.15× faster |
| Output reuse: arctan | 8 × 3, float64 | 517.2 | 448.9 | 1.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,139.0 | 3,592.0 | 1.15× faster |
| Output reuse: signbit | 512 × 3, float64 | 610.2 | 527.1 | 1.16× faster |
| sqrt | 1,024 elements | 1,148.9 | 991.1 | 1.16× faster |
| Output reuse: sinh | 8 × 3, float64 | 744.7 | 641.4 | 1.16× faster |
| add | 1,024 elements | 648.9 | 557.4 | 1.16× faster |
| square | 1,024 elements | 653.2 | 558.5 | 1.17× faster |
| Output reuse: trunc | 8 × 3, float64 | 394.3 | 336.7 | 1.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 13,266.5 | 11,321.2 | 1.17× faster |
| subtract | 1,024 elements | 662.8 | 564.9 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,675.0 | 3,130.0 | 1.17× faster |
| invert | 1,024 elements | 594.1 | 505.6 | 1.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,635.0 | 3,092.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.9 | 152.1 | 1.18× faster |
| integer minimum | 1,024 elements, int64 | 790.1 | 670.9 | 1.18× faster |
| Output reuse: log | 8 × 3, float64 | 525.2 | 444.4 | 1.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,163.5 | 3,515.0 | 1.18× faster |
| Output reuse: expm1 | 8 × 3, float64 | 578.6 | 488.0 | 1.19× faster |
| trunc | 3 elements | 374.6 | 313.7 | 1.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,762.5 | 4,809.0 | 1.20× faster |
| integer operator.invert | 1,024 elements, int64 | 603.6 | 502.6 | 1.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,535.0 | 2,940.5 | 1.20× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,623.4 | 14,652.1 | 1.20× faster |
| Output reuse: degrees | 8 × 3, float64 | 411.1 | 341.3 | 1.20× faster |
| Output reuse: log10 | 8 × 3, float64 | 624.1 | 517.9 | 1.21× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,229.0 | 2,676.5 | 1.21× faster |
| Output reuse: log2 | 8 × 3, float64 | 556.4 | 458.9 | 1.21× faster |
| interp | 1,024 elements | 7,405.5 | 6,098.1 | 1.21× faster |
| Output reuse: exp | 8 × 3, float64 | 525.6 | 432.1 | 1.22× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,622.0 | 2,150.9 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,781.5 | 3,101.5 | 1.22× faster |
| operator.divmod | 1,024 elements | 10,246.0 | 8,392.9 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,193.5 | 1,794.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,806.5 | 3,099.0 | 1.23× faster |
| Array method: tobytes | 3 elements | 109.3 | 88.9 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,791.5 | 2,266.5 | 1.23× faster |
| Array method: astype | 1,024 elements | 795.9 | 645.5 | 1.23× faster |
| square | 3 elements | 390.2 | 316.0 | 1.23× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,207.7 | 1,784.5 | 1.24× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 513.9 | 413.8 | 1.24× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,064.0 | 855.8 | 1.24× faster |
| Output reuse: square | 8 × 3, float64 | 392.8 | 314.8 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,297.5 | 5,038.5 | 1.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 635.8 | 508.4 | 1.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,962.5 | 16,758.5 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,748.5 | 2,976.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,268.5 | 4,973.5 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,325.5 | 5,016.5 | 1.26× faster |
| floor divide | 3 elements | 399.4 | 316.2 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,797.4 | 51,279.4 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,236.0 | 6,501.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,386.5 | 5,033.5 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,720.0 | 2,924.5 | 1.27× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,276.2 | 1,785.8 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,557.0 | 9,819.4 | 1.28× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,346.7 | 1,051.7 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,702.5 | 16,163.0 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,107.1 | 45,305.0 | 1.28× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,995.5 | 1,553.0 | 1.28× faster |
| Arguments: bincount weights | 512 elements | 1,037.3 | 807.2 | 1.29× faster |
| Output reuse: square | 512 × 3, float64 | 770.3 | 598.9 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,425.0 | 6,502.0 | 1.30× faster |
| count nonzero | 1,024 elements | 788.5 | 608.4 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,642.0 | 9,736.2 | 1.30× faster |
| Output reuse: isinf | 512 × 3, float64 | 665.5 | 510.1 | 1.30× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,029.0 | 787.5 | 1.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,875.0 | 2,199.5 | 1.31× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,268.8 | 970.2 | 1.31× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,024.8 | 2,302.0 | 1.31× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,060.5 | 807.0 | 1.31× faster |
| Array method: ravel | 3 elements | 139.6 | 106.1 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.0 | 118.3 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,717.2 | 9,618.7 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,789.5 | 16,463.0 | 1.32× faster |
| Array method: ravel | 1,024 elements | 138.6 | 104.4 | 1.33× faster |
| integer divide | 1,024 elements, int64 | 2,388.2 | 1,794.6 | 1.33× faster |
| integer true divide | 1,024 elements, int64 | 2,387.8 | 1,792.2 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 968.0 | 725.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,858.5 | 6,631.0 | 1.34× faster |
| Array method: reshape | 1,024 elements | 209.9 | 156.8 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.1 | 117.5 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,981.5 | 2,955.0 | 1.35× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,024.5 | 759.5 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,713.0 | 16,016.5 | 1.36× faster |
| Output reuse: isfinite | 512 × 3, float64 | 692.3 | 508.2 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,255.0 | 6,050.5 | 1.36× faster |
| squeeze | 1 × 3 | 278.7 | 204.2 | 1.36× faster |
| hypot | 1,024 elements | 9,175.0 | 6,722.4 | 1.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,880.0 | 2,841.5 | 1.37× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,421.8 | 1,040.1 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,160.0 | 6,684.0 | 1.37× faster |
| integer multiply | 1,024 elements, int64 | 727.6 | 530.4 | 1.37× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,417.1 | 1,025.9 | 1.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 380.2 | 275.1 | 1.38× faster |
| signbit | 1,024 elements | 593.5 | 429.0 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,486.7 | 1,072.4 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 8,300.2 | 5,969.1 | 1.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,479.6 | 1,780.2 | 1.39× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,186.1 | 848.5 | 1.40× faster |
| Output reuse: negative | 512 × 3, float64 | 775.4 | 554.6 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,361.5 | 3,825.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,495.5 | 1,066.5 | 1.40× faster |
| zeros | 3 elements | 182.8 | 130.3 | 1.40× faster |
| operator.floordiv | 1,024 elements | 8,314.8 | 5,926.0 | 1.40× faster |
| Arguments: astype dtype | 8 × 3, float64 | 377.8 | 269.2 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,687.0 | 6,188.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,903.0 | 2,779.0 | 1.40× faster |
| random.randint | 1,024 elements | 11,816.5 | 8,412.9 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,611.0 | 1,145.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,061.0 | 14,932.5 | 1.41× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,489.6 | 1,053.8 | 1.41× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 532.7 | 376.5 | 1.41× faster |
| random.seed | seed value | 1,379.9 | 973.7 | 1.42× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,203.5 | 849.2 | 1.42× faster |
| fromiter | 1,024 elements | 19,775.1 | 13,942.4 | 1.42× faster |
| Array method: prod | 1,024 elements | 1,709.8 | 1,203.9 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,587.0 | 2,524.5 | 1.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,832.0 | 4,795.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,457.0 | 3,122.5 | 1.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,411.5 | 12,197.5 | 1.43× faster |
| concatenate | 1,024 elements | 1,053.3 | 736.4 | 1.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,197.5 | 2,928.5 | 1.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,614.5 | 2,520.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,890.0 | 4,799.5 | 1.44× faster |
| frombuffer.writable | 3 elements | 235.1 | 163.4 | 1.44× faster |
| frombuffer.writable | 1,024 elements | 236.3 | 163.8 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 10,327.7 | 7,152.2 | 1.44× faster |
| Array method: min | 1,024 elements | 730.3 | 504.7 | 1.45× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,352.0 | 931.0 | 1.45× faster |
| atleast 1d | 3 elements | 243.7 | 167.7 | 1.45× faster |
| Array method: max | 1,024 elements | 724.9 | 497.9 | 1.46× faster |
| Output reuse: floor divide | 8 × 3, float64 | 850.0 | 583.3 | 1.46× faster |
| atleast 1d | 1,024 elements | 243.2 | 166.7 | 1.46× faster |
| Arguments: take clip | 8 × 3, float64 | 988.0 | 676.8 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,906.0 | 1,989.0 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,093.0 | 11,687.5 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,674.0 | 2,511.5 | 1.46× faster |
| float64 | scalar 1,024 | 132.2 | 90.2 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,589.5 | 1,084.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,582.5 | 3,123.0 | 1.47× faster |
| float64 | scalar 3 | 132.3 | 90.1 | 1.47× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,259.0 | 856.5 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,376.5 | 936.0 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,840.5 | 14,144.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,756.5 | 2,543.0 | 1.48× faster |
| Output reuse: add | 512 × 3, float64 | 1,040.4 | 704.1 | 1.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,047.5 | 11,515.0 | 1.48× faster |
| take | 1,024 elements | 2,311.0 | 1,558.9 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,701.5 | 2,492.0 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,252.4 | 2,188.4 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,447.0 | 973.5 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,108.9 | 745.8 | 1.49× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,608.5 | 1,080.5 | 1.49× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,291.0 | 14,287.5 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,815.0 | 3,229.5 | 1.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,629.7 | 17,160.5 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,135.0 | 2,098.5 | 1.49× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,311.5 | 875.0 | 1.50× faster |
| argmin | 1,024 elements | 1,117.9 | 745.7 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,401.0 | 934.0 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,029.5 | 14,667.5 | 1.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,281.5 | 17,494.3 | 1.50× faster |
| Arguments: take wrap | 8 × 3, float64 | 995.2 | 662.1 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,452.0 | 966.0 | 1.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,580.6 | 2,362.7 | 1.52× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.0 | 932.5 | 1.52× faster |
| Output reuse: power | 8 × 3, float64 | 1,061.8 | 700.2 | 1.52× faster |
| iterable | 1,024 elements | 128.5 | 84.7 | 1.52× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,255.5 | 826.0 | 1.52× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,325.0 | 871.5 | 1.52× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,668.0 | 1,093.0 | 1.53× faster |
| Output reuse: remainder | 8 × 3, float64 | 825.2 | 540.2 | 1.53× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,438.0 | 941.0 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,273.0 | 11,954.5 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,977.0 | 1,946.5 | 1.53× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,674.5 | 1,093.5 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,876.0 | 2,531.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,727.5 | 3,080.5 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,899.5 | 3,186.0 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,177.0 | 2,065.5 | 1.54× faster |
| iterable | 3 elements | 129.9 | 84.3 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,839.0 | 2,483.5 | 1.55× faster |
| Output reuse: tan | 8 × 3, float64 | 546.6 | 353.0 | 1.55× faster |
| frombuffer | 1,024 elements | 250.7 | 161.7 | 1.55× faster |
| frombuffer | 3 elements | 252.3 | 162.6 | 1.55× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,363.9 | 16,978.7 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,440.0 | 927.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,857.5 | 3,127.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,503.5 | 964.0 | 1.56× faster |
| multiply | 1,024 elements | 807.9 | 515.5 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 774.2 | 493.8 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,392.3 | 3,437.8 | 1.57× faster |
| array equal | 1,024 elements | 1,582.8 | 1,007.9 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,498.5 | 951.0 | 1.58× faster |
| absolute | 1,024 elements | 595.3 | 377.6 | 1.58× faster |
| Array method: reshape | 3 elements | 220.7 | 139.8 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,439.0 | 2,811.5 | 1.58× faster |
| integer add | 1,024 elements, int64 | 665.1 | 421.1 | 1.58× faster |
| abs | 1,024 elements | 597.0 | 377.8 | 1.58× faster |
| flip | 3 elements | 409.5 | 258.5 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.8 | 246.0 | 1.58× faster |
| flip | 1,024 elements | 409.8 | 258.6 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,504.5 | 947.0 | 1.59× faster |
| Output reuse: invert | 512 × 3, int64 | 709.2 | 446.2 | 1.59× faster |
| integer subtract | 1,024 elements, int64 | 666.9 | 419.4 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,446.0 | 12,219.0 | 1.59× faster |
| clip | 1,024 elements | 2,364.1 | 1,485.3 | 1.59× faster |
| hypot | 3 elements | 506.3 | 318.0 | 1.59× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,490.5 | 936.0 | 1.59× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,034.5 | 649.0 | 1.59× faster |
| concatenate | 3 elements | 598.3 | 374.5 | 1.60× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,522.0 | 952.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,400.5 | 12,108.0 | 1.60× faster |
| Arguments: transpose axes | 8 × 3, float64 | 484.8 | 302.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,045.5 | 11,857.5 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,628.0 | 11,580.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,528.0 | 2,810.0 | 1.61× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 874.5 | 542.3 | 1.61× faster |
| diagonal | 1 × 3 | 613.1 | 380.0 | 1.61× faster |
| Arguments: take clip | 512 × 3, float64 | 2,433.2 | 1,507.1 | 1.61× faster |
| Output reuse: sin | 8 × 3, float64 | 552.8 | 341.8 | 1.62× faster |
| Output reuse: logical not | 8 × 3, float64 | 409.6 | 253.1 | 1.62× faster |
| Arguments: transpose axes | 512 × 3, float64 | 485.6 | 298.8 | 1.63× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,187.0 | 728.0 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,054.5 | 15,360.5 | 1.63× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,167.1 | 1,328.6 | 1.63× faster |
| in-place right shift | 1,024 elements | 1,310.0 | 803.0 | 1.63× faster |
| indices | 32 × 32 | 3,214.4 | 1,967.7 | 1.63× faster |
| in-place power | 1,024 elements | 775.5 | 474.0 | 1.64× faster |
| diagonal | 32 × 32 | 618.3 | 377.9 | 1.64× faster |
| integer operator.multiply | 1,024 elements, int64 | 855.4 | 522.6 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,522.5 | 930.0 | 1.64× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,575.5 | 962.0 | 1.64× faster |
| interp.periodic | 1,024 elements | 38,174.6 | 23,286.4 | 1.64× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,133.5 | 691.3 | 1.64× faster |
| Arguments: fromiter count | 8 Python integers | 712.7 | 433.4 | 1.64× faster |
| Output reuse: cos | 8 × 3, float64 | 527.1 | 317.7 | 1.66× faster |
| empty | 3 elements | 167.6 | 101.0 | 1.66× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,229.0 | 740.5 | 1.66× faster |
| ndim | 3 elements | 179.6 | 108.1 | 1.66× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,657.5 | 5,202.5 | 1.66× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 429.0 | 257.0 | 1.67× faster |
| Output reuse: arccos | 8 × 3, float64 | 529.5 | 317.1 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,243.5 | 743.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,329.0 | 1,987.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,216.5 | 12,639.5 | 1.68× faster |
| ndim | 1,024 elements | 179.4 | 106.8 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,613.0 | 14,651.0 | 1.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,475.2 | 877.3 | 1.68× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 720.0 | 1.68× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,232.5 | 731.0 | 1.69× faster |
| fromiter | 3 elements | 536.4 | 317.1 | 1.69× faster |
| array equiv | 1,024 elements | 1,886.4 | 1,113.4 | 1.69× faster |
| var | 1,024 elements | 10,338.7 | 6,097.5 | 1.70× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,695.4 | 2,179.3 | 1.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,837.0 | 15,234.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,247.5 | 735.5 | 1.70× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 415.0 | 244.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,730.0 | 12,146.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,846.5 | 5,183.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,233.5 | 722.0 | 1.71× faster |
| in-place floor divide | 1,024 elements | 1,998.5 | 1,167.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,172.5 | 4,769.5 | 1.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,440.0 | 14,829.5 | 1.72× faster |
| log1p | 1,024 elements | 16,369.5 | 9,516.6 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,222.0 | 710.0 | 1.72× faster |
| bitwise and | 1,024 elements | 637.7 | 370.5 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,807.7 | 1,631.1 | 1.72× faster |
| copysign | 3 elements | 398.6 | 231.3 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,436.5 | 1,992.5 | 1.72× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,263.0 | 731.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,085.5 | 4,679.0 | 1.73× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,336.0 | 773.0 | 1.73× faster |
| Arguments: tobytes order | 512 × 3, float64 | 915.5 | 529.6 | 1.73× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.5 | 711.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,148.5 | 663.0 | 1.73× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 424.5 | 245.0 | 1.73× faster |
| array | 3 elements | 319.6 | 184.2 | 1.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,271.0 | 732.5 | 1.74× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,255.5 | 722.5 | 1.74× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,428.0 | 821.5 | 1.74× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,254.5 | 721.0 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,150.0 | 659.9 | 1.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,057.0 | 5,197.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,975.0 | 2,852.0 | 1.74× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,038.5 | 594.5 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,239.5 | 709.0 | 1.75× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,038.2 | 593.4 | 1.75× faster |
| nvarray | 3 elements | 182.0 | 104.0 | 1.75× faster |
| integer negative | 1,024 elements, int64 | 567.3 | 324.1 | 1.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,580.5 | 13,459.0 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,263.0 | 12,693.5 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,085.5 | 4,609.5 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,297.0 | 738.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,481.0 | 2,541.5 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.0 | 634.5 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,533.0 | 2,569.5 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,602.5 | 2,040.5 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.0 | 779.5 | 1.77× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,427.9 | 808.1 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,284.5 | 726.5 | 1.77× faster |
| size | 1,024 elements | 218.8 | 123.6 | 1.77× faster |
| add | 3 elements | 370.7 | 209.3 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,275.5 | 720.0 | 1.77× faster |
| subtract | 3 elements | 369.8 | 208.7 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,422.0 | 2,495.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,540.5 | 3,689.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,758.0 | 2,118.0 | 1.77× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,306.5 | 736.0 | 1.78× faster |
| size | 3 elements | 221.0 | 124.4 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,475.0 | 2,518.0 | 1.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,842.5 | 2,160.0 | 1.78× faster |
| empty like | 3 elements | 280.8 | 157.8 | 1.78× faster |
| multiply | 3 elements | 370.8 | 208.3 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,852.0 | 2,159.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,321.5 | 740.5 | 1.78× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,872.6 | 1,049.0 | 1.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,071.5 | 600.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,603.5 | 12,092.5 | 1.79× faster |
| fabs | 3 elements | 360.8 | 201.6 | 1.79× faster |
| bitwise xor | 1,024 elements | 667.4 | 372.8 | 1.79× faster |
| zeros | 1,024 elements | 352.1 | 196.6 | 1.79× faster |
| where(condition): 1d | 8 elements | 395.7 | 220.9 | 1.79× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 430.0 | 239.5 | 1.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,178.5 | 12,907.5 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,262.0 | 1,816.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.5 | 2,528.5 | 1.80× faster |
| Output reuse: stack | 512 × 3, float64 | 7,371.5 | 4,096.7 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 437.5 | 242.5 | 1.80× faster |
| fmax | 3 elements | 428.3 | 237.4 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,323.5 | 4,613.5 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 461.7 | 255.9 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,335.0 | 739.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,755.5 | 2,632.0 | 1.81× faster |
| var | 3 elements | 8,612.1 | 4,758.6 | 1.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,004.0 | 13,260.0 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.0 | 723.5 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,027.5 | 10,491.5 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,984.5 | 9,912.0 | 1.81× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,379.0 | 759.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,650.0 | 2,561.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,920.5 | 10,420.5 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 441.6 | 242.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,462.0 | 3,548.5 | 1.82× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,387.0 | 761.5 | 1.82× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,337.0 | 734.0 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,846.5 | 1,013.5 | 1.82× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,415.2 | 774.7 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,088.5 | 2,783.0 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,102.1 | 602.5 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,075.0 | 587.5 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,421.0 | 12,782.0 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,004.0 | 2,185.0 | 1.83× faster |
| bitwise or | 1,024 elements | 667.1 | 363.6 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,559.0 | 2,483.0 | 1.84× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,227.5 | 668.5 | 1.84× faster |
| atleast 2d | 1,024 elements | 467.7 | 254.7 | 1.84× faster |
| arcsinh | 3 elements | 984.9 | 536.2 | 1.84× faster |
| bincount | 3 elements | 352.0 | 191.6 | 1.84× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,354.5 | 736.0 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 465.1 | 252.5 | 1.84× faster |
| sinh | 3 elements | 397.7 | 215.4 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,243.0 | 673.0 | 1.85× faster |
| atleast 2d | 3 elements | 468.6 | 253.7 | 1.85× faster |
| where | 1,024 elements | 1,690.5 | 915.1 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,139.5 | 2,239.5 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,247.5 | 1,214.5 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,089.5 | 9,761.0 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.5 | 590.0 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,943.0 | 2,121.5 | 1.86× faster |
| fmin | 3 elements | 442.8 | 238.2 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,603.5 | 2,474.1 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,118.5 | 2,212.5 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,496.5 | 803.5 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,383.0 | 2,350.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,781.5 | 3,097.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,322.5 | 1,779.0 | 1.87× faster |
| squeeze | 1 × 16 × 64 | 285.6 | 152.8 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,860.0 | 2,065.0 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 412.8 | 220.8 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,979.0 | 2,127.0 | 1.87× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,272.7 | 1,746.4 | 1.87× faster |
| Array method: copy | 3 elements | 243.2 | 129.7 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,347.5 | 718.5 | 1.88× faster |
| Arguments: bincount weights | 8 elements | 517.9 | 275.8 | 1.88× faster |
| integer operator.subtract | 1,024 elements, int64 | 760.2 | 404.7 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,090.0 | 579.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,810.0 | 2,554.5 | 1.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,124.0 | 2,189.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,885.0 | 1,000.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,710.0 | 2,498.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,614.5 | 2,447.5 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,724.0 | 1,443.5 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.0 | 573.0 | 1.89× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 449.5 | 238.0 | 1.89× faster |
| empty | 1,024 elements | 218.9 | 115.8 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,201.0 | 1,692.5 | 1.89× faster |
| nvarray | 1,024 elements | 328.0 | 173.4 | 1.89× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,012.1 | 534.8 | 1.89× faster |
| sin out | 8 elements | 430.1 | 227.0 | 1.89× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,147.5 | 605.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,795.0 | 2,527.0 | 1.90× faster |
| negative | 1,024 elements | 566.8 | 298.7 | 1.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,488.0 | 3,416.0 | 1.90× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,165.0 | 2,713.6 | 1.90× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,231.0 | 1,172.0 | 1.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,188.5 | 2,200.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,321.0 | 693.5 | 1.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,564.0 | 2,918.5 | 1.91× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.0 | 573.0 | 1.91× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,608.5 | 2,940.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,388.5 | 2,300.0 | 1.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.5 | 585.0 | 1.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,329.5 | 695.5 | 1.91× faster |
| Array method: all | 1,024 elements | 1,311.8 | 686.0 | 1.91× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,672.0 | 2,441.8 | 1.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,491.0 | 3,390.0 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,843.0 | 2,005.5 | 1.92× faster |
| logical xor | 3 elements | 371.8 | 194.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,563.0 | 2,380.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,844.0 | 3,042.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,534.0 | 2,354.0 | 1.93× faster |
| integer operator.negative | 1,024 elements, int64 | 611.4 | 316.9 | 1.93× faster |
| Array method: flatten | 3 elements | 247.6 | 128.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,142.0 | 2,139.0 | 1.94× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.0 | 582.5 | 1.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,366.0 | 703.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,556.0 | 1,828.0 | 1.95× faster |
| rint | 3 elements | 361.2 | 185.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,198.5 | 1,636.0 | 1.96× faster |
| column stack | 1,024 elements | 2,661.6 | 1,360.2 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,204.0 | 2,659.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,089.5 | 2,599.0 | 1.96× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,338.5 | 682.5 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,835.5 | 2,975.0 | 1.96× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.5 | 561.5 | 1.96× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,367.5 | 696.0 | 1.96× faster |
| Output reuse: ceil | 8 × 3, float64 | 396.9 | 201.8 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,483.5 | 754.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,226.0 | 1,637.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,978.0 | 1,510.5 | 1.97× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.5 | 554.5 | 1.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.0 | 2,111.0 | 1.97× faster |
| logical or | 3 elements | 374.7 | 189.6 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,783.5 | 11,020.5 | 1.98× faster |
| Output reuse: floor | 8 × 3, float64 | 397.7 | 200.8 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,380.5 | 697.0 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,328.5 | 1,679.0 | 1.98× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,146.4 | 13,688.9 | 1.98× faster |
| Output reuse: sqrt | 8 × 3, float64 | 378.9 | 191.0 | 1.98× faster |
| Output reuse: rint | 8 × 3, float64 | 404.6 | 203.9 | 1.98× faster |
| arange | 1,024 elements | 677.3 | 341.0 | 1.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,314.0 | 661.5 | 1.99× faster |
| operator.xor | 1,024 elements | 709.8 | 356.7 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,318.5 | 2,671.0 | 1.99× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,362.0 | 683.5 | 1.99× faster |
| Output reuse: divide | 8 × 3, float64 | 653.5 | 326.8 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,684.0 | 10,343.0 | 2.00× faster |
| 3D vector addition | pre-existing rows | 403.0 | 201.5 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,059.5 | 529.5 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,160.0 | 579.5 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,703.5 | 2,349.5 | 2.00× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,068.1 | 533.4 | 2.00× faster |
| true divide | 3 elements | 358.5 | 178.9 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,964.0 | 1,478.5 | 2.00× faster |
| log2 | 3 elements | 376.1 | 187.6 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,318.5 | 657.0 | 2.01× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,065.0 | 530.5 | 2.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,079.5 | 537.0 | 2.01× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 733.4 | 364.8 | 2.01× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,009.5 | 2,491.0 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,591.0 | 2.01× faster |
| divide | 3 elements | 357.6 | 177.6 | 2.01× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,103.5 | 548.0 | 2.01× faster |
| arcsin | 3 elements | 375.8 | 186.1 | 2.02× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,003.5 | 2,475.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,985.5 | 2,957.5 | 2.02× faster |
| degrees | 3 elements | 331.5 | 163.6 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 770.0 | 379.7 | 2.03× faster |
| log10 | 3 elements | 389.4 | 192.0 | 2.03× faster |
| rad2deg | 3 elements | 331.0 | 163.1 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,333.5 | 2,627.5 | 2.03× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.5 | 550.0 | 2.03× faster |
| log | 3 elements | 374.2 | 184.2 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,247.0 | 613.5 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,171.0 | 576.0 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,786.5 | 878.5 | 2.03× faster |
| cumprod | 1,024 elements | 5,176.4 | 2,543.7 | 2.03× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.5 | 544.0 | 2.04× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,051.0 | 515.5 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,306.5 | 639.0 | 2.04× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,372.0 | 670.0 | 2.05× faster |
| fmin.different | 3 elements | 401.9 | 196.1 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 658.4 | 321.0 | 2.05× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,031.4 | 1,965.2 | 2.05× faster |
| arctan2 | 3 elements | 405.8 | 197.7 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,428.5 | 1,670.0 | 2.05× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.5 | 548.0 | 2.05× faster |
| deg2rad | 3 elements | 331.2 | 161.1 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 730.7 | 355.3 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,619.5 | 10,992.5 | 2.06× faster |
| radians | 3 elements | 331.2 | 160.9 | 2.06× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 756.0 | 367.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 1,456.0 | 2.06× faster |
| integer remainder | 3 elements, int64 | 389.1 | 188.5 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 17,128.5 | 8,295.5 | 2.06× faster |
| 3D vector subtraction | pre-existing rows | 416.3 | 201.5 | 2.07× faster |
| exp | 3 elements | 427.4 | 206.8 | 2.07× faster |
| integer mod | 3 elements, int64 | 388.8 | 188.1 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,764.0 | 2,302.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,641.0 | 3,691.0 | 2.07× faster |
| 2D vector subtraction | pre-existing rows | 415.4 | 200.4 | 2.07× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 534.5 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,204.5 | 581.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,848.0 | 1,856.0 | 2.07× faster |
| 2D vector addition | pre-existing rows | 418.6 | 201.6 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,546.5 | 2,186.0 | 2.08× faster |
| diff | 1,024 elements | 2,252.7 | 1,082.9 | 2.08× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,126.0 | 541.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,702.5 | 817.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,831.0 | 2,794.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,589.5 | 1,718.5 | 2.09× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.5 | 521.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,517.0 | 1,683.0 | 2.09× faster |
| 3D vector component-wise multiplication | pre-existing rows | 419.3 | 200.4 | 2.09× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 767.5 | 366.8 | 2.09× faster |
| 2D vector component-wise multiplication | pre-existing rows | 418.5 | 199.8 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,544.5 | 2,169.5 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,781.0 | 2,277.5 | 2.10× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,049.5 | 1,452.5 | 2.10× faster |
| where(condition): 2d | 8 × 2 | 680.8 | 324.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,387.5 | 2,087.5 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,332.5 | 2,536.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,882.0 | 2,797.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 413.0 | 196.3 | 2.10× faster |
| integer operator.add | 3 elements, int64 | 415.4 | 197.4 | 2.10× faster |
| isneginf | 1,024 elements | 1,735.8 | 824.3 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,836.5 | 10,359.5 | 2.11× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,377.6 | 1,127.6 | 2.11× faster |
| arange | 3 elements | 355.3 | 168.5 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,126.0 | 533.0 | 2.11× faster |
| Output reuse: subtract | 8 × 3, float64 | 668.5 | 316.3 | 2.11× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 770.3 | 364.1 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,460.0 | 2,580.0 | 2.12× faster |
| not equal | 3 elements | 377.7 | 178.4 | 2.12× faster |
| Output reuse: multiply | 8 × 3, float64 | 667.6 | 315.1 | 2.12× faster |
| expm1 | 3 elements | 402.2 | 189.8 | 2.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,584.0 | 3,576.5 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,373.0 | 647.0 | 2.12× faster |
| less equal | 3 elements | 378.8 | 178.3 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,249.0 | 586.0 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,189.5 | 557.5 | 2.13× faster |
| operator.divmod | 3 elements | 1,012.5 | 474.4 | 2.13× faster |
| integer divmod | 3 elements, int64 | 946.5 | 443.4 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 16,839.5 | 7,872.0 | 2.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,352.0 | 632.0 | 2.14× faster |
| greater | 3 elements | 380.7 | 177.9 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,589.5 | 1,677.0 | 2.14× faster |
| Array method: copy | 1,024 elements | 404.3 | 188.6 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,065.5 | 1,430.0 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,326.5 | 618.5 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 385.5 | 179.7 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 822.5 | 382.5 | 2.15× faster |
| Array method: flatten | 1,024 elements | 424.5 | 197.4 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,244.5 | 1,507.5 | 2.15× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,252.1 | 12,184.5 | 2.15× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,321.0 | 613.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,047.0 | 2,342.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,525.0 | 2,099.5 | 2.16× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.5 | 588.0 | 2.16× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,496.3 | 5,791.6 | 2.16× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,134.7 | 1,452.2 | 2.16× faster |
| Output reuse: maximum | 8 × 3, float64 | 678.2 | 314.0 | 2.16× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.5 | 562.5 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,836.0 | 2,234.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,425.0 | 2,041.0 | 2.17× faster |
| arctan | 3 elements | 406.3 | 187.4 | 2.17× faster |
| Output reuse: signbit | 8 × 3, float64 | 381.5 | 175.8 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 776.0 | 357.5 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,616.5 | 2,125.5 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,105.5 | 508.5 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,576.5 | 2,104.0 | 2.18× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,337.0 | 2,450.8 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,763.5 | 8,157.0 | 2.18× faster |
| Output reuse: minimum | 8 × 3, float64 | 681.1 | 312.7 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,303.0 | 1,515.0 | 2.18× faster |
| Arguments: interp period | 512 elements | 16,382.5 | 7,513.6 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,797.0 | 1,741.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,659.5 | 1,675.5 | 2.18× faster |
| squared distance | 1,024 elements | 1,658.8 | 759.4 | 2.18× faster |
| prod | 1,024 elements | 2,521.5 | 1,153.1 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,157.5 | 2,355.0 | 2.19× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,033.0 | 927.5 | 2.19× faster |
| Output reuse: isinf | 8 × 3, float64 | 397.0 | 181.1 | 2.19× faster |
| signbit | 3 elements | 385.3 | 175.7 | 2.19× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.0 | 571.5 | 2.19× faster |
| sqrt out | 8 elements | 376.6 | 171.5 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.5 | 508.5 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,719.0 | 2,145.0 | 2.20× faster |
| Output reuse: isfinite | 8 × 3, float64 | 403.3 | 183.3 | 2.20× faster |
| Array method: astype | 3 elements | 316.0 | 143.6 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,229.5 | 1,467.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,237.5 | 2,378.0 | 2.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,523.5 | 2,052.5 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,662.5 | 1,207.0 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,253.0 | 567.0 | 2.21× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,709.3 | 5,294.3 | 2.21× faster |
| isfinite | 3 elements | 396.9 | 179.3 | 2.21× faster |
| searchsorted | 1,024 elements | 13,599.0 | 6,142.7 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.0 | 180.6 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 843.5 | 380.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,308.5 | 1,491.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 793.5 | 357.5 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 805.0 | 362.5 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,713.5 | 1,220.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,022.0 | 7,652.5 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,361.5 | 10,950.0 | 2.22× faster |
| isnan | 3 elements | 378.4 | 170.0 | 2.23× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,084.0 | 1,383.5 | 2.23× faster |
| copy | 3 elements | 444.8 | 199.4 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,286.5 | 1,470.5 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,231.5 | 551.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,787.0 | 11,536.5 | 2.24× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,258.0 | 562.5 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,822.5 | 1,706.5 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,109.5 | 8,080.5 | 2.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,936.4 | 2,202.5 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,871.5 | 2,173.0 | 2.24× faster |
| integer pow | 3 elements, int64 | 366.0 | 163.2 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,876.0 | 2,173.5 | 2.24× faster |
| right shift | 3 elements | 365.2 | 162.7 | 2.24× faster |
| bitwise xor | 3 elements | 365.5 | 162.7 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,331.0 | 592.0 | 2.25× faster |
| linspace: dtype=int64 | 512 samples | 7,083.9 | 3,145.4 | 2.25× faster |
| Output reuse: abs | 8 × 3, float64 | 389.4 | 172.8 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,808.0 | 2,132.0 | 2.26× faster |
| vstack | 1,024 elements | 2,269.6 | 1,005.3 | 2.26× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,512.9 | 2,441.6 | 2.26× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,251.5 | 554.0 | 2.26× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,247.0 | 552.0 | 2.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 490.5 | 2.26× faster |
| copysign | 1,024 elements | 1,268.6 | 560.8 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 381.5 | 168.6 | 2.26× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,238.0 | 546.5 | 2.27× faster |
| bitwise or | 3 elements | 368.2 | 162.5 | 2.27× faster |
| integer power | 3 elements, int64 | 366.7 | 161.7 | 2.27× faster |
| bitwise and | 3 elements | 368.0 | 162.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,860.5 | 819.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,930.0 | 11,407.0 | 2.27× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 818.7 | 360.0 | 2.27× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,339.0 | 588.5 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.0 | 550.5 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,935.5 | 2,162.0 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 881.5 | 386.0 | 2.28× faster |
| integer less equal | 3 elements, int64 | 366.9 | 160.6 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,220.0 | 533.0 | 2.29× faster |
| floor | 3 elements | 341.6 | 149.0 | 2.29× faster |
| integer greater | 3 elements, int64 | 368.0 | 160.5 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,318.0 | 1,447.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 658.5 | 287.0 | 2.29× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,393.6 | 1,042.2 | 2.30× faster |
| integer pow | 1,024 elements, int64 | 2,397.6 | 1,043.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,783.0 | 7,734.5 | 2.30× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,279.5 | 556.5 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 676.0 | 294.0 | 2.30× faster |
| empty like | 1,024 elements | 359.4 | 156.3 | 2.30× faster |
| copy | 1,024 elements | 643.5 | 279.8 | 2.30× faster |
| ceil | 3 elements | 339.4 | 147.4 | 2.30× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,192.6 | 1,384.9 | 2.31× faster |
| integer power | 1,024 elements, int64 | 2,355.2 | 1,021.5 | 2.31× faster |
| integer greater equal | 3 elements, int64 | 368.6 | 159.8 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 812.0 | 352.0 | 2.31× faster |
| Output reuse: positive | 8 × 3, float64 | 394.5 | 171.0 | 2.31× faster |
| integer less | 3 elements, int64 | 372.4 | 161.3 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,243.0 | 538.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,960.0 | 2,146.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,434.5 | 1,917.0 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,725.0 | 2,040.0 | 2.32× faster |
| where(condition): 1d | 512 elements | 1,489.3 | 642.9 | 2.32× faster |
| equal | 3 elements | 381.2 | 164.2 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,398.0 | 602.0 | 2.32× faster |
| Output reuse: right shift | 8 × 3, int64 | 755.8 | 325.2 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 866.0 | 372.5 | 2.32× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,218.0 | 1,383.5 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,362.0 | 585.5 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,770.5 | 1,187.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 882.0 | 378.0 | 2.33× faster |
| Array protocol: pickle | 3 int64 elements | 4,185.7 | 1,792.9 | 2.33× faster |
| unravel index | 3 elements | 740.5 | 317.1 | 2.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,020.5 | 2,148.5 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,023.0 | 2,146.5 | 2.34× faster |
| Output reuse: left shift | 8 × 3, int64 | 759.2 | 324.4 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,594.0 | 680.0 | 2.34× faster |
| isinf | 3 elements | 397.8 | 169.7 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,544.5 | 10,894.5 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 533.0 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,808.5 | 1,196.5 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,747.5 | 744.0 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,328.5 | 565.5 | 2.35× faster |
| Output reuse: fabs | 8 × 3, float64 | 411.0 | 174.8 | 2.35× faster |
| less | 3 elements | 380.5 | 161.8 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 812.5 | 344.5 | 2.36× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 679.5 | 288.0 | 2.36× faster |
| left shift | 3 elements | 426.6 | 180.7 | 2.36× faster |
| tan | 3 elements | 343.3 | 145.4 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,340.5 | 567.0 | 2.36× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 785.5 | 331.5 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,326.0 | 559.5 | 2.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,749.5 | 1,582.0 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,782.5 | 1,174.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,373.5 | 579.5 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,588.5 | 3,619.0 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,812.0 | 1,184.5 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,141.0 | 480.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 889.5 | 374.5 | 2.38× faster |
| logical and | 3 elements | 375.1 | 157.7 | 2.38× faster |
| Output reuse: round | 8 × 3, float64 | 943.9 | 396.0 | 2.38× faster |
| integer add | 3 elements, int64 | 367.9 | 154.3 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,456.0 | 5,223.0 | 2.38× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,105.1 | 1,720.7 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,078.1 | 1,290.0 | 2.39× faster |
| Output reuse: negative | 8 × 3, float64 | 419.3 | 175.7 | 2.39× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,367.0 | 571.5 | 2.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,355.0 | 1,819.5 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,299.0 | 1,378.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 887.0 | 370.5 | 2.39× faster |
| Output reuse: vecdot | 8 × 3, float64 | 894.2 | 373.0 | 2.40× faster |
| integer multiply | 3 elements, int64 | 364.3 | 151.9 | 2.40× faster |
| greater equal | 3 elements | 389.7 | 162.4 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,353.5 | 563.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,562.0 | 649.5 | 2.40× faster |
| transpose | 1 × 3 | 359.8 | 149.6 | 2.41× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 717.0 | 298.0 | 2.41× faster |
| cos | 3 elements | 343.3 | 142.6 | 2.41× faster |
| 3D vector component-wise division | pre-existing rows | 399.5 | 165.9 | 2.41× faster |
| transpose | 16 × 64 | 362.0 | 150.2 | 2.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,124.0 | 466.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,756.0 | 3,215.5 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,358.0 | 2,221.0 | 2.41× faster |
| Output reuse: take | 512 × 3, float64 | 3,473.1 | 1,439.1 | 2.41× faster |
| maximum | 3 elements | 381.7 | 158.1 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,267.0 | 524.0 | 2.42× faster |
| nonzero | 3 elements | 508.7 | 209.9 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,899.5 | 1,195.5 | 2.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,786.5 | 1,557.0 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,509.5 | 1,849.0 | 2.44× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.5 | 536.0 | 2.44× faster |
| integer subtract | 3 elements, int64 | 370.7 | 151.9 | 2.44× faster |
| Array protocol: iter | 1,024 int64 elements | 29,187.9 | 11,945.6 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,462.0 | 1,822.5 | 2.45× faster |
| integer operator.power | 1,024 elements, int64 | 2,409.1 | 983.6 | 2.45× faster |
| shape | 1,024 elements | 205.3 | 83.8 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,725.5 | 9,682.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,368.0 | 2,188.0 | 2.45× faster |
| shape | 3 elements | 205.9 | 83.8 | 2.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,736.0 | 1,520.0 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,082.0 | 440.0 | 2.46× faster |
| integer operator.remainder | 3 elements, int64 | 410.9 | 167.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,986.0 | 1,213.0 | 2.46× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,370.5 | 556.5 | 2.46× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 694.5 | 282.0 | 2.46× faster |
| 2D vector component-wise division | pre-existing rows | 404.0 | 163.9 | 2.46× faster |
| sin | 3 elements | 350.4 | 142.0 | 2.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,837.9 | 744.2 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,535.5 | 1,834.0 | 2.47× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,480.5 | 598.6 | 2.47× faster |
| arccos | 3 elements | 337.7 | 136.5 | 2.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,342.0 | 542.0 | 2.48× faster |
| divmod | 3 elements | 955.3 | 384.8 | 2.48× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,092.4 | 842.8 | 2.48× faster |
| result type | 1,024 elements | 183.6 | 73.9 | 2.48× faster |
| log1p | 3 elements | 499.0 | 200.8 | 2.49× faster |
| result type | 3 elements | 183.8 | 73.9 | 2.49× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,352.5 | 1,749.5 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,296.5 | 521.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 718.0 | 288.5 | 2.49× faster |
| isscalar | 3 elements | 684.7 | 275.1 | 2.49× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 912.6 | 366.6 | 2.49× faster |
| minimum | 3 elements | 398.3 | 159.8 | 2.49× faster |
| isscalar | 1,024 elements | 684.9 | 274.4 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,148.5 | 3,264.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.0 | 540.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,365.5 | 546.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,714.5 | 9,080.5 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 580.8 | 231.6 | 2.51× faster |
| integer positive | 3 elements, int64 | 328.6 | 130.8 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,380.0 | 549.0 | 2.51× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,342.7 | 533.0 | 2.52× faster |
| linspace: dtype=float64 | 512 samples | 5,598.9 | 2,221.2 | 2.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,020.0 | 1,593.5 | 2.52× faster |
| integer operator.power | 3 elements, int64 | 393.5 | 155.8 | 2.53× faster |
| integer operator.equal | 3 elements, int64 | 395.8 | 156.7 | 2.53× faster |
| bitwise not | 3 elements | 330.4 | 130.6 | 2.53× faster |
| invert | 3 elements | 330.7 | 130.5 | 2.53× faster |
| operator.floordiv | 3 elements | 435.4 | 171.7 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,812.5 | 1,503.0 | 2.54× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 737.0 | 290.5 | 2.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 839.5 | 330.6 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,183.5 | 9,516.5 | 2.54× faster |
| ptp | 1,024 elements | 2,626.9 | 1,033.6 | 2.54× faster |
| integer operator.less equal | 3 elements, int64 | 394.9 | 155.1 | 2.55× faster |
| positive | 3 elements | 336.7 | 132.2 | 2.55× faster |
| random.rand | 3 elements | 509.2 | 199.6 | 2.55× faster |
| integer operator.greater equal | 3 elements, int64 | 395.5 | 155.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,127.0 | 1,224.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,026.5 | 1,184.5 | 2.56× faster |
| reshape | 1,024 elements | 636.4 | 248.2 | 2.56× faster |
| integer operator.greater | 3 elements, int64 | 396.1 | 154.4 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,414.0 | 550.5 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.5 | 523.0 | 2.57× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 721.0 | 280.4 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,329.0 | 516.5 | 2.57× faster |
| integer absolute | 3 elements, int64 | 338.1 | 131.2 | 2.58× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,466.5 | 568.0 | 2.58× faster |
| integer operator.less | 3 elements, int64 | 398.9 | 154.5 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,452.5 | 562.5 | 2.58× faster |
| integer equal | 3 elements, int64 | 464.2 | 179.7 | 2.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,756.5 | 1,839.0 | 2.59× faster |
| integer operator.not equal | 3 elements, int64 | 398.7 | 154.1 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,672.5 | 1,418.0 | 2.59× faster |
| bitwise invert | 3 elements | 334.5 | 129.1 | 2.59× faster |
| repeat | 1,024 elements | 2,828.6 | 1,091.1 | 2.59× faster |
| integer not equal | 3 elements, int64 | 423.2 | 163.1 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,373.0 | 529.0 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,327.5 | 511.0 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,312.0 | 505.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,081.5 | 1,185.5 | 2.60× faster |
| logical not | 3 elements | 340.4 | 130.9 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,440.0 | 9,007.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,282.0 | 1,261.0 | 2.60× faster |
| interp.unordered | 3 elements | 821.7 | 315.5 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,621.0 | 622.0 | 2.61× faster |
| interp | 3 elements | 798.9 | 306.5 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,197.5 | 1,226.5 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,366.5 | 523.0 | 2.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 539.5 | 2.61× faster |
| integer maximum | 3 elements, int64 | 372.5 | 142.3 | 2.62× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 772.0 | 294.0 | 2.63× faster |
| integer abs | 3 elements, int64 | 330.8 | 125.9 | 2.63× faster |
| operator.right shift | 3 elements | 411.8 | 156.7 | 2.63× faster |
| matmul | 1,024 elements | 890.9 | 338.7 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,621.0 | 2,134.5 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,339.5 | 508.5 | 2.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,428.0 | 542.0 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,396.5 | 529.5 | 2.64× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.8 | 151.9 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,306.5 | 495.0 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,063.5 | 4,946.0 | 2.64× faster |
| integer minimum | 3 elements, int64 | 373.8 | 141.5 | 2.64× faster |
| vstack | 3 elements | 1,743.3 | 659.3 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,428.0 | 540.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,177.5 | 1,198.0 | 2.65× faster |
| operator.xor | 3 elements | 415.1 | 156.5 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,274.0 | 1,233.5 | 2.65× faster |
| around.decimals | 3 elements | 2,336.2 | 879.4 | 2.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,760.5 | 1,415.5 | 2.66× faster |
| integer negative | 3 elements, int64 | 348.7 | 131.0 | 2.66× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,666.0 | 2,126.0 | 2.67× faster |
| unique: return counts | 512 elements | 12,435.8 | 4,664.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,393.0 | 521.5 | 2.67× faster |
| ones | 1,024 elements | 1,042.0 | 389.6 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,333.5 | 498.5 | 2.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,423.0 | 531.0 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,294.0 | 482.5 | 2.68× faster |
| integer operator.bitwise or | 3 elements, int64 | 416.6 | 155.3 | 2.68× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,282.5 | 477.5 | 2.69× faster |
| operator.left shift | 3 elements | 417.1 | 155.2 | 2.69× faster |
| column stack | 3 elements | 1,598.6 | 594.0 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,409.5 | 523.0 | 2.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,504.5 | 558.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,869.0 | 1,434.5 | 2.70× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,524.9 | 564.6 | 2.70× faster |
| nonzero | 1,024 elements | 2,911.3 | 1,077.2 | 2.70× faster |
| frombuffer.offset | 3 elements | 479.9 | 177.4 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,399.0 | 517.0 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,715.0 | 1,371.0 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,808.5 | 1,405.5 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.2 | 148.0 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,436.5 | 529.5 | 2.71× faster |
| sign | 3 elements | 362.7 | 133.6 | 2.71× faster |
| round.decimals | 3 elements | 2,363.3 | 869.7 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,086.5 | 1,500.5 | 2.72× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,670.9 | 4,647.0 | 2.73× faster |
| frombuffer.offset | 1,024 elements | 482.8 | 176.7 | 2.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,504.0 | 2,013.5 | 2.73× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,534.5 | 5,681.5 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,803.0 | 1,390.5 | 2.73× faster |
| Output reuse: clip | 8 × 3, float64 | 1,813.4 | 662.8 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,356.5 | 1,226.0 | 2.74× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,409.0 | 514.5 | 2.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,513.5 | 2,004.5 | 2.75× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,037.0 | 5,456.0 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,549.0 | 2,013.0 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,754.5 | 1,361.5 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,324.0 | 1,204.5 | 2.76× faster |
| linspace: dtype=bool | 512 samples | 6,217.2 | 2,251.6 | 2.76× faster |
| count nonzero | 3 elements | 272.7 | 98.7 | 2.76× faster |
| argwhere | 1,024 elements | 5,171.6 | 1,869.8 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,490.5 | 538.0 | 2.77× faster |
| sqrt | 3 elements | 329.1 | 118.6 | 2.77× faster |
| integer operator.bitwise and | 3 elements, int64 | 432.1 | 155.7 | 2.78× faster |
| fliplr | 1,024 elements | 344.3 | 124.0 | 2.78× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,169.8 | 420.3 | 2.78× faster |
| integer true divide | 3 elements, int64 | 816.2 | 293.1 | 2.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,567.5 | 1,998.5 | 2.79× faster |
| distance | 1,024 elements | 2,238.4 | 802.2 | 2.79× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,390.0 | 5,502.5 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,869.5 | 1,380.5 | 2.80× faster |
| fliplr | 3 elements | 346.4 | 123.5 | 2.80× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,515.5 | 540.0 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,336.5 | 475.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,280.5 | 1,166.5 | 2.81× faster |
| operator.matmul | 1,024 elements | 848.1 | 301.3 | 2.81× faster |
| integer operator.multiply | 3 elements, int64 | 404.7 | 143.6 | 2.82× faster |
| in-place mod | 3 elements | 934.5 | 331.0 | 2.82× faster |
| reshape | 3 elements | 654.9 | 231.8 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,488.2 | 526.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,426.5 | 503.5 | 2.83× faster |
| 3D vector absolute value | pre-existing rows | 343.4 | 121.2 | 2.83× faster |
| diag | 3 elements | 1,082.1 | 381.6 | 2.84× faster |
| dot | 1,024 elements | 655.0 | 230.9 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,305.5 | 460.0 | 2.84× faster |
| absolute | 3 elements | 343.6 | 120.7 | 2.85× faster |
| abs | 3 elements | 343.5 | 120.3 | 2.86× faster |
| negative | 3 elements | 346.3 | 121.2 | 2.86× faster |
| 2D vector absolute value | pre-existing rows | 343.5 | 120.2 | 2.86× faster |
| isposinf | 1,024 elements | 2,197.5 | 766.1 | 2.87× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,128.0 | 393.0 | 2.87× faster |
| Arguments: unique equal nan | 512 elements | 10,956.6 | 3,815.0 | 2.87× faster |
| Arguments: index range | 512 × 3, float64 | 26,990.3 | 9,388.7 | 2.87× faster |
| in-place bitwise and | 1,024 elements | 1,150.5 | 400.0 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,365.5 | 474.5 | 2.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,995.0 | 5,210.5 | 2.88× faster |
| inner | 1,024 elements | 823.1 | 285.8 | 2.88× faster |
| integer divide | 3 elements, int64 | 845.1 | 293.2 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,007.0 | 1,389.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,455.5 | 1,540.5 | 2.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,329.0 | 459.5 | 2.89× faster |
| sort | 3 elements, non-monotonic | 803.5 | 277.8 | 2.89× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,762.0 | 1,298.5 | 2.90× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,977.5 | 682.5 | 2.90× faster |
| flatnonzero | 1,024 elements | 3,368.6 | 1,159.3 | 2.91× faster |
| diag | 32 elements | 1,369.3 | 471.2 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,386.0 | 476.5 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,390.5 | 1,509.0 | 2.91× faster |
| broadcast arrays | 3 elements | 1,108.9 | 379.1 | 2.93× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,943.8 | 663.3 | 2.93× faster |
| squared length | 1,024 elements | 673.5 | 229.7 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 593.8 | 201.7 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,414.5 | 1,494.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,872.5 | 1,310.5 | 2.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 10,993.5 | 3,720.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,304.5 | 2,126.5 | 2.96× faster |
| integer operator.positive | 3 elements, int64 | 370.0 | 124.8 | 2.96× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,469.8 | 495.4 | 2.97× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,259.0 | 761.2 | 2.97× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,489.5 | 3,187.7 | 2.98× faster |
| trace | 32 × 32 | 979.2 | 328.4 | 2.98× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,355.0 | 1,460.0 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,392.0 | 466.0 | 2.99× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,425.0 | 2,150.0 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,783.0 | 1,265.0 | 2.99× faster |
| integer operator.subtract | 3 elements, int64 | 506.9 | 169.4 | 2.99× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,371.5 | 1,460.5 | 2.99× faster |
| in-place floor divide | 3 elements | 979.0 | 327.0 | 2.99× faster |
| integer operator.invert | 3 elements, int64 | 373.8 | 124.8 | 3.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,059.0 | 1,021.3 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,387.0 | 1,461.5 | 3.00× faster |
| linspace: retstep=True | 512 samples | 5,106.3 | 1,700.9 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,393.5 | 463.5 | 3.01× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,823.5 | 602.8 | 3.03× faster |
| integer positive | 1,024 elements, int64 | 575.9 | 190.1 | 3.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 18,354.0 | 6,049.0 | 3.03× faster |
| where(condition): 2d | 512 × 2 | 5,487.6 | 1,805.4 | 3.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,116.0 | 4,309.0 | 3.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,870.3 | 614.1 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,445.5 | 1,459.0 | 3.05× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,310.5 | 429.0 | 3.05× faster |
| 2D vector unary plus | pre-existing rows | 379.2 | 124.0 | 3.06× faster |
| 3D vector unary plus | pre-existing rows | 379.7 | 124.1 | 3.06× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,062.3 | 347.1 | 3.06× faster |
| bool | scalar 3 | 255.7 | 83.4 | 3.07× faster |
| bool | scalar 1,024 | 255.5 | 83.2 | 3.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,063.5 | 1,321.0 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,835.0 | 1,245.5 | 3.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,975.0 | 1,289.5 | 3.08× faster |
| integer operator.true divide | 3 elements, int64 | 871.6 | 282.7 | 3.08× faster |
| Output reuse: greater | 8 × 3, float64 | 660.3 | 213.9 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,364.0 | 441.0 | 3.09× faster |
| integer operator.absolute | 3 elements, int64 | 373.8 | 120.8 | 3.09× faster |
| array equiv | 3 elements | 1,527.6 | 492.3 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,999.0 | 1,608.5 | 3.11× faster |
| array equal | 3 elements | 1,232.3 | 396.4 | 3.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,340.0 | 431.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,503.0 | 1,448.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,600.0 | 4,050.5 | 3.11× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,287.0 | 1,377.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,922.5 | 1,259.5 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,655.0 | 1,172.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,346.0 | 431.5 | 3.12× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 681.2 | 217.8 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,678.0 | 1,495.5 | 3.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,935.5 | 1,258.0 | 3.13× faster |
| flatnonzero | 3 elements | 916.6 | 292.9 | 3.13× faster |
| broadcast arrays | 1,024 elements | 1,113.7 | 355.7 | 3.13× faster |
| diff | 3 elements | 1,698.1 | 541.6 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,254.6 | 718.0 | 3.14× faster |
| in-place power | 3 elements | 437.0 | 139.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,675.5 | 4,030.0 | 3.15× faster |
| Array method: sum | 1,024 elements | 778.6 | 247.5 | 3.15× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,271.5 | 404.0 | 3.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,374.0 | 435.5 | 3.15× faster |
| stack | 1,024 elements | 2,575.2 | 816.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,443.0 | 3,625.0 | 3.16× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,053.5 | 1,283.5 | 3.16× faster |
| integer operator.negative | 3 elements, int64 | 391.4 | 123.9 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,985.0 | 1,578.0 | 3.16× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,227.6 | 704.1 | 3.16× faster |
| in-place bitwise or | 1,024 elements | 1,142.0 | 360.0 | 3.17× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 677.6 | 213.6 | 3.17× faster |
| moveaxis | 1 × 3 | 2,123.2 | 669.0 | 3.17× faster |
| Array method: prod | 3 elements | 670.9 | 211.3 | 3.18× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,686.1 | 1,789.9 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,492.5 | 3,930.5 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,846.0 | 3,727.0 | 3.18× faster |
| Output reuse: fmin | 8 × 3, float64 | 685.4 | 215.4 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,782.5 | 3,699.5 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,862.5 | 1,211.0 | 3.19× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,387.5 | 434.5 | 3.19× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,802.5 | 1,190.5 | 3.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,493.0 | 1,404.5 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,374.0 | 429.0 | 3.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 2,172.0 | 678.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,342.0 | 1,352.5 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,771.5 | 3,976.5 | 3.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,550.5 | 1,415.0 | 3.22× faster |
| all | 1,024 elements | 2,036.8 | 632.6 | 3.22× faster |
| Output reuse: stack | 8 × 3, float64 | 2,275.5 | 706.3 | 3.22× faster |
| Arguments: searchsorted right | 512 elements | 974.3 | 302.0 | 3.23× faster |
| Array protocol: contains | 1,024 int64 elements | 1,773.5 | 548.5 | 3.23× faster |
| moveaxis | 16 × 64 | 2,123.7 | 656.6 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,571.0 | 1,413.0 | 3.23× faster |
| amin | 1,024 elements | 1,472.8 | 453.7 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,037.5 | 1,243.5 | 3.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,526.5 | 1,391.5 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,501.0 | 1,383.5 | 3.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,372.5 | 1,343.5 | 3.25× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,910.6 | 587.0 | 3.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,143.5 | 1,272.0 | 3.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 681.8 | 209.2 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,328.0 | 406.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,528.5 | 1,384.0 | 3.27× faster |
| eye | 2 × 2 | 1,098.0 | 335.5 | 3.27× faster |
| Array method: min | 3 elements | 552.0 | 168.5 | 3.28× faster |
| amax | 1,024 elements | 1,455.1 | 443.9 | 3.28× faster |
| trace | 1 × 3 | 959.5 | 292.1 | 3.28× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,898.7 | 577.2 | 3.29× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,403.0 | 1,337.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,969.0 | 3,626.5 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,210.5 | 366.5 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.5 | 1,382.5 | 3.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,892.2 | 875.4 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,829.5 | 3,580.5 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,950.0 | 3,614.5 | 3.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,557.5 | 1,378.0 | 3.31× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,413.5 | 427.0 | 3.31× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,161.3 | 2,161.4 | 3.31× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 377.4 | 113.7 | 3.32× faster |
| cumsum | 1,024 elements | 3,882.0 | 1,165.4 | 3.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,971.2 | 889.0 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,990.0 | 3,277.5 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,986.5 | 3,274.0 | 3.36× faster |
| Array method: max | 3 elements | 554.6 | 165.2 | 3.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,428.5 | 3,991.5 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,890.0 | 3,529.5 | 3.37× faster |
| nanmin | 1,024 elements, finite/NaN | 2,730.4 | 809.6 | 3.37× faster |
| nanmax | 1,024 elements, finite/NaN | 2,758.9 | 816.9 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,580.0 | 4,017.5 | 3.38× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 815.0 | 240.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,662.0 | 3,434.0 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,208.0 | 1,238.5 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,905.5 | 3,209.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,318.5 | 387.0 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,996.0 | 3,224.5 | 3.41× faster |
| 3D vector negation | pre-existing rows | 385.8 | 113.1 | 3.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 662.8 | 194.3 | 3.41× faster |
| 2D vector negation | pre-existing rows | 385.4 | 112.6 | 3.42× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,979.1 | 577.3 | 3.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,517.4 | 1,023.4 | 3.44× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,251.0 | 363.5 | 3.44× faster |
| Output reuse: argmin | 8 × 3, float64 | 907.3 | 263.5 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,091.0 | 3,511.0 | 3.44× faster |
| in-place bitwise xor | 1,024 elements | 1,152.0 | 334.0 | 3.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,232.5 | 1,227.0 | 3.45× faster |
| Output reuse: positive | 512 × 3, float64 | 1,017.6 | 295.0 | 3.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,275.0 | 1,818.0 | 3.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 912.1 | 263.7 | 3.46× faster |
| integer operator.positive | 1,024 elements, int64 | 635.5 | 183.7 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,561.0 | 3,341.5 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,663.0 | 3,948.5 | 3.46× faster |
| Output reuse: greater equal | 8 × 3, float64 | 661.9 | 191.2 | 3.46× faster |
| hstack | 1,024 elements | 1,867.6 | 539.1 | 3.46× faster |
| Output reuse: less | 8 × 3, float64 | 667.5 | 192.5 | 3.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,378.5 | 397.5 | 3.47× faster |
| Output reuse: equal | 8 × 3, float64 | 660.7 | 190.4 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,495.5 | 1,295.5 | 3.47× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,486.0 | 716.2 | 3.47× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,414.3 | 695.5 | 3.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 658.3 | 189.2 | 3.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,622.7 | 1,037.5 | 3.49× faster |
| full | 1,024 elements | 1,034.4 | 296.2 | 3.49× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,371.5 | 1,251.5 | 3.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,227.5 | 1,779.5 | 3.50× faster |
| cross | 1,024 × 3 | 22,519.5 | 6,433.6 | 3.50× faster |
| take | 3 elements | 863.0 | 246.5 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,696.5 | 3,899.0 | 3.51× faster |
| ix  | 1,024 elements | 1,883.3 | 536.1 | 3.51× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,122.1 | 318.7 | 3.52× faster |
| Arguments: index range | 8 × 3, float64 | 2,174.7 | 617.5 | 3.52× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,248.8 | 921.6 | 3.53× faster |
| int64 | scalar 1,024 | 289.5 | 82.0 | 3.53× faster |
| Array method: any | 3 elements | 1,142.7 | 322.4 | 3.54× faster |
| rollaxis | 16 × 64 | 616.8 | 174.0 | 3.54× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,588.0 | 1,010.0 | 3.55× faster |
| rollaxis | 1 × 3 | 619.8 | 174.4 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,454.5 | 1,253.0 | 3.56× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,228.5 | 908.0 | 3.56× faster |
| ones like | 1,024 elements | 1,481.4 | 416.5 | 3.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,172.5 | 7,352.0 | 3.56× faster |
| int64 | scalar 3 | 289.8 | 81.4 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,155.4 | 324.4 | 3.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,493.5 | 1,261.0 | 3.56× faster |
| rad2deg | 1,024 elements | 1,735.4 | 485.9 | 3.57× faster |
| full like | 1,024 elements | 1,227.7 | 343.5 | 3.57× faster |
| intp | scalar 3 | 289.6 | 81.0 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,830.5 | 1,350.5 | 3.58× faster |
| stack | 3 elements | 1,835.8 | 512.9 | 3.58× faster |
| Output reuse: less equal | 8 × 3, float64 | 669.8 | 185.9 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,765.5 | 3,540.5 | 3.61× faster |
| linspace: endpoint=False | 512 samples | 4,528.7 | 1,255.6 | 3.61× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,322.9 | 1,750.8 | 3.61× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,494.0 | 688.5 | 3.62× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,139.6 | 314.0 | 3.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,841.5 | 1,334.0 | 3.63× faster |
| degrees | 1,024 elements | 1,763.0 | 485.5 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,724.5 | 1,294.0 | 3.65× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,378.0 | 375.5 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,066.5 | 3,015.0 | 3.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,798.0 | 1,304.0 | 3.68× faster |
| ix  | 3 elements | 1,905.6 | 517.7 | 3.68× faster |
| ravel multi index | 3 elements | 953.4 | 258.9 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,796.5 | 3,470.0 | 3.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,828.5 | 3,472.5 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,791.5 | 2,921.0 | 3.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,871.5 | 1,318.0 | 3.70× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,626.3 | 439.9 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,934.5 | 1,062.0 | 3.70× faster |
| eye | 32 × 32 | 1,564.7 | 422.0 | 3.71× faster |
| Array protocol: iter | 3 int64 elements | 574.0 | 154.7 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,188.0 | 589.0 | 3.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,986.5 | 1,072.5 | 3.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,672.8 | 987.0 | 3.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,086.5 | 3,510.0 | 3.73× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,135.5 | 302.5 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,334.5 | 355.5 | 3.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,542.5 | 1,471.0 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,959.0 | 1,050.0 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 824.9 | 218.5 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,881.0 | 1,028.0 | 3.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,339.0 | 1,413.0 | 3.78× faster |
| intp | scalar 1,024 | 309.3 | 81.5 | 3.80× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,648.1 | 434.2 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,578.5 | 1,459.5 | 3.82× faster |
| expand dims | 3 elements | 1,241.0 | 324.6 | 3.82× faster |
| Output reuse: sum | 512 × 3, float64 | 8,884.6 | 2,315.6 | 3.84× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,230.5 | 581.0 | 3.84× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,301.0 | 338.5 | 3.84× faster |
| 2D vector addition | indexed row, tuple as left operand | 850.7 | 220.9 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,982.5 | 1,293.5 | 3.85× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,672.0 | 1,731.0 | 3.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,503.0 | 1,427.0 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 853.8 | 221.3 | 3.86× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,363.5 | 1,390.0 | 3.86× faster |
| expand dims | 1,024 elements | 1,253.8 | 324.7 | 3.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,655.0 | 1,464.0 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 853.4 | 220.8 | 3.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,658.0 | 1,462.0 | 3.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,421.0 | 1,400.0 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 852.7 | 219.9 | 3.88× faster |
| nansum | 1,024 elements, finite/NaN | 7,085.8 | 1,821.7 | 3.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,081.0 | 533.5 | 3.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,365.0 | 605.5 | 3.91× faster |
| fabs | 1,024 elements | 1,776.9 | 454.8 | 3.91× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,412.0 | 614.5 | 3.93× faster |
| outer | 1,024 elements | 12,148.3 | 3,091.1 | 3.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,485.0 | 632.0 | 3.93× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,513.5 | 384.5 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 850.8 | 215.8 | 3.94× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,270.5 | 575.5 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,060.0 | 1,281.0 | 3.95× faster |
| determinant | 32 × 32 | 9,525.7 | 2,411.3 | 3.95× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 837.0 | 211.8 | 3.95× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,293.0 | 577.5 | 3.97× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,771.5 | 1,453.5 | 3.97× faster |
| 3D vector addition | indexed row, tuple as left operand | 884.9 | 222.8 | 3.97× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 883.6 | 222.3 | 3.97× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,366.5 | 595.0 | 3.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,139.0 | 537.0 | 3.98× faster |
| Arguments: searchsorted right | 8 elements | 959.2 | 240.7 | 3.99× faster |
| 2D vector addition | indexed row, tuple as right operand | 865.6 | 217.2 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,930.5 | 1,486.5 | 3.99× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,470.1 | 2,366.7 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,381.5 | 595.0 | 4.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 890.9 | 222.1 | 4.01× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,282.5 | 569.0 | 4.01× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,457.0 | 612.5 | 4.01× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,033.8 | 506.2 | 4.02× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 876.0 | 218.0 | 4.02× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,408.0 | 598.0 | 4.03× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,468.0 | 364.5 | 4.03× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,297.5 | 1,315.0 | 4.03× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,189.0 | 543.0 | 4.03× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,107.0 | 522.0 | 4.04× faster |
| broadcast shapes | 3 elements | 1,106.8 | 274.2 | 4.04× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,558.4 | 2,367.0 | 4.04× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,396.5 | 592.5 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 881.4 | 217.8 | 4.05× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 878.0 | 216.5 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,058.0 | 1,247.0 | 4.06× faster |
| 3D vector addition | indexed row, tuple as right operand | 886.0 | 218.2 | 4.06× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,263.0 | 556.5 | 4.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 890.1 | 218.3 | 4.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,436.0 | 597.0 | 4.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,403.5 | 588.5 | 4.08× faster |
| unique: return index | 512 elements | 14,291.1 | 3,495.9 | 4.09× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,226.0 | 544.0 | 4.09× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,194.0 | 535.5 | 4.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,333.5 | 567.5 | 4.11× faster |
| full like | 3 elements | 883.2 | 214.6 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,503.5 | 607.5 | 4.12× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,217.6 | 537.9 | 4.12× faster |
| broadcast shapes | 1,024 elements | 1,121.0 | 271.9 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,362.5 | 572.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,278.5 | 1,278.5 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,378.5 | 576.0 | 4.13× faster |
| linalg.det | 32 × 32 | 9,717.2 | 2,348.1 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,412.5 | 582.0 | 4.15× faster |
| identity | 2 × 2 | 1,476.7 | 356.1 | 4.15× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,497.5 | 602.0 | 4.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,481.5 | 598.0 | 4.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,505.0 | 603.5 | 4.15× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 897.6 | 216.2 | 4.15× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,552.5 | 2,059.5 | 4.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,271.0 | 546.5 | 4.16× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 625.0 | 4.16× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,451.5 | 589.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,321.0 | 557.0 | 4.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,887.0 | 692.4 | 4.17× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 888.0 | 212.9 | 4.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,220.0 | 532.0 | 4.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,283.5 | 546.5 | 4.18× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,387.5 | 570.0 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,489.5 | 594.0 | 4.19× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,200.5 | 524.0 | 4.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,165.0 | 515.5 | 4.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,381.0 | 566.5 | 4.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,613.5 | 1,334.5 | 4.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,363.0 | 561.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,219.0 | 1,237.0 | 4.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 572.5 | 4.22× faster |
| meshgrid | two 32-element vectors | 11,110.0 | 2,626.0 | 4.23× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,332.0 | 551.0 | 4.23× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,377.0 | 561.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,409.0 | 568.5 | 4.24× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,412.5 | 569.0 | 4.24× faster |
| broadcast to | 1,024 elements | 2,071.4 | 487.5 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,456.0 | 578.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,488.0 | 585.5 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 493.5 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,137.0 | 267.0 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,281.0 | 535.5 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,506.5 | 587.5 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,893.5 | 1,379.5 | 4.27× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,434.5 | 569.5 | 4.27× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,425.5 | 1,968.8 | 4.28× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,836.5 | 428.8 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,360.0 | 550.5 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,358.5 | 550.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,377.5 | 553.5 | 4.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,302.5 | 536.0 | 4.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,162.0 | 1,201.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,364.5 | 549.5 | 4.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,556.5 | 594.0 | 4.30× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,195.5 | 510.0 | 4.30× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,301.0 | 534.5 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,325.0 | 539.5 | 4.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,235.0 | 518.5 | 4.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,648.0 | 1,310.0 | 4.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,443.0 | 566.0 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,386.0 | 552.5 | 4.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,238.0 | 518.0 | 4.32× faster |
| repeat | 3 elements | 840.6 | 194.5 | 4.32× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,264.0 | 523.5 | 4.32× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,118.0 | 489.5 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,099.5 | 485.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,262.0 | 291.5 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,368.5 | 1,239.5 | 4.33× faster |
| positive | 1,024 elements | 838.1 | 193.3 | 4.34× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,480.0 | 570.5 | 4.35× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,833.0 | 649.0 | 4.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,003.5 | 1,145.5 | 4.37× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 913.0 | 209.0 | 4.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,499.0 | 572.0 | 4.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,636.0 | 1,060.0 | 4.37× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,886.7 | 430.6 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,284.5 | 521.0 | 4.38× faster |
| Output reuse: radians | 512 × 3, float64 | 2,398.1 | 546.8 | 4.39× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,487.0 | 567.0 | 4.39× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,299.9 | 751.4 | 4.39× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,095.0 | 249.0 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,333.0 | 530.5 | 4.40× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,474.5 | 562.5 | 4.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,390.4 | 769.9 | 4.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,460.5 | 558.0 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,457.0 | 556.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,240.5 | 1,186.5 | 4.42× faster |
| matmul | 3 elements | 753.4 | 170.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 4,996.0 | 1,130.5 | 4.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,345.0 | 530.5 | 4.42× faster |
| broadcast to | 3 elements | 2,064.5 | 466.9 | 4.42× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,452.5 | 1,459.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,361.5 | 533.5 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,196.5 | 496.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,305.5 | 520.5 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,237.5 | 504.5 | 4.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,386.5 | 538.0 | 4.44× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,296.4 | 2,997.4 | 4.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,288.5 | 515.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,180.0 | 1,165.5 | 4.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,296.0 | 516.5 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 1,181.0 | 4.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,545.0 | 1,246.0 | 4.45× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,475.0 | 556.0 | 4.45× faster |
| full | 3 elements | 736.5 | 165.4 | 4.45× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,744.2 | 391.2 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,252.5 | 504.5 | 4.46× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,233.0 | 276.0 | 4.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,657.5 | 1,042.5 | 4.47× faster |
| identity | 32 × 32 | 1,989.9 | 444.7 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,629.0 | 587.0 | 4.48× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,201.5 | 491.0 | 4.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,864.3 | 638.8 | 4.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,372.5 | 306.0 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,446.0 | 545.0 | 4.49× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,516.0 | 560.5 | 4.49× faster |
| Array method: any | 1,024 elements | 1,462.8 | 325.7 | 4.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,401.0 | 532.5 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,204.0 | 1,154.0 | 4.51× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,179.1 | 1,146.5 | 4.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,525.5 | 1,221.5 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,404.5 | 531.5 | 4.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,853.9 | 630.8 | 4.52× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,200.5 | 486.0 | 4.53× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,397.5 | 529.5 | 4.53× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,453.0 | 541.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,471.5 | 545.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,475.5 | 545.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,347.5 | 514.5 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 3,152.5 | 690.5 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,419.5 | 529.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,529.5 | 553.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,273.0 | 496.0 | 4.58× faster |
| vecdot | 3 elements | 706.8 | 154.2 | 4.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,341.7 | 728.9 | 4.58× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,753.1 | 1,691.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,160.0 | 253.0 | 4.58× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 673.8 | 146.7 | 4.59× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,491.5 | 541.5 | 4.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,169.5 | 471.5 | 4.60× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,447.0 | 531.5 | 4.60× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,319.0 | 503.5 | 4.61× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,184.3 | 1,125.4 | 4.61× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,313.5 | 502.0 | 4.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,377.0 | 1,382.5 | 4.61× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,292.5 | 496.5 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,403.5 | 520.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,360.0 | 510.5 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,552.0 | 551.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,376.0 | 513.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,357.5 | 1,153.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,419.0 | 520.5 | 4.65× faster |
| Output reuse: std | 512 × 3, float64 | 29,263.3 | 6,289.7 | 4.65× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 933.5 | 200.5 | 4.66× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,925.5 | 628.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,048.5 | 1,083.5 | 4.66× faster |
| 2D vector subtraction | existing row, tuple as left operand | 693.7 | 148.7 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,422.5 | 518.5 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,271.5 | 485.5 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,106.5 | 1,091.0 | 4.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,139.0 | 243.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,413.0 | 514.5 | 4.69× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,740.5 | 6,126.5 | 4.69× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,389.0 | 509.0 | 4.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,414.0 | 513.5 | 4.70× faster |
| 2D vector subtraction | existing row, tuple as right operand | 687.7 | 146.2 | 4.70× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,418.0 | 514.0 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,113.5 | 236.0 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,307.0 | 488.5 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,436.0 | 515.5 | 4.73× faster |
| 2D vector addition | existing row, tuple as right operand | 690.1 | 146.0 | 4.73× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 703.2 | 148.7 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,386.5 | 504.5 | 4.73× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,567.5 | 542.0 | 4.74× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,657.2 | 560.8 | 4.74× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 915.0 | 193.0 | 4.74× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,966.5 | 2,093.5 | 4.76× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,393.0 | 501.5 | 4.77× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,758.0 | 6,025.0 | 4.77× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,212.5 | 254.0 | 4.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 694.1 | 145.4 | 4.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,504.0 | 523.5 | 4.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,423.5 | 715.0 | 4.79× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,282.0 | 476.5 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,041.0 | 1,050.5 | 4.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,321.0 | 483.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,159.0 | 1,074.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,508.0 | 522.0 | 4.80× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,595.4 | 540.1 | 4.81× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 676.7 | 140.8 | 4.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,925.5 | 1,023.5 | 4.81× faster |
| integer operator.add | 1,024 elements, int64 | 1,638.2 | 340.4 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,553.5 | 530.5 | 4.81× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,761.7 | 573.5 | 4.82× faster |
| Output reuse: var | 512 × 3, float64 | 28,045.6 | 5,813.9 | 4.82× faster |
| Output reuse: mean | 512 × 3, float64 | 11,318.6 | 2,340.4 | 4.84× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,336.5 | 482.0 | 4.85× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,616.3 | 539.2 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,467.5 | 1,122.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,428.0 | 497.5 | 4.88× faster |
| Array method: sum | 3 elements | 513.5 | 105.2 | 4.88× faster |
| outer | 3 elements | 1,699.3 | 347.9 | 4.88× faster |
| std | 1,024 elements | 10,608.5 | 2,171.2 | 4.89× faster |
| where | 3 elements | 818.9 | 167.4 | 4.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 722.4 | 147.5 | 4.90× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,677.3 | 6,059.5 | 4.90× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,412.5 | 492.5 | 4.90× faster |
| 3D vector addition | existing row, tuple as right operand | 722.1 | 147.4 | 4.90× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,425.0 | 492.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,995.5 | 1,014.5 | 4.92× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,316.8 | 267.4 | 4.92× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,496.4 | 506.5 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 726.6 | 147.2 | 4.94× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,424.0 | 489.0 | 4.96× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,398.0 | 483.0 | 4.96× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,848.4 | 5,994.0 | 4.98× faster |
| meshgrid | two 3-element vectors | 9,815.6 | 1,968.3 | 4.99× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 967.5 | 194.0 | 4.99× faster |
| Arguments: std correction | 512 × 3, float64 | 29,681.8 | 5,950.6 | 4.99× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 711.2 | 142.4 | 4.99× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,014.7 | 803.1 | 5.00× faster |
| array split | 1,024 elements | 5,645.6 | 1,129.3 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,478.5 | 495.5 | 5.00× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,402.5 | 1,868.9 | 5.03× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,646.5 | 922.5 | 5.04× faster |
| split | 1,024 elements | 6,146.4 | 1,219.1 | 5.04× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,467.0 | 487.5 | 5.06× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,852.6 | 560.5 | 5.09× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,390.5 | 468.0 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,274.5 | 249.0 | 5.12× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,582.7 | 5,583.8 | 5.12× faster |
| zeros like: dtype=bool | 8 elements | 1,023.7 | 199.4 | 5.13× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 999.0 | 194.5 | 5.14× faster |
| Arguments: var correction | 512 × 3, float64 | 28,475.7 | 5,538.9 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,515.5 | 488.0 | 5.15× faster |
| Array method: mean | 1,024 elements | 2,306.4 | 447.4 | 5.16× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,812.3 | 544.9 | 5.16× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,447.0 | 474.0 | 5.16× faster |
| searchsorted | 3 elements | 869.8 | 168.4 | 5.17× faster |
| interp.unordered | 1,024 elements | 61,598.9 | 11,915.5 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,803.5 | 928.0 | 5.18× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,883.5 | 4,803.5 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,850.5 | 935.5 | 5.18× faster |
| 3D vector subtraction | existing row, tuple as left operand | 778.1 | 149.8 | 5.19× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,733.2 | 5,507.5 | 5.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,223.0 | 234.0 | 5.23× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,248.5 | 4,639.5 | 5.23× faster |
| deg2rad | 1,024 elements | 1,731.3 | 331.0 | 5.23× faster |
| array split | 3 elements | 4,932.7 | 935.5 | 5.27× faster |
| radians | 1,024 elements | 1,737.3 | 328.6 | 5.29× faster |
| split | 3 elements | 5,514.1 | 1,028.8 | 5.36× faster |
| array | 1,024 elements | 30,231.9 | 5,612.1 | 5.39× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,612.5 | 856.0 | 5.39× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,429.2 | 444.7 | 5.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 827.4 | 150.2 | 5.51× faster |
| integer operator.matmul | 3 elements, int64 | 798.9 | 144.4 | 5.53× faster |
| ones | 3 elements | 775.0 | 139.5 | 5.56× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,732.5 | 1,568.8 | 5.57× faster |
| zeros like: dtype=float | 8 elements | 1,031.0 | 185.1 | 5.57× faster |
| zeros like: dtype=int | 8 elements | 1,036.5 | 186.0 | 5.57× faster |
| Arguments: interp period | 8 elements | 9,245.7 | 1,658.6 | 5.57× faster |
| zeros like: dtype=bool | 512 elements | 1,108.1 | 198.2 | 5.59× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,639.6 | 1,005.8 | 5.61× faster |
| Array method: all | 3 elements | 1,003.4 | 177.5 | 5.65× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,180.3 | 383.9 | 5.68× faster |
| zeros like | 3 elements | 938.0 | 165.0 | 5.68× faster |
| argmax | 3 elements | 886.4 | 155.8 | 5.69× faster |
| ones like | 3 elements | 1,075.4 | 189.0 | 5.69× faster |
| argmin | 3 elements | 880.8 | 154.1 | 5.72× faster |
| operator.matmul | 3 elements | 777.5 | 133.7 | 5.82× faster |
| argsort | 3 elements, non-monotonic | 1,178.5 | 201.9 | 5.84× faster |
| around | 3 elements | 998.8 | 169.8 | 5.88× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,759.7 | 3,866.3 | 5.89× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,187.6 | 879.1 | 5.90× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,589.8 | 11,436.7 | 5.91× faster |
| isclose | 1,024 elements | 16,605.5 | 2,805.5 | 5.92× faster |
| zeros like: dtype=float | 512 elements | 1,281.1 | 215.5 | 5.94× faster |
| zeros like: dtype=int | 512 elements | 1,301.8 | 217.9 | 5.97× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,425.5 | 11,398.1 | 6.00× faster |
| sum | 1,024 elements | 1,557.1 | 259.2 | 6.01× faster |
| interp.periodic | 3 elements | 9,171.7 | 1,524.8 | 6.02× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,822.5 | 633.5 | 6.03× faster |
| Array method: mean | 3 elements | 1,872.7 | 309.2 | 6.06× faster |
| ptp | 3 elements | 2,008.5 | 331.5 | 6.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,688.0 | 608.0 | 6.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,521.0 | 412.0 | 6.12× faster |
| inner | 3 elements | 727.6 | 118.7 | 6.13× faster |
| 2D vector cross product | pre-existing rows | 445.2 | 72.5 | 6.14× faster |
| in-place bitwise xor | 3 elements | 890.5 | 145.0 | 6.14× faster |
| in-place bitwise and | 3 elements | 884.5 | 143.5 | 6.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,665.0 | 591.0 | 6.20× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,289.8 | 2,933.1 | 6.24× faster |
| Array protocol: repr | 1,024 int64 elements | 29,834.1 | 4,743.6 | 6.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,396.5 | 375.0 | 6.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,507.5 | 389.5 | 6.44× faster |
| 2D vector addition | existing row, tuple as left operand | 969.7 | 149.8 | 6.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,268.7 | 966.0 | 6.49× faster |
| tile | 1,024 elements | 2,836.0 | 436.9 | 6.49× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,170.9 | 640.8 | 6.51× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,230.4 | 649.6 | 6.51× faster |
| allclose | 1,024 elements | 18,817.3 | 2,887.4 | 6.52× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,042.0 | 2,001.2 | 6.52× faster |
| hstack | 3 elements | 1,228.3 | 187.9 | 6.54× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,607.9 | 395.4 | 6.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,919.1 | 9,528.5 | 6.60× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,710.2 | 5,557.8 | 6.61× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,827.7 | 276.7 | 6.61× faster |
| in-place left shift | 3 elements | 933.0 | 141.0 | 6.62× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,807.4 | 273.0 | 6.62× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,271.9 | 642.4 | 6.65× faster |
| in-place bitwise or | 3 elements | 931.0 | 140.0 | 6.65× faster |
| in-place right shift | 3 elements | 931.5 | 140.0 | 6.65× faster |
| Output reuse: all | 512 × 3, float64 | 8,323.4 | 1,237.4 | 6.73× faster |
| round | 3 elements | 872.8 | 128.8 | 6.78× faster |
| ravel multi index | 1,024 elements | 5,721.8 | 844.0 | 6.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,416.0 | 356.0 | 6.79× faster |
| indices | 2 × 2 | 2,305.6 | 339.4 | 6.79× faster |
| linspace | 1,024 elements | 5,127.0 | 748.6 | 6.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,642.5 | 1,698.0 | 6.86× faster |
| random.uniform | 3 elements | 1,654.7 | 241.0 | 6.87× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,726.9 | 248.2 | 6.96× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,271.2 | 182.2 | 6.98× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,274.9 | 608.8 | 7.02× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,295.0 | 325.5 | 7.05× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,697.8 | 240.0 | 7.07× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,290.0 | 322.5 | 7.10× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,345.0 | 329.5 | 7.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,350.0 | 330.0 | 7.12× faster |
| cumsum | 3 elements | 1,278.4 | 179.3 | 7.13× faster |
| linspace: dtype=int64 | 8 samples | 5,557.2 | 773.9 | 7.18× faster |
| Output reuse: sum | 8 × 3, float64 | 1,935.9 | 268.8 | 7.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,449.2 | 201.1 | 7.21× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,942.6 | 2,762.6 | 7.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,963.5 | 408.5 | 7.25× faster |
| isneginf | 3 elements | 1,230.8 | 167.6 | 7.34× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,655.6 | 4,441.1 | 7.35× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,381.5 | 319.5 | 7.45× faster |
| Arguments: unique options | 512 elements | 31,911.4 | 4,275.7 | 7.46× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 71,932.2 | 9,549.4 | 7.53× faster |
| Output reuse: prod | 8 × 3, float64 | 1,840.4 | 244.1 | 7.54× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,327.5 | 308.0 | 7.56× faster |
| clip | 3 elements | 1,700.0 | 221.9 | 7.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,313.0 | 301.5 | 7.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,474.0 | 322.0 | 7.68× faster |
| mean | 1,024 elements | 2,506.1 | 326.1 | 7.69× faster |
| Output reuse: amin | 8 × 3, float64 | 2,104.3 | 272.1 | 7.73× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,723.9 | 608.0 | 7.77× faster |
| diagflat | 32 elements | 4,339.9 | 556.6 | 7.80× faster |
| Output reuse: amax | 8 × 3, float64 | 2,109.6 | 270.2 | 7.81× faster |
| Output reuse: all | 8 × 3, float64 | 1,910.7 | 243.5 | 7.85× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,689.3 | 212.9 | 7.93× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,296.5 | 288.0 | 7.97× faster |
| Output reuse: any | 8 × 3, float64 | 1,902.5 | 238.3 | 7.98× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,141.7 | 7,644.1 | 8.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,644.7 | 7,704.8 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,364.5 | 295.5 | 8.00× faster |
| Output reuse: amin | 512 × 3, float64 | 18,878.0 | 2,354.1 | 8.02× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,319.4 | 7,633.6 | 8.03× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,865.3 | 605.1 | 8.04× faster |
| diagflat | 3 elements | 3,882.2 | 479.9 | 8.09× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,725.4 | 583.6 | 8.10× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,284.0 | 281.5 | 8.11× faster |
| prod | 3 elements | 1,298.6 | 159.2 | 8.16× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,701.4 | 7,561.3 | 8.16× faster |
| 3D vector dot product | pre-existing rows | 548.5 | 67.2 | 8.16× faster |
| Output reuse: amax | 512 × 3, float64 | 18,818.7 | 2,295.5 | 8.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,548.3 | 7,612.4 | 8.22× faster |
| dot | 3 elements | 551.4 | 67.1 | 8.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,513.5 | 1,886.5 | 8.22× faster |
| 2D vector dot product | pre-existing rows | 550.3 | 66.7 | 8.25× faster |
| any | 3 elements | 1,774.6 | 214.9 | 8.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,491.5 | 3,434.5 | 8.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 6,034.0 | 726.0 | 8.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,952.0 | 1,788.5 | 8.36× faster |
| unique: return index | 8 elements | 4,643.8 | 555.1 | 8.37× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,434.9 | 171.5 | 8.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,963.0 | 1,778.0 | 8.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,236.0 | 1,801.0 | 8.46× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,842.9 | 572.2 | 8.46× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,180.5 | 2,381.0 | 8.48× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,947.8 | 2,351.6 | 8.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,211.5 | 1,785.0 | 8.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,596.5 | 182.2 | 8.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,287.0 | 1,710.5 | 8.94× faster |
| linalg.det | 3 × 3 | 2,360.0 | 262.2 | 9.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,719.4 | 2,293.5 | 9.03× faster |
| linspace: dtype=float64 | 8 samples | 4,739.2 | 523.6 | 9.05× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,680.9 | 185.6 | 9.06× faster |
| 2D vector squared length | pre-existing rows | 591.6 | 65.2 | 9.07× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,238.7 | 2,340.6 | 9.07× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,395.5 | 2,904.5 | 9.09× faster |
| determinant | 3 × 3 | 2,385.9 | 262.3 | 9.10× faster |
| isposinf | 3 elements | 1,549.7 | 169.8 | 9.13× faster |
| 3D vector squared length | pre-existing rows | 596.4 | 65.3 | 9.13× faster |
| squared length | 3 elements | 600.7 | 65.3 | 9.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,457.0 | 2,211.1 | 9.25× faster |
| cumprod | 3 elements | 1,278.5 | 137.1 | 9.33× faster |
| zeros like | 1,024 elements | 1,690.2 | 180.8 | 9.35× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,015.9 | 962.9 | 9.36× faster |
| linspace: dtype=bool | 8 samples | 5,162.2 | 550.7 | 9.37× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,837.1 | 194.7 | 9.44× faster |
| any | 1,024 elements | 2,045.3 | 215.2 | 9.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,162.4 | 6,092.4 | 9.55× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,419.5 | 6,115.7 | 9.55× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,933.6 | 6,074.0 | 9.70× faster |
| Output reuse: prod | 512 × 3, float64 | 8,585.2 | 884.3 | 9.71× faster |
| linspace: endpoint=False | 8 samples | 3,812.0 | 392.2 | 9.72× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,327.5 | 6,090.1 | 9.74× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 3,574.5 | 353.5 | 10.11× faster |
| Output reuse: any | 512 × 3, float64 | 7,468.1 | 736.4 | 10.14× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,846.9 | 179.7 | 10.28× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,012.5 | 191.8 | 10.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,161.5 | 1,158.5 | 10.50× faster |
| 3D vector addition | existing row, tuple as left operand | 1,605.9 | 151.5 | 10.60× faster |
| amin | 3 elements | 1,236.3 | 115.9 | 10.67× faster |
| linspace: retstep=True | 8 samples | 4,468.3 | 418.7 | 10.67× faster |
| sum | 3 elements | 1,250.9 | 116.8 | 10.71× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,919.2 | 271.8 | 10.74× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,921.4 | 271.4 | 10.76× faster |
| amax | 3 elements | 1,250.8 | 115.4 | 10.84× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,781.0 | 345.0 | 10.96× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,787.7 | 344.7 | 10.99× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,358.0 | 1,124.5 | 10.99× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,670.6 | 5,461.1 | 11.11× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,717.3 | 5,462.6 | 11.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,347.0 | 1,105.0 | 11.17× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,878.6 | 254.7 | 11.30× faster |
| unravel index | 1,024 elements | 15,391.7 | 1,357.3 | 11.34× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,714.5 | 5,401.2 | 11.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,334.0 | 1,074.0 | 11.48× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,356.2 | 5,501.4 | 11.52× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 1,718.1 | 149.1 | 11.52× faster |
| mean | 3 elements | 2,124.7 | 183.6 | 11.57× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,404.8 | 5,456.6 | 11.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,716.7 | 5,473.2 | 11.64× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,766.5 | 2,285.5 | 11.71× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,952.3 | 5,439.6 | 11.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 33,442.5 | 2,829.5 | 11.82× faster |
| tile | 3 elements | 2,305.3 | 190.0 | 12.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,010.0 | 1,071.5 | 12.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,177.0 | 1,085.0 | 12.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,983.9 | 1,305.6 | 12.24× faster |
| roll | 1,024 elements | 6,337.8 | 515.8 | 12.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,375.0 | 1,084.0 | 12.34× faster |
| nansum | 3 elements, finite/NaN | 3,682.7 | 296.1 | 12.44× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,219.9 | 21,558.8 | 12.63× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,815.5 | 2,241.0 | 12.86× faster |
| linalg.norm | 3 elements | 1,035.5 | 79.6 | 13.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,519.5 | 1,035.0 | 13.06× faster |
| 3D vector length (norm) | pre-existing rows | 1,048.7 | 78.9 | 13.29× faster |
| argwhere | 3 elements | 1,928.7 | 144.9 | 13.31× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,936.4 | 219.5 | 13.38× faster |
| 2D vector length (norm) | pre-existing rows | 1,048.9 | 78.2 | 13.41× faster |
| distance | 3 elements | 1,560.4 | 116.0 | 13.45× faster |
| random.randint | 3 elements | 4,191.6 | 311.5 | 13.46× faster |
| all | 3 elements | 1,709.6 | 126.8 | 13.48× faster |
| 3D vector distance | pre-existing rows | 1,561.2 | 115.5 | 13.52× faster |
| 2D vector distance | pre-existing rows | 1,590.5 | 115.2 | 13.81× faster |
| unique: axis=0, return counts | 512 × 2 | 195,162.6 | 14,118.7 | 13.82× faster |
| squared distance | 3 elements | 1,022.0 | 73.9 | 13.83× faster |
| 3D vector squared distance | pre-existing rows | 1,023.1 | 73.5 | 13.92× faster |
| 2D vector squared distance | pre-existing rows | 1,027.8 | 72.5 | 14.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,728.0 | 332.0 | 14.24× faster |
| unique: axis=0, return index | 512 × 2 | 204,629.2 | 13,923.5 | 14.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,165.5 | 824.0 | 14.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,728.5 | 792.0 | 14.81× faster |
| Output reuse: mean | 8 × 3, float64 | 4,008.5 | 268.1 | 14.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,813.0 | 789.5 | 14.96× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,475.1 | 164.7 | 15.03× faster |
| roll | 3 elements | 5,840.0 | 385.5 | 15.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,617.0 | 300.5 | 15.36× faster |
| Output reuse: var | 8 × 3, float64 | 9,689.0 | 623.4 | 15.54× faster |
| normalize | 3 elements | 1,761.7 | 112.9 | 15.60× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,008.4 | 14,574.1 | 15.71× faster |
| 3D vector normalization | pre-existing rows | 1,852.3 | 117.1 | 15.82× faster |
| 2D vector normalization | pre-existing rows | 1,835.3 | 115.0 | 15.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,791.0 | 731.5 | 16.12× faster |
| linspace | 3 elements | 4,019.4 | 248.3 | 16.19× faster |
| nanmax | 3 elements, finite/NaN | 2,353.8 | 144.0 | 16.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,640.5 | 766.5 | 16.49× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,137.3 | 187.7 | 16.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,697.5 | 757.5 | 16.76× faster |
| nanmin | 3 elements, finite/NaN | 2,347.8 | 139.2 | 16.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,720.5 | 720.0 | 17.67× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,698.5 | 264.2 | 17.78× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,562.3 | 815.1 | 17.87× faster |
| Output reuse: std | 8 × 3, float64 | 10,478.9 | 582.2 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,877.0 | 714.5 | 18.02× faster |
| unique: return counts | 8 elements | 8,889.6 | 489.3 | 18.17× faster |
| Arguments: unique equal nan | 8 elements | 8,669.3 | 456.2 | 19.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,080.0 | 515.8 | 19.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,782.0 | 545.0 | 19.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,682.0 | 516.0 | 20.70× faster |
| Array protocol: contains | 3 int64 elements | 1,433.9 | 67.1 | 21.37× faster |
| Arguments: var correction | 8 × 3, float64 | 9,940.8 | 454.4 | 21.88× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,476.3 | 825.0 | 22.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,395.0 | 504.0 | 22.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,323.5 | 487.0 | 23.25× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,803.6 | 464.3 | 23.27× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,139.9 | 428.2 | 23.68× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,486.5 | 510.0 | 24.48× faster |
| Arguments: std correction | 8 × 3, float64 | 10,406.7 | 419.9 | 24.78× faster |
| Arguments: unique options | 8 elements | 18,897.3 | 761.9 | 24.80× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,501.5 | 503.5 | 24.83× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,483.1 | 416.1 | 25.19× faster |
| isclose | 3 elements | 13,105.0 | 501.3 | 26.14× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,351.0 | 513.0 | 27.97× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,477.0 | 514.0 | 28.17× faster |
| std | 3 elements | 9,150.1 | 288.2 | 31.75× faster |
| unique | 3 elements | 9,351.0 | 263.5 | 35.49× faster |
| allclose | 3 elements | 14,926.0 | 352.5 | 42.34× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,775.9 | 893.9 | 47.85× faster |
| unique: axis=0, return index | 8 × 2 | 32,447.5 | 642.5 | 50.50× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,675.7 | 883.5 | 58.49× faster |
| unique: axis=0, return counts | 8 × 2 | 38,788.1 | 662.3 | 58.57× faster |
| cross | 3 elements | 14,736.1 | 124.4 | 118.46× faster |
| 3D vector cross product | pre-existing rows | 14,705.0 | 123.7 | 118.88× faster |
| Array protocol: repr | 3 int64 elements | 19,605.6 | 103.9 | 188.70× faster |
| coplanar | 4 points | 20,526.0 | 69.4 | 295.76× faster |
| coplanar | 1,024 points | 1,166,172.4 | 1,700.9 | 685.62× faster |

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

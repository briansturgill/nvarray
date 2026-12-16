# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 19:25 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1881/1997**
Median nvarray vs NumPy: **2.44× faster** · Average nvarray vs NumPy: **4.25× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 756.5 | 2,872.7 | 3.80× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 767.7 | 2,869.0 | 3.74× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 777.0 | 2,858.8 | 3.68× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 780.9 | 2,645.3 | 3.39× slower |
| ceil **NumPy wins** | 1,024 elements | 631.3 | 1,908.0 | 3.02× slower |
| trunc **NumPy wins** | 1,024 elements | 671.2 | 1,846.2 | 2.75× slower |
| rint **NumPy wins** | 1,024 elements | 649.6 | 1,696.4 | 2.61× slower |
| floor **NumPy wins** | 1,024 elements | 637.3 | 1,662.1 | 2.61× slower |
| right shift **NumPy wins** | 1,024 elements | 757.8 | 1,699.0 | 2.24× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,394.0 | 2,975.9 | 2.13× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,171.6 | 12,305.7 | 1.99× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 874.8 | 1,696.4 | 1.94× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,466.3 | 2,760.8 | 1.88× slower |
| divide **NumPy wins** | 1,024 elements | 980.3 | 1,821.0 | 1.86× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,474.2 | 2,721.8 | 1.85× slower |
| true divide **NumPy wins** | 1,024 elements | 993.6 | 1,818.4 | 1.83× slower |
| divmod **NumPy wins** | 1,024 elements | 11,554.8 | 18,955.8 | 1.64× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 853.8 | 1,353.9 | 1.59× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,913.6 | 12,422.1 | 1.57× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,217.5 | 6,447.0 | 1.53× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,121.5 | 6,172.5 | 1.50× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,191.5 | 6,260.0 | 1.49× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,362.5 | 6,512.5 | 1.49× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 73,919.6 | 108,618.7 | 1.47× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,024.5 | 2,936.5 | 1.45× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,150.5 | 1,652.0 | 1.44× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,970.1 | 5,620.8 | 1.42× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 837.0 | 1,181.3 | 1.41× slower |
| not equal **NumPy wins** | 1,024 elements | 539.3 | 758.6 | 1.41× slower |
| count nonzero **NumPy wins** | 1,024 elements | 791.7 | 1,105.3 | 1.40× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,738.5 | 6,526.0 | 1.38× slower |
| equal **NumPy wins** | 1,024 elements | 555.8 | 749.5 | 1.35× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,140.8 | 2,883.6 | 1.35× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,725.0 | 2,297.0 | 1.33× slower |
| round **NumPy wins** | 1,024 elements | 1,229.2 | 1,633.3 | 1.33× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,012.0 | 6,601.5 | 1.32× slower |
| bincount **NumPy wins** | 1,024 elements | 1,276.5 | 1,679.9 | 1.32× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,478.9 | 3,213.5 | 1.30× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,907.0 | 6,261.0 | 1.28× slower |
| isnan **NumPy wins** | 1,024 elements | 577.5 | 728.2 | 1.26× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,974.0 | 6,199.5 | 1.25× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,689.6 | 4,571.5 | 1.24× slower |
| isfinite **NumPy wins** | 1,024 elements | 617.3 | 764.8 | 1.24× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,181.0 | 7,630.0 | 1.23× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,182.5 | 7,569.5 | 1.22× slower |
| logical or **NumPy wins** | 1,024 elements | 1,619.9 | 1,977.1 | 1.22× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,120.8 | 14,661.1 | 1.21× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,490.2 | 1,789.4 | 1.20× slower |
| fmin.different **NumPy wins** | 1,024 elements | 743.7 | 883.1 | 1.19× slower |
| fmax **NumPy wins** | 1,024 elements | 785.5 | 929.6 | 1.18× slower |
| greater equal **NumPy wins** | 1,024 elements | 568.2 | 667.0 | 1.17× slower |
| fmin **NumPy wins** | 1,024 elements | 792.5 | 928.7 | 1.17× slower |
| less equal **NumPy wins** | 1,024 elements | 575.1 | 672.8 | 1.17× slower |
| around **NumPy wins** | 1,024 elements | 1,450.6 | 1,690.8 | 1.17× slower |
| less **NumPy wins** | 1,024 elements | 592.9 | 690.6 | 1.16× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,238.2 | 1,438.2 | 1.16× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,613.0 | 1,864.2 | 1.16× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,892.1 | 17,184.3 | 1.15× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 579.8 | 668.3 | 1.15× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 837.2 | 963.1 | 1.15× slower |
| left shift **NumPy wins** | 1,024 elements | 698.6 | 801.5 | 1.15× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,012.8 | 1,155.2 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,507.0 | 21,033.5 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,824.0 | 19,105.5 | 1.14× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 846.8 | 955.8 | 1.13× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,721.0 | 1,938.4 | 1.13× slower |
| greater **NumPy wins** | 1,024 elements | 618.2 | 695.0 | 1.12× slower |
| isinf **NumPy wins** | 1,024 elements | 598.3 | 672.5 | 1.12× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,972.8 | 4,459.1 | 1.12× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 833.7 | 934.7 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,072.5 | 19,059.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,083.0 | 19,033.5 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,088.0 | 19,020.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,199.0 | 21,330.5 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,944.5 | 28,822.5 | 1.11× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,964.2 | 69,716.2 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,058.5 | 28,583.0 | 1.10× slower |
| logical and **NumPy wins** | 1,024 elements | 1,594.1 | 1,728.4 | 1.08× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,235.6 | 69,641.6 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,006.0 | 29,134.5 | 1.08× slower |
| vecdot **NumPy wins** | 1,024 elements | 859.3 | 922.8 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,969.0 | 19,266.5 | 1.07× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,646.8 | 14,627.6 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,024.0 | 19,261.5 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,833.5 | 21,171.5 | 1.07× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 625.0 | 667.1 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 82.3 | 87.7 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 87.8 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,693.5 | 20,923.5 | 1.06× slower |
| sign **NumPy wins** | 1,024 elements | 1,195.3 | 1,267.9 | 1.06× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,758.5 | 2,908.6 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,425.0 | 28,767.0 | 1.05× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 10,527.1 | 11,016.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.1 | 86.7 | 1.04× slower |
| logical not **NumPy wins** | 1,024 elements | 1,087.4 | 1,132.2 | 1.04× slower |
| argmax **NumPy wins** | 1,024 elements | 1,131.6 | 1,174.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 86.5 | 1.04× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 767.2 | 794.9 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,401.5 | 18,909.0 | 1.03× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 649.9 | 666.6 | 1.03× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 649.8 | 666.2 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.7 | 47.8 | 1.02× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,492.4 | 2,551.0 | 1.02× slower |
| argmin **NumPy wins** | 1,024 elements | 1,144.3 | 1,171.1 | 1.02× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,369.0 | 18,785.5 | 1.02× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,457.7 | 69,810.8 | 1.02× slower |
| unique **NumPy wins** | 1,024 elements | 9,859.2 | 10,046.5 | 1.02× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 654.6 | 666.9 | 1.02× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 617.8 | 629.0 | 1.02× slower |
| mod **NumPy wins** | 1,024 elements | 8,137.9 | 8,282.6 | 1.02× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 619.6 | 630.1 | 1.02× slower |
| remainder **NumPy wins** | 1,024 elements | 8,146.6 | 8,272.7 | 1.02× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 658.5 | 667.0 | 1.01× slower |
| minimum **NumPy wins** | 1,024 elements | 938.8 | 948.6 | 1.01× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,409.9 | 69,753.2 | 1.00× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,920.4 | 8,942.5 | 1.00× slower |
| Output reuse: left shift | 512 × 3, int64 | 1,143.3 | 1,136.9 | 1.01× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,542.9 | 2,523.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,107.0 | 20,940.1 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,504.1 | 26,263.2 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,797.5 | 40,426.5 | 1.01× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,637.0 | 19,457.0 | 1.01× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,932.0 | 4,877.5 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,175.0 | 16,976.0 | 1.01× faster |
| Output reuse: log | 512 × 3, float64 | 8,843.3 | 8,740.4 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,219.0 | 40,443.0 | 1.02× faster |
| sinh | 1,024 elements | 13,932.3 | 13,662.6 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,844.4 | 12,595.3 | 1.02× faster |
| arcsinh | 1,024 elements | 17,035.7 | 16,703.2 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,082.5 | 49,064.0 | 1.02× faster |
| power | 1,024 elements | 16,779.3 | 16,402.1 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,802.5 | 17,391.0 | 1.02× faster |
| pow | 1,024 elements | 16,778.2 | 16,386.0 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,600.3 | 11,320.6 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,107.1 | 24,498.6 | 1.02× faster |
| integer operator.equal | 1,024 elements, int64 | 676.9 | 660.2 | 1.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,083.5 | 4,956.5 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,426.5 | 49,078.5 | 1.03× faster |
| arctan | 1,024 elements | 6,234.5 | 6,064.8 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,418.0 | 20,827.0 | 1.03× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,578.4 | 1,533.2 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,514.4 | 9,241.0 | 1.03× faster |
| log | 1,024 elements | 6,100.2 | 5,922.0 | 1.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,157.5 | 4,991.5 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,223.0 | 8,915.7 | 1.03× faster |
| expm1 | 1,024 elements | 7,495.4 | 7,239.4 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,961.0 | 19,277.5 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,960.5 | 17,342.5 | 1.04× faster |
| linalg.norm | 1,024 elements | 1,176.4 | 1,135.2 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,637.0 | 20,862.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,922.0 | 24,029.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,430.0 | 8,121.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,664.0 | 17,013.0 | 1.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,789.5 | 2,684.5 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,828.5 | 1,759.0 | 1.04× faster |
| sin | 1,024 elements | 6,819.7 | 6,556.9 | 1.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,268.5 | 5,061.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,749.5 | 20,887.0 | 1.04× faster |
| log1p | 1,024 elements | 8,415.7 | 8,067.2 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,287.0 | 24,221.0 | 1.04× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,247.2 | 2,151.3 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,361.5 | 7,997.5 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 11,143.2 | 10,652.0 | 1.05× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,627.5 | 1,554.5 | 1.05× faster |
| arctan2 | 1,024 elements | 16,686.9 | 15,931.2 | 1.05× faster |
| sin out | 512 elements | 4,073.6 | 3,880.9 | 1.05× faster |
| integer operator.not equal | 1,024 elements, int64 | 696.1 | 660.0 | 1.05× faster |
| normalize | 1,024 elements | 2,642.0 | 2,503.7 | 1.06× faster |
| tan | 1,024 elements | 8,154.2 | 7,722.5 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,132.0 | 20,002.5 | 1.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,779.0 | 2,629.5 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,794.6 | 10,209.4 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,561.5 | 17,540.0 | 1.06× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,098.0 | 1,036.5 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,947.5 | 17,859.0 | 1.06× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 885.0 | 833.5 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,768.5 | 17,654.5 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,782.0 | 26,102.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 13,952.6 | 13,105.0 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,149.0 | 17,972.0 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,705.8 | 12,856.6 | 1.07× faster |
| arcsin | 1,024 elements | 6,243.7 | 5,842.3 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,442.5 | 5,087.0 | 1.07× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,009.5 | 943.5 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,468.0 | 20,952.0 | 1.07× faster |
| integer operator.absolute | 1,024 elements, int64 | 666.5 | 621.3 | 1.07× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 781.2 | 725.8 | 1.08× faster |
| log10 | 1,024 elements | 9,389.2 | 8,717.0 | 1.08× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 989.0 | 917.0 | 1.08× faster |
| arccos | 1,024 elements | 6,378.3 | 5,895.6 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,314.0 | 26,150.5 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,674.0 | 20,000.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 65,772.4 | 60,686.0 | 1.08× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 935.5 | 862.5 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,180.1 | 2,931.6 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 227.2 | 208.9 | 1.09× faster |
| Output reuse: less equal | 512 × 3, float64 | 836.8 | 769.3 | 1.09× faster |
| log2 | 1,024 elements | 7,461.0 | 6,855.3 | 1.09× faster |
| floor divide | 1,024 elements | 9,123.6 | 8,377.8 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,472.0 | 5,017.5 | 1.09× faster |
| pow | 3 elements | 427.4 | 391.9 | 1.09× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,278.1 | 2,088.8 | 1.09× faster |
| Output reuse: cos | 512 × 3, float64 | 10,662.0 | 9,767.7 | 1.09× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,268.5 | 1,160.0 | 1.09× faster |
| in-place mod | 1,024 elements | 9,014.5 | 8,241.0 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,019.5 | 19,212.0 | 1.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,636.0 | 3,317.0 | 1.10× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,933.0 | 2,667.5 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 943.5 | 858.0 | 1.10× faster |
| Array method: tolist | 3 elements | 124.5 | 113.2 | 1.10× faster |
| Array method: transpose | 1,024 elements | 235.7 | 214.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 288.2 | 261.4 | 1.10× faster |
| integer remainder | 1,024 elements, int64 | 8,472.5 | 7,673.6 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.3 | 160.5 | 1.10× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,464.8 | 7,661.4 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,529.0 | 19,480.5 | 1.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,619.0 | 3,273.0 | 1.11× faster |
| integer mod | 1,024 elements, int64 | 8,503.9 | 7,669.9 | 1.11× faster |
| cos | 1,024 elements | 7,617.7 | 6,853.6 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 885.5 | 795.0 | 1.11× faster |
| power | 3 elements | 445.0 | 395.7 | 1.12× faster |
| integer operator.greater equal | 1,024 elements, int64 | 740.7 | 658.2 | 1.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,589.5 | 3,188.0 | 1.13× faster |
| integer operator.greater | 1,024 elements, int64 | 741.3 | 658.1 | 1.13× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.1 | 504.1 | 1.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,607.0 | 3,185.5 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.3 | 126.2 | 1.14× faster |
| sqrt out | 512 elements | 777.0 | 683.9 | 1.14× faster |
| Output reuse: expm1 | 8 × 3, float64 | 554.2 | 486.7 | 1.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,956.5 | 14,881.0 | 1.14× faster |
| Output reuse: log | 8 × 3, float64 | 531.5 | 464.6 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 138.9 | 121.4 | 1.14× faster |
| Output reuse: signbit | 512 × 3, float64 | 597.8 | 522.2 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 140.3 | 122.3 | 1.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,632.0 | 4,903.5 | 1.15× faster |
| Output reuse: exp | 512 × 3, float64 | 8,716.1 | 7,585.7 | 1.15× faster |
| exp | 1,024 elements | 6,064.9 | 5,266.3 | 1.15× faster |
| Output reuse: sinh | 8 × 3, float64 | 741.5 | 642.1 | 1.15× faster |
| Output reuse: arctan | 8 × 3, float64 | 516.7 | 445.5 | 1.16× faster |
| Array method: transpose | 3 elements | 236.4 | 203.8 | 1.16× faster |
| Array protocol: len | 1,024 int64 elements | 63.5 | 54.6 | 1.16× faster |
| Output reuse: trunc | 8 × 3, float64 | 386.3 | 332.0 | 1.16× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,432.0 | 3,808.0 | 1.16× faster |
| Arguments: asarray copy | 8 × 3, float64 | 139.1 | 119.2 | 1.17× faster |
| Output reuse: arcsin | 8 × 3, float64 | 532.7 | 456.4 | 1.17× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,385.5 | 14,872.0 | 1.17× faster |
| Arguments: asarray copy | 512 × 3, float64 | 139.7 | 119.1 | 1.17× faster |
| remainder | 3 elements | 406.6 | 344.2 | 1.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,497.5 | 2,960.5 | 1.18× faster |
| Array method: max | 1,024 elements | 727.9 | 615.8 | 1.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,697.5 | 3,125.0 | 1.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,756.5 | 4,865.0 | 1.18× faster |
| add | 1,024 elements | 675.6 | 570.6 | 1.18× faster |
| operator.divmod | 1,024 elements | 10,271.2 | 8,671.9 | 1.18× faster |
| Output reuse: degrees | 8 × 3, float64 | 407.0 | 343.4 | 1.19× faster |
| sqrt | 1,024 elements | 1,180.7 | 991.4 | 1.19× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,384.1 | 1,161.1 | 1.19× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,296.0 | 2,756.5 | 1.20× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 26,469.5 | 22,102.4 | 1.20× faster |
| Array method: min | 1,024 elements | 724.4 | 601.2 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,608.0 | 2,993.5 | 1.21× faster |
| interp | 1,024 elements | 7,371.6 | 6,114.9 | 1.21× faster |
| mod | 3 elements | 410.7 | 339.8 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,766.0 | 3,114.5 | 1.21× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,144.5 | 1,771.2 | 1.21× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,749.1 | 14,617.8 | 1.21× faster |
| Output reuse: log2 | 8 × 3, float64 | 558.0 | 459.1 | 1.22× faster |
| integer divmod | 1,024 elements, int64 | 10,204.9 | 8,338.9 | 1.22× faster |
| Output reuse: exp | 8 × 3, float64 | 532.4 | 434.2 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,685.0 | 3,001.5 | 1.23× faster |
| Array method: tobytes | 3 elements | 107.5 | 87.5 | 1.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,290.5 | 5,099.0 | 1.23× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,054.7 | 854.1 | 1.23× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 77,710.2 | 62,859.1 | 1.24× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 507.3 | 409.7 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,448.0 | 5,176.0 | 1.25× faster |
| integer operator.less | 3 elements, int64 | 437.3 | 350.9 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,295.5 | 5,037.0 | 1.25× faster |
| trunc | 3 elements | 391.2 | 312.5 | 1.25× faster |
| square | 3 elements | 387.1 | 309.2 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,221.5 | 6,559.0 | 1.25× faster |
| Output reuse: log10 | 8 × 3, float64 | 655.1 | 522.1 | 1.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,231.5 | 1,777.5 | 1.26× faster |
| Output reuse: square | 8 × 3, float64 | 390.1 | 310.4 | 1.26× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 967.0 | 767.0 | 1.26× faster |
| Array method: astype | 1,024 elements | 817.3 | 647.9 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,422.5 | 6,659.5 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,463.6 | 9,839.7 | 1.27× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 999.5 | 786.5 | 1.27× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,220.6 | 960.0 | 1.27× faster |
| floor divide | 3 elements | 407.6 | 320.3 | 1.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,042.0 | 16,530.0 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 946.0 | 743.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,370.0 | 6,554.5 | 1.28× faster |
| Output reuse: invert | 512 × 3, int64 | 698.2 | 545.0 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,576.4 | 9,802.1 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 770.1 | 599.8 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,491.5 | 5,054.0 | 1.28× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,047.0 | 813.5 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,600.0 | 15,980.0 | 1.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,837.0 | 2,974.5 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,618.5 | 45,412.9 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,018.5 | 1,559.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,628.0 | 6,643.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,499.2 | 9,597.5 | 1.30× faster |
| maximum | 3 elements | 404.2 | 309.8 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,825.0 | 15,929.5 | 1.31× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,355.2 | 1,034.6 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,389.0 | 16,302.0 | 1.31× faster |
| integer maximum | 1,024 elements, int64 | 884.9 | 674.2 | 1.31× faster |
| integer minimum | 1,024 elements, int64 | 900.4 | 677.4 | 1.33× faster |
| subtract | 1,024 elements | 698.5 | 521.1 | 1.34× faster |
| clip | 1,024 elements | 2,322.8 | 1,724.6 | 1.35× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,822.8 | 1,350.9 | 1.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,664.5 | 1,233.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,861.5 | 2,859.5 | 1.35× faster |
| squeeze | 1 × 3 | 278.3 | 205.5 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.6 | 116.1 | 1.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,483.0 | 2,565.0 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.8 | 115.3 | 1.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,055.0 | 2,979.0 | 1.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 376.3 | 275.7 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,468.8 | 1,074.5 | 1.37× faster |
| square | 1,024 elements | 662.6 | 483.8 | 1.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,729.0 | 4,890.5 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,027.5 | 15,143.5 | 1.39× faster |
| Array method: all | 1,024 elements | 1,332.1 | 958.1 | 1.39× faster |
| frombuffer.writable | 1,024 elements | 233.8 | 168.1 | 1.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,524.0 | 2,530.5 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 8,313.3 | 5,962.7 | 1.39× faster |
| Output reuse: isnan | 512 × 3, float64 | 635.5 | 455.1 | 1.40× faster |
| frombuffer.writable | 3 elements | 234.3 | 167.7 | 1.40× faster |
| Arguments: astype dtype | 8 × 3, float64 | 376.6 | 269.4 | 1.40× faster |
| signbit | 1,024 elements | 552.3 | 393.8 | 1.40× faster |
| random.seed | seed value | 1,371.6 | 973.6 | 1.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,896.5 | 4,890.0 | 1.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,456.5 | 3,149.5 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,472.0 | 3,154.5 | 1.42× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,520.0 | 1,071.5 | 1.42× faster |
| random.randint | 1,024 elements | 11,918.6 | 8,393.1 | 1.42× faster |
| operator.floordiv | 1,024 elements | 8,463.6 | 5,956.2 | 1.42× faster |
| Array method: ravel | 3 elements | 138.3 | 97.3 | 1.42× faster |
| integer operator.less equal | 3 elements, int64 | 436.8 | 307.2 | 1.42× faster |
| Array method: ravel | 1,024 elements | 138.3 | 97.2 | 1.42× faster |
| hypot | 1,024 elements | 9,139.3 | 6,412.2 | 1.43× faster |
| integer multiply | 1,024 elements, int64 | 759.7 | 532.9 | 1.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,258.5 | 2,984.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,633.0 | 2,542.0 | 1.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,656.0 | 2,557.0 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,492.3 | 1,040.9 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,609.0 | 3,213.0 | 1.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,686.0 | 11,608.5 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,572.0 | 3,178.0 | 1.44× faster |
| integer negative | 1,024 elements, int64 | 558.7 | 387.8 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,400.5 | 12,077.5 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,443.5 | 14,877.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,166.5 | 6,346.0 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,963.0 | 14,507.5 | 1.44× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,171.9 | 808.6 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,583.5 | 1,092.5 | 1.45× faster |
| Output reuse: isinf | 512 × 3, float64 | 658.5 | 453.6 | 1.45× faster |
| Arguments: take clip | 8 × 3, float64 | 960.6 | 661.1 | 1.45× faster |
| integer subtract | 1,024 elements, int64 | 702.8 | 483.6 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,014.0 | 6,174.5 | 1.46× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 540.5 | 370.2 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,320.5 | 14,600.0 | 1.46× faster |
| multiply | 1,024 elements | 871.8 | 596.6 | 1.46× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,680.5 | 1,150.0 | 1.46× faster |
| float64 | scalar 3 | 131.9 | 90.1 | 1.46× faster |
| interp.periodic | 1,024 elements | 38,480.1 | 26,269.3 | 1.46× faster |
| take | 1,024 elements | 2,281.8 | 1,555.7 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,767.5 | 2,568.0 | 1.47× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,189.7 | 810.6 | 1.47× faster |
| integer add | 1,024 elements, int64 | 717.8 | 488.9 | 1.47× faster |
| float64 | scalar 1,024 | 132.2 | 89.7 | 1.47× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,397.5 | 946.5 | 1.48× faster |
| Output reuse: add | 512 × 3, float64 | 1,036.4 | 700.2 | 1.48× faster |
| Array method: prod | 1,024 elements | 1,787.0 | 1,207.3 | 1.48× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,625.0 | 1,097.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,096.5 | 2,090.0 | 1.48× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,490.0 | 1,003.0 | 1.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,032.0 | 2,041.0 | 1.49× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,667.5 | 1,121.5 | 1.49× faster |
| Output reuse: isfinite | 512 × 3, float64 | 678.6 | 455.0 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,838.0 | 3,243.5 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,079.5 | 11,442.0 | 1.49× faster |
| Output reuse: remainder | 8 × 3, float64 | 836.2 | 559.7 | 1.49× faster |
| Arguments: take wrap | 8 × 3, float64 | 966.8 | 645.5 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,504.0 | 1,003.0 | 1.50× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,736.6 | 2,490.8 | 1.50× faster |
| frombuffer | 1,024 elements | 251.0 | 166.4 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,872.0 | 2,565.5 | 1.51× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,298.3 | 16,746.5 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,412.0 | 2,910.5 | 1.52× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,540.0 | 1,015.5 | 1.52× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,322.5 | 870.5 | 1.52× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,518.8 | 16,787.2 | 1.52× faster |
| atleast 1d | 3 elements | 246.9 | 162.3 | 1.52× faster |
| atleast 1d | 1,024 elements | 246.1 | 161.7 | 1.52× faster |
| Output reuse: floor divide | 8 × 3, float64 | 864.4 | 567.6 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,242.5 | 11,973.5 | 1.52× faster |
| Output reuse: abs | 512 × 3, float64 | 760.5 | 498.8 | 1.52× faster |
| Output reuse: power | 8 × 3, float64 | 1,066.1 | 698.6 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,841.0 | 3,168.0 | 1.53× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 835.6 | 544.8 | 1.53× faster |
| concatenate | 1,024 elements | 1,031.5 | 671.4 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,595.5 | 2,981.5 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,477.5 | 957.0 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,449.5 | 12,594.0 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,115.4 | 721.7 | 1.55× faster |
| iterable | 1,024 elements | 129.4 | 83.7 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,696.5 | 1,096.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,535.0 | 990.0 | 1.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,217.7 | 16,901.6 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,797.5 | 2,447.0 | 1.55× faster |
| frombuffer | 3 elements | 256.0 | 164.8 | 1.55× faster |
| concatenate | 3 elements | 579.4 | 372.9 | 1.55× faster |
| iterable | 3 elements | 130.5 | 83.8 | 1.56× faster |
| fromiter | 1,024 elements | 19,847.2 | 12,742.6 | 1.56× faster |
| Output reuse: tan | 8 × 3, float64 | 544.5 | 348.8 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,494.0 | 956.5 | 1.56× faster |
| negative | 1,024 elements | 601.4 | 384.6 | 1.56× faster |
| Arguments: fromiter count | 512 Python integers | 10,280.5 | 6,564.6 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,046.5 | 12,141.0 | 1.57× faster |
| Array method: reshape | 1,024 elements | 248.0 | 157.9 | 1.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,246.5 | 2,067.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,333.0 | 848.5 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,501.0 | 953.0 | 1.58× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,444.5 | 917.0 | 1.58× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,216.5 | 2,041.8 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,509.5 | 956.5 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,986.0 | 12,028.0 | 1.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,111.1 | 703.7 | 1.58× faster |
| integer operator.negative | 1,024 elements, int64 | 599.6 | 379.3 | 1.58× faster |
| Arguments: transpose axes | 512 × 3, float64 | 473.6 | 299.4 | 1.58× faster |
| flip | 3 elements | 414.5 | 261.7 | 1.58× faster |
| Output reuse: sin | 8 × 3, float64 | 544.7 | 343.9 | 1.58× faster |
| zeros | 1,024 elements | 286.2 | 180.3 | 1.59× faster |
| maximum | 1,024 elements | 1,052.8 | 663.1 | 1.59× faster |
| bitwise and | 1,024 elements | 672.4 | 423.0 | 1.59× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,505.5 | 945.0 | 1.59× faster |
| flip | 1,024 elements | 416.3 | 261.2 | 1.59× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,411.5 | 881.5 | 1.60× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,467.3 | 1,540.2 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,802.0 | 11,726.5 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 387.4 | 241.4 | 1.60× faster |
| Output reuse: logical not | 8 × 3, float64 | 407.0 | 253.4 | 1.61× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,421.1 | 883.7 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 485.0 | 301.5 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,616.5 | 11,550.0 | 1.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,400.9 | 869.0 | 1.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,121.0 | 695.2 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,356.0 | 2,080.0 | 1.61× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,476.5 | 3,393.3 | 1.61× faster |
| Array method: reshape | 3 elements | 224.1 | 138.8 | 1.61× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.0 | 741.0 | 1.62× faster |
| in-place right shift | 1,024 elements | 1,283.5 | 793.5 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,439.5 | 2,125.5 | 1.62× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,180.5 | 1,347.2 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.5 | 759.0 | 1.62× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 882.5 | 544.5 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,248.0 | 5,088.0 | 1.62× faster |
| Arguments: take clip | 512 × 3, float64 | 2,418.5 | 1,491.5 | 1.62× faster |
| zeros | 3 elements | 168.9 | 104.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,221.5 | 750.5 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,524.5 | 936.0 | 1.63× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,521.0 | 931.0 | 1.63× faster |
| nvarray | 3 elements | 168.8 | 103.3 | 1.63× faster |
| indices | 32 × 32 | 3,092.2 | 1,885.9 | 1.64× faster |
| Output reuse: cos | 8 × 3, float64 | 530.2 | 322.7 | 1.64× faster |
| Arguments: fromiter count | 8 Python integers | 706.4 | 429.4 | 1.65× faster |
| Array method: astype | 3 elements | 410.5 | 249.3 | 1.65× faster |
| in-place power | 1,024 elements | 758.0 | 460.0 | 1.65× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,672.0 | 1,014.0 | 1.65× faster |
| empty | 3 elements | 166.9 | 101.2 | 1.65× faster |
| where(condition): 1d | 8 elements | 371.9 | 225.5 | 1.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,531.5 | 926.5 | 1.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,290.5 | 779.5 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,265.0 | 763.0 | 1.66× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,264.5 | 762.5 | 1.66× faster |
| Output reuse: arccos | 8 × 3, float64 | 535.4 | 321.8 | 1.66× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,249.0 | 749.5 | 1.67× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,699.2 | 2,806.9 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.5 | 745.5 | 1.67× faster |
| bitwise xor | 1,024 elements | 708.1 | 422.6 | 1.68× faster |
| ndim | 3 elements | 180.1 | 107.1 | 1.68× faster |
| bitwise or | 1,024 elements | 707.4 | 420.1 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,513.0 | 5,038.0 | 1.69× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,310.5 | 775.0 | 1.69× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.0 | 771.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,295.5 | 762.5 | 1.70× faster |
| diagonal | 1 × 3 | 607.2 | 357.3 | 1.70× faster |
| array equal | 1,024 elements | 1,723.7 | 1,013.5 | 1.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 892.8 | 524.8 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,251.5 | 735.5 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,287.5 | 756.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,309.5 | 4,878.5 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,938.5 | 2,894.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,303.0 | 762.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,305.0 | 762.5 | 1.71× faster |
| copysign | 3 elements | 413.8 | 241.7 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,485.5 | 12,546.0 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 765.9 | 446.8 | 1.71× faster |
| fromiter | 3 elements | 532.1 | 310.3 | 1.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,239.5 | 14,695.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,913.5 | 12,172.5 | 1.72× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,269.9 | 3,066.9 | 1.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.0 | 763.5 | 1.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,289.0 | 749.5 | 1.72× faster |
| array equiv | 1,024 elements | 1,948.6 | 1,132.7 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,260.0 | 4,799.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,465.0 | 3,754.0 | 1.72× faster |
| ndim | 1,024 elements | 180.9 | 105.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,654.0 | 2,700.5 | 1.72× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,102.2 | 638.0 | 1.73× faster |
| diagonal | 32 × 32 | 615.6 | 355.7 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,749.0 | 2,743.5 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,374.5 | 2,523.5 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 711.0 | 409.4 | 1.74× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.8 | 229.3 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,548.5 | 2,614.0 | 1.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,824.5 | 2,196.0 | 1.74× faster |
| Array protocol: unpickle | 3 int64 elements | 2,760.3 | 1,583.0 | 1.74× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,342.0 | 769.5 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,254.0 | 719.0 | 1.74× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,378.0 | 789.5 | 1.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,608.0 | 14,074.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.0 | 766.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.0 | 648.0 | 1.75× faster |
| empty like | 3 elements | 279.5 | 159.2 | 1.76× faster |
| in-place floor divide | 1,024 elements | 2,029.0 | 1,153.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,445.0 | 3,661.5 | 1.76× faster |
| operator.xor | 1,024 elements | 729.5 | 414.3 | 1.76× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,287.0 | 730.5 | 1.76× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 436.4 | 247.7 | 1.76× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,462.0 | 829.5 | 1.76× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.5 | 613.0 | 1.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,239.5 | 14,292.0 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,147.0 | 648.5 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,518.0 | 13,296.5 | 1.77× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 440.5 | 249.0 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,593.5 | 12,205.5 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,713.0 | 14,530.5 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 736.9 | 416.3 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 724.0 | 1.77× faster |
| add | 3 elements | 370.7 | 209.1 | 1.77× faster |
| subtract | 3 elements | 368.1 | 207.5 | 1.77× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,052.5 | 593.3 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,819.0 | 2,152.5 | 1.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.5 | 728.0 | 1.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 942.8 | 530.3 | 1.78× faster |
| multiply | 3 elements | 369.7 | 207.9 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.0 | 754.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,272.5 | 1,839.0 | 1.78× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,050.1 | 589.5 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,910.5 | 2,194.5 | 1.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,794.0 | 12,782.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.5 | 612.5 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.0 | 740.5 | 1.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,583.2 | 884.9 | 1.79× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.5 | 732.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,041.5 | 2,250.5 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,388.0 | 12,453.5 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,414.5 | 785.5 | 1.80× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 449.8 | 249.7 | 1.80× faster |
| array | 3 elements | 339.6 | 188.4 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,285.0 | 2,376.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,979.0 | 2,203.0 | 1.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,674.0 | 13,095.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,101.0 | 2,817.5 | 1.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,247.5 | 12,829.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,783.5 | 2,087.5 | 1.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.5 | 607.0 | 1.81× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,252.0 | 1,241.5 | 1.81× faster |
| column stack | 1,024 elements | 2,606.0 | 1,433.4 | 1.82× faster |
| fmin | 3 elements | 447.3 | 245.7 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.5 | 612.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.5 | 611.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,984.0 | 2,183.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,972.0 | 9,822.5 | 1.83× faster |
| size | 1,024 elements | 221.1 | 120.7 | 1.83× faster |
| fmax | 3 elements | 445.6 | 243.1 | 1.83× faster |
| Output reuse: floor | 8 × 3, float64 | 386.9 | 210.7 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,654.5 | 2,533.0 | 1.84× faster |
| var | 1,024 elements | 10,822.6 | 5,887.1 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,394.0 | 3,472.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,286.5 | 1,784.5 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,911.0 | 4,836.5 | 1.84× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,061.1 | 575.9 | 1.84× faster |
| integer true divide | 1,024 elements, int64 | 2,887.3 | 1,566.6 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,740.5 | 2,569.0 | 1.85× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,249.9 | 1,756.5 | 1.85× faster |
| fabs | 3 elements | 377.0 | 203.7 | 1.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,075.5 | 2,742.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,006.5 | 10,257.5 | 1.85× faster |
| where | 1,024 elements | 1,709.7 | 922.3 | 1.85× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,019.5 | 2,167.5 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 522.5 | 281.7 | 1.85× faster |
| empty | 1,024 elements | 218.4 | 117.6 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,747.5 | 2,554.5 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,170.5 | 2,244.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,515.5 | 2,429.5 | 1.86× faster |
| bincount | 3 elements | 353.8 | 190.2 | 1.86× faster |
| Output reuse: radians | 8 × 3, float64 | 407.5 | 218.8 | 1.86× faster |
| atleast 2d | 1,024 elements | 470.5 | 252.5 | 1.86× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,128.0 | 2,752.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,808.5 | 10,092.0 | 1.86× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,411.8 | 757.5 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,823.5 | 2,050.5 | 1.86× faster |
| abs | 1,024 elements | 629.6 | 337.0 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,405.5 | 752.0 | 1.87× faster |
| size | 3 elements | 224.0 | 119.7 | 1.87× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.0 | 599.0 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 470.0 | 251.0 | 1.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,199.0 | 639.0 | 1.88× faster |
| searchsorted | 1,024 elements | 13,614.2 | 7,255.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,528.0 | 3,476.5 | 1.88× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 464.0 | 247.0 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,219.0 | 2,245.5 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,022.5 | 543.5 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,101.5 | 585.0 | 1.88× faster |
| Output reuse: stack | 512 × 3, float64 | 7,332.8 | 3,889.8 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,369.5 | 725.5 | 1.89× faster |
| arcsinh | 3 elements | 417.0 | 220.8 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,438.0 | 760.3 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,418.0 | 2,862.5 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,062.5 | 2,146.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.5 | 580.5 | 1.89× faster |
| integer divide | 1,024 elements, int64 | 2,945.9 | 1,553.4 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,078.0 | 2,150.0 | 1.90× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 890.9 | 469.3 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,377.0 | 725.0 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 455.0 | 239.4 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,697.5 | 2,471.5 | 1.90× faster |
| atleast 2d | 3 elements | 479.5 | 252.0 | 1.90× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,022.5 | 537.0 | 1.90× faster |
| var | 3 elements | 9,022.0 | 4,736.1 | 1.90× faster |
| sinh | 3 elements | 411.5 | 215.7 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,546.5 | 810.5 | 1.91× faster |
| Array method: copy | 3 elements | 245.6 | 128.7 | 1.91× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 754.6 | 395.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,840.0 | 3,055.5 | 1.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,369.5 | 716.5 | 1.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 387.0 | 202.4 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,912.0 | 2,561.5 | 1.92× faster |
| integer operator.subtract | 1,024 elements, int64 | 776.4 | 404.8 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,538.0 | 2,362.0 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,790.0 | 1,451.5 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,723.5 | 2,975.0 | 1.92× faster |
| integer operator.less equal | 1,024 elements, int64 | 1,267.4 | 658.6 | 1.92× faster |
| Array method: flatten | 3 elements | 247.1 | 128.4 | 1.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.0 | 580.0 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 283.6 | 146.7 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,327.5 | 2,755.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,694.0 | 11,188.5 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,266.0 | 4,775.0 | 1.94× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 473.5 | 244.0 | 1.94× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,375.0 | 708.5 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,615.5 | 2,377.0 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,545.5 | 794.5 | 1.95× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 445.0 | 228.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,321.5 | 2,732.0 | 1.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 751.1 | 385.5 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,225.0 | 1,654.5 | 1.95× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 752.1 | 385.2 | 1.95× faster |
| bitwise not | 1,024 elements | 583.5 | 298.5 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,408.0 | 3,787.0 | 1.96× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,781.0 | 2,955.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,936.0 | 3,032.5 | 1.96× faster |
| fmin.different | 3 elements | 409.9 | 209.2 | 1.96× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,183.5 | 604.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,753.0 | 893.5 | 1.96× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.5 | 579.0 | 1.96× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.5 | 580.0 | 1.96× faster |
| degrees | 3 elements | 326.8 | 166.3 | 1.97× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,301.0 | 662.0 | 1.97× faster |
| Output reuse: rint | 8 × 3, float64 | 404.1 | 205.3 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,039.0 | 10,685.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,021.5 | 2,548.0 | 1.97× faster |
| true divide | 3 elements | 356.8 | 180.8 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,563.0 | 1,805.0 | 1.97× faster |
| logical or | 3 elements | 374.6 | 189.5 | 1.98× faster |
| sin out | 8 elements | 433.2 | 219.1 | 1.98× faster |
| nvarray | 1,024 elements | 331.7 | 167.7 | 1.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,244.5 | 2,145.5 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,401.0 | 2,223.0 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,173.0 | 2,105.5 | 1.98× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,148.0 | 579.0 | 1.98× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,276.0 | 2,156.5 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,979.5 | 2,508.0 | 1.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,926.5 | 2,981.5 | 1.99× faster |
| Array method: copy | 1,024 elements | 388.3 | 195.3 | 1.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,049.5 | 2,538.5 | 1.99× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 457.0 | 229.5 | 1.99× faster |
| integer pow | 3 elements, int64 | 365.1 | 183.3 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,408.5 | 1,709.5 | 1.99× faster |
| bitwise invert | 1,024 elements | 595.3 | 298.5 | 1.99× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,024.5 | 513.5 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.0 | 570.0 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 395.4 | 197.9 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,062.6 | 531.8 | 2.00× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,943.7 | 1,973.2 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,362.0 | 3,680.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,631.0 | 2,314.5 | 2.00× faster |
| logical xor | 3 elements | 381.8 | 190.8 | 2.00× faster |
| log1p | 3 elements | 394.3 | 197.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,563.0 | 10,770.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,130.0 | 564.0 | 2.00× faster |
| log10 | 3 elements | 398.6 | 198.8 | 2.01× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,371.5 | 683.5 | 2.01× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.0 | 549.5 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,513.0 | 11,208.5 | 2.01× faster |
| deg2rad | 3 elements | 327.5 | 163.0 | 2.01× faster |
| Output reuse: sqrt | 8 × 3, float64 | 382.8 | 190.5 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,187.5 | 1,586.0 | 2.01× faster |
| integer power | 3 elements, int64 | 365.8 | 181.9 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 396.5 | 197.0 | 2.01× faster |
| ptp | 1,024 elements | 2,519.5 | 1,251.5 | 2.01× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,088.5 | 2,527.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,847.0 | 2,902.5 | 2.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,120.5 | 556.0 | 2.02× faster |
| 2D vector addition | pre-existing rows | 398.6 | 197.6 | 2.02× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,083.0 | 2,519.0 | 2.02× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,248.0 | 1,111.5 | 2.02× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.5 | 547.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,255.0 | 2,597.5 | 2.02× faster |
| invert | 1,024 elements | 604.5 | 298.7 | 2.02× faster |
| divide | 3 elements | 365.9 | 180.8 | 2.02× faster |
| Output reuse: divide | 8 × 3, float64 | 660.8 | 326.5 | 2.02× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,029.0 | 1,496.5 | 2.02× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,048.5 | 1,505.5 | 2.02× faster |
| 3D vector component-wise multiplication | pre-existing rows | 398.8 | 196.9 | 2.03× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,140.0 | 562.5 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,186.0 | 584.5 | 2.03× faster |
| rint | 3 elements | 373.6 | 184.1 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,492.5 | 2,695.0 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,177.0 | 577.0 | 2.04× faster |
| cumprod | 1,024 elements | 5,180.1 | 2,539.2 | 2.04× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,311.0 | 1,620.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,494.0 | 2,198.5 | 2.04× faster |
| expm1 | 3 elements | 390.7 | 191.0 | 2.05× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,142.5 | 558.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,158.5 | 1,542.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,465.5 | 1,691.5 | 2.05× faster |
| arctan2 | 3 elements | 421.5 | 205.7 | 2.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,888.0 | 1,895.5 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,430.5 | 2,159.5 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,584.0 | 2,233.5 | 2.05× faster |
| Arguments: interp period | 512 elements | 16,312.1 | 7,930.6 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,742.5 | 2,304.0 | 2.06× faster |
| 3D vector addition | pre-existing rows | 408.0 | 198.2 | 2.06× faster |
| Output reuse: add | 8 × 3, float64 | 662.9 | 321.8 | 2.06× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,007.4 | 1,945.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,040.5 | 1,474.0 | 2.06× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,210.5 | 586.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,340.0 | 2,102.5 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,335.5 | 646.5 | 2.07× faster |
| nonzero | 1,024 elements | 2,901.3 | 1,404.4 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,189.0 | 575.5 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,846.5 | 1,375.5 | 2.07× faster |
| absolute | 1,024 elements | 627.8 | 303.0 | 2.07× faster |
| rad2deg | 3 elements | 341.7 | 164.9 | 2.07× faster |
| integer operator.invert | 1,024 elements, int64 | 603.5 | 291.1 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,854.5 | 3,302.5 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,515.5 | 1,693.0 | 2.08× faster |
| isneginf | 1,024 elements | 1,733.8 | 834.9 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,842.5 | 3,294.5 | 2.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.0 | 544.5 | 2.08× faster |
| operator.divmod | 3 elements | 1,036.8 | 499.1 | 2.08× faster |
| arange | 1,024 elements | 696.0 | 334.9 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,394.5 | 670.5 | 2.08× faster |
| exp | 3 elements | 387.0 | 185.9 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,201.5 | 1,536.5 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,707.5 | 1,778.5 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,022.0 | 1,446.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,068.0 | 1,467.5 | 2.09× faster |
| empty like | 1,024 elements | 326.8 | 156.3 | 2.09× faster |
| log2 | 3 elements | 389.8 | 186.4 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,160.0 | 1,508.5 | 2.09× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.5 | 532.0 | 2.10× faster |
| radians | 3 elements | 342.1 | 163.0 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 796.6 | 379.5 | 2.10× faster |
| log | 3 elements | 386.9 | 184.3 | 2.10× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,088.6 | 1,469.3 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,936.5 | 919.0 | 2.11× faster |
| Output reuse: vecdot | 8 × 3, float64 | 898.0 | 426.1 | 2.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,677.5 | 1,744.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,920.5 | 909.5 | 2.11× faster |
| Output reuse: sign | 8 × 3, float64 | 411.9 | 195.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,264.0 | 597.5 | 2.12× faster |
| arcsin | 3 elements | 389.9 | 184.3 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,461.0 | 2,106.5 | 2.12× faster |
| arctan | 3 elements | 389.6 | 183.9 | 2.12× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,703.8 | 13,548.0 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 385.5 | 181.9 | 2.12× faster |
| where(condition): 2d | 8 × 2 | 702.6 | 331.5 | 2.12× faster |
| Output reuse: multiply | 8 × 3, float64 | 669.8 | 315.9 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,655.0 | 2,191.5 | 2.12× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,625.0 | 1,705.5 | 2.13× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,171.5 | 550.5 | 2.13× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,442.0 | 5,841.8 | 2.13× faster |
| Output reuse: subtract | 8 × 3, float64 | 675.4 | 316.8 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,921.0 | 3,245.5 | 2.13× faster |
| integer divmod | 3 elements, int64 | 962.0 | 450.6 | 2.13× faster |
| arange | 3 elements | 358.3 | 167.8 | 2.14× faster |
| Output reuse: right shift | 8 × 3, int64 | 757.1 | 354.4 | 2.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,343.0 | 627.0 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,151.5 | 5,667.5 | 2.14× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,038.0 | 950.0 | 2.15× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,183.0 | 550.5 | 2.15× faster |
| prod | 1,024 elements | 2,460.9 | 1,141.6 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 739.5 | 342.5 | 2.16× faster |
| integer mod | 3 elements, int64 | 385.3 | 178.4 | 2.16× faster |
| integer remainder | 3 elements, int64 | 385.7 | 178.4 | 2.16× faster |
| right shift | 3 elements | 362.7 | 167.7 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,795.5 | 830.0 | 2.16× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,269.0 | 586.5 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,920.0 | 2,271.5 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,895.5 | 2,256.5 | 2.17× faster |
| minimum | 3 elements | 396.6 | 182.8 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,761.5 | 2,191.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,634.0 | 2,131.0 | 2.17× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,601.8 | 5,325.7 | 2.18× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.3 | 312.2 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 818.5 | 375.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,863.0 | 2,227.5 | 2.18× faster |
| Output reuse: isfinite | 8 × 3, float64 | 402.0 | 184.0 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,226.0 | 561.0 | 2.19× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,347.5 | 616.5 | 2.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,432.1 | 12,077.1 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,688.5 | 2,136.5 | 2.19× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.3 | 310.0 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,453.7 | 662.4 | 2.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,065.0 | 1,396.0 | 2.20× faster |
| Array method: flatten | 1,024 elements | 446.0 | 203.0 | 2.20× faster |
| copy | 3 elements | 435.2 | 197.9 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.0 | 570.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.0 | 584.5 | 2.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,827.5 | 2,194.0 | 2.20× faster |
| Output reuse: left shift | 8 × 3, int64 | 768.6 | 349.0 | 2.20× faster |
| bitwise and | 3 elements | 364.6 | 165.5 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 726.5 | 329.5 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,783.0 | 2,162.5 | 2.21× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.5 | 583.0 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 399.6 | 180.5 | 2.21× faster |
| Output reuse: invert | 8 × 3, int64 | 378.8 | 171.1 | 2.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,572.5 | 2,065.0 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,891.5 | 1,305.5 | 2.21× faster |
| integer not equal | 3 elements, int64 | 366.9 | 165.6 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,402.5 | 632.5 | 2.22× faster |
| hypot | 3 elements | 375.9 | 169.5 | 2.22× faster |
| integer less equal | 3 elements, int64 | 366.5 | 165.1 | 2.22× faster |
| flatnonzero | 1,024 elements | 3,334.7 | 1,502.2 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 899.0 | 404.5 | 2.22× faster |
| sqrt out | 8 elements | 375.5 | 168.9 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,741.5 | 1,682.0 | 2.22× faster |
| left shift | 3 elements | 369.5 | 166.1 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 826.5 | 371.5 | 2.22× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,306.0 | 586.5 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 739.5 | 332.0 | 2.23× faster |
| Output reuse: signbit | 8 × 3, float64 | 387.1 | 173.7 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,505.0 | 1,572.0 | 2.23× faster |
| integer equal | 3 elements, int64 | 367.0 | 164.6 | 2.23× faster |
| integer less | 3 elements, int64 | 366.8 | 164.5 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 368.4 | 165.1 | 2.23× faster |
| signbit | 3 elements | 380.6 | 170.5 | 2.23× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,299.5 | 582.0 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,232.5 | 1,447.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,311.0 | 1,481.0 | 2.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,644.0 | 1,182.5 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,203.5 | 1,432.0 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,193.0 | 533.0 | 2.24× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,476.3 | 2,446.2 | 2.24× faster |
| integer greater | 3 elements, int64 | 368.9 | 164.7 | 2.24× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,272.5 | 568.0 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.0 | 593.5 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,871.0 | 7,974.0 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 814.5 | 363.4 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,024.5 | 8,041.0 | 2.24× faster |
| Output reuse: round | 8 × 3, float64 | 927.8 | 413.9 | 2.24× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,315.0 | 586.5 | 2.24× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,328.5 | 592.5 | 2.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,355.0 | 604.0 | 2.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,725.0 | 1,212.0 | 2.25× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 853.3 | 379.5 | 2.25× faster |
| Output reuse: isinf | 8 × 3, float64 | 401.0 | 178.3 | 2.25× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,893.3 | 2,172.9 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,134.0 | 503.5 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,771.0 | 2,113.5 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 620.0 | 2.26× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,351.5 | 598.5 | 2.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,155.6 | 1,397.4 | 2.26× faster |
| not equal | 3 elements | 376.8 | 166.7 | 2.26× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,319.5 | 583.5 | 2.26× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,321.3 | 1,024.6 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,163.5 | 7,574.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,029.5 | 2,219.0 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,306.0 | 574.5 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 861.0 | 378.5 | 2.27× faster |
| isfinite | 3 elements | 391.9 | 172.2 | 2.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 684.5 | 300.5 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 879.0 | 385.5 | 2.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,181.0 | 517.5 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.0 | 563.5 | 2.28× faster |
| ceil | 3 elements | 338.5 | 148.1 | 2.29× faster |
| isnan | 3 elements | 391.2 | 171.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,204.5 | 526.5 | 2.29× faster |
| bitwise or | 3 elements | 378.4 | 165.4 | 2.29× faster |
| equal | 3 elements | 378.9 | 165.4 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 665.5 | 290.5 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 830.5 | 362.5 | 2.29× faster |
| Output reuse: fabs | 8 × 3, float64 | 397.5 | 173.5 | 2.29× faster |
| Output reuse: abs | 8 × 3, float64 | 395.2 | 172.1 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,750.5 | 762.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,409.0 | 1,483.0 | 2.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,321.5 | 574.5 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,318.5 | 571.0 | 2.31× faster |
| reshape | 1,024 elements | 632.4 | 273.5 | 2.31× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.0 | 576.0 | 2.31× faster |
| copysign | 1,024 elements | 1,297.1 | 560.8 | 2.31× faster |
| integer operator.add | 1,024 elements, int64 | 794.5 | 343.5 | 2.31× faster |
| diff | 1,024 elements | 2,381.2 | 1,028.1 | 2.32× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,332.5 | 575.0 | 2.32× faster |
| isinf | 3 elements | 393.3 | 169.7 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,805.5 | 1,209.5 | 2.32× faster |
| bitwise xor | 3 elements | 384.6 | 165.8 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,451.0 | 10,521.0 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,770.0 | 1,191.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 823.5 | 354.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,395.0 | 599.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 391.5 | 167.8 | 2.33× faster |
| integer subtract | 3 elements, int64 | 362.3 | 155.2 | 2.33× faster |
| sin | 3 elements | 341.8 | 146.4 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,232.0 | 527.0 | 2.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,811.0 | 1,202.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,899.0 | 7,649.0 | 2.34× faster |
| floor | 3 elements | 350.9 | 149.9 | 2.34× faster |
| integer multiply | 3 elements, int64 | 363.6 | 155.1 | 2.34× faster |
| transpose | 1 × 3 | 359.6 | 153.3 | 2.35× faster |
| cos | 3 elements | 342.5 | 145.9 | 2.35× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 777.5 | 331.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 907.0 | 386.0 | 2.35× faster |
| integer add | 3 elements, int64 | 362.9 | 154.4 | 2.35× faster |
| operator.floordiv | 3 elements | 412.4 | 175.4 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,135.0 | 2,182.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.5 | 2,166.5 | 2.35× faster |
| squared distance | 1,024 elements | 1,707.9 | 724.3 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 878.5 | 372.5 | 2.36× faster |
| transpose | 16 × 64 | 362.1 | 153.4 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,939.5 | 1,244.0 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 679.0 | 287.0 | 2.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,129.0 | 2,167.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 928.0 | 392.0 | 2.37× faster |
| logical and | 3 elements | 373.7 | 157.8 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,583.5 | 10,797.0 | 2.37× faster |
| all | 1,024 elements | 2,078.1 | 876.9 | 2.37× faster |
| 2D vector component-wise division | pre-existing rows | 385.6 | 162.7 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,025.0 | 1,275.6 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,582.5 | 1,510.5 | 2.37× faster |
| integer operator.remainder | 3 elements, int64 | 406.9 | 171.5 | 2.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,718.0 | 1,565.5 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,005.5 | 5,470.5 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,881.5 | 1,211.5 | 2.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,127.0 | 2,151.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,065.5 | 3,378.0 | 2.39× faster |
| less equal | 3 elements | 397.2 | 166.1 | 2.39× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 716.0 | 299.0 | 2.39× faster |
| greater equal | 3 elements | 394.9 | 164.9 | 2.39× faster |
| around.decimals | 3 elements | 2,443.8 | 1,019.9 | 2.40× faster |
| nonzero | 3 elements | 511.2 | 213.3 | 2.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,937.5 | 1,225.0 | 2.40× faster |
| 3D vector component-wise division | pre-existing rows | 395.2 | 164.8 | 2.40× faster |
| greater | 3 elements | 396.6 | 165.3 | 2.40× faster |
| integer power | 1,024 elements, int64 | 2,429.8 | 1,010.2 | 2.41× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 694.5 | 288.5 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,773.0 | 1,567.0 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,379.5 | 2,234.0 | 2.41× faster |
| round.decimals | 3 elements | 2,382.0 | 989.1 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 901.0 | 374.0 | 2.41× faster |
| integer operator.less | 1,024 elements, int64 | 1,586.2 | 658.0 | 2.41× faster |
| unravel index | 3 elements | 758.1 | 314.3 | 2.41× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,312.6 | 543.8 | 2.41× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,345.0 | 557.0 | 2.41× faster |
| integer pow | 1,024 elements, int64 | 2,429.6 | 1,006.1 | 2.41× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 727.5 | 301.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,969.5 | 10,742.0 | 2.42× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,475.0 | 609.5 | 2.42× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,371.5 | 566.5 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 869.0 | 358.5 | 2.42× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 761.5 | 314.0 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,323.5 | 545.5 | 2.43× faster |
| vstack | 1,024 elements | 2,306.1 | 950.1 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,394.5 | 574.0 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,339.0 | 551.0 | 2.43× faster |
| shape | 3 elements | 203.2 | 83.6 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.0 | 580.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,446.0 | 594.5 | 2.43× faster |
| shape | 1,024 elements | 204.5 | 84.0 | 2.43× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,802.6 | 740.2 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,030.5 | 10,266.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,527.0 | 1,856.5 | 2.44× faster |
| divmod | 3 elements | 955.8 | 391.8 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 805.5 | 330.0 | 2.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.0 | 583.5 | 2.44× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,416.5 | 580.0 | 2.44× faster |
| Array protocol: iter | 1,024 int64 elements | 29,122.8 | 11,909.3 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,473.0 | 2,237.0 | 2.45× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,460.0 | 596.5 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,219.0 | 3,348.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,916.5 | 1,594.0 | 2.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,764.0 | 717.5 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,209.0 | 491.5 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,005.5 | 1,220.0 | 2.46× faster |
| unique: return counts | 512 elements | 12,676.9 | 5,138.5 | 2.47× faster |
| tan | 3 elements | 360.3 | 145.9 | 2.47× faster |
| random.rand | 3 elements | 504.0 | 203.8 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,542.0 | 1,836.0 | 2.47× faster |
| integer operator.power | 1,024 elements, int64 | 2,402.5 | 968.8 | 2.48× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.8 | 159.1 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,898.0 | 1,570.0 | 2.48× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,486.0 | 598.0 | 2.48× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,062.7 | 2,438.8 | 2.49× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,337.5 | 537.5 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 441.5 | 2.49× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,443.5 | 579.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,538.5 | 2,219.5 | 2.50× faster |
| Output reuse: negative | 8 × 3, float64 | 424.3 | 169.9 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,361.5 | 1,345.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 663.0 | 265.0 | 2.50× faster |
| Array protocol: pickle | 3 int64 elements | 4,681.8 | 1,871.1 | 2.50× faster |
| Output reuse: take | 512 × 3, float64 | 3,618.4 | 1,444.9 | 2.50× faster |
| copy | 1,024 elements | 672.9 | 268.6 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,608.5 | 9,009.5 | 2.51× faster |
| isscalar | 1,024 elements | 677.2 | 269.8 | 2.51× faster |
| less | 3 elements | 414.8 | 165.2 | 2.51× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,120.5 | 1,242.5 | 2.51× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,417.0 | 564.0 | 2.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,136.2 | 849.7 | 2.51× faster |
| isscalar | 3 elements | 678.8 | 270.0 | 2.51× faster |
| integer operator.bitwise or | 3 elements, int64 | 397.2 | 157.9 | 2.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,406.5 | 559.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,825.0 | 9,449.0 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,517.5 | 1,789.5 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,330.0 | 526.5 | 2.53× faster |
| Output reuse: hypot | 8 × 3, float64 | 839.1 | 331.8 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,207.5 | 1,266.5 | 2.53× faster |
| positive | 3 elements | 335.2 | 132.2 | 2.54× faster |
| invert | 3 elements | 333.7 | 131.6 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,550.5 | 2,188.5 | 2.54× faster |
| bitwise invert | 3 elements | 334.0 | 131.6 | 2.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,085.0 | 1,215.0 | 2.54× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,842.5 | 1,907.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,543.0 | 2,182.5 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,399.5 | 551.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,549.0 | 2,181.0 | 2.54× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,473.8 | 578.3 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,651.5 | 1,431.5 | 2.55× faster |
| result type | 1,024 elements | 183.3 | 71.8 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,854.0 | 9,342.0 | 2.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,418.0 | 555.0 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,414.5 | 553.5 | 2.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,324.0 | 518.0 | 2.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,311.5 | 1,685.5 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,372.5 | 536.5 | 2.56× faster |
| integer operator.power | 3 elements, int64 | 406.5 | 158.8 | 2.56× faster |
| result type | 3 elements | 183.3 | 71.6 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,696.0 | 1,440.0 | 2.57× faster |
| arccos | 3 elements | 355.0 | 138.3 | 2.57× faster |
| frombuffer.offset | 3 elements | 479.4 | 186.7 | 2.57× faster |
| amax | 1,024 elements | 1,459.7 | 568.4 | 2.57× faster |
| sign | 3 elements | 341.7 | 133.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.5 | 1,225.5 | 2.57× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 720.9 | 280.2 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 727.0 | 281.5 | 2.58× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,393.5 | 539.5 | 2.58× faster |
| integer absolute | 3 elements, int64 | 332.2 | 128.6 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,096.0 | 1,198.0 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 764.5 | 295.0 | 2.59× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,338.0 | 1,673.5 | 2.59× faster |
| integer minimum | 3 elements, int64 | 373.3 | 143.9 | 2.59× faster |
| linspace: dtype=int64 | 512 samples | 7,256.6 | 2,793.5 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,392.0 | 9,002.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,704.0 | 2,194.5 | 2.60× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 957.7 | 368.3 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,336.0 | 513.5 | 2.60× faster |
| interp.unordered | 3 elements | 825.7 | 317.3 | 2.60× faster |
| operator.xor | 3 elements | 413.4 | 158.8 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,701.5 | 1,420.0 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,925.0 | 4,957.5 | 2.61× faster |
| interp | 3 elements | 803.6 | 308.1 | 2.61× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 713.0 | 272.5 | 2.62× faster |
| reshape | 3 elements | 655.9 | 250.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,183.0 | 1,215.5 | 2.62× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 767.0 | 292.5 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,012.5 | 1,528.0 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,379.0 | 525.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,327.0 | 1,266.5 | 2.63× faster |
| repeat | 1,024 elements | 2,868.3 | 1,090.3 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,314.5 | 499.5 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,780.5 | 1,435.5 | 2.63× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 608.8 | 230.7 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,373.0 | 1,657.0 | 2.64× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,352.0 | 512.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,250.5 | 473.5 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,768.5 | 1,423.5 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,757.5 | 1,419.0 | 2.65× faster |
| Arguments: tobytes order | 8 × 3, float64 | 396.1 | 149.5 | 2.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,755.5 | 2,172.0 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 396.1 | 149.3 | 2.65× faster |
| integer operator.subtract | 3 elements, int64 | 392.6 | 147.8 | 2.66× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,388.0 | 1,645.5 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,317.0 | 1,243.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,454.0 | 543.5 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,783.5 | 1,413.5 | 2.68× faster |
| amin | 1,024 elements | 1,518.0 | 566.4 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,367.0 | 1,625.5 | 2.69× faster |
| bitwise not | 3 elements | 353.8 | 131.6 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,386.5 | 1,631.0 | 2.69× faster |
| integer negative | 3 elements, int64 | 358.5 | 133.2 | 2.69× faster |
| operator.right shift | 3 elements | 423.7 | 157.4 | 2.69× faster |
| integer operator.not equal | 3 elements, int64 | 427.2 | 158.4 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,820.5 | 1,414.5 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 480.5 | 2.71× faster |
| frombuffer.offset | 1,024 elements | 493.7 | 182.2 | 2.71× faster |
| integer positive | 3 elements, int64 | 358.5 | 132.3 | 2.71× faster |
| integer operator.greater equal | 3 elements, int64 | 426.0 | 156.9 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,937.0 | 2,921.0 | 2.72× faster |
| integer operator.add | 3 elements, int64 | 396.5 | 145.9 | 2.72× faster |
| in-place mod | 3 elements | 916.0 | 337.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,355.0 | 1,234.0 | 2.72× faster |
| integer abs | 3 elements, int64 | 351.0 | 129.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,260.5 | 463.0 | 2.72× faster |
| integer maximum | 3 elements, int64 | 391.4 | 143.5 | 2.73× faster |
| operator.left shift | 3 elements | 428.0 | 156.8 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,345.5 | 492.0 | 2.73× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,865.5 | 5,427.5 | 2.74× faster |
| integer operator.equal | 3 elements, int64 | 430.8 | 157.2 | 2.74× faster |
| Output reuse: clip | 8 × 3, float64 | 1,805.5 | 658.3 | 2.74× faster |
| integer operator.greater | 3 elements, int64 | 429.6 | 156.6 | 2.74× faster |
| sqrt | 3 elements | 327.2 | 119.1 | 2.75× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,175.4 | 1,153.4 | 2.75× faster |
| Arguments: unique equal nan | 512 elements | 11,138.3 | 4,037.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,408.5 | 1,235.0 | 2.76× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,586.0 | 5,644.0 | 2.76× faster |
| logical not | 3 elements | 356.0 | 128.9 | 2.76× faster |
| count nonzero | 3 elements | 273.7 | 98.7 | 2.77× faster |
| dot | 1,024 elements | 639.0 | 230.0 | 2.78× faster |
| vstack | 3 elements | 1,789.2 | 642.0 | 2.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,959.5 | 1,419.0 | 2.79× faster |
| 3D vector absolute value | pre-existing rows | 343.3 | 123.0 | 2.79× faster |
| sort | 3 elements, non-monotonic | 782.9 | 280.5 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,347.5 | 482.5 | 2.79× faster |
| 2D vector absolute value | pre-existing rows | 343.9 | 123.0 | 2.80× faster |
| matmul | 1,024 elements | 938.8 | 335.5 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,353.0 | 482.5 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,438.5 | 512.5 | 2.81× faster |
| fliplr | 1,024 elements | 349.6 | 124.5 | 2.81× faster |
| integer operator.multiply | 3 elements, int64 | 412.5 | 146.7 | 2.81× faster |
| negative | 3 elements | 343.7 | 122.2 | 2.81× faster |
| fliplr | 3 elements | 350.0 | 124.2 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,062.5 | 5,340.0 | 2.82× faster |
| abs | 3 elements | 342.5 | 121.3 | 2.82× faster |
| broadcast arrays | 1,024 elements | 1,059.0 | 375.0 | 2.82× faster |
| 3D vector unary plus | pre-existing rows | 354.4 | 125.4 | 2.83× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,724.5 | 5,554.5 | 2.83× faster |
| absolute | 3 elements | 343.1 | 121.1 | 2.83× faster |
| integer operator.invert | 3 elements, int64 | 353.0 | 124.4 | 2.84× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,560.0 | 4,421.3 | 2.84× faster |
| diag | 3 elements | 1,005.6 | 353.4 | 2.85× faster |
| column stack | 3 elements | 1,621.4 | 567.9 | 2.86× faster |
| linspace: dtype=float64 | 512 samples | 5,608.5 | 1,962.1 | 2.86× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,823.3 | 637.5 | 2.86× faster |
| ones | 1,024 elements | 1,086.9 | 379.2 | 2.87× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 741.0 | 258.5 | 2.87× faster |
| integer divide | 3 elements, int64 | 848.3 | 295.9 | 2.87× faster |
| integer true divide | 3 elements, int64 | 849.8 | 296.3 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,775.5 | 1,314.0 | 2.87× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,202.1 | 418.2 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,376.0 | 477.5 | 2.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,346.0 | 466.5 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,314.0 | 2,184.5 | 2.89× faster |
| squared length | 1,024 elements | 664.5 | 229.9 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,543.0 | 1,570.0 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,524.5 | 2,248.5 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,434.0 | 1,526.0 | 2.91× faster |
| Arguments: index range | 512 × 3, float64 | 27,084.0 | 9,305.9 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,430.0 | 491.0 | 2.91× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,155.3 | 2,444.0 | 2.93× faster |
| integer operator.absolute | 3 elements, int64 | 350.4 | 119.6 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,414.0 | 1,503.0 | 2.94× faster |
| stack | 1,024 elements | 2,581.3 | 876.8 | 2.94× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,893.3 | 641.8 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,448.0 | 489.0 | 2.96× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 597.7 | 201.7 | 2.96× faster |
| isposinf | 1,024 elements | 2,164.9 | 729.7 | 2.97× faster |
| diag | 32 elements | 1,325.5 | 446.1 | 2.97× faster |
| flatnonzero | 3 elements | 889.6 | 299.0 | 2.98× faster |
| integer operator.negative | 3 elements, int64 | 370.9 | 124.6 | 2.98× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,429.0 | 1,487.5 | 2.98× faster |
| array equiv | 3 elements | 1,520.3 | 510.4 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,361.5 | 457.0 | 2.98× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,327.1 | 780.1 | 2.98× faster |
| 2D vector unary plus | pre-existing rows | 371.3 | 124.4 | 2.98× faster |
| operator.matmul | 1,024 elements | 885.4 | 296.6 | 2.99× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,771.0 | 2,602.5 | 2.99× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,054.8 | 1,021.4 | 2.99× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,923.6 | 643.1 | 2.99× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,780.5 | 2,599.5 | 2.99× faster |
| in-place floor divide | 3 elements | 958.0 | 320.0 | 2.99× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,534.5 | 1,514.5 | 2.99× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,438.0 | 1,480.0 | 3.00× faster |
| integer operator.positive | 3 elements, int64 | 367.2 | 122.3 | 3.00× faster |
| broadcast arrays | 3 elements | 1,075.1 | 358.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,864.0 | 1,282.5 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,367.0 | 453.0 | 3.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,334.5 | 442.0 | 3.02× faster |
| inner | 1,024 elements | 862.2 | 285.5 | 3.02× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,601.4 | 1,192.3 | 3.02× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,130.0 | 1,362.0 | 3.03× faster |
| distance | 1,024 elements | 2,276.1 | 750.5 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,822.5 | 1,590.0 | 3.03× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,305.5 | 430.0 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,853.5 | 1,268.0 | 3.04× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,811.0 | 1,254.0 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 690.0 | 226.8 | 3.04× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,500.7 | 493.2 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,038.5 | 1,326.5 | 3.04× faster |
| Output reuse: radians | 512 × 3, float64 | 2,451.2 | 804.5 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,854.5 | 1,262.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,969.0 | 1,298.0 | 3.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,429.0 | 466.5 | 3.06× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,530.3 | 1,805.3 | 3.06× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,468.5 | 1,458.5 | 3.06× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,818.8 | 3,196.9 | 3.07× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,176.0 | 382.5 | 3.07× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,235.6 | 726.9 | 3.08× faster |
| bool | scalar 1,024 | 256.5 | 83.4 | 3.08× faster |
| Output reuse: fmin | 8 × 3, float64 | 687.5 | 223.5 | 3.08× faster |
| bool | scalar 3 | 255.9 | 82.8 | 3.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,637.0 | 1,498.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,894.0 | 1,256.0 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,371.0 | 441.5 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,764.0 | 1,210.0 | 3.11× faster |
| eye | 2 × 2 | 1,022.2 | 328.3 | 3.11× faster |
| integer operator.true divide | 3 elements, int64 | 880.6 | 282.8 | 3.11× faster |
| integer positive | 1,024 elements, int64 | 596.2 | 191.2 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,796.0 | 1,216.5 | 3.12× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,675.1 | 1,176.6 | 3.12× faster |
| Output reuse: stack | 8 × 3, float64 | 2,293.8 | 733.0 | 3.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,068.0 | 1,614.0 | 3.14× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,913.5 | 608.3 | 3.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,370.0 | 1,388.5 | 3.15× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 365.8 | 116.2 | 3.15× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,182.5 | 374.5 | 3.16× faster |
| 2D vector negation | pre-existing rows | 365.4 | 115.4 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,051.5 | 1,279.5 | 3.17× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,095.7 | 344.8 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,079.0 | 1,283.5 | 3.18× faster |
| Array method: sum | 1,024 elements | 780.1 | 245.2 | 3.18× faster |
| array equal | 3 elements | 1,292.4 | 405.2 | 3.19× faster |
| 3D vector negation | pre-existing rows | 365.7 | 114.4 | 3.20× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,224.9 | 2,258.4 | 3.20× faster |
| radians | 1,024 elements | 1,765.9 | 550.6 | 3.21× faster |
| Arguments: searchsorted right | 512 elements | 972.8 | 303.1 | 3.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,377.0 | 429.0 | 3.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,524.5 | 1,409.5 | 3.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,573.5 | 1,424.5 | 3.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,611.5 | 1,433.5 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,254.5 | 3,808.5 | 3.22× faster |
| deg2rad | 1,024 elements | 1,770.3 | 549.9 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,421.0 | 1,372.5 | 3.22× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,359.5 | 1,352.5 | 3.22× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,342.5 | 416.0 | 3.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,597.0 | 1,423.5 | 3.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,613.5 | 1,428.0 | 3.23× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,140.5 | 1,280.0 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,595.0 | 1,419.0 | 3.24× faster |
| moveaxis | 1 × 3 | 2,048.1 | 632.4 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,480.0 | 3,543.0 | 3.24× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,260.9 | 695.9 | 3.25× faster |
| linspace: dtype=bool | 512 samples | 6,384.8 | 1,964.5 | 3.25× faster |
| in-place power | 3 elements | 445.5 | 137.0 | 3.25× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,844.7 | 873.4 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,612.5 | 1,415.5 | 3.26× faster |
| moveaxis | 16 × 64 | 2,058.1 | 631.5 | 3.26× faster |
| in-place bitwise or | 1,024 elements | 1,136.0 | 348.0 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,363.0 | 417.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,499.0 | 3,822.0 | 3.27× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 681.2 | 208.3 | 3.27× faster |
| take | 3 elements | 822.5 | 251.5 | 3.27× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,890.9 | 882.2 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,460.0 | 444.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,211.5 | 1,885.0 | 3.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,150.5 | 1,866.0 | 3.30× faster |
| Array method: max | 3 elements | 545.5 | 165.4 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,827.0 | 3,583.0 | 3.30× faster |
| diff | 3 elements | 1,742.3 | 527.6 | 3.30× faster |
| Array method: prod | 3 elements | 711.0 | 215.3 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.5 | 1,350.0 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,123.5 | 340.0 | 3.30× faster |
| Output reuse: fmax | 8 × 3, float64 | 685.1 | 207.2 | 3.31× faster |
| 2D vector addition | indexed row, tuple as right operand | 842.5 | 253.8 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,431.5 | 431.0 | 3.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,518.0 | 1,058.4 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,620.5 | 3,494.5 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,397.5 | 420.0 | 3.33× faster |
| full | 1,024 elements | 994.1 | 298.3 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,445.0 | 3,733.5 | 3.33× faster |
| eye | 32 × 32 | 1,406.2 | 421.4 | 3.34× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,396.5 | 716.2 | 3.35× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,911.0 | 570.6 | 3.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,641.9 | 1,087.3 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,595.5 | 3,756.0 | 3.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,226.5 | 1,254.5 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,715.0 | 3,476.5 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,501.0 | 1,332.5 | 3.38× faster |
| Array method: min | 3 elements | 547.3 | 162.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,772.0 | 3,186.5 | 3.38× faster |
| Output reuse: not equal | 8 × 3, float64 | 662.4 | 195.6 | 3.39× faster |
| in-place bitwise and | 1,024 elements | 1,149.0 | 339.0 | 3.39× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,258.3 | 7,742.7 | 3.39× faster |
| Output reuse: positive | 512 × 3, float64 | 1,007.3 | 296.7 | 3.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,868.7 | 549.0 | 3.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,537.4 | 451.6 | 3.40× faster |
| Output reuse: argmax | 8 × 3, float64 | 892.5 | 262.0 | 3.41× faster |
| ones like | 1,024 elements | 1,415.8 | 415.6 | 3.41× faster |
| in-place bitwise xor | 1,024 elements | 1,149.5 | 337.0 | 3.41× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,235.5 | 1,241.5 | 3.41× faster |
| Output reuse: argmin | 8 × 3, float64 | 888.4 | 260.4 | 3.41× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,519.9 | 445.4 | 3.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,405.5 | 411.5 | 3.42× faster |
| Array method: any | 3 elements | 1,224.2 | 358.3 | 3.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,406.5 | 411.5 | 3.42× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,527.0 | 446.2 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,079.5 | 3,233.0 | 3.43× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,399.5 | 408.0 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,481.5 | 1,306.5 | 3.43× faster |
| cumsum | 1,024 elements | 4,023.2 | 1,171.0 | 3.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,954.4 | 568.7 | 3.44× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,387.0 | 402.5 | 3.45× faster |
| full like | 1,024 elements | 1,178.5 | 341.8 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,998.0 | 3,465.5 | 3.46× faster |
| Output reuse: equal | 8 × 3, float64 | 658.9 | 190.3 | 3.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,408.0 | 405.0 | 3.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,439.0 | 413.5 | 3.48× faster |
| Output reuse: greater equal | 8 × 3, float64 | 664.2 | 190.4 | 3.49× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,386.5 | 3,824.5 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,826.0 | 3,377.0 | 3.50× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,435.0 | 694.5 | 3.51× faster |
| integer operator.positive | 1,024 elements, int64 | 637.3 | 181.6 | 3.51× faster |
| Output reuse: greater | 8 × 3, float64 | 663.2 | 188.9 | 3.51× faster |
| intp | scalar 3 | 289.4 | 82.4 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,568.0 | 3,284.0 | 3.52× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,203.5 | 341.5 | 3.52× faster |
| outer | 1,024 elements | 12,240.0 | 3,473.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,683.5 | 3,314.5 | 3.52× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,793.0 | 1,075.5 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,004.0 | 3,118.5 | 3.53× faster |
| cross | 1,024 × 3 | 22,916.1 | 6,493.9 | 3.53× faster |
| int64 | scalar 1,024 | 289.6 | 82.0 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,153.0 | 3,724.0 | 3.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,871.5 | 3,360.5 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,100.5 | 3,138.0 | 3.54× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,272.2 | 923.6 | 3.54× faster |
| ix  | 1,024 elements | 1,902.5 | 536.8 | 3.54× faster |
| Output reuse: copysign | 8 × 3, float64 | 665.6 | 187.7 | 3.55× faster |
| intp | scalar 1,024 | 289.3 | 81.5 | 3.55× faster |
| Output reuse: less | 8 × 3, float64 | 670.3 | 188.7 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,234.0 | 3,443.5 | 3.55× faster |
| Arguments: index range | 8 × 3, float64 | 2,241.8 | 630.7 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,851.5 | 1,081.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,122.0 | 595.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,466.0 | 3,769.0 | 3.57× faster |
| Output reuse: less equal | 8 × 3, float64 | 666.2 | 186.0 | 3.58× faster |
| where(condition): 2d | 512 × 2 | 5,509.9 | 1,535.9 | 3.59× faster |
| trace | 32 × 32 | 1,106.3 | 308.3 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 874.5 | 243.5 | 3.59× faster |
| int64 | scalar 3 | 289.9 | 80.7 | 3.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,636.0 | 1,290.5 | 3.59× faster |
| rollaxis | 1 × 3 | 631.6 | 175.8 | 3.59× faster |
| nanmax | 1,024 elements, finite/NaN | 3,211.5 | 893.4 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,628.0 | 1,284.5 | 3.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,251.2 | 1,731.3 | 3.61× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,921.0 | 1,084.5 | 3.62× faster |
| rollaxis | 16 × 64 | 638.3 | 176.3 | 3.62× faster |
| 2D vector addition | indexed row, tuple as left operand | 842.9 | 232.8 | 3.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,878.0 | 1,347.0 | 3.62× faster |
| ravel multi index | 3 elements | 958.1 | 264.5 | 3.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,946.5 | 1,363.5 | 3.63× faster |
| stack | 3 elements | 1,871.0 | 513.9 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,978.0 | 3,013.0 | 3.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,875.0 | 1,334.5 | 3.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,972.0 | 1,085.0 | 3.66× faster |
| linspace: retstep=True | 512 samples | 5,206.5 | 1,412.6 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,761.5 | 3,727.0 | 3.69× faster |
| linspace: endpoint=False | 512 samples | 4,604.2 | 1,245.0 | 3.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,551.0 | 1,228.0 | 3.71× faster |
| Array protocol: iter | 3 int64 elements | 570.1 | 153.8 | 3.71× faster |
| trace | 1 × 3 | 1,077.2 | 290.6 | 3.71× faster |
| hstack | 1,024 elements | 1,940.7 | 523.2 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,245.0 | 604.5 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,402.0 | 646.0 | 3.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,358.0 | 633.0 | 3.73× faster |
| ix  | 3 elements | 1,930.7 | 518.1 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,816.5 | 2,902.5 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,665.0 | 1,251.5 | 3.73× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,083.5 | 558.5 | 3.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,984.0 | 3,477.0 | 3.73× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,545.0 | 413.5 | 3.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,311.5 | 618.5 | 3.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,859.5 | 3,430.0 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,658.5 | 3,374.0 | 3.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,412.5 | 1,442.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,457.5 | 650.5 | 3.78× faster |
| expand dims | 3 elements | 1,231.3 | 325.9 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,807.0 | 3,388.5 | 3.78× faster |
| 3D vector addition | indexed row, tuple as right operand | 874.9 | 231.2 | 3.78× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,730.3 | 457.0 | 3.79× faster |
| expand dims | 1,024 elements | 1,235.5 | 325.8 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,078.5 | 1,339.0 | 3.79× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,110.4 | 556.3 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 873.9 | 230.0 | 3.80× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,464.5 | 1,436.0 | 3.81× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,489.0 | 653.5 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,834.5 | 1,792.5 | 3.81× faster |
| Output reuse: sum | 512 × 3, float64 | 8,853.0 | 2,314.0 | 3.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,217.0 | 578.0 | 3.84× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,330.5 | 607.0 | 3.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,685.0 | 1,479.5 | 3.84× faster |
| nanmin | 1,024 elements, finite/NaN | 3,093.8 | 804.4 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,966.0 | 1,290.5 | 3.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,452.0 | 1,416.5 | 3.85× faster |
| argwhere | 1,024 elements | 5,274.4 | 1,369.7 | 3.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,731.5 | 1,484.5 | 3.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,682.0 | 1,471.0 | 3.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,224.5 | 575.0 | 3.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,394.0 | 616.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,839.0 | 1,502.0 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,539.0 | 1,423.5 | 3.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,175.5 | 559.0 | 3.89× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,367.0 | 606.5 | 3.90× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,559.5 | 655.0 | 3.91× faster |
| unique: return index | 512 elements | 14,634.4 | 3,741.1 | 3.91× faster |
| 3D vector addition | indexed row, tuple as left operand | 907.2 | 231.8 | 3.91× faster |
| Arguments: searchsorted right | 8 elements | 950.8 | 242.7 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 870.3 | 221.5 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,901.0 | 1,246.0 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,125.5 | 1,303.0 | 3.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,423.5 | 615.0 | 3.94× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,739.5 | 439.8 | 3.96× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,209.5 | 305.5 | 3.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,351.5 | 1,348.5 | 3.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 895.0 | 225.3 | 3.97× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,305.5 | 579.0 | 3.98× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,814.0 | 1,460.0 | 3.98× faster |
| identity | 2 × 2 | 1,418.5 | 356.1 | 3.98× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,452.5 | 615.5 | 3.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,252.0 | 565.0 | 3.99× faster |
| degrees | 1,024 elements | 1,767.3 | 443.3 | 3.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 921.6 | 230.6 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,276.5 | 569.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 879.5 | 219.5 | 4.01× faster |
| rad2deg | 1,024 elements | 1,759.1 | 438.9 | 4.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,359.0 | 588.0 | 4.01× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,562.0 | 638.5 | 4.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,320.0 | 578.0 | 4.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 912.4 | 227.3 | 4.01× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,139.0 | 531.5 | 4.02× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,334.5 | 580.0 | 4.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 882.9 | 219.0 | 4.03× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,343.5 | 578.5 | 4.05× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,355.0 | 581.0 | 4.05× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,242.0 | 1,292.0 | 4.06× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,378.0 | 584.5 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,287.5 | 562.0 | 4.07× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,183.0 | 536.0 | 4.07× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,254.0 | 553.0 | 4.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,413.0 | 592.0 | 4.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,491.0 | 610.5 | 4.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,457.0 | 601.5 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,158.0 | 528.0 | 4.09× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 930.6 | 227.4 | 4.09× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,186.0 | 534.0 | 4.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,655.5 | 1,380.5 | 4.10× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,241.5 | 547.0 | 4.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,449.0 | 1,329.0 | 4.10× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,274.5 | 554.5 | 4.10× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,403.0 | 585.5 | 4.10× faster |
| broadcast shapes | 3 elements | 1,112.7 | 271.0 | 4.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,875.5 | 700.2 | 4.11× faster |
| broadcast shapes | 1,024 elements | 1,109.1 | 270.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,464.5 | 599.5 | 4.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,429.0 | 590.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,273.5 | 1,280.5 | 4.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 868.0 | 210.5 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,472.0 | 1,326.0 | 4.13× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,445.5 | 592.5 | 4.13× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,570.0 | 622.0 | 4.13× faster |
| meshgrid | two 32-element vectors | 11,379.5 | 2,753.7 | 4.13× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,314.0 | 559.0 | 4.14× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,190.3 | 287.4 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,307.0 | 557.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,123.5 | 512.5 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,369.5 | 571.5 | 4.15× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 906.8 | 218.2 | 4.16× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 923.5 | 222.0 | 4.16× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,340.9 | 3,204.1 | 4.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,374.5 | 570.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,149.0 | 1,236.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,528.5 | 1,087.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,285.0 | 1,267.5 | 4.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,381.5 | 1,290.5 | 4.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,246.0 | 538.5 | 4.17× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 884.5 | 212.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,524.5 | 605.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,520.0 | 603.5 | 4.18× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,399.5 | 574.5 | 4.18× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,026.0 | 484.5 | 4.18× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,455.5 | 587.0 | 4.18× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,414.0 | 577.0 | 4.18× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 587.5 | 4.18× faster |
| identity | 32 × 32 | 1,858.6 | 444.1 | 4.19× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,281.5 | 545.0 | 4.19× faster |
| full | 3 elements | 710.9 | 169.6 | 4.19× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,520.5 | 601.0 | 4.19× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,162.5 | 276.9 | 4.20× faster |
| full like | 3 elements | 896.8 | 213.1 | 4.21× faster |
| repeat | 3 elements | 825.9 | 196.2 | 4.21× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,698.5 | 1,353.5 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,291.0 | 541.5 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,288.0 | 1,248.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,456.5 | 579.0 | 4.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,742.5 | 1,351.5 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,070.0 | 1,192.0 | 4.25× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,185.2 | 278.1 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,301.0 | 1,476.5 | 4.27× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,430.0 | 567.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,191.5 | 1,212.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,304.5 | 538.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,304.5 | 538.0 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,108.0 | 492.0 | 4.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,281.0 | 532.0 | 4.29× faster |
| fabs | 1,024 elements | 1,801.6 | 420.1 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,612.0 | 609.0 | 4.29× faster |
| positive | 1,024 elements | 841.1 | 196.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,452.0 | 571.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,270.0 | 528.0 | 4.30× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,866.1 | 432.4 | 4.32× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,391.7 | 785.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,444.5 | 565.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,395.5 | 553.5 | 4.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,528.5 | 584.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,413.0 | 1,246.0 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,121.5 | 1,177.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,273.0 | 522.0 | 4.35× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,368.0 | 314.0 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,265.0 | 518.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,451.5 | 561.0 | 4.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,243.0 | 513.0 | 4.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,563.0 | 1,042.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,427.0 | 554.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,227.0 | 508.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,229.5 | 508.5 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,383.0 | 543.5 | 4.38× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,730.4 | 394.6 | 4.39× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,293.3 | 749.7 | 4.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,383.8 | 769.9 | 4.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,222.0 | 505.5 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,416.0 | 549.5 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,310.0 | 1,207.5 | 4.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,375.9 | 767.5 | 4.40× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,455.5 | 558.0 | 4.40× faster |
| broadcast to | 1,024 elements | 2,063.9 | 468.9 | 4.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,856.0 | 1,103.0 | 4.40× faster |
| vecdot | 3 elements | 690.8 | 156.8 | 4.41× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 921.5 | 209.0 | 4.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,617.5 | 1,274.0 | 4.41× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,225.5 | 503.5 | 4.42× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,809.9 | 634.3 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,260.0 | 510.0 | 4.43× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,358.5 | 306.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,153.5 | 1,159.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,842.0 | 1,088.0 | 4.45× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 950.5 | 213.5 | 4.45× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,328.0 | 522.5 | 4.46× faster |
| broadcast to | 3 elements | 2,079.0 | 466.5 | 4.46× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,209.0 | 495.5 | 4.46× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,336.5 | 523.5 | 4.46× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,292.5 | 513.5 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,464.5 | 551.5 | 4.47× faster |
| determinant | 32 × 32 | 9,619.9 | 2,148.4 | 4.48× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,852.0 | 636.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,436.0 | 1,212.0 | 4.49× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,510.5 | 559.5 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,139.5 | 476.5 | 4.49× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,013.4 | 448.2 | 4.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,833.0 | 630.5 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,263.0 | 503.5 | 4.49× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,343.5 | 521.0 | 4.50× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,865.1 | 414.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,247.0 | 498.5 | 4.51× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.5 | 554.5 | 4.51× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,337.5 | 517.5 | 4.52× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,908.0 | 1,086.5 | 4.52× faster |
| linalg.det | 32 × 32 | 9,602.7 | 2,125.3 | 4.52× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,506.5 | 553.5 | 4.53× faster |
| Output reuse: std | 512 × 3, float64 | 29,102.5 | 6,410.0 | 4.54× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,692.8 | 591.5 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,207.0 | 484.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,308.5 | 506.0 | 4.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,750.4 | 602.8 | 4.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,541.0 | 555.5 | 4.57× faster |
| Array method: any | 1,024 elements | 1,490.7 | 325.1 | 4.59× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,561.0 | 557.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,657.5 | 1,013.0 | 4.60× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,424.0 | 527.0 | 4.60× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,158.2 | 1,119.4 | 4.61× faster |
| where | 3 elements | 818.6 | 177.6 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,428.5 | 526.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,359.5 | 510.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,609.5 | 996.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,543.5 | 549.5 | 4.63× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 930.7 | 201.0 | 4.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,989.5 | 1,077.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,426.0 | 523.0 | 4.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,790.0 | 6,186.0 | 4.65× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,525.5 | 542.5 | 4.66× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,187.9 | 1,113.4 | 4.66× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,310.0 | 495.5 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,281.0 | 489.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,526.0 | 541.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,479.5 | 531.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,408.0 | 514.5 | 4.68× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,811.0 | 6,153.5 | 4.68× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,534.5 | 541.0 | 4.68× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,316.0 | 494.0 | 4.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,909.5 | 1,256.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,921.0 | 620.5 | 4.71× faster |
| 2D vector addition | existing row, tuple as left operand | 705.2 | 149.4 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,214.5 | 468.5 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,544.0 | 538.0 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,112.0 | 235.0 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 697.3 | 147.3 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,503.0 | 528.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,529.5 | 533.5 | 4.74× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,195.7 | 2,148.4 | 4.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,338.0 | 492.5 | 4.75× faster |
| 2D vector subtraction | existing row, tuple as left operand | 714.0 | 150.4 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,439.5 | 513.0 | 4.76× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,495.5 | 523.0 | 4.77× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,257.0 | 1,937.4 | 4.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,410.0 | 504.0 | 4.78× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,057.9 | 1,685.0 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,528.0 | 528.5 | 4.78× faster |
| array split | 1,024 elements | 5,848.6 | 1,222.3 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,200.5 | 459.5 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,458.5 | 513.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,349.0 | 490.0 | 4.79× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,437.5 | 508.0 | 4.80× faster |
| Output reuse: mean | 512 × 3, float64 | 11,367.9 | 2,367.7 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,508.5 | 521.0 | 4.81× faster |
| 2D vector addition | existing row, tuple as right operand | 699.6 | 145.0 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 702.0 | 145.3 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 714.1 | 147.7 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,602.0 | 538.0 | 4.84× faster |
| matmul | 3 elements | 809.8 | 167.4 | 4.84× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,302.0 | 268.5 | 4.85× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,968.6 | 6,180.1 | 4.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,288.5 | 265.0 | 4.86× faster |
| Output reuse: var | 512 × 3, float64 | 28,019.1 | 5,756.4 | 4.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,348.5 | 480.5 | 4.89× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,400.0 | 491.0 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 724.9 | 148.2 | 4.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,877.5 | 996.0 | 4.90× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,831.1 | 781.5 | 4.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,790.0 | 568.9 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,152.5 | 235.0 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,143.0 | 233.0 | 4.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 708.4 | 144.2 | 4.91× faster |
| outer | 3 elements | 1,785.5 | 362.9 | 4.92× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,220.5 | 248.0 | 4.92× faster |
| 3D vector addition | existing row, tuple as left operand | 739.7 | 150.2 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,309.5 | 468.5 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,201.0 | 243.5 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as left operand | 745.6 | 150.9 | 4.94× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,543.5 | 514.0 | 4.95× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,282.3 | 258.8 | 4.95× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,311.0 | 466.0 | 4.96× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,427.3 | 6,132.9 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,501.0 | 503.5 | 4.97× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,168.0 | 235.0 | 4.97× faster |
| Arguments: std correction | 512 × 3, float64 | 29,865.7 | 6,006.5 | 4.97× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,450.5 | 492.5 | 4.98× faster |
| interp.unordered | 1,024 elements | 61,376.2 | 12,334.3 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 740.6 | 148.7 | 4.98× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 701.3 | 140.3 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,678.5 | 930.5 | 5.03× faster |
| 3D vector subtraction | existing row, tuple as right operand | 736.2 | 145.7 | 5.05× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,373.0 | 469.5 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,190.5 | 235.5 | 5.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 740.6 | 146.1 | 5.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 719.5 | 141.8 | 5.07× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,142.0 | 225.0 | 5.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,428.5 | 1,265.5 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,502.0 | 492.5 | 5.08× faster |
| Array protocol: repr | 1,024 int64 elements | 29,756.2 | 5,853.8 | 5.08× faster |
| array split | 3 elements | 5,076.1 | 997.2 | 5.09× faster |
| 3D vector addition | existing row, tuple as right operand | 742.5 | 145.8 | 5.09× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,359.0 | 463.0 | 5.10× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,599.7 | 5,607.6 | 5.10× faster |
| Arguments: var correction | 512 × 3, float64 | 28,254.0 | 5,525.5 | 5.11× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,742.9 | 536.3 | 5.11× faster |
| std | 1,024 elements | 11,411.0 | 2,221.8 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,185.5 | 230.5 | 5.14× faster |
| searchsorted | 3 elements | 881.4 | 171.3 | 5.15× faster |
| Array method: mean | 1,024 elements | 2,361.8 | 458.4 | 5.15× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,175.5 | 228.0 | 5.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,959.5 | 4,828.0 | 5.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,845.6 | 548.8 | 5.19× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,561.5 | 494.0 | 5.19× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,795.8 | 536.7 | 5.21× faster |
| split | 1,024 elements | 6,281.7 | 1,205.5 | 5.21× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,264.5 | 242.5 | 5.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,289.5 | 4,639.0 | 5.24× faster |
| Array method: sum | 3 elements | 547.3 | 104.5 | 5.24× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,450.0 | 467.0 | 5.25× faster |
| nansum | 1,024 elements, finite/NaN | 7,129.8 | 1,353.0 | 5.27× faster |
| zeros like: dtype=bool | 8 elements | 1,042.3 | 197.6 | 5.27× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,047.1 | 5,503.5 | 5.28× faster |
| linspace | 1,024 elements | 5,280.0 | 996.0 | 5.30× faster |
| meshgrid | two 3-element vectors | 10,199.1 | 1,923.7 | 5.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,442.0 | 458.5 | 5.33× faster |
| integer operator.matmul | 3 elements, int64 | 766.6 | 143.7 | 5.33× faster |
| split | 3 elements | 5,659.0 | 1,051.7 | 5.38× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,418.5 | 445.1 | 5.43× faster |
| Arguments: interp period | 8 elements | 8,850.6 | 1,625.8 | 5.44× faster |
| array | 1,024 elements | 30,631.7 | 5,618.2 | 5.45× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,448.1 | 998.4 | 5.46× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,547.2 | 1,565.8 | 5.46× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,492.7 | 449.0 | 5.55× faster |
| argsort | 3 elements, non-monotonic | 1,145.6 | 203.8 | 5.62× faster |
| zeros like: dtype=int | 8 elements | 1,064.2 | 188.7 | 5.64× faster |
| zeros like: dtype=float | 8 elements | 1,058.1 | 187.4 | 5.65× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,174.3 | 381.9 | 5.69× faster |
| zeros like: dtype=bool | 512 elements | 1,145.2 | 199.9 | 5.73× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,828.8 | 3,926.0 | 5.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,543.0 | 436.0 | 5.83× faster |
| around | 3 elements | 1,005.4 | 171.3 | 5.87× faster |
| operator.matmul | 3 elements | 764.4 | 129.8 | 5.89× faster |
| 2D vector cross product | pre-existing rows | 443.9 | 75.3 | 5.90× faster |
| interp.periodic | 3 elements | 8,921.8 | 1,512.8 | 5.90× faster |
| argmin | 3 elements | 908.9 | 153.4 | 5.93× faster |
| zeros like: dtype=int | 512 elements | 1,301.9 | 219.5 | 5.93× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,152.3 | 868.5 | 5.93× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,549.4 | 11,335.7 | 5.96× faster |
| argmax | 3 elements | 913.2 | 153.2 | 5.96× faster |
| in-place bitwise and | 3 elements | 883.5 | 148.0 | 5.97× faster |
| in-place bitwise or | 3 elements | 888.0 | 147.0 | 6.04× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,631.0 | 599.5 | 6.06× faster |
| inner | 3 elements | 726.7 | 119.9 | 6.06× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,239.2 | 11,254.9 | 6.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,661.5 | 603.5 | 6.07× faster |
| zeros like: dtype=float | 512 elements | 1,322.0 | 217.5 | 6.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 14,308.2 | 2,353.6 | 6.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,484.5 | 405.5 | 6.13× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,313.0 | 377.0 | 6.14× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,716.4 | 279.3 | 6.15× faster |
| isclose | 1,024 elements | 17,328.1 | 2,816.6 | 6.15× faster |
| sum | 1,024 elements | 1,567.2 | 254.3 | 6.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,432.5 | 393.0 | 6.19× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 14,634.5 | 2,363.3 | 6.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,548.5 | 572.0 | 6.20× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,084.4 | 979.9 | 6.21× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,164.2 | 3,245.9 | 6.21× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,268.0 | 2,916.5 | 6.26× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,302.5 | 363.0 | 6.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,210.5 | 663.7 | 6.34× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,531.0 | 398.2 | 6.36× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,270.8 | 661.4 | 6.46× faster |
| tile | 1,024 elements | 2,795.9 | 432.4 | 6.47× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,771.4 | 273.6 | 6.47× faster |
| ptp | 3 elements | 2,042.4 | 315.4 | 6.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,221.5 | 343.0 | 6.48× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,020.3 | 2,006.4 | 6.49× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,667.2 | 256.1 | 6.51× faster |
| hstack | 3 elements | 1,225.9 | 188.3 | 6.51× faster |
| in-place right shift | 3 elements | 905.0 | 139.0 | 6.51× faster |
| in-place left shift | 3 elements | 937.0 | 143.0 | 6.55× faster |
| in-place bitwise xor | 3 elements | 914.5 | 139.0 | 6.58× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,649.1 | 249.1 | 6.62× faster |
| ones like | 3 elements | 1,085.8 | 163.6 | 6.64× faster |
| Array method: mean | 3 elements | 2,073.7 | 311.6 | 6.66× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,723.6 | 9,422.4 | 6.66× faster |
| Output reuse: all | 512 × 3, float64 | 8,343.6 | 1,237.3 | 6.74× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,209.0 | 327.5 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,431.0 | 360.0 | 6.75× faster |
| Output reuse: cumsum | 512 × 3, float64 | 13,152.8 | 1,947.5 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,383.0 | 352.0 | 6.77× faster |
| Output reuse: cumprod | 512 × 3, float64 | 13,302.4 | 1,960.7 | 6.78× faster |
| round | 3 elements | 877.3 | 128.4 | 6.83× faster |
| Output reuse: prod | 8 × 3, float64 | 1,804.5 | 263.7 | 6.84× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,937.5 | 5,388.9 | 6.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,252.0 | 328.5 | 6.86× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,124.2 | 4,661.5 | 6.89× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,257.6 | 616.6 | 6.90× faster |
| Arguments: unique options | 512 elements | 31,154.4 | 4,508.1 | 6.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,892.5 | 418.5 | 6.91× faster |
| random.uniform | 3 elements | 1,697.7 | 245.3 | 6.92× faster |
| Output reuse: sum | 8 × 3, float64 | 1,854.2 | 267.9 | 6.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,397.5 | 345.0 | 6.95× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,250.5 | 323.5 | 6.96× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,244.4 | 178.5 | 6.97× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,396.1 | 629.4 | 6.98× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,429.8 | 203.4 | 7.03× faster |
| Array method: all | 3 elements | 1,448.7 | 205.5 | 7.05× faster |
| ravel multi index | 1,024 elements | 5,913.3 | 836.7 | 7.07× faster |
| indices | 2 × 2 | 2,204.8 | 309.9 | 7.11× faster |
| zeros like | 1,024 elements | 1,253.0 | 176.1 | 7.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,238.5 | 313.5 | 7.14× faster |
| linspace: dtype=int64 | 8 samples | 5,696.4 | 793.8 | 7.18× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,941.7 | 2,749.6 | 7.25× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 69,268.9 | 9,549.2 | 7.25× faster |
| isneginf | 3 elements | 1,224.8 | 168.1 | 7.29× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,936.8 | 1,216.0 | 7.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,555.0 | 1,561.0 | 7.40× faster |
| Output reuse: all | 8 × 3, float64 | 1,807.1 | 242.8 | 7.44× faster |
| Output reuse: amin | 512 × 3, float64 | 18,788.0 | 2,520.1 | 7.46× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,469.0 | 329.0 | 7.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,666.5 | 620.9 | 7.52× faster |
| ones | 3 elements | 810.0 | 107.4 | 7.54× faster |
| clip | 3 elements | 1,708.4 | 223.1 | 7.66× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,617.5 | 209.7 | 7.71× faster |
| Output reuse: amin | 8 × 3, float64 | 2,057.3 | 266.4 | 7.72× faster |
| Output reuse: amax | 8 × 3, float64 | 2,032.0 | 263.0 | 7.73× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,856.5 | 625.6 | 7.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,590.5 | 1,997.0 | 7.81× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,854.9 | 620.9 | 7.82× faster |
| 3D vector dot product | pre-existing rows | 539.9 | 68.8 | 7.85× faster |
| Output reuse: any | 8 × 3, float64 | 1,842.0 | 234.2 | 7.87× faster |
| zeros like | 3 elements | 908.0 | 115.2 | 7.88× faster |
| 2D vector dot product | pre-existing rows | 537.8 | 67.7 | 7.94× faster |
| dot | 3 elements | 539.7 | 67.6 | 7.98× faster |
| diagflat | 32 elements | 4,219.9 | 528.0 | 7.99× faster |
| mean | 1,024 elements | 2,616.1 | 325.4 | 8.04× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,831.7 | 600.4 | 8.05× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,348.0 | 289.5 | 8.11× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,425.5 | 175.1 | 8.14× faster |
| cumsum | 3 elements | 1,505.0 | 182.7 | 8.24× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,922.0 | 1,802.0 | 8.28× faster |
| unique: return index | 8 elements | 4,613.7 | 554.7 | 8.32× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,487.3 | 7,380.5 | 8.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,920.0 | 1,790.0 | 8.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,234.0 | 1,806.5 | 8.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,271.5 | 1,805.0 | 8.46× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,952.8 | 2,344.4 | 8.51× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,217.0 | 3,130.5 | 8.69× faster |
| 3D vector squared length | pre-existing rows | 586.0 | 67.1 | 8.73× faster |
| 2D vector squared length | pre-existing rows | 583.4 | 66.8 | 8.73× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,582.7 | 180.3 | 8.78× faster |
| squared length | 3 elements | 590.6 | 67.1 | 8.80× faster |
| diagflat | 3 elements | 3,807.1 | 432.1 | 8.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,312.5 | 1,736.0 | 8.82× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,082.2 | 6,891.3 | 8.86× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,427.0 | 6,840.4 | 8.98× faster |
| prod | 3 elements | 1,375.4 | 153.1 | 8.98× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,820.6 | 6,856.4 | 9.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,863.2 | 2,200.6 | 9.03× faster |
| cumprod | 3 elements | 1,243.5 | 137.2 | 9.06× faster |
| Output reuse: amax | 512 × 3, float64 | 18,836.4 | 2,073.4 | 9.08× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,120.0 | 2,211.1 | 9.10× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,758.1 | 2,275.5 | 9.12× faster |
| linalg.det | 3 × 3 | 2,431.0 | 266.2 | 9.13× faster |
| any | 3 elements | 1,964.2 | 214.2 | 9.17× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,555.0 | 6,796.4 | 9.20× faster |
| determinant | 3 × 3 | 2,449.4 | 266.1 | 9.20× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,726.1 | 187.0 | 9.23× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,556.0 | 3,188.5 | 9.27× faster |
| isposinf | 3 elements | 1,555.8 | 167.0 | 9.32× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,830.2 | 196.0 | 9.34× faster |
| Output reuse: prod | 512 × 3, float64 | 8,618.0 | 896.5 | 9.61× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,891.1 | 298.3 | 9.69× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,804.8 | 186.0 | 9.70× faster |
| linspace: dtype=float64 | 8 samples | 4,988.9 | 508.6 | 9.81× faster |
| linspace: dtype=bool | 8 samples | 5,384.9 | 533.2 | 10.10× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,961.1 | 191.8 | 10.22× faster |
| Output reuse: any | 512 × 3, float64 | 7,588.0 | 735.6 | 10.32× faster |
| linspace: endpoint=False | 8 samples | 3,918.1 | 377.8 | 10.37× faster |
| any | 1,024 elements | 2,260.3 | 213.7 | 10.58× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,684.9 | 346.2 | 10.64× faster |
| allclose | 1,024 elements | 19,414.2 | 1,823.6 | 10.65× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,885.1 | 269.8 | 10.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,648.9 | 339.6 | 10.74× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,330.8 | 5,403.6 | 10.79× faster |
| sum | 3 elements | 1,238.0 | 113.7 | 10.89× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,539.4 | 5,307.0 | 11.03× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,945.4 | 5,331.4 | 11.06× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,817.0 | 253.1 | 11.13× faster |
| amin | 3 elements | 1,255.0 | 112.7 | 11.14× faster |
| linspace: retstep=True | 8 samples | 4,502.7 | 404.2 | 11.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,706.7 | 5,443.3 | 11.15× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,857.1 | 5,415.6 | 11.24× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,419.6 | 5,278.4 | 11.26× faster |
| amax | 3 elements | 1,280.9 | 113.4 | 11.30× faster |
| unravel index | 1,024 elements | 15,402.0 | 1,361.9 | 11.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,612.3 | 5,381.5 | 11.45× faster |
| nansum | 3 elements, finite/NaN | 3,667.6 | 317.9 | 11.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,328.7 | 5,483.6 | 11.55× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,493.9 | 5,485.8 | 11.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,353.0 | 1,059.5 | 11.66× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,628.8 | 5,416.2 | 11.75× faster |
| tile | 3 elements | 2,274.0 | 192.8 | 11.79× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,824.3 | 5,405.9 | 11.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,169.1 | 1,347.4 | 12.00× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,593.5 | 2,289.5 | 12.05× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,338.9 | 22,461.3 | 12.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,325.0 | 1,018.0 | 12.11× faster |
| mean | 3 elements | 2,278.5 | 184.5 | 12.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,096.0 | 964.5 | 12.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,198.0 | 968.0 | 12.60× faster |
| roll | 1,024 elements | 6,149.5 | 485.8 | 12.66× faster |
| 3D vector distance | pre-existing rows | 1,535.7 | 120.2 | 12.78× faster |
| distance | 3 elements | 1,539.8 | 120.0 | 12.83× faster |
| argwhere | 3 elements | 1,928.6 | 149.0 | 12.94× faster |
| 3D vector length (norm) | pre-existing rows | 1,038.2 | 79.9 | 12.99× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,989.5 | 2,223.5 | 13.04× faster |
| 2D vector distance | pre-existing rows | 1,566.2 | 120.1 | 13.04× faster |
| linalg.norm | 3 elements | 1,038.9 | 79.0 | 13.15× faster |
| all | 3 elements | 1,660.5 | 125.5 | 13.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,422.5 | 1,005.0 | 13.36× faster |
| 2D vector length (norm) | pre-existing rows | 1,040.1 | 77.6 | 13.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,521.5 | 337.0 | 13.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,792.0 | 355.0 | 13.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,409.5 | 989.5 | 13.55× faster |
| 2D vector squared distance | pre-existing rows | 1,022.5 | 75.1 | 13.62× faster |
| squared distance | 3 elements | 1,033.0 | 75.8 | 13.63× faster |
| 3D vector squared distance | pre-existing rows | 1,037.5 | 75.8 | 13.69× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,979.2 | 216.5 | 13.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,289.5 | 958.5 | 13.86× faster |
| unique: axis=0, return counts | 512 × 2 | 195,297.6 | 13,952.1 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,286.5 | 949.0 | 14.00× faster |
| Output reuse: mean | 8 × 3, float64 | 3,901.5 | 269.4 | 14.48× faster |
| 3D vector normalization | pre-existing rows | 1,776.3 | 122.0 | 14.56× faster |
| roll | 3 elements | 5,458.4 | 370.4 | 14.74× faster |
| normalize | 3 elements | 1,764.3 | 118.8 | 14.85× faster |
| unique: axis=0, return index | 512 × 2 | 206,024.8 | 13,804.2 | 14.92× faster |
| 2D vector normalization | pre-existing rows | 1,809.8 | 120.8 | 14.98× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,499.6 | 166.1 | 15.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,767.5 | 767.0 | 15.34× faster |
| random.randint | 3 elements | 4,457.7 | 285.1 | 15.64× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,481.1 | 14,388.7 | 15.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,805.5 | 741.0 | 15.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,760.5 | 736.0 | 15.98× faster |
| linspace | 3 elements | 4,040.7 | 248.6 | 16.25× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,071.9 | 188.4 | 16.31× faster |
| Output reuse: var | 8 × 3, float64 | 9,532.6 | 578.6 | 16.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,673.0 | 705.0 | 16.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,765.0 | 747.5 | 17.08× faster |
| Output reuse: std | 8 × 3, float64 | 10,156.8 | 588.8 | 17.25× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,706.9 | 842.5 | 17.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,736.5 | 721.0 | 17.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,560.0 | 701.0 | 17.92× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,754.8 | 264.8 | 17.96× faster |
| Arguments: unique equal nan | 8 elements | 8,512.6 | 459.5 | 18.53× faster |
| unique: return counts | 8 elements | 9,021.6 | 483.9 | 18.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,274.5 | 708.0 | 18.75× faster |
| nanmin | 3 elements, finite/NaN | 2,635.8 | 140.1 | 18.81× faster |
| nanmax | 3 elements, finite/NaN | 2,698.5 | 138.6 | 19.47× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,776.9 | 477.9 | 20.46× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,370.2 | 488.8 | 21.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,831.0 | 506.5 | 21.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,739.0 | 496.5 | 21.63× faster |
| Arguments: var correction | 8 × 3, float64 | 9,372.5 | 427.6 | 21.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,427.0 | 517.0 | 22.10× faster |
| Array protocol: contains | 3 int64 elements | 1,476.4 | 66.4 | 22.23× faster |
| Arguments: std correction | 8 × 3, float64 | 9,986.9 | 442.5 | 22.57× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,008.5 | 438.2 | 22.84× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,405.8 | 407.7 | 23.07× faster |
| Arguments: unique options | 8 elements | 18,012.4 | 772.2 | 23.33× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,532.8 | 793.1 | 23.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,336.5 | 471.5 | 24.04× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,888.5 | 517.0 | 24.93× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,838.5 | 499.0 | 25.73× faster |
| unique | 3 elements | 7,156.0 | 276.5 | 25.88× faster |
| isclose | 3 elements | 13,740.8 | 502.9 | 27.32× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,421.5 | 524.0 | 27.52× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,058.5 | 498.0 | 28.23× faster |
| std | 3 elements | 9,750.9 | 277.9 | 35.09× faster |
| allclose | 3 elements | 15,555.7 | 355.5 | 43.76× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,849.1 | 888.4 | 47.11× faster |
| unique: axis=0, return index | 8 × 2 | 32,161.9 | 637.0 | 50.49× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,682.5 | 891.1 | 58.00× faster |
| unique: axis=0, return counts | 8 × 2 | 38,494.7 | 653.9 | 58.87× faster |
| 3D vector cross product | pre-existing rows | 14,974.1 | 129.3 | 115.81× faster |
| cross | 3 elements | 14,825.1 | 126.9 | 116.83× faster |
| Array protocol: repr | 3 int64 elements | 19,385.2 | 100.1 | 193.66× faster |
| coplanar | 4 points | 21,082.4 | 69.0 | 305.54× faster |
| coplanar | 1,024 points | 1,123,721.4 | 2,329.4 | 482.41× faster |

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

# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 20:35 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1893/1997**
Median nvarray vs NumPy: **2.49× faster** · Average nvarray vs NumPy: **4.38× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 773.0 | 3,009.1 | 3.89× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 746.4 | 2,875.1 | 3.85× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 764.9 | 2,506.4 | 3.28× slower |
| trunc **NumPy wins** | 1,024 elements | 651.6 | 2,119.1 | 3.25× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 781.0 | 2,516.1 | 3.22× slower |
| floor **NumPy wins** | 1,024 elements | 613.3 | 1,924.1 | 3.14× slower |
| ceil **NumPy wins** | 1,024 elements | 603.6 | 1,656.6 | 2.74× slower |
| rint **NumPy wins** | 1,024 elements | 635.9 | 1,719.4 | 2.70× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,399.9 | 3,085.2 | 2.20× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,407.1 | 2,968.9 | 2.11× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,239.6 | 12,334.1 | 1.98× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,417.3 | 2,660.9 | 1.88× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,593.5 | 2,933.9 | 1.84× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,521.0 | 8,228.5 | 1.82× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,720.5 | 8,289.5 | 1.76× slower |
| divide **NumPy wins** | 1,024 elements | 939.4 | 1,576.2 | 1.68× slower |
| true divide **NumPy wins** | 1,024 elements | 941.1 | 1,577.7 | 1.68× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 813.7 | 1,353.3 | 1.66× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,034.5 | 8,264.5 | 1.64× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,141.0 | 8,313.5 | 1.62× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,884.1 | 12,525.4 | 1.59× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,069.8 | 3,262.7 | 1.58× slower |
| right shift **NumPy wins** | 1,024 elements | 740.6 | 1,166.4 | 1.57× slower |
| logical or **NumPy wins** | 1,024 elements | 1,598.6 | 2,434.1 | 1.52× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,544.5 | 6,826.0 | 1.50× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,610.5 | 6,851.5 | 1.49× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 814.8 | 1,177.9 | 1.45× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,970.8 | 5,740.3 | 1.45× slower |
| not equal **NumPy wins** | 1,024 elements | 527.4 | 748.5 | 1.42× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,013.5 | 2,773.0 | 1.38× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 847.2 | 1,160.9 | 1.37× slower |
| equal **NumPy wins** | 1,024 elements | 555.1 | 746.3 | 1.34× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,089.0 | 6,828.5 | 1.34× slower |
| round **NumPy wins** | 1,024 elements | 1,215.9 | 1,624.9 | 1.34× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,218.5 | 6,860.5 | 1.31× slower |
| isnan **NumPy wins** | 1,024 elements | 560.0 | 730.8 | 1.30× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,808.6 | 19,208.1 | 1.30× slower |
| around **NumPy wins** | 1,024 elements | 1,307.5 | 1,693.4 | 1.30× slower |
| minimum **NumPy wins** | 1,024 elements | 663.2 | 846.7 | 1.28× slower |
| greater **NumPy wins** | 1,024 elements | 540.8 | 690.2 | 1.28× slower |
| less **NumPy wins** | 1,024 elements | 545.3 | 692.1 | 1.27× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,306.5 | 1,656.0 | 1.27× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,754.5 | 2,198.5 | 1.25× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,500.8 | 4,368.4 | 1.25× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,089.5 | 7,561.0 | 1.24× slower |
| fmax **NumPy wins** | 1,024 elements | 755.6 | 938.1 | 1.24× slower |
| fmin.different **NumPy wins** | 1,024 elements | 726.0 | 899.9 | 1.24× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,091.0 | 7,542.0 | 1.24× slower |
| fmin **NumPy wins** | 1,024 elements | 770.2 | 947.1 | 1.23× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,558.7 | 4,339.2 | 1.22× slower |
| argmax **NumPy wins** | 1,024 elements | 1,163.1 | 1,414.6 | 1.22× slower |
| less equal **NumPy wins** | 1,024 elements | 550.0 | 667.7 | 1.21× slower |
| left shift **NumPy wins** | 1,024 elements | 661.9 | 797.1 | 1.20× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,659.4 | 16,334.1 | 1.20× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,499.8 | 1,783.0 | 1.19× slower |
| greater equal **NumPy wins** | 1,024 elements | 558.7 | 663.0 | 1.19× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 805.1 | 954.7 | 1.19× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 816.2 | 958.4 | 1.17× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,193.7 | 1,400.1 | 1.17× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 815.9 | 937.0 | 1.15× slower |
| unique **NumPy wins** | 1,024 elements | 10,572.1 | 12,086.6 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,727.0 | 19,108.5 | 1.14× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,536.2 | 2,891.5 | 1.14× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 585.5 | 664.3 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,019.5 | 19,116.5 | 1.12× slower |
| vecdot **NumPy wins** | 1,024 elements | 827.5 | 922.4 | 1.11× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,718.0 | 1,912.7 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,481.0 | 20,549.0 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,159.0 | 28,774.5 | 1.10× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 605.3 | 665.1 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,118.0 | 20,962.5 | 1.10× slower |
| maximum **NumPy wins** | 1,024 elements | 669.3 | 732.1 | 1.09× slower |
| isfinite **NumPy wins** | 1,024 elements | 619.3 | 676.4 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,127.0 | 28,468.5 | 1.09× slower |
| asarray **NumPy wins** | 1,024 elements | 82.7 | 89.8 | 1.09× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 89.0 | 1.08× slower |
| logical and **NumPy wins** | 1,024 elements | 1,598.7 | 1,726.5 | 1.08× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,704.2 | 2,914.6 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,087.0 | 18,409.0 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 26,960.5 | 29,007.5 | 1.08× slower |
| sign **NumPy wins** | 1,024 elements | 1,171.7 | 1,259.9 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,088.5 | 18,355.5 | 1.07× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 615.2 | 659.7 | 1.07× slower |
| isinf **NumPy wins** | 1,024 elements | 585.7 | 627.9 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.9 | 88.5 | 1.07× slower |
| logical not **NumPy wins** | 1,024 elements | 1,062.1 | 1,132.1 | 1.07× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,339.5 | 68,536.9 | 1.07× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 10,349.5 | 11,011.2 | 1.06× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 747.4 | 792.3 | 1.06× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,110.5 | 12,827.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.6 | 88.3 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,703.0 | 20,587.0 | 1.04× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 65,697.5 | 68,516.6 | 1.04× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,464.5 | 28,623.0 | 1.04× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 632.7 | 658.1 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,851.0 | 18,549.0 | 1.04× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,463.4 | 2,557.1 | 1.04× slower |
| divmod **NumPy wins** | 1,024 elements | 10,163.0 | 10,507.4 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,952.0 | 18,552.5 | 1.03× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 654.9 | 674.3 | 1.03× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 648.6 | 663.9 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 650.6 | 663.9 | 1.02× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,834.0 | 20,216.0 | 1.02× slower |
| argmin **NumPy wins** | 1,024 elements | 1,165.1 | 1,169.5 | 1.00× slower |
| Output reuse: log | 512 × 3, float64 | 8,805.8 | 8,776.5 | 1.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,076.5 | 20,935.4 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,477.1 | 26,264.0 | 1.01× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,396.5 | 18,241.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,818.0 | 40,468.0 | 1.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,423.0 | 18,259.5 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,007.0 | 8,914.6 | 1.01× faster |
| tan | 1,024 elements | 8,136.2 | 8,033.7 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,173.5 | 16,944.5 | 1.01× faster |
| log | 1,024 elements | 6,075.7 | 5,990.4 | 1.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,586.2 | 68,534.4 | 1.02× faster |
| sinh | 1,024 elements | 13,909.7 | 13,695.3 | 1.02× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,106.5 | 1,086.7 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,209.0 | 40,438.0 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,584.1 | 22,127.6 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,574.2 | 11,338.2 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,050.0 | 49,000.0 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 47.8 | 46.7 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,836.7 | 12,528.1 | 1.02× faster |
| integer operator.less | 1,024 elements, int64 | 676.1 | 659.2 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,083.4 | 24,450.5 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,851.5 | 19,335.5 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,410.5 | 20,813.0 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 286.4 | 278.4 | 1.03× faster |
| expm1 | 1,024 elements | 7,480.8 | 7,269.0 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,503.5 | 49,025.0 | 1.03× faster |
| integer operator.greater | 1,024 elements, int64 | 679.5 | 658.7 | 1.03× faster |
| power | 1,024 elements | 16,899.1 | 16,359.6 | 1.03× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,813.0 | 1,754.5 | 1.03× faster |
| arcsinh | 1,024 elements | 17,302.8 | 16,733.8 | 1.03× faster |
| integer mod | 1,024 elements, int64 | 8,388.7 | 8,104.2 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,389.4 | 8,103.6 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,567.0 | 20,829.5 | 1.04× faster |
| pow | 1,024 elements | 16,923.3 | 16,343.5 | 1.04× faster |
| arctan | 1,024 elements | 6,216.9 | 6,001.2 | 1.04× faster |
| arccos | 1,024 elements | 6,306.2 | 6,086.3 | 1.04× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 946.0 | 913.0 | 1.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 71,159.0 | 68,642.7 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,398.5 | 8,098.4 | 1.04× faster |
| integer operator.less equal | 1,024 elements, int64 | 682.6 | 658.0 | 1.04× faster |
| Array protocol: len | 3 int64 elements | 48.7 | 46.9 | 1.04× faster |
| log1p | 1,024 elements | 8,352.5 | 8,043.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,949.5 | 17,279.5 | 1.04× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,589.2 | 1,529.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,649.5 | 16,971.5 | 1.04× faster |
| floor divide | 1,024 elements | 8,975.6 | 8,630.1 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,374.0 | 8,050.5 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,950.0 | 23,969.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,085.0 | 18,323.0 | 1.04× faster |
| integer operator.greater equal | 1,024 elements, int64 | 685.4 | 658.0 | 1.04× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 864.5 | 829.5 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 11,174.9 | 10,712.6 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,193.5 | 60,558.3 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,249.0 | 24,168.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,909.0 | 20,964.5 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,590.0 | 17,779.5 | 1.05× faster |
| arctan2 | 1,024 elements | 16,660.2 | 15,926.7 | 1.05× faster |
| sin out | 512 elements | 4,067.7 | 3,882.4 | 1.05× faster |
| Output reuse: less equal | 512 × 3, float64 | 807.0 | 767.3 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,592.5 | 8,146.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,824.5 | 20,654.0 | 1.06× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,596.3 | 16,629.8 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,306.5 | 17,300.0 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,102.8 | 2,932.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,787.0 | 18,692.0 | 1.06× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,653.0 | 12,876.1 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,151.0 | 19,939.5 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,806.3 | 10,183.6 | 1.06× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,210.7 | 8,675.1 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,529.2 | 8,972.8 | 1.06× faster |
| log10 | 1,024 elements | 9,377.1 | 8,820.2 | 1.06× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,092.5 | 1,026.5 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,745.0 | 17,597.5 | 1.07× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,644.5 | 1,539.0 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,751.0 | 25,914.5 | 1.07× faster |
| log2 | 1,024 elements | 7,384.3 | 6,894.8 | 1.07× faster |
| bincount | 1,024 elements | 1,278.0 | 1,193.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,011.0 | 17,735.0 | 1.07× faster |
| sin | 1,024 elements | 6,784.0 | 6,328.3 | 1.07× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,211.0 | 2,992.0 | 1.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,226.5 | 4,859.0 | 1.08× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 781.6 | 725.4 | 1.08× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.0 | 165.1 | 1.08× faster |
| arcsin | 1,024 elements | 6,248.9 | 5,791.5 | 1.08× faster |
| in-place mod | 1,024 elements | 9,136.0 | 8,460.5 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,063.5 | 25,943.0 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,642.0 | 19,949.0 | 1.08× faster |
| multiply | 1,024 elements | 646.2 | 595.1 | 1.09× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 994.5 | 911.5 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,214.3 | 65,150.6 | 1.09× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,225.5 | 1,120.5 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,749.3 | 12,556.4 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,039.0 | 19,197.5 | 1.10× faster |
| power | 3 elements | 413.3 | 377.0 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 933.5 | 851.5 | 1.10× faster |
| pow | 3 elements | 413.9 | 377.0 | 1.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,492.0 | 5,001.5 | 1.10× faster |
| Output reuse: sinh | 8 × 3, float64 | 702.8 | 640.0 | 1.10× faster |
| normalize | 1,024 elements | 2,646.5 | 2,404.9 | 1.10× faster |
| Array method: tolist | 3 elements | 125.0 | 113.5 | 1.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,424.0 | 4,924.5 | 1.10× faster |
| invert | 1,024 elements | 556.1 | 504.5 | 1.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 933.0 | 843.5 | 1.11× faster |
| bitwise invert | 1,024 elements | 558.6 | 504.8 | 1.11× faster |
| bitwise not | 1,024 elements | 561.0 | 505.8 | 1.11× faster |
| Output reuse: cos | 512 × 3, float64 | 10,692.5 | 9,637.8 | 1.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,684.0 | 1,515.0 | 1.11× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,615.0 | 3,251.0 | 1.11× faster |
| cos | 1,024 elements | 7,573.5 | 6,803.7 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,569.5 | 4,995.5 | 1.11× faster |
| mod | 1,024 elements | 8,037.8 | 7,199.9 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,524.5 | 19,230.5 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,619.5 | 5,015.5 | 1.12× faster |
| Output reuse: square | 512 × 3, float64 | 771.4 | 688.4 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.5 | 127.1 | 1.12× faster |
| Array method: transpose | 1,024 elements | 235.7 | 209.7 | 1.12× faster |
| integer greater equal | 1,024 elements, int64 | 750.4 | 664.8 | 1.13× faster |
| Output reuse: expm1 | 8 × 3, float64 | 547.6 | 484.7 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,697.0 | 5,029.0 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 139.4 | 122.9 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.6 | 120.3 | 1.14× faster |
| Array method: transpose | 3 elements | 239.6 | 210.9 | 1.14× faster |
| remainder | 3 elements | 388.6 | 341.0 | 1.14× faster |
| integer operator.invert | 1,024 elements, int64 | 577.1 | 506.4 | 1.14× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.7 | 500.0 | 1.14× faster |
| mod | 3 elements | 393.6 | 344.7 | 1.14× faster |
| Output reuse: log | 8 × 3, float64 | 502.0 | 439.6 | 1.14× faster |
| Array method: tobytes | 1,024 elements | 221.2 | 193.5 | 1.14× faster |
| Output reuse: exp | 512 × 3, float64 | 8,649.0 | 7,553.7 | 1.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,963.0 | 14,804.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.6 | 121.8 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.7 | 120.1 | 1.15× faster |
| Output reuse: arcsin | 8 × 3, float64 | 522.2 | 455.0 | 1.15× faster |
| Output reuse: signbit | 512 × 3, float64 | 602.8 | 524.9 | 1.15× faster |
| linalg.norm | 1,024 elements | 1,199.7 | 1,043.3 | 1.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 597.6 | 519.2 | 1.15× faster |
| Output reuse: trunc | 8 × 3, float64 | 386.1 | 334.8 | 1.15× faster |
| Output reuse: arctan | 8 × 3, float64 | 514.6 | 445.2 | 1.16× faster |
| sqrt | 1,024 elements | 1,147.4 | 991.1 | 1.16× faster |
| sqrt out | 512 elements | 782.2 | 675.6 | 1.16× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 895.0 | 772.0 | 1.16× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,503.8 | 2,153.2 | 1.16× faster |
| Output reuse: log2 | 8 × 3, float64 | 535.9 | 458.7 | 1.17× faster |
| Output reuse: degrees | 8 × 3, float64 | 398.2 | 340.7 | 1.17× faster |
| remainder | 1,024 elements | 8,420.1 | 7,196.6 | 1.17× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,379.5 | 14,840.5 | 1.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,196.5 | 3,552.0 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,409.3 | 1,191.4 | 1.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,668.5 | 2,250.5 | 1.19× faster |
| integer minimum | 1,024 elements, int64 | 634.0 | 533.7 | 1.19× faster |
| exp | 1,024 elements | 6,186.7 | 5,181.0 | 1.19× faster |
| trunc | 3 elements | 377.4 | 314.7 | 1.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,191.0 | 3,490.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,814.5 | 4,834.5 | 1.20× faster |
| integer maximum | 1,024 elements, int64 | 629.7 | 523.4 | 1.20× faster |
| operator.divmod | 1,024 elements | 10,057.2 | 8,356.2 | 1.20× faster |
| interp | 1,024 elements | 7,389.8 | 6,125.1 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,838.5 | 3,179.5 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,117.4 | 8,357.4 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,797.0 | 3,135.5 | 1.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,935.5 | 4,887.0 | 1.21× faster |
| Arguments: bincount weights | 512 elements | 1,031.0 | 848.3 | 1.22× faster |
| Array method: astype | 1,024 elements | 776.8 | 638.7 | 1.22× faster |
| square | 3 elements | 373.3 | 306.1 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,871.0 | 3,174.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,818.5 | 3,128.5 | 1.22× faster |
| Array method: tobytes | 3 elements | 107.1 | 87.6 | 1.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,647.0 | 2,966.5 | 1.23× faster |
| where | 1,024 elements | 1,714.0 | 1,385.5 | 1.24× faster |
| Output reuse: exp | 8 × 3, float64 | 521.2 | 420.6 | 1.24× faster |
| floor divide | 3 elements | 392.2 | 316.1 | 1.24× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 536.7 | 432.5 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,290.0 | 6,664.0 | 1.24× faster |
| Output reuse: square | 8 × 3, float64 | 385.2 | 308.4 | 1.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,217.0 | 1,764.0 | 1.26× faster |
| take | 1,024 elements | 2,279.6 | 1,810.3 | 1.26× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,290.0 | 1,023.3 | 1.26× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,301.9 | 1,821.9 | 1.26× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,082.1 | 855.7 | 1.26× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 932.5 | 736.5 | 1.27× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 976.5 | 770.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,549.0 | 6,712.0 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,553.0 | 9,840.9 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,937.8 | 51,661.6 | 1.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,266.5 | 989.9 | 1.28× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 936.0 | 731.5 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,420.0 | 6,578.5 | 1.28× faster |
| square | 1,024 elements | 631.1 | 492.9 | 1.28× faster |
| bitwise or | 1,024 elements | 758.3 | 592.0 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,820.0 | 2,982.0 | 1.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,849.0 | 2,220.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,547.5 | 5,092.5 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,553.5 | 5,089.5 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,992.0 | 1,546.5 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,600.6 | 45,475.8 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,048.5 | 807.5 | 1.30× faster |
| count nonzero | 1,024 elements | 800.3 | 613.1 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,734.0 | 5,123.5 | 1.31× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,069.2 | 2,333.0 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 155.6 | 118.2 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,846.6 | 9,730.7 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,778.0 | 5,132.5 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,085.0 | 15,964.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,974.0 | 3,003.0 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,749.5 | 9,629.5 | 1.32× faster |
| signbit | 1,024 elements | 533.4 | 402.2 | 1.33× faster |
| Array method: reshape | 1,024 elements | 207.5 | 156.4 | 1.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 630.2 | 473.3 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 155.2 | 116.1 | 1.34× faster |
| Output reuse: divide | 512 × 3, float64 | 1,440.7 | 1,074.8 | 1.34× faster |
| integer abs | 1,024 elements, int64 | 594.9 | 443.1 | 1.34× faster |
| integer absolute | 1,024 elements, int64 | 596.8 | 443.1 | 1.35× faster |
| Arguments: astype dtype | 8 × 3, float64 | 363.3 | 268.7 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,052.0 | 6,693.0 | 1.35× faster |
| subtract | 1,024 elements | 699.4 | 514.9 | 1.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,013.0 | 2,945.0 | 1.36× faster |
| add | 1,024 elements | 774.9 | 568.3 | 1.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.7 | 277.4 | 1.37× faster |
| random.randint | 1,024 elements | 11,492.6 | 8,386.8 | 1.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,661.5 | 15,738.0 | 1.38× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,389.2 | 1,008.5 | 1.38× faster |
| integer multiply | 1,024 elements, int64 | 733.9 | 532.6 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,195.4 | 867.1 | 1.38× faster |
| squeeze | 1 × 3 | 280.2 | 203.2 | 1.38× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,482.7 | 1,795.7 | 1.38× faster |
| integer greater equal | 3 elements, int64 | 397.4 | 286.9 | 1.39× faster |
| Output reuse: isinf | 512 × 3, float64 | 659.4 | 475.5 | 1.39× faster |
| fromiter | 1,024 elements | 19,867.4 | 14,269.3 | 1.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 552.5 | 396.2 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,718.0 | 15,545.5 | 1.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,486.6 | 1,059.0 | 1.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 616.8 | 437.7 | 1.41× faster |
| random.seed | seed value | 1,376.4 | 974.8 | 1.41× faster |
| Array method: ravel | 1,024 elements | 138.7 | 98.2 | 1.41× faster |
| Arguments: take clip | 8 × 3, float64 | 1,000.4 | 708.0 | 1.41× faster |
| Arguments: fromiter count | 512 Python integers | 10,276.6 | 7,266.9 | 1.41× faster |
| Array method: ravel | 3 elements | 138.7 | 97.7 | 1.42× faster |
| hypot | 1,024 elements | 9,070.3 | 6,387.9 | 1.42× faster |
| Output reuse: floor divide | 8 × 3, float64 | 835.7 | 588.4 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,943.0 | 16,152.0 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,136.5 | 2,911.5 | 1.42× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,182.0 | 828.5 | 1.43× faster |
| operator.floordiv | 1,024 elements | 8,302.9 | 5,816.0 | 1.43× faster |
| frombuffer.writable | 3 elements | 239.1 | 167.1 | 1.43× faster |
| Output reuse: isfinite | 512 × 3, float64 | 677.9 | 472.9 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,019.5 | 2,100.0 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 8,381.6 | 5,822.6 | 1.44× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,592.0 | 2,491.5 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,511.0 | 1,047.5 | 1.44× faster |
| float64 | scalar 1,024 | 132.4 | 91.7 | 1.44× faster |
| integer subtract | 1,024 elements, int64 | 630.8 | 436.8 | 1.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,661.5 | 2,533.5 | 1.45× faster |
| frombuffer.writable | 1,024 elements | 239.6 | 165.7 | 1.45× faster |
| Array method: prod | 1,024 elements | 1,745.8 | 1,205.3 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,989.5 | 6,191.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,602.0 | 3,168.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,157.5 | 2,862.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,309.0 | 6,397.5 | 1.46× faster |
| Array method: min | 1,024 elements | 746.3 | 512.6 | 1.46× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,626.0 | 1,115.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,051.5 | 2,089.5 | 1.46× faster |
| float64 | scalar 3 | 132.0 | 90.3 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,733.5 | 14,138.5 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,354.0 | 2,968.0 | 1.47× faster |
| nvarray | 1,024 elements | 296.4 | 201.9 | 1.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,096.0 | 4,833.5 | 1.47× faster |
| Output reuse: power | 8 × 3, float64 | 1,029.3 | 699.8 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,135.5 | 2,811.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,608.0 | 3,132.0 | 1.47× faster |
| atleast 1d | 1,024 elements | 243.2 | 165.2 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,601.5 | 1,087.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,798.5 | 2,573.5 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,934.5 | 1,985.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,765.5 | 3,219.5 | 1.48× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,363.0 | 920.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,226.5 | 4,876.5 | 1.48× faster |
| integer operator.multiply | 1,024 elements, int64 | 776.7 | 523.9 | 1.48× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,021.5 | 688.4 | 1.48× faster |
| iterable | 3 elements | 125.4 | 84.5 | 1.48× faster |
| atleast 1d | 3 elements | 243.7 | 164.1 | 1.49× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,264.0 | 848.0 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,797.0 | 3,215.0 | 1.49× faster |
| iterable | 1,024 elements | 127.6 | 85.4 | 1.49× faster |
| Array method: reshape | 3 elements | 207.4 | 138.8 | 1.49× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,373.6 | 917.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,908.5 | 1,940.5 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 396.7 | 264.6 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,774.5 | 3,166.5 | 1.51× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,621.5 | 1,069.5 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,135.6 | 747.8 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,590.0 | 11,576.0 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,562.9 | 2,338.7 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,375.5 | 14,682.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,863.0 | 3,188.0 | 1.53× faster |
| frombuffer | 1,024 elements | 249.5 | 163.2 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,598.5 | 14,689.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,557.5 | 14,007.0 | 1.54× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,288.5 | 837.0 | 1.54× faster |
| frombuffer | 3 elements | 250.8 | 162.9 | 1.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 809.9 | 525.8 | 1.54× faster |
| Output reuse: negative | 512 × 3, float64 | 758.2 | 492.0 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,072.7 | 695.1 | 1.54× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,059.8 | 16,870.4 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,416.5 | 915.0 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,454.7 | 3,518.5 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,414.3 | 1,554.5 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 476.6 | 306.6 | 1.55× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,188.1 | 16,820.8 | 1.56× faster |
| integer negative | 1,024 elements, int64 | 505.4 | 324.2 | 1.56× faster |
| array equal | 1,024 elements | 1,576.8 | 1,011.0 | 1.56× faster |
| concatenate | 1,024 elements | 1,056.5 | 676.5 | 1.56× faster |
| Output reuse: tan | 8 × 3, float64 | 544.9 | 348.7 | 1.56× faster |
| Array method: max | 1,024 elements | 775.1 | 495.8 | 1.56× faster |
| concatenate | 3 elements | 580.5 | 370.9 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,587.0 | 11,839.0 | 1.57× faster |
| clip | 1,024 elements | 2,314.9 | 1,473.4 | 1.57× faster |
| flip | 1,024 elements | 410.1 | 260.6 | 1.57× faster |
| integer add | 1,024 elements, int64 | 687.1 | 436.4 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,334.0 | 847.0 | 1.57× faster |
| integer true divide | 1,024 elements, int64 | 2,453.4 | 1,557.7 | 1.58× faster |
| Arguments: transpose axes | 8 × 3, float64 | 478.6 | 302.7 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,411.0 | 12,276.0 | 1.58× faster |
| Output reuse: invert | 512 × 3, int64 | 697.8 | 440.5 | 1.58× faster |
| integer operator.subtract | 1,024 elements, int64 | 677.1 | 427.0 | 1.59× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,183.0 | 1,376.1 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,718.5 | 1,083.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,504.0 | 12,289.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,041.5 | 2,546.0 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 782.7 | 492.4 | 1.59× faster |
| flip | 3 elements | 410.7 | 258.3 | 1.59× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,020.0 | 16,969.1 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,785.0 | 11,162.5 | 1.59× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,525.5 | 955.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,642.0 | 11,643.0 | 1.60× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,278.1 | 2,044.3 | 1.60× faster |
| integer operator.add | 1,024 elements, int64 | 686.7 | 428.2 | 1.60× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,515.5 | 945.0 | 1.60× faster |
| Output reuse: sin | 8 × 3, float64 | 550.5 | 342.8 | 1.61× faster |
| nvarray | 3 elements | 170.1 | 105.7 | 1.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,478.2 | 1,539.2 | 1.61× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,468.5 | 912.0 | 1.61× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 706.2 | 437.9 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,227.0 | 2,621.0 | 1.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 407.7 | 252.7 | 1.61× faster |
| where(condition): 1d | 8 elements | 370.2 | 228.9 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.5 | 2,903.0 | 1.62× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 902.3 | 557.1 | 1.62× faster |
| Arguments: take clip | 512 × 3, float64 | 2,436.7 | 1,503.9 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,729.0 | 10,918.0 | 1.62× faster |
| Output reuse: arccos | 8 × 3, float64 | 527.5 | 324.2 | 1.63× faster |
| zeros | 3 elements | 169.8 | 104.3 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,886.5 | 11,599.5 | 1.63× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,472.0 | 902.5 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,754.5 | 1,072.5 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 437.7 | 267.1 | 1.64× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,615.0 | 984.5 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,477.5 | 5,138.0 | 1.65× faster |
| Output reuse: cos | 8 × 3, float64 | 529.6 | 320.9 | 1.65× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,264.5 | 765.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,690.5 | 2,836.5 | 1.65× faster |
| var | 1,024 elements | 10,399.0 | 6,283.9 | 1.65× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,103.2 | 665.6 | 1.66× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,109.3 | 3,080.7 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,153.0 | 2,502.0 | 1.66× faster |
| Arguments: fromiter count | 8 Python integers | 720.0 | 433.5 | 1.66× faster |
| ndim | 3 elements | 179.3 | 107.7 | 1.66× faster |
| interp.periodic | 1,024 elements | 38,280.0 | 22,953.4 | 1.67× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,715.6 | 2,827.5 | 1.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 727.6 | 436.2 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,089.5 | 4,844.0 | 1.67× faster |
| Arguments: bincount weights | 8 elements | 526.5 | 314.2 | 1.68× faster |
| empty | 3 elements | 167.0 | 99.6 | 1.68× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,101.0 | 656.4 | 1.68× faster |
| fromiter | 3 elements | 529.6 | 314.8 | 1.68× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,518.5 | 902.0 | 1.68× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,320.5 | 783.0 | 1.69× faster |
| ndim | 1,024 elements | 179.4 | 106.1 | 1.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,423.0 | 841.5 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,543.5 | 908.5 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,579.0 | 928.0 | 1.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,334.0 | 1,958.5 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,563.0 | 2,092.0 | 1.70× faster |
| in-place floor divide | 1,024 elements | 2,079.5 | 1,219.0 | 1.71× faster |
| negative | 1,024 elements | 637.8 | 373.4 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,595.0 | 932.0 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,306.0 | 2,515.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,756.5 | 5,114.5 | 1.71× faster |
| diagonal | 1 × 3 | 614.7 | 359.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,559.0 | 905.5 | 1.72× faster |
| bitwise xor | 1,024 elements | 781.8 | 454.0 | 1.72× faster |
| diagonal | 32 × 32 | 617.6 | 358.3 | 1.72× faster |
| Output reuse: add | 512 × 3, float64 | 1,050.8 | 609.6 | 1.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 898.5 | 1.73× faster |
| array equiv | 1,024 elements | 1,905.6 | 1,103.9 | 1.73× faster |
| indices | 32 × 32 | 3,270.0 | 1,893.0 | 1.73× faster |
| array | 3 elements | 318.8 | 184.5 | 1.73× faster |
| in-place right shift | 1,024 elements | 1,369.0 | 792.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,283.5 | 2,475.5 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,335.5 | 3,654.0 | 1.73× faster |
| copysign | 3 elements | 398.7 | 229.7 | 1.74× faster |
| 2D vector subtraction | pre-existing rows | 395.8 | 227.9 | 1.74× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,043.3 | 599.6 | 1.74× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 442.2 | 253.9 | 1.74× faster |
| 3D vector unary plus | pre-existing rows | 353.8 | 203.0 | 1.74× faster |
| size | 3 elements | 217.8 | 124.6 | 1.75× faster |
| Arguments: tobytes order | 512 × 3, float64 | 919.5 | 526.0 | 1.75× faster |
| integer operator.negative | 1,024 elements, int64 | 552.3 | 315.9 | 1.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,654.0 | 4,930.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,271.5 | 1,863.0 | 1.76× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,066.7 | 605.5 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 464.0 | 263.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,558.5 | 2,011.5 | 1.77× faster |
| subtract | 3 elements | 368.7 | 208.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,706.0 | 2,088.5 | 1.77× faster |
| size | 1,024 elements | 220.2 | 124.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,266.0 | 712.5 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.5 | 706.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,595.0 | 897.5 | 1.78× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,841.3 | 2,160.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,832.5 | 12,270.5 | 1.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,473.0 | 13,754.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,731.0 | 3,774.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,877.0 | 12,823.5 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,532.0 | 3,100.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,730.5 | 12,737.5 | 1.78× faster |
| fabs | 3 elements | 363.1 | 203.4 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,726.5 | 13,841.5 | 1.79× faster |
| add | 3 elements | 370.9 | 207.6 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 2,904.8 | 1,624.9 | 1.79× faster |
| abs | 1,024 elements | 598.5 | 334.4 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,940.0 | 2,758.0 | 1.79× faster |
| empty like | 3 elements | 279.3 | 155.7 | 1.79× faster |
| var | 3 elements | 8,614.1 | 4,801.9 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,598.5 | 891.0 | 1.79× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,281.5 | 713.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,124.5 | 1,737.0 | 1.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,587.5 | 14,204.5 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,097.5 | 1,717.5 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 776.0 | 1.80× faster |
| bitwise and | 1,024 elements | 658.4 | 364.7 | 1.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,559.0 | 14,138.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,260.0 | 1,800.0 | 1.81× faster |
| Output reuse: stack | 512 × 3, float64 | 7,083.6 | 3,907.5 | 1.81× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.5 | 703.5 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,286.0 | 12,278.5 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,817.0 | 10,359.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,105.0 | 2,258.0 | 1.82× faster |
| Output reuse: radians | 8 × 3, float64 | 398.5 | 219.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,629.5 | 2,543.0 | 1.82× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,922.7 | 1,055.7 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,889.0 | 2,133.5 | 1.82× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,349.0 | 740.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.0 | 707.0 | 1.82× faster |
| fmax | 3 elements | 427.5 | 234.2 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,157.5 | 9,944.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,893.0 | 2,131.5 | 1.83× faster |
| Array method: all | 1,024 elements | 1,266.5 | 693.2 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,448.0 | 2,434.5 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.0 | 611.0 | 1.83× faster |
| multiply | 3 elements | 380.4 | 207.8 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,946.5 | 2,702.0 | 1.83× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,379.5 | 753.5 | 1.83× faster |
| bincount | 3 elements | 349.0 | 190.6 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 453.5 | 247.5 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,742.5 | 2,586.5 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 982.2 | 535.3 | 1.83× faster |
| sinh | 3 elements | 397.0 | 216.3 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,304.5 | 9,960.5 | 1.84× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,319.5 | 718.0 | 1.84× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,287.0 | 700.0 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 449.5 | 244.4 | 1.84× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 447.0 | 243.0 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,048.0 | 2,200.5 | 1.84× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,384.2 | 751.9 | 1.84× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 475.0 | 258.0 | 1.84× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,280.5 | 694.5 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,306.5 | 707.5 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,991.5 | 10,276.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,473.0 | 3,499.5 | 1.85× faster |
| arcsinh | 3 elements | 403.6 | 218.1 | 1.85× faster |
| in-place power | 1,024 elements | 860.5 | 465.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,870.5 | 2,629.5 | 1.85× faster |
| fmin | 3 elements | 436.6 | 235.3 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,283.0 | 691.0 | 1.86× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,349.5 | 726.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,819.5 | 2,590.0 | 1.86× faster |
| atleast 2d | 1,024 elements | 468.8 | 251.8 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,290.5 | 693.0 | 1.86× faster |
| empty | 1,024 elements | 217.0 | 116.5 | 1.86× faster |
| Output reuse: rint | 8 × 3, float64 | 380.9 | 204.4 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,983.5 | 4,820.0 | 1.86× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,346.5 | 1,793.3 | 1.87× faster |
| atleast 2d | 3 elements | 471.0 | 252.2 | 1.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,069.5 | 12,880.5 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,274.5 | 681.5 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,311.0 | 701.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,008.5 | 2,677.5 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,788.5 | 2,023.5 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.0 | 689.5 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 457.5 | 244.0 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,760.5 | 2,538.0 | 1.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,966.5 | 12,236.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,345.0 | 716.5 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,111.0 | 2,184.5 | 1.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,407.0 | 12,942.0 | 1.89× faster |
| zeros | 1,024 elements | 342.5 | 181.4 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,006.0 | 2,120.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,443.0 | 2,350.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,372.0 | 725.5 | 1.89× faster |
| Output reuse: ceil | 8 × 3, float64 | 393.4 | 207.9 | 1.89× faster |
| operator.xor | 1,024 elements | 678.2 | 358.4 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,835.5 | 2,553.0 | 1.89× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,312.5 | 1,219.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,338.5 | 705.0 | 1.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,886.0 | 2,046.5 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,158.0 | 609.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,201.0 | 4,835.5 | 1.90× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 444.5 | 233.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,296.5 | 2,776.0 | 1.91× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,010.0 | 2,101.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,395.0 | 2,301.5 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,361.5 | 2,275.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,232.0 | 2,728.0 | 1.92× faster |
| 3D vector subtraction | pre-existing rows | 396.6 | 206.6 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,056.5 | 2,631.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,024.0 | 2,613.0 | 1.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.3 | 207.1 | 1.92× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 690.5 | 359.0 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 284.8 | 147.8 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,690.0 | 2,952.5 | 1.93× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,087.0 | 564.0 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,335.0 | 692.5 | 1.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,662.0 | 12,270.0 | 1.93× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,393.0 | 722.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,777.5 | 3,511.0 | 1.93× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.5 | 572.5 | 1.93× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,699.1 | 2,428.8 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,788.0 | 3,508.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,504.5 | 2,327.5 | 1.94× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,381.5 | 713.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,025.5 | 2,595.0 | 1.94× faster |
| 2D vector addition | pre-existing rows | 398.1 | 205.4 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,915.5 | 2,536.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,182.5 | 2,156.5 | 1.94× faster |
| where(condition): 2d | 8 × 2 | 640.1 | 329.5 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 392.3 | 201.8 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,667.5 | 2,911.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,812.0 | 3,491.5 | 1.95× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,689.5 | 2,911.5 | 1.95× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 708.0 | 362.0 | 1.96× faster |
| rint | 3 elements | 360.5 | 184.2 | 1.96× faster |
| Output reuse: divide | 8 × 3, float64 | 639.5 | 326.5 | 1.96× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,388.0 | 708.5 | 1.96× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,038.0 | 529.5 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,852.0 | 944.5 | 1.96× faster |
| Output reuse: take | 8 × 3, float64 | 1,723.0 | 877.8 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,230.0 | 1,643.0 | 1.97× faster |
| logical xor | 3 elements | 369.5 | 187.9 | 1.97× faster |
| log1p | 3 elements | 380.2 | 193.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,038.5 | 3,061.5 | 1.97× faster |
| integer divmod | 3 elements, int64 | 913.5 | 463.0 | 1.97× faster |
| 3D vector addition | pre-existing rows | 399.0 | 202.2 | 1.97× faster |
| column stack | 1,024 elements | 2,641.9 | 1,338.7 | 1.97× faster |
| sin out | 8 elements | 434.8 | 220.3 | 1.97× faster |
| expm1 | 3 elements | 377.2 | 191.1 | 1.97× faster |
| Output reuse: sqrt | 8 × 3, float64 | 376.7 | 190.3 | 1.98× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,380.0 | 697.0 | 1.98× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,940.0 | 1,484.5 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,080.0 | 2,563.0 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,139.0 | 1,583.5 | 1.98× faster |
| 3D vector component-wise division | pre-existing rows | 385.9 | 194.6 | 1.98× faster |
| degrees | 3 elements | 326.3 | 164.5 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,661.5 | 2,350.0 | 1.98× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.5 | 540.5 | 1.98× faster |
| true divide | 3 elements | 358.0 | 180.4 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,307.5 | 3,682.0 | 1.98× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,036.2 | 522.1 | 1.98× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,032.5 | 1,525.5 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,630.5 | 1,822.5 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.0 | 200.2 | 1.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,210.0 | 2,112.0 | 1.99× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,440.0 | 722.0 | 1.99× faster |
| logical or | 3 elements | 373.3 | 187.1 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,043.0 | 3,028.5 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,344.5 | 673.5 | 2.00× faster |
| operator.divmod | 3 elements | 943.2 | 472.4 | 2.00× faster |
| rad2deg | 3 elements | 326.3 | 163.3 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 558.0 | 2.00× faster |
| radians | 3 elements | 326.2 | 162.9 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,031.5 | 515.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,097.0 | 2,543.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,120.5 | 559.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,896.0 | 3,435.5 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,128.5 | 11,024.0 | 2.01× faster |
| log | 3 elements | 372.8 | 185.6 | 2.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,650.5 | 3,804.0 | 2.01× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,407.5 | 699.0 | 2.01× faster |
| log2 | 3 elements | 376.0 | 186.7 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,667.0 | 2,317.0 | 2.01× faster |
| fmin.different | 3 elements | 399.9 | 198.3 | 2.02× faster |
| Array method: copy | 3 elements | 254.7 | 126.1 | 2.02× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,225.0 | 606.0 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,586.0 | 784.5 | 2.02× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,253.0 | 2,103.5 | 2.02× faster |
| Output reuse: add | 8 × 3, float64 | 647.1 | 320.0 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,425.0 | 704.5 | 2.02× faster |
| log10 | 3 elements | 391.2 | 193.3 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 740.1 | 365.3 | 2.03× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.5 | 556.5 | 2.03× faster |
| arange | 1,024 elements | 677.8 | 334.4 | 2.03× faster |
| absolute | 1,024 elements | 596.9 | 294.1 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,177.5 | 1,564.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,002.5 | 10,832.5 | 2.03× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,120.5 | 551.5 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,427.5 | 1,684.0 | 2.04× faster |
| exp | 3 elements | 376.6 | 185.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,771.0 | 11,179.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,241.5 | 2,572.5 | 2.04× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,410.5 | 692.0 | 2.04× faster |
| Output reuse: subtract | 8 × 3, float64 | 644.1 | 315.9 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,343.0 | 658.5 | 2.04× faster |
| Array method: flatten | 3 elements | 261.3 | 128.1 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,727.0 | 11,140.0 | 2.04× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 541.0 | 2.04× faster |
| arcsin | 3 elements | 375.2 | 183.7 | 2.04× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 745.4 | 364.8 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,071.0 | 1,500.5 | 2.05× faster |
| Output reuse: multiply | 8 × 3, float64 | 644.7 | 314.7 | 2.05× faster |
| arctan2 | 3 elements | 403.6 | 197.0 | 2.05× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,182.0 | 576.5 | 2.05× faster |
| arctan | 3 elements | 376.0 | 183.3 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,234.5 | 600.5 | 2.06× faster |
| cumprod | 1,024 elements | 5,215.3 | 2,536.1 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,412.0 | 1,657.0 | 2.06× faster |
| deg2rad | 3 elements | 332.4 | 161.4 | 2.06× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.5 | 541.5 | 2.06× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,023.6 | 1,950.0 | 2.06× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,154.5 | 557.5 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,632.0 | 788.0 | 2.07× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 757.4 | 365.6 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,498.0 | 2,651.5 | 2.07× faster |
| signbit | 3 elements | 363.4 | 175.2 | 2.07× faster |
| prod | 1,024 elements | 2,386.4 | 1,149.0 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 727.0 | 350.0 | 2.08× faster |
| Output reuse: sign | 8 × 3, float64 | 405.7 | 195.2 | 2.08× faster |
| Output reuse: concatenate | 8 × 3, float64 | 786.8 | 378.4 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,192.5 | 1,533.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,955.0 | 2,858.0 | 2.08× faster |
| Output reuse: maximum | 8 × 3, float64 | 654.6 | 312.9 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,498.5 | 2,145.5 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,563.0 | 2,651.0 | 2.10× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,310.5 | 1,100.5 | 2.10× faster |
| isneginf | 1,024 elements | 1,736.4 | 827.0 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,158.0 | 551.5 | 2.10× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,164.5 | 1,505.0 | 2.10× faster |
| Output reuse: minimum | 8 × 3, float64 | 658.5 | 313.1 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,802.0 | 1,807.0 | 2.10× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,057.0 | 502.0 | 2.11× faster |
| arange | 3 elements | 354.2 | 168.2 | 2.11× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.3 | 179.4 | 2.11× faster |
| empty like | 1,024 elements | 325.8 | 154.4 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,881.0 | 890.5 | 2.11× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,398.8 | 5,860.4 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,877.0 | 1,828.5 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,585.5 | 2,160.5 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,253.0 | 590.0 | 2.12× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,478.4 | 12,933.8 | 2.12× faster |
| copy | 3 elements | 425.2 | 200.1 | 2.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,117.5 | 2,876.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,154.5 | 1,482.5 | 2.13× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,007.5 | 942.5 | 2.13× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,146.0 | 538.0 | 2.13× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,397.0 | 1,124.9 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,347.0 | 632.0 | 2.13× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.5 | 502.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,638.0 | 1,704.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,163.0 | 1,481.5 | 2.13× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,434.5 | 671.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 507.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,312.5 | 1,546.0 | 2.14× faster |
| integer remainder | 3 elements, int64 | 385.3 | 179.6 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 385.5 | 179.5 | 2.15× faster |
| squared distance | 1,024 elements | 1,492.8 | 694.9 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,041.5 | 2,343.5 | 2.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,205.3 | 1,488.8 | 2.15× faster |
| integer mod | 3 elements, int64 | 387.4 | 179.6 | 2.16× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,293.3 | 12,187.2 | 2.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,766.5 | 1,744.5 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,723.0 | 798.0 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,404.0 | 650.0 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,392.5 | 644.5 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,436.0 | 664.5 | 2.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,109.0 | 1,438.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,214.5 | 560.5 | 2.17× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 844.0 | 389.4 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 399.9 | 184.5 | 2.17× faster |
| isnan | 3 elements | 377.2 | 173.7 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 642.0 | 295.5 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,196.9 | 1,470.3 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,699.5 | 2,157.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,822.5 | 1,754.0 | 2.18× faster |
| divide | 3 elements | 397.4 | 182.3 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,236.5 | 566.0 | 2.18× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 668.5 | 306.0 | 2.18× faster |
| where(condition): 1d | 512 elements | 1,452.5 | 663.7 | 2.19× faster |
| isfinite | 3 elements | 377.5 | 172.4 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,187.5 | 2,368.0 | 2.19× faster |
| Output reuse: isnan | 8 × 3, float64 | 397.9 | 181.4 | 2.19× faster |
| isinf | 3 elements | 379.2 | 172.4 | 2.20× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,421.9 | 2,460.5 | 2.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,836.5 | 5,364.2 | 2.21× faster |
| right shift | 3 elements | 362.6 | 164.3 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,913.5 | 1,772.5 | 2.21× faster |
| bitwise and | 3 elements | 363.9 | 164.8 | 2.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,161.5 | 526.0 | 2.21× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,366.0 | 618.5 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 667.5 | 302.0 | 2.21× faster |
| searchsorted | 1,024 elements | 13,632.4 | 6,162.1 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,969.0 | 890.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,849.5 | 2,190.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,766.0 | 2,151.5 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,448.5 | 2,459.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,915.5 | 2,217.5 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,126.0 | 507.5 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,378.5 | 7,821.5 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,839.5 | 2,176.5 | 2.22× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,126.0 | 506.0 | 2.23× faster |
| sqrt out | 8 elements | 375.8 | 168.8 | 2.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 493.0 | 2.23× faster |
| Output reuse: isinf | 8 × 3, float64 | 401.8 | 179.9 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,251.0 | 560.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,922.5 | 2,203.5 | 2.23× faster |
| diff | 1,024 elements | 2,315.3 | 1,034.4 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,234.5 | 1,442.5 | 2.24× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,184.0 | 528.0 | 2.24× faster |
| bitwise or | 3 elements | 363.7 | 162.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,459.0 | 1,540.0 | 2.25× faster |
| integer not equal | 3 elements, int64 | 367.3 | 163.3 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,434.0 | 2,413.5 | 2.25× faster |
| 2D vector component-wise division | pre-existing rows | 385.1 | 171.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,130.0 | 501.5 | 2.25× faster |
| Output reuse: negative | 8 × 3, float64 | 388.7 | 172.5 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,007.0 | 890.5 | 2.25× faster |
| integer less equal | 3 elements, int64 | 367.6 | 163.0 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,898.5 | 1,728.5 | 2.26× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,091.0 | 1,369.5 | 2.26× faster |
| integer add | 3 elements, int64 | 363.4 | 161.0 | 2.26× faster |
| Output reuse: round | 8 × 3, float64 | 958.9 | 424.8 | 2.26× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,928.1 | 2,181.4 | 2.26× faster |
| Arguments: interp period | 512 elements | 16,838.3 | 7,447.5 | 2.26× faster |
| Array method: flatten | 1,024 elements | 428.0 | 189.2 | 2.26× faster |
| integer power | 3 elements, int64 | 366.1 | 161.8 | 2.26× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,135.0 | 501.5 | 2.26× faster |
| left shift | 3 elements | 368.7 | 162.8 | 2.26× faster |
| integer pow | 3 elements, int64 | 366.0 | 161.6 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,460.5 | 1,968.0 | 2.27× faster |
| Array method: astype | 3 elements | 318.3 | 140.4 | 2.27× faster |
| greater equal | 3 elements | 377.4 | 166.4 | 2.27× faster |
| hypot | 3 elements | 376.3 | 165.9 | 2.27× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,607.1 | 2,469.3 | 2.27× faster |
| Output reuse: positive | 8 × 3, float64 | 386.8 | 170.3 | 2.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,167.5 | 513.5 | 2.27× faster |
| integer less | 3 elements, int64 | 368.0 | 161.6 | 2.28× faster |
| Array protocol: pickle | 3 int64 elements | 4,226.0 | 1,854.6 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,892.0 | 1,707.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,844.5 | 8,264.5 | 2.28× faster |
| greater | 3 elements | 378.1 | 165.7 | 2.28× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,361.0 | 1,472.0 | 2.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,614.5 | 2,018.0 | 2.29× faster |
| less | 3 elements | 377.6 | 165.1 | 2.29× faster |
| integer equal | 3 elements, int64 | 371.9 | 162.5 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,422.5 | 621.5 | 2.29× faster |
| floor | 3 elements | 337.9 | 147.6 | 2.29× faster |
| copysign | 1,024 elements | 1,271.9 | 555.2 | 2.29× faster |
| not equal | 3 elements | 376.4 | 164.3 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,992.0 | 2,178.5 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,211.0 | 2,272.5 | 2.29× faster |
| Output reuse: abs | 8 × 3, float64 | 395.1 | 172.3 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,247.5 | 544.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.5 | 484.5 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 677.0 | 295.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,447.0 | 630.5 | 2.30× faster |
| result type | 1,024 elements | 189.6 | 82.5 | 2.30× faster |
| linspace: dtype=int64 | 512 samples | 7,285.9 | 3,168.9 | 2.30× faster |
| less equal | 3 elements | 378.0 | 164.3 | 2.30× faster |
| equal | 3 elements | 380.2 | 165.1 | 2.30× faster |
| Output reuse: invert | 8 × 3, int64 | 385.9 | 167.4 | 2.31× faster |
| Array method: copy | 1,024 elements | 423.9 | 183.6 | 2.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 745.4 | 322.2 | 2.31× faster |
| integer greater | 3 elements, int64 | 375.2 | 162.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,344.0 | 10,933.0 | 2.32× faster |
| Output reuse: fabs | 8 × 3, float64 | 397.7 | 171.4 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,933.0 | 1,263.5 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 884.5 | 380.5 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,880.0 | 1,237.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,190.0 | 2,230.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,913.0 | 1,251.5 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,983.5 | 2,137.5 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,287.0 | 550.5 | 2.34× faster |
| integer multiply | 3 elements, int64 | 364.1 | 155.7 | 2.34× faster |
| minimum | 3 elements | 380.6 | 162.7 | 2.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,400.0 | 5,300.5 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 718.5 | 307.0 | 2.34× faster |
| Output reuse: right shift | 8 × 3, int64 | 757.0 | 323.4 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,239.0 | 528.5 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,979.0 | 7,667.5 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,302.0 | 555.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,009.5 | 2,133.0 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,962.0 | 1,259.5 | 2.35× faster |
| ceil | 3 elements | 338.1 | 143.7 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,127.0 | 8,129.0 | 2.35× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,273.0 | 541.0 | 2.35× faster |
| unravel index | 3 elements | 748.2 | 317.8 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,031.5 | 2,137.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 870.0 | 369.5 | 2.35× faster |
| integer subtract | 3 elements, int64 | 362.0 | 153.7 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,091.5 | 3,434.5 | 2.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,164.0 | 493.5 | 2.36× faster |
| shape | 3 elements | 202.8 | 85.9 | 2.36× faster |
| integer power | 1,024 elements, int64 | 2,369.7 | 1,003.1 | 2.36× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,078.0 | 1,300.5 | 2.37× faster |
| maximum | 3 elements | 380.2 | 160.4 | 2.37× faster |
| shape | 1,024 elements | 203.1 | 85.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 935.0 | 393.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 940.0 | 395.5 | 2.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,872.5 | 2,050.0 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,889.5 | 5,416.5 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,748.0 | 734.5 | 2.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,042.5 | 2,118.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,353.5 | 1,826.0 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.5 | 548.0 | 2.39× faster |
| integer operator.remainder | 3 elements, int64 | 406.5 | 170.2 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,962.0 | 3,333.5 | 2.39× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,298.5 | 543.5 | 2.39× faster |
| divmod | 3 elements | 912.2 | 381.6 | 2.39× faster |
| sin | 3 elements | 342.1 | 143.1 | 2.39× faster |
| tan | 3 elements | 341.5 | 142.8 | 2.39× faster |
| isscalar | 1,024 elements | 683.0 | 285.6 | 2.39× faster |
| operator.floordiv | 3 elements | 413.5 | 172.9 | 2.39× faster |
| nonzero | 3 elements | 503.8 | 210.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 872.5 | 364.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 944.5 | 394.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.5 | 547.0 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,325.0 | 552.5 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,738.5 | 1,557.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 703.0 | 292.5 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.5 | 470.5 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.5 | 543.0 | 2.41× faster |
| random.rand | 3 elements | 516.5 | 214.5 | 2.41× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 696.0 | 289.0 | 2.41× faster |
| Array protocol: iter | 1,024 int64 elements | 29,043.5 | 12,059.6 | 2.41× faster |
| isscalar | 3 elements | 683.6 | 283.8 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,997.5 | 1,656.5 | 2.41× faster |
| logical and | 3 elements | 372.9 | 154.4 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,351.0 | 558.5 | 2.42× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.5 | 289.5 | 2.42× faster |
| integer pow | 1,024 elements, int64 | 2,355.6 | 972.1 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 924.5 | 381.5 | 2.42× faster |
| cos | 3 elements | 341.7 | 141.0 | 2.42× faster |
| transpose | 16 × 64 | 364.6 | 150.2 | 2.43× faster |
| result type | 3 elements | 491.9 | 202.6 | 2.43× faster |
| ptp | 1,024 elements | 2,455.9 | 1,011.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,375.0 | 566.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,360.0 | 559.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 956.5 | 393.5 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,277.5 | 525.0 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 760.5 | 312.5 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,372.0 | 563.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 889.0 | 365.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,975.5 | 1,221.0 | 2.44× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 673.0 | 276.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 913.5 | 374.5 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,281.5 | 525.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,361.0 | 3,425.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,549.5 | 10,455.5 | 2.44× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 677.0 | 276.5 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,506.0 | 10,408.5 | 2.45× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 530.5 | 2.45× faster |
| transpose | 1 × 3 | 366.2 | 149.1 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 939.0 | 382.0 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,534.5 | 10,793.5 | 2.46× faster |
| Output reuse: hypot | 8 × 3, float64 | 809.8 | 329.3 | 2.46× faster |
| copy | 1,024 elements | 663.3 | 269.6 | 2.46× faster |
| Output reuse: vecdot | 8 × 3, float64 | 938.4 | 381.3 | 2.46× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,467.2 | 1,002.4 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 977.0 | 396.5 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,232.7 | 1,715.8 | 2.47× faster |
| arccos | 3 elements | 336.7 | 136.4 | 2.47× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,288.0 | 521.5 | 2.47× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,305.2 | 528.0 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,016.0 | 1,620.5 | 2.48× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,403.5 | 565.5 | 2.48× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,330.5 | 536.0 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 747.0 | 300.5 | 2.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,413.5 | 2,177.5 | 2.49× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,368.0 | 550.0 | 2.49× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,301.5 | 1,324.5 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,337.5 | 536.5 | 2.49× faster |
| integer operator.power | 3 elements, int64 | 386.3 | 154.8 | 2.50× faster |
| integer operator.power | 1,024 elements, int64 | 2,403.9 | 963.3 | 2.50× faster |
| integer positive | 3 elements, int64 | 328.0 | 131.4 | 2.50× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 390.5 | 156.2 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,996.5 | 1,597.5 | 2.50× faster |
| reshape | 1,024 elements | 622.7 | 248.9 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,386.5 | 553.5 | 2.50× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 926.7 | 369.8 | 2.51× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,094.0 | 1,233.5 | 2.51× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,404.0 | 559.0 | 2.51× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.3 | 156.9 | 2.51× faster |
| operator.right shift | 3 elements | 392.7 | 156.1 | 2.52× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,177.1 | 865.4 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,339.0 | 531.5 | 2.52× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,361.5 | 539.0 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,340.5 | 1,716.0 | 2.53× faster |
| interp.unordered | 3 elements | 794.6 | 314.0 | 2.53× faster |
| integer operator.equal | 3 elements, int64 | 397.9 | 157.2 | 2.53× faster |
| integer operator.not equal | 3 elements, int64 | 395.5 | 156.2 | 2.53× faster |
| vstack | 1,024 elements | 2,340.1 | 923.3 | 2.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 713.3 | 281.4 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,530.0 | 2,181.0 | 2.54× faster |
| operator.xor | 3 elements | 396.1 | 156.2 | 2.54× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,384.0 | 545.5 | 2.54× faster |
| integer operator.greater | 3 elements, int64 | 394.7 | 155.5 | 2.54× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.5 | 155.4 | 2.54× faster |
| integer operator.less | 3 elements, int64 | 393.8 | 155.1 | 2.54× faster |
| positive | 3 elements | 334.2 | 131.6 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,387.0 | 545.5 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,537.5 | 1,784.5 | 2.54× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,406.0 | 551.5 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,393.0 | 1,722.0 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,330.5 | 521.0 | 2.55× faster |
| integer negative | 3 elements, int64 | 333.7 | 130.6 | 2.56× faster |
| integer operator.less equal | 3 elements, int64 | 398.4 | 155.9 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,359.0 | 531.5 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,346.0 | 1,308.5 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,356.5 | 1,311.5 | 2.56× faster |
| bitwise xor | 3 elements | 415.5 | 162.2 | 2.56× faster |
| logical not | 3 elements | 341.2 | 133.0 | 2.57× faster |
| operator.left shift | 3 elements | 397.7 | 155.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,691.0 | 9,622.5 | 2.57× faster |
| linspace: dtype=float64 | 512 samples | 5,669.9 | 2,206.3 | 2.57× faster |
| round.decimals | 3 elements | 2,267.2 | 881.4 | 2.57× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,910.1 | 741.7 | 2.58× faster |
| integer operator.greater equal | 3 elements, int64 | 400.7 | 155.5 | 2.58× faster |
| sign | 3 elements | 341.4 | 132.4 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 535.0 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,064.0 | 1,573.5 | 2.58× faster |
| bitwise not | 3 elements | 333.2 | 129.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,443.5 | 9,437.0 | 2.59× faster |
| bitwise invert | 3 elements | 334.6 | 129.0 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,253.5 | 1,254.0 | 2.59× faster |
| invert | 3 elements | 334.3 | 128.8 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,561.5 | 1,756.5 | 2.60× faster |
| repeat | 1,024 elements | 2,857.5 | 1,098.6 | 2.60× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,493.3 | 573.6 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,476.0 | 1,718.5 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,384.5 | 531.5 | 2.60× faster |
| unique: return counts | 512 elements | 12,338.5 | 4,729.5 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,417.0 | 543.0 | 2.61× faster |
| matmul | 1,024 elements | 872.2 | 333.7 | 2.61× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,513.0 | 1,726.5 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,943.5 | 9,158.5 | 2.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,835.0 | 2.62× faster |
| integer abs | 3 elements, int64 | 330.3 | 125.9 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,307.5 | 498.0 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,212.0 | 461.5 | 2.63× faster |
| integer absolute | 3 elements, int64 | 331.6 | 125.9 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,557.5 | 1,729.0 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,352.0 | 512.5 | 2.64× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 606.5 | 229.9 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,711.5 | 1,406.5 | 2.64× faster |
| Output reuse: take | 512 × 3, float64 | 3,713.0 | 1,407.0 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,428.0 | 540.5 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,274.0 | 1,236.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,425.5 | 1,291.5 | 2.65× faster |
| 2D vector unary plus | pre-existing rows | 353.4 | 133.1 | 2.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,881.5 | 4,849.5 | 2.66× faster |
| dot | 1,024 elements | 619.2 | 233.0 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,309.0 | 492.5 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,257.5 | 9,121.0 | 2.66× faster |
| Arguments: tobytes order | 8 × 3, float64 | 397.1 | 149.2 | 2.66× faster |
| count nonzero | 3 elements | 273.4 | 102.6 | 2.66× faster |
| integer operator.multiply | 3 elements, int64 | 393.4 | 147.5 | 2.67× faster |
| interp | 3 elements | 817.9 | 306.6 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,666.5 | 2,122.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,413.0 | 529.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,693.0 | 1,381.5 | 2.67× faster |
| around.decimals | 3 elements | 2,267.0 | 847.7 | 2.67× faster |
| fliplr | 3 elements | 345.6 | 129.2 | 2.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,498.8 | 559.9 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,324.5 | 493.5 | 2.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,682.0 | 2,117.0 | 2.68× faster |
| integer maximum | 3 elements, int64 | 374.4 | 139.2 | 2.69× faster |
| frombuffer.offset | 1,024 elements | 478.4 | 177.7 | 2.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,456.0 | 540.5 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,776.0 | 1,401.5 | 2.69× faster |
| integer operator.add | 3 elements, int64 | 395.7 | 146.8 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,722.0 | 1,379.5 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,714.0 | 1,376.0 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,313.5 | 486.5 | 2.70× faster |
| integer operator.subtract | 3 elements, int64 | 391.7 | 144.6 | 2.71× faster |
| integer minimum | 3 elements, int64 | 438.7 | 161.9 | 2.71× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,500.6 | 553.7 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,368.0 | 504.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,442.0 | 1,268.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,329.5 | 1,226.5 | 2.71× faster |
| nonzero | 1,024 elements | 2,888.2 | 1,063.6 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,431.0 | 1,258.5 | 2.73× faster |
| frombuffer.offset | 3 elements | 483.4 | 177.2 | 2.73× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,473.5 | 540.0 | 2.73× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 826.0 | 302.5 | 2.73× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 848.0 | 310.5 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,303.5 | 477.0 | 2.73× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,431.5 | 523.0 | 2.74× faster |
| diag | 3 elements | 980.0 | 355.7 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,799.0 | 1,376.0 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.0 | 1,249.5 | 2.76× faster |
| fliplr | 1,024 elements | 344.6 | 124.7 | 2.76× faster |
| sqrt | 3 elements | 326.8 | 118.2 | 2.76× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,373.5 | 496.5 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,223.5 | 2,245.5 | 2.77× faster |
| argwhere | 1,024 elements | 5,300.6 | 1,912.5 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,505.0 | 543.0 | 2.77× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,217.9 | 3,325.5 | 2.77× faster |
| reshape | 3 elements | 644.1 | 232.3 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.5 | 1,585.0 | 2.78× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,097.6 | 2,551.2 | 2.78× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,453.6 | 521.9 | 2.79× faster |
| column stack | 3 elements | 1,603.5 | 575.3 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,340.0 | 480.5 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,778.5 | 1,353.5 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,359.0 | 1,201.0 | 2.80× faster |
| Arguments: unique equal nan | 512 elements | 11,135.9 | 3,980.7 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,378.0 | 492.5 | 2.80× faster |
| Output reuse: clip | 8 × 3, float64 | 1,851.1 | 661.5 | 2.80× faster |
| Arguments: index range | 512 × 3, float64 | 26,976.6 | 9,639.5 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,417.5 | 506.5 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,477.0 | 1,599.5 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,489.5 | 531.0 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,616.0 | 2,001.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,440.5 | 1,226.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,568.0 | 1,268.5 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,336.5 | 474.0 | 2.82× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,444.0 | 511.5 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,493.0 | 1,591.5 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,193.5 | 1,484.5 | 2.82× faster |
| sort | 3 elements, non-monotonic | 793.8 | 280.6 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,498.5 | 529.5 | 2.83× faster |
| in-place mod | 3 elements | 993.5 | 351.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,417.0 | 500.5 | 2.83× faster |
| integer operator.positive | 3 elements, int64 | 348.0 | 122.7 | 2.84× faster |
| integer operator.negative | 3 elements, int64 | 353.7 | 124.6 | 2.84× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,432.0 | 503.5 | 2.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,659.0 | 1,986.0 | 2.85× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,097.0 | 5,297.5 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,435.0 | 503.5 | 2.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,683.0 | 1,992.5 | 2.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,485.5 | 520.5 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 342.9 | 120.1 | 2.86× faster |
| integer operator.invert | 3 elements, int64 | 353.3 | 123.5 | 2.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,503.5 | 525.5 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 568.3 | 198.5 | 2.86× faster |
| isposinf | 1,024 elements | 2,174.0 | 759.0 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,694.5 | 1,988.0 | 2.86× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,882.5 | 5,541.5 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,851.0 | 1,342.5 | 2.87× faster |
| integer divide | 3 elements, int64 | 852.5 | 296.8 | 2.87× faster |
| absolute | 3 elements | 342.6 | 119.2 | 2.87× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,522.5 | 529.5 | 2.88× faster |
| integer positive | 1,024 elements, int64 | 569.2 | 197.9 | 2.88× faster |
| abs | 3 elements | 342.6 | 119.0 | 2.88× faster |
| 2D vector absolute value | pre-existing rows | 342.4 | 118.9 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,415.5 | 491.5 | 2.88× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,540.5 | 5,393.5 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,594.0 | 1,245.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,544.0 | 534.0 | 2.89× faster |
| integer operator.absolute | 3 elements, int64 | 350.8 | 121.3 | 2.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,393.0 | 480.0 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,472.0 | 506.5 | 2.91× faster |
| flatnonzero | 1,024 elements | 3,385.5 | 1,162.7 | 2.91× faster |
| linspace: dtype=bool | 512 samples | 6,424.9 | 2,206.5 | 2.91× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,380.9 | 4,576.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,577.0 | 2,246.5 | 2.93× faster |
| vstack | 3 elements | 1,788.7 | 610.7 | 2.93× faster |
| flatnonzero | 3 elements | 889.1 | 302.0 | 2.94× faster |
| broadcast arrays | 3 elements | 1,048.2 | 356.0 | 2.94× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,987.8 | 674.2 | 2.95× faster |
| Arguments: searchsorted right | 512 elements | 961.3 | 326.0 | 2.95× faster |
| integer true divide | 3 elements, int64 | 880.3 | 298.1 | 2.95× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,019.5 | 5,079.5 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,372.0 | 464.0 | 2.96× faster |
| negative | 3 elements | 359.3 | 121.5 | 2.96× faster |
| broadcast arrays | 1,024 elements | 1,051.0 | 355.4 | 2.96× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,223.4 | 413.4 | 2.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,427.0 | 1,494.0 | 2.96× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,569.0 | 529.3 | 2.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,700.5 | 2,591.5 | 2.97× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,544.0 | 519.5 | 2.97× faster |
| bool | scalar 1,024 | 256.2 | 86.0 | 2.98× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,546.5 | 519.0 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,338.0 | 448.5 | 2.98× faster |
| eye | 2 × 2 | 1,009.8 | 337.8 | 2.99× faster |
| in-place floor divide | 3 elements | 1,033.0 | 345.0 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,372.5 | 458.0 | 3.00× faster |
| array equiv | 3 elements | 1,460.1 | 487.2 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,656.0 | 1,553.0 | 3.00× faster |
| inner | 1,024 elements | 867.5 | 288.7 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,755.0 | 2,580.5 | 3.01× faster |
| bool | scalar 3 | 255.8 | 84.9 | 3.01× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,132.0 | 1,371.0 | 3.01× faster |
| diag | 32 elements | 1,348.4 | 446.6 | 3.02× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,550.0 | 512.0 | 3.03× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,308.6 | 762.1 | 3.03× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,827.3 | 602.6 | 3.03× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,963.1 | 647.3 | 3.03× faster |
| squared length | 1,024 elements | 715.1 | 235.7 | 3.03× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,855.5 | 1,270.5 | 3.03× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 654.5 | 214.6 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,246.3 | 735.6 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,994.5 | 1,306.5 | 3.06× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,610.3 | 1,834.8 | 3.06× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,155.2 | 1,031.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,854.5 | 1,586.0 | 3.06× faster |
| in-place bitwise and | 1,024 elements | 1,256.0 | 410.0 | 3.06× faster |
| linspace: retstep=True | 512 samples | 5,226.6 | 1,701.4 | 3.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,909.3 | 620.0 | 3.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,229.5 | 1,364.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,830.5 | 2,202.5 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,379.0 | 443.5 | 3.11× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,353.0 | 434.5 | 3.11× faster |
| Output reuse: fmax | 8 × 3, float64 | 651.6 | 208.6 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,087.0 | 1,307.5 | 3.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,167.5 | 1,652.5 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,454.5 | 465.0 | 3.13× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,192.5 | 380.8 | 3.13× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,949.0 | 622.2 | 3.13× faster |
| array equal | 3 elements | 1,255.3 | 400.0 | 3.14× faster |
| stack | 1,024 elements | 2,751.0 | 876.6 | 3.14× faster |
| moveaxis | 16 × 64 | 2,071.6 | 660.1 | 3.14× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 662.8 | 211.1 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,260.0 | 719.4 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,161.0 | 1,321.0 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,188.5 | 1,329.5 | 3.15× faster |
| Output reuse: fmin | 8 × 3, float64 | 657.0 | 208.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,389.0 | 439.0 | 3.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,185.5 | 1,317.0 | 3.18× faster |
| diff | 3 elements | 1,681.0 | 528.6 | 3.18× faster |
| all | 1,024 elements | 2,035.4 | 639.2 | 3.18× faster |
| Array method: prod | 3 elements | 691.8 | 217.2 | 3.19× faster |
| operator.matmul | 1,024 elements | 934.0 | 292.9 | 3.19× faster |
| where(condition): 2d | 512 × 2 | 5,450.0 | 1,708.3 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,261.5 | 1,335.5 | 3.19× faster |
| distance | 1,024 elements | 2,436.8 | 762.5 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,361.5 | 425.5 | 3.20× faster |
| integer operator.true divide | 3 elements, int64 | 896.1 | 279.9 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 843.5 | 263.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,858.0 | 3,692.5 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,407.0 | 438.0 | 3.21× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 365.5 | 113.6 | 3.22× faster |
| integer operator.positive | 1,024 elements, int64 | 596.3 | 185.2 | 3.22× faster |
| hstack | 1,024 elements | 2,010.4 | 624.2 | 3.22× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,616.5 | 501.5 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,835.5 | 3,662.5 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,731.5 | 3,938.0 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,182.5 | 1,602.5 | 3.23× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,187.0 | 1,293.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,813.0 | 3,647.0 | 3.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,911.2 | 897.8 | 3.24× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,858.8 | 572.8 | 3.25× faster |
| Array protocol: contains | 1,024 int64 elements | 1,785.5 | 549.7 | 3.25× faster |
| eye | 32 × 32 | 1,400.2 | 430.5 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,798.5 | 3,934.5 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,732.5 | 3,605.0 | 3.25× faster |
| cumsum | 1,024 elements | 3,824.4 | 1,174.0 | 3.26× faster |
| Output reuse: positive | 512 × 3, float64 | 1,015.7 | 311.7 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,116.5 | 1,263.0 | 3.26× faster |
| Output reuse: stack | 8 × 3, float64 | 2,298.1 | 703.8 | 3.27× faster |
| amin | 1,024 elements | 1,497.4 | 457.8 | 3.27× faster |
| Array method: sum | 1,024 elements | 803.7 | 245.6 | 3.27× faster |
| Output reuse: not equal | 8 × 3, float64 | 639.6 | 195.4 | 3.27× faster |
| in-place bitwise or | 1,024 elements | 1,228.0 | 375.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,768.5 | 3,892.5 | 3.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,922.6 | 890.7 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,041.5 | 1,230.5 | 3.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,915.0 | 1,492.0 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,058.0 | 3,959.0 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,378.0 | 1,325.0 | 3.30× faster |
| 3D vector negation | pre-existing rows | 380.2 | 115.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,977.5 | 1,502.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,087.0 | 1,534.5 | 3.32× faster |
| amax | 1,024 elements | 1,481.8 | 446.0 | 3.32× faster |
| 2D vector negation | pre-existing rows | 379.6 | 114.1 | 3.33× faster |
| moveaxis | 1 × 3 | 2,109.7 | 632.5 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,641.0 | 1,386.5 | 3.35× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,188.5 | 354.5 | 3.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,604.5 | 1,373.0 | 3.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,656.5 | 1,388.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,641.5 | 1,382.0 | 3.36× faster |
| full | 1,024 elements | 995.4 | 296.2 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,810.5 | 1,431.0 | 3.36× faster |
| take | 3 elements | 846.6 | 251.8 | 3.36× faster |
| Output reuse: greater equal | 8 × 3, float64 | 644.1 | 191.5 | 3.36× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,688.5 | 1,393.0 | 3.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,913.0 | 1,161.5 | 3.37× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,431.5 | 719.4 | 3.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,430.0 | 1,309.5 | 3.38× faster |
| Output reuse: copysign | 8 × 3, float64 | 633.8 | 187.1 | 3.39× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,501.5 | 1,326.5 | 3.39× faster |
| Output reuse: equal | 8 × 3, float64 | 643.9 | 189.5 | 3.40× faster |
| Output reuse: less | 8 × 3, float64 | 642.7 | 189.1 | 3.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,648.0 | 1,367.0 | 3.40× faster |
| Output reuse: less equal | 8 × 3, float64 | 640.3 | 188.0 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,180.5 | 3,281.0 | 3.41× faster |
| Output reuse: greater | 8 × 3, float64 | 637.5 | 186.9 | 3.41× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,141.5 | 1,212.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,151.0 | 3,555.0 | 3.42× faster |
| Array method: min | 3 elements | 575.1 | 168.2 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,320.0 | 3,307.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,296.0 | 3,580.0 | 3.43× faster |
| Arguments: index range | 8 × 3, float64 | 2,180.1 | 634.1 | 3.44× faster |
| full like | 1,024 elements | 1,173.8 | 341.3 | 3.44× faster |
| Array method: any | 3 elements | 1,173.7 | 340.7 | 3.44× faster |
| trace | 32 × 32 | 1,096.7 | 318.3 | 3.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 910.7 | 263.3 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,506.0 | 1,302.5 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,239.5 | 3,245.5 | 3.46× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,317.6 | 954.7 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,383.5 | 3,273.5 | 3.48× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,229.0 | 353.0 | 3.48× faster |
| Output reuse: argmin | 8 × 3, float64 | 910.1 | 261.4 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,434.0 | 3,569.5 | 3.48× faster |
| ix  | 1,024 elements | 1,876.3 | 538.5 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,563.0 | 3,582.5 | 3.51× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,877.5 | 1,100.5 | 3.52× faster |
| Arguments: searchsorted right | 8 elements | 928.9 | 263.5 | 3.53× faster |
| rollaxis | 16 × 64 | 610.6 | 173.2 | 3.53× faster |
| nanmin | 1,024 elements, finite/NaN | 2,860.3 | 811.0 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,919.5 | 3,942.0 | 3.53× faster |
| nanmax | 1,024 elements, finite/NaN | 2,873.4 | 812.6 | 3.54× faster |
| rollaxis | 1 × 3 | 617.1 | 174.2 | 3.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,700.7 | 1,043.9 | 3.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,638.5 | 1,870.5 | 3.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,713.0 | 1,609.5 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,596.8 | 449.7 | 3.55× faster |
| trace | 1 × 3 | 1,064.5 | 299.4 | 3.56× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,241.5 | 348.5 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,337.5 | 1,217.5 | 3.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,426.9 | 681.2 | 3.56× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,515.0 | 425.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,850.5 | 3,323.5 | 3.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,775.3 | 1,058.5 | 3.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,016.0 | 1,125.0 | 3.57× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,592.1 | 1,846.1 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,793.5 | 3,862.5 | 3.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,412.6 | 7,390.9 | 3.57× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,253.9 | 910.3 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,948.5 | 3,900.0 | 3.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,608.5 | 1,846.0 | 3.58× faster |
| ravel multi index | 3 elements | 921.4 | 257.0 | 3.59× faster |
| in-place power | 3 elements | 510.5 | 142.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,645.0 | 1,290.5 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,720.5 | 1,309.5 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,733.5 | 1,588.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,985.5 | 3,313.5 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,786.0 | 1,323.0 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,173.0 | 1,148.5 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,007.0 | 3,834.0 | 3.65× faster |
| cross | 1,024 × 3 | 23,458.1 | 6,418.5 | 3.65× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,717.9 | 1,013.6 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,899.0 | 1,335.5 | 3.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 801.2 | 218.3 | 3.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,274.5 | 347.0 | 3.67× faster |
| in-place bitwise xor | 1,024 elements | 1,238.0 | 337.0 | 3.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,454.5 | 1,210.0 | 3.68× faster |
| ix  | 3 elements | 1,897.1 | 514.0 | 3.69× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,639.9 | 443.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,084.0 | 1,373.0 | 3.70× faster |
| linspace: endpoint=False | 512 samples | 4,715.9 | 1,272.7 | 3.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,481.0 | 1,205.5 | 3.72× faster |
| Array protocol: iter | 3 int64 elements | 570.5 | 153.2 | 3.72× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,057.0 | 3,506.0 | 3.72× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,409.0 | 377.0 | 3.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,386.5 | 3,578.5 | 3.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,253.5 | 1,136.5 | 3.74× faster |
| 2D vector addition | indexed row, tuple as left operand | 832.3 | 222.2 | 3.75× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,198.6 | 319.5 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,442.0 | 3,580.5 | 3.75× faster |
| expand dims | 3 elements | 1,236.6 | 328.7 | 3.76× faster |
| expand dims | 1,024 elements | 1,238.6 | 328.4 | 3.77× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 839.3 | 222.4 | 3.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 840.1 | 222.2 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 839.1 | 221.6 | 3.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,386.5 | 629.5 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,294.0 | 1,396.0 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 834.5 | 220.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,264.0 | 2,969.0 | 3.79× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,351.5 | 618.0 | 3.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,798.5 | 1,521.0 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 831.2 | 218.0 | 3.81× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,193.2 | 312.6 | 3.82× faster |
| int64 | scalar 1,024 | 312.1 | 81.7 | 3.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,963.5 | 1,298.5 | 3.82× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,343.5 | 612.5 | 3.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,436.0 | 636.5 | 3.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,475.0 | 646.0 | 3.83× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,176.8 | 307.1 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,334.0 | 609.0 | 3.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,933.5 | 1,285.0 | 3.84× faster |
| Array method: max | 3 elements | 631.1 | 164.3 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,314.5 | 2,944.5 | 3.84× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,718.0 | 1,488.0 | 3.84× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,449.0 | 637.0 | 3.84× faster |
| 3D vector addition | indexed row, tuple as left operand | 882.0 | 229.2 | 3.85× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,702.0 | 1,740.5 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,381.0 | 3,471.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,394.0 | 620.5 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,246.5 | 323.0 | 3.86× faster |
| degrees | 1,024 elements | 1,719.3 | 445.2 | 3.86× faster |
| int64 | scalar 3 | 313.9 | 81.1 | 3.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,846.4 | 993.7 | 3.87× faster |
| 2D vector addition | indexed row, tuple as right operand | 853.8 | 220.5 | 3.87× faster |
| intp | scalar 1,024 | 315.6 | 81.5 | 3.87× faster |
| full like | 3 elements | 868.6 | 224.3 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 844.3 | 217.6 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,880.5 | 1,515.5 | 3.88× faster |
| intp | scalar 3 | 315.7 | 81.3 | 3.88× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,382.5 | 355.5 | 3.89× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,565.5 | 402.5 | 3.89× faster |
| nansum | 1,024 elements, finite/NaN | 7,160.3 | 1,834.6 | 3.90× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,351.5 | 602.0 | 3.91× faster |
| meshgrid | two 32-element vectors | 11,390.8 | 2,916.0 | 3.91× faster |
| Output reuse: radians | 512 × 3, float64 | 2,405.8 | 615.7 | 3.91× faster |
| Output reuse: sum | 512 × 3, float64 | 9,074.9 | 2,320.9 | 3.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,307.0 | 1,357.0 | 3.91× faster |
| outer | 1,024 elements | 12,163.4 | 3,105.5 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 839.7 | 214.1 | 3.92× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 876.3 | 223.4 | 3.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,170.5 | 1,317.0 | 3.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,474.5 | 629.5 | 3.93× faster |
| rad2deg | 1,024 elements | 1,728.4 | 439.1 | 3.94× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,236.5 | 567.0 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 883.4 | 223.9 | 3.95× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,559.0 | 648.5 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 853.8 | 216.2 | 3.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,102.5 | 1,541.5 | 3.96× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,247.0 | 567.5 | 3.96× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,355.0 | 594.5 | 3.96× faster |
| 3D vector addition | indexed row, tuple as right operand | 879.2 | 221.9 | 3.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,931.5 | 1,497.0 | 3.96× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,461.0 | 620.5 | 3.97× faster |
| identity | 2 × 2 | 1,413.3 | 356.1 | 3.97× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,616.5 | 659.0 | 3.97× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,519.0 | 1,388.0 | 3.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,426.0 | 610.0 | 3.98× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,472.0 | 1,374.5 | 3.98× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,638.5 | 661.5 | 3.99× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,520.5 | 1,384.0 | 3.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,620.5 | 406.0 | 3.99× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 878.6 | 220.1 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,426.0 | 607.5 | 3.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,539.0 | 635.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,395.5 | 599.0 | 4.00× faster |
| broadcast shapes | 1,024 elements | 1,100.6 | 274.6 | 4.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,221.0 | 554.0 | 4.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,494.5 | 622.0 | 4.01× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,313.5 | 576.0 | 4.02× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,477.5 | 615.5 | 4.03× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,415.5 | 600.0 | 4.03× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,300.5 | 571.0 | 4.03× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,464.5 | 611.5 | 4.03× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,361.0 | 585.5 | 4.03× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,639.5 | 654.0 | 4.04× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,296.5 | 568.0 | 4.04× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,307.5 | 1,559.5 | 4.04× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,388.0 | 589.5 | 4.05× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,286.5 | 563.5 | 4.06× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,658.0 | 654.5 | 4.06× faster |
| broadcast shapes | 3 elements | 1,118.1 | 274.3 | 4.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,768.8 | 2,395.5 | 4.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,712.5 | 665.0 | 4.08× faster |
| unique: return index | 512 elements | 14,615.2 | 3,579.7 | 4.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,682.0 | 655.5 | 4.09× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,545.5 | 621.5 | 4.10× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,512.5 | 612.5 | 4.10× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,449.5 | 596.5 | 4.11× faster |
| stack | 3 elements | 1,990.6 | 484.6 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,671.5 | 649.0 | 4.12× faster |
| deg2rad | 1,024 elements | 1,722.2 | 418.3 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,509.0 | 609.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,553.5 | 619.0 | 4.13× faster |
| radians | 1,024 elements | 1,725.9 | 418.1 | 4.13× faster |
| determinant | 32 × 32 | 9,594.9 | 2,323.3 | 4.13× faster |
| positive | 1,024 elements | 806.1 | 194.9 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,721.5 | 658.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,415.5 | 584.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,719.5 | 1,381.0 | 4.14× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,987.7 | 2,411.1 | 4.14× faster |
| linalg.det | 32 × 32 | 9,663.0 | 2,328.7 | 4.15× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,324.5 | 557.0 | 4.17× faster |
| identity | 32 × 32 | 1,879.0 | 450.2 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,216.5 | 531.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,589.0 | 619.5 | 4.18× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,409.5 | 576.5 | 4.18× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,761.7 | 421.5 | 4.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,410.5 | 1,291.5 | 4.19× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,466.0 | 588.5 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,344.5 | 559.0 | 4.19× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,629.0 | 626.5 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,311.5 | 1,265.0 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,648.0 | 630.5 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,618.5 | 623.0 | 4.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,986.3 | 710.5 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,726.0 | 1,124.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,381.5 | 1,279.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,561.0 | 608.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,707.5 | 1,353.5 | 4.22× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,352.6 | 557.7 | 4.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,907.3 | 451.6 | 4.22× faster |
| Array method: any | 1,024 elements | 1,436.7 | 340.1 | 4.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,682.0 | 634.0 | 4.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,684.0 | 634.0 | 4.23× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,657.5 | 627.0 | 4.24× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,670.0 | 629.0 | 4.24× faster |
| fabs | 1,024 elements | 1,779.5 | 419.1 | 4.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,823.5 | 1,133.5 | 4.26× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,367.5 | 556.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,506.5 | 588.0 | 4.26× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,048.3 | 2,122.0 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,928.6 | 452.1 | 4.27× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,443.5 | 571.0 | 4.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,088.0 | 1,422.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,442.5 | 570.5 | 4.28× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,398.0 | 326.5 | 4.28× faster |
| repeat | 3 elements | 847.7 | 197.5 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,436.0 | 334.5 | 4.29× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,021.3 | 470.8 | 4.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,784.5 | 647.9 | 4.30× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 907.5 | 211.0 | 4.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,729.5 | 1,332.0 | 4.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,566.0 | 596.5 | 4.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,761.5 | 1,339.0 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,403.5 | 558.5 | 4.30× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,229.5 | 517.5 | 4.31× faster |
| where | 3 elements | 780.0 | 181.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,448.5 | 568.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,638.0 | 610.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,535.5 | 1,276.5 | 4.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 2,570.0 | 592.5 | 4.34× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,321.5 | 535.0 | 4.34× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,531.0 | 582.5 | 4.35× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,717.0 | 625.0 | 4.35× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,446.5 | 562.5 | 4.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,639.0 | 606.5 | 4.35× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,324.0 | 534.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,624.5 | 603.0 | 4.35× faster |
| ones | 1,024 elements | 1,127.8 | 259.0 | 4.35× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 2,718.0 | 624.0 | 4.36× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,730.5 | 1,313.0 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,338.5 | 535.5 | 4.37× faster |
| full | 3 elements | 723.8 | 165.5 | 4.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,691.0 | 614.0 | 4.38× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 918.0 | 209.0 | 4.39× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,287.0 | 520.5 | 4.39× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,690.5 | 612.0 | 4.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,660.5 | 605.0 | 4.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,395.5 | 544.5 | 4.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,879.2 | 654.2 | 4.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,657.5 | 603.5 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,320.0 | 1,208.0 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,604.0 | 588.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,526.5 | 570.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,607.0 | 587.0 | 4.44× faster |
| broadcast to | 3 elements | 2,044.5 | 460.2 | 4.44× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,846.0 | 1,985.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,450.5 | 549.5 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,437.0 | 546.0 | 4.46× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,790.5 | 625.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,405.5 | 537.5 | 4.48× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,563.0 | 572.0 | 4.48× faster |
| 2D vector subtraction | existing row, tuple as left operand | 668.3 | 149.1 | 4.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,674.0 | 596.5 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,638.5 | 587.5 | 4.49× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,515.0 | 558.5 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,617.5 | 578.0 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,570.5 | 566.5 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,591.5 | 571.0 | 4.54× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 669.2 | 147.4 | 4.54× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,635.5 | 580.5 | 4.54× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,697.5 | 593.5 | 4.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,575.0 | 565.0 | 4.56× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 684.2 | 150.0 | 4.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,461.0 | 539.5 | 4.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,660.5 | 583.0 | 4.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,555.5 | 1,435.0 | 4.57× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,607.7 | 2,976.9 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,580.5 | 564.5 | 4.57× faster |
| broadcast to | 1,024 elements | 2,097.3 | 458.7 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,501.5 | 1,202.5 | 4.58× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,576.5 | 563.0 | 4.58× faster |
| 2D vector subtraction | existing row, tuple as right operand | 666.4 | 145.6 | 4.58× faster |
| ravel multi index | 1,024 elements | 5,782.4 | 1,262.3 | 4.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,518.5 | 767.7 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,129.0 | 1,119.0 | 4.58× faster |
| matmul | 3 elements | 773.4 | 168.5 | 4.59× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,155.2 | 1,122.7 | 4.59× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,096.0 | 1,109.0 | 4.60× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,202.6 | 1,131.7 | 4.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,591.8 | 780.8 | 4.60× faster |
| zeros like: dtype=bool | 8 elements | 1,077.1 | 233.8 | 4.61× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,615.5 | 567.5 | 4.61× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,605.5 | 565.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,589.5 | 561.5 | 4.61× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 931.9 | 201.8 | 4.62× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 678.4 | 146.8 | 4.62× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,765.0 | 6,220.0 | 4.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,594.0 | 1,209.5 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,548.5 | 550.5 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,552.0 | 550.0 | 4.64× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,726.5 | 587.0 | 4.64× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 704.3 | 151.6 | 4.65× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,643.0 | 568.5 | 4.65× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,478.0 | 533.0 | 4.65× faster |
| 2D vector addition | existing row, tuple as left operand | 698.5 | 150.2 | 4.65× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,794.5 | 1,246.0 | 4.65× faster |
| vecdot | 3 elements | 709.6 | 152.4 | 4.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,605.0 | 1,202.5 | 4.66× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,551.7 | 1,619.9 | 4.66× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,756.0 | 6,152.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,730.5 | 1,225.0 | 4.68× faster |
| ones like | 1,024 elements | 1,376.8 | 294.3 | 4.68× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,834.2 | 819.2 | 4.68× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,725.5 | 582.0 | 4.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,486.6 | 744.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,648.0 | 565.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,728.0 | 1,008.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,809.5 | 1,239.0 | 4.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,421.5 | 1,155.5 | 4.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,688.5 | 573.0 | 4.69× faster |
| 2D vector addition | existing row, tuple as right operand | 692.0 | 147.3 | 4.70× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,838.8 | 604.1 | 4.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,508.5 | 1,171.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,755.0 | 585.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,926.5 | 1,045.5 | 4.71× faster |
| Output reuse: std | 512 × 3, float64 | 29,837.3 | 6,331.5 | 4.71× faster |
| array | 1,024 elements | 29,828.3 | 6,328.8 | 4.71× faster |
| 3D vector addition | existing row, tuple as right operand | 703.7 | 149.2 | 4.72× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 704.2 | 149.1 | 4.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,189.0 | 1,097.5 | 4.73× faster |
| 3D vector addition | existing row, tuple as left operand | 730.5 | 154.4 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,721.0 | 574.5 | 4.74× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,139.0 | 2,140.6 | 4.74× faster |
| zeros like: dtype=bool | 512 elements | 1,164.3 | 245.7 | 4.74× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,676.0 | 564.0 | 4.74× faster |
| 3D vector subtraction | existing row, tuple as right operand | 700.2 | 147.3 | 4.75× faster |
| Output reuse: mean | 512 × 3, float64 | 11,402.9 | 2,398.5 | 4.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,345.5 | 493.0 | 4.76× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,642.0 | 554.5 | 4.76× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 710.0 | 149.0 | 4.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,703.5 | 567.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 532.5 | 4.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,807.7 | 587.5 | 4.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,710.8 | 566.9 | 4.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,050.0 | 637.5 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,531.5 | 529.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,814.5 | 1,213.5 | 4.79× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,686.5 | 560.0 | 4.80× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,912.8 | 606.2 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,624.5 | 1,166.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,611.0 | 541.5 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,486.5 | 515.0 | 4.83× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 679.4 | 140.7 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,705.0 | 560.0 | 4.83× faster |
| 3D vector subtraction | existing row, tuple as left operand | 727.3 | 150.4 | 4.84× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,360.0 | 488.0 | 4.84× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,482.0 | 513.0 | 4.84× faster |
| zeros like: dtype=int | 8 elements | 1,092.3 | 225.7 | 4.84× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 929.5 | 192.0 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,210.5 | 250.0 | 4.84× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,560.5 | 528.5 | 4.84× faster |
| zeros like: dtype=float | 8 elements | 1,089.2 | 224.7 | 4.85× faster |
| outer | 3 elements | 1,683.9 | 346.5 | 4.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,212.0 | 247.5 | 4.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,506.0 | 511.5 | 4.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,550.0 | 724.1 | 4.90× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,784.1 | 6,075.0 | 4.90× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,690.0 | 548.5 | 4.90× faster |
| array split | 1,024 elements | 5,641.8 | 1,150.2 | 4.91× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,527.5 | 514.5 | 4.91× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,084.5 | 627.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,585.0 | 525.0 | 4.92× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,047.5 | 212.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 567.5 | 4.93× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 952.5 | 193.0 | 4.94× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,687.6 | 5,986.9 | 4.96× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,822.0 | 569.0 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,195.5 | 241.0 | 4.96× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,453.5 | 1,904.3 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,660.5 | 535.0 | 4.97× faster |
| Output reuse: var | 512 × 3, float64 | 28,814.5 | 5,786.1 | 4.98× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,734.0 | 548.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,572.5 | 515.5 | 4.99× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,341.8 | 268.7 | 4.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,182.5 | 236.5 | 5.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 715.1 | 142.6 | 5.01× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,716.5 | 541.0 | 5.02× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,743.0 | 546.0 | 5.02× faster |
| Arguments: std correction | 512 × 3, float64 | 29,929.7 | 5,957.1 | 5.02× faster |
| std | 1,024 elements | 10,793.5 | 2,139.4 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,230.0 | 243.5 | 5.05× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,820.0 | 557.6 | 5.06× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,014.0 | 200.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,701.5 | 532.0 | 5.08× faster |
| split | 1,024 elements | 6,383.7 | 1,256.6 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,615.0 | 514.0 | 5.09× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,772.0 | 544.0 | 5.10× faster |
| interp.unordered | 1,024 elements | 61,726.8 | 12,095.7 | 5.10× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,906.4 | 566.4 | 5.13× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,212.5 | 236.0 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,230.5 | 239.5 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,067.5 | 986.0 | 5.14× faster |
| searchsorted | 3 elements | 864.2 | 167.8 | 5.15× faster |
| Array method: mean | 1,024 elements | 2,352.7 | 456.4 | 5.15× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,280.5 | 248.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,861.0 | 941.0 | 5.17× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,000.4 | 5,595.5 | 5.18× faster |
| Arguments: var correction | 512 × 3, float64 | 28,883.6 | 5,564.0 | 5.19× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,724.3 | 5,531.7 | 5.19× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,545.2 | 1,066.0 | 5.20× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,945.0 | 4,789.0 | 5.21× faster |
| array split | 3 elements | 4,916.6 | 942.9 | 5.21× faster |
| meshgrid | two 3-element vectors | 10,137.6 | 1,941.3 | 5.22× faster |
| integer operator.matmul | 3 elements, int64 | 754.7 | 144.4 | 5.23× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,494.0 | 471.1 | 5.29× faster |
| zeros like: dtype=float | 512 elements | 1,292.7 | 243.9 | 5.30× faster |
| split | 3 elements | 5,539.4 | 1,042.0 | 5.32× faster |
| zeros like: dtype=int | 512 elements | 1,299.0 | 243.8 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,341.0 | 249.0 | 5.39× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,286.5 | 4,478.5 | 5.42× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,682.6 | 1,590.6 | 5.46× faster |
| argsort | 3 elements, non-monotonic | 1,124.5 | 205.1 | 5.48× faster |
| around | 3 elements | 939.6 | 171.1 | 5.49× faster |
| 2D vector cross product | pre-existing rows | 452.6 | 82.4 | 5.49× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,427.7 | 438.1 | 5.54× faster |
| Array method: all | 3 elements | 997.4 | 176.5 | 5.65× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,314.5 | 407.7 | 5.68× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,572.3 | 962.4 | 5.79× faster |
| Array method: sum | 3 elements | 594.6 | 102.3 | 5.81× faster |
| Arguments: interp period | 8 elements | 9,711.2 | 1,647.4 | 5.89× faster |
| argmin | 3 elements | 907.9 | 153.3 | 5.92× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,881.6 | 11,460.3 | 5.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.5 | 437.5 | 5.94× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,636.5 | 3,968.9 | 5.96× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 93,545.6 | 15,649.5 | 5.98× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,145.1 | 1,026.4 | 5.99× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,617.5 | 436.7 | 5.99× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,196.5 | 697.9 | 6.01× faster |
| interp.periodic | 3 elements | 9,097.5 | 1,495.4 | 6.08× faster |
| argmax | 3 elements | 933.9 | 152.5 | 6.12× faster |
| isclose | 1,024 elements | 17,415.1 | 2,839.3 | 6.13× faster |
| sum | 1,024 elements | 1,579.2 | 257.4 | 6.14× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 11,574.2 | 1,878.0 | 6.16× faster |
| inner | 3 elements | 761.7 | 123.3 | 6.18× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,845.9 | 298.5 | 6.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,812.5 | 614.0 | 6.21× faster |
| operator.matmul | 3 elements | 800.2 | 128.4 | 6.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,880.0 | 613.0 | 6.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,421.1 | 2,905.5 | 6.34× faster |
| Array protocol: repr | 1,024 int64 elements | 30,134.6 | 4,740.0 | 6.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,789.5 | 596.0 | 6.36× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,380.1 | 688.4 | 6.36× faster |
| ptp | 3 elements | 1,967.2 | 308.6 | 6.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,553.5 | 400.5 | 6.38× faster |
| in-place bitwise and | 3 elements | 919.5 | 144.0 | 6.39× faster |
| Array method: mean | 3 elements | 2,027.0 | 316.2 | 6.41× faster |
| in-place bitwise xor | 3 elements | 949.0 | 147.0 | 6.46× faster |
| tile | 1,024 elements | 2,875.0 | 444.5 | 6.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 3,934.5 | 607.5 | 6.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,697.5 | 416.0 | 6.48× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,581.1 | 243.2 | 6.50× faster |
| ones like | 3 elements | 1,067.2 | 163.7 | 6.52× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,448.5 | 375.5 | 6.52× faster |
| in-place left shift | 3 elements | 963.5 | 147.0 | 6.55× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,221.0 | 642.6 | 6.57× faster |
| allclose | 1,024 elements | 19,130.2 | 2,898.3 | 6.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,579.5 | 390.0 | 6.61× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,963.5 | 9,508.6 | 6.62× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,069.8 | 5,578.8 | 6.64× faster |
| in-place right shift | 3 elements | 964.5 | 145.0 | 6.65× faster |
| in-place bitwise or | 3 elements | 952.0 | 143.0 | 6.66× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,335.7 | 2,000.3 | 6.67× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,299.3 | 644.4 | 6.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,816.7 | 270.5 | 6.72× faster |
| hstack | 3 elements | 1,301.0 | 192.2 | 6.77× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,733.1 | 254.9 | 6.80× faster |
| round | 3 elements | 881.5 | 129.4 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,552.5 | 372.5 | 6.85× faster |
| indices | 2 × 2 | 2,143.4 | 312.1 | 6.87× faster |
| Output reuse: all | 512 × 3, float64 | 8,532.1 | 1,235.7 | 6.90× faster |
| random.uniform | 3 elements | 1,731.2 | 250.1 | 6.92× faster |
| linspace | 1,024 elements | 5,199.6 | 751.0 | 6.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,398.0 | 346.0 | 6.93× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,429.5 | 349.0 | 6.96× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,257.7 | 179.9 | 6.99× faster |
| cumsum | 3 elements | 1,295.4 | 185.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,428.0 | 345.5 | 7.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,635.5 | 2,190.5 | 7.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,311.0 | 1,577.0 | 7.17× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,407.4 | 4,489.9 | 7.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,004.0 | 414.5 | 7.25× faster |
| zeros like | 1,024 elements | 1,270.6 | 175.1 | 7.26× faster |
| isneginf | 3 elements | 1,237.2 | 169.0 | 7.32× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,484.9 | 202.1 | 7.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,617.5 | 356.0 | 7.35× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,022.0 | 2,716.2 | 7.37× faster |
| linspace: dtype=int64 | 8 samples | 5,899.7 | 799.3 | 7.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,461.0 | 332.0 | 7.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,266.5 | 2,059.0 | 7.41× faster |
| Output reuse: sum | 8 × 3, float64 | 1,968.3 | 265.4 | 7.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,410.5 | 323.5 | 7.45× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 71,100.0 | 9,533.2 | 7.46× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,215.1 | 698.4 | 7.47× faster |
| dot | 3 elements | 519.7 | 69.5 | 7.48× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,108.8 | 678.5 | 7.53× faster |
| Arguments: unique options | 512 elements | 32,523.8 | 4,310.1 | 7.55× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,423.5 | 8,045.6 | 7.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,353.5 | 308.0 | 7.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,355.0 | 308.0 | 7.65× faster |
| 2D vector dot product | pre-existing rows | 543.0 | 70.2 | 7.74× faster |
| Output reuse: prod | 8 × 3, float64 | 1,875.5 | 240.5 | 7.80× faster |
| 3D vector dot product | pre-existing rows | 545.7 | 69.7 | 7.83× faster |
| clip | 3 elements | 1,736.6 | 220.5 | 7.88× faster |
| any | 3 elements | 1,729.4 | 218.3 | 7.92× faster |
| unique: return index | 8 elements | 4,671.4 | 584.6 | 7.99× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,718.3 | 213.8 | 8.04× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,920.2 | 609.5 | 8.07× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,582.0 | 319.5 | 8.08× faster |
| diagflat | 32 elements | 4,336.6 | 535.7 | 8.10× faster |
| ones | 3 elements | 861.7 | 106.4 | 8.10× faster |
| Output reuse: amin | 512 × 3, float64 | 19,016.8 | 2,342.4 | 8.12× faster |
| Output reuse: amax | 8 × 3, float64 | 2,169.8 | 265.7 | 8.17× faster |
| mean | 1,024 elements | 2,678.9 | 327.4 | 8.18× faster |
| Output reuse: amin | 8 × 3, float64 | 2,193.8 | 267.9 | 8.19× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,548.6 | 7,623.7 | 8.20× faster |
| Output reuse: all | 8 × 3, float64 | 2,011.3 | 241.9 | 8.31× faster |
| prod | 3 elements | 1,321.4 | 157.9 | 8.37× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,924.0 | 7,512.9 | 8.38× faster |
| Output reuse: amax | 512 × 3, float64 | 19,026.0 | 2,264.7 | 8.40× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,015.0 | 2,381.0 | 8.41× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,103.7 | 2,382.7 | 8.44× faster |
| zeros like | 3 elements | 972.5 | 115.2 | 8.44× faster |
| 2D vector squared length | pre-existing rows | 570.0 | 66.9 | 8.52× faster |
| Output reuse: any | 8 × 3, float64 | 2,001.3 | 234.7 | 8.53× faster |
| 3D vector squared length | pre-existing rows | 568.0 | 66.3 | 8.57× faster |
| diagflat | 3 elements | 3,783.2 | 437.8 | 8.64× faster |
| linalg.det | 3 × 3 | 2,297.5 | 265.1 | 8.67× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,852.5 | 3,438.0 | 8.68× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,479.2 | 170.2 | 8.69× faster |
| determinant | 3 × 3 | 2,315.8 | 265.0 | 8.74× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,608.9 | 182.1 | 8.84× faster |
| mean function: out | 512 × 4 × 3, float64 | 81,136.1 | 9,179.0 | 8.84× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,648.3 | 184.4 | 8.94× faster |
| any | 1,024 elements | 2,004.1 | 222.4 | 9.01× faster |
| squared length | 3 elements | 598.1 | 66.3 | 9.02× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,244.9 | 2,347.5 | 9.05× faster |
| isposinf | 3 elements | 1,546.6 | 169.6 | 9.12× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,381.5 | 2,991.5 | 9.15× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,380.8 | 2,219.0 | 9.18× faster |
| cumprod | 3 elements | 1,250.9 | 136.1 | 9.19× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,606.4 | 2,236.2 | 9.21× faster |
| linspace: dtype=float64 | 8 samples | 5,116.2 | 544.4 | 9.40× faster |
| linspace: dtype=bool | 8 samples | 5,542.3 | 576.2 | 9.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,659.0 | 6,058.1 | 9.68× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,406.8 | 6,002.1 | 9.73× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,403.3 | 5,951.9 | 9.81× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,838.8 | 5,984.3 | 9.83× faster |
| Output reuse: prod | 512 × 3, float64 | 8,647.1 | 873.2 | 9.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,288.5 | 1,536.0 | 9.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,310.0 | 1,537.5 | 9.96× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 2,755.5 | 276.5 | 9.97× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,938.5 | 191.5 | 10.12× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 82,486.4 | 8,116.7 | 10.16× faster |
| linspace: endpoint=False | 8 samples | 4,144.5 | 405.3 | 10.23× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,310.7 | 907.9 | 10.26× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,122.3 | 5,931.3 | 10.31× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,026.4 | 196.5 | 10.31× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,832.6 | 177.6 | 10.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,040.5 | 5,910.8 | 10.33× faster |
| Output reuse: any | 512 × 3, float64 | 7,624.7 | 733.5 | 10.39× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,586.7 | 5,876.2 | 10.48× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,249.1 | 5,998.4 | 10.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,027.3 | 5,944.7 | 10.77× faster |
| linspace: retstep=True | 8 samples | 4,657.7 | 431.6 | 10.79× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 75,145.0 | 6,958.9 | 10.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,695.5 | 5,881.0 | 10.83× faster |
| amin | 3 elements | 1,270.0 | 115.9 | 10.96× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,979.7 | 269.8 | 11.04× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,002.9 | 268.3 | 11.19× faster |
| unravel index | 1,024 elements | 15,495.1 | 1,374.2 | 11.28× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,173.8 | 278.5 | 11.40× faster |
| amax | 3 elements | 1,330.9 | 116.0 | 11.47× faster |
| sum | 3 elements | 1,333.7 | 115.3 | 11.57× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,972.0 | 2,315.0 | 11.65× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,020.1 | 345.0 | 11.65× faster |
| nansum | 3 elements, finite/NaN | 3,493.6 | 298.4 | 11.71× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,985.2 | 339.6 | 11.73× faster |
| tile | 3 elements | 2,236.7 | 190.5 | 11.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,806.0 | 1,063.5 | 12.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,913.5 | 1,235.5 | 12.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,374.1 | 1,356.1 | 12.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,224.5 | 1,244.0 | 12.24× faster |
| mean | 3 elements | 2,311.0 | 184.6 | 12.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,087.5 | 1,042.0 | 12.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,009.5 | 1,034.5 | 12.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,691.0 | 999.5 | 12.70× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,914.5 | 2,260.5 | 12.79× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 275,510.6 | 21,531.9 | 12.80× faster |
| roll | 1,024 elements | 6,282.0 | 480.4 | 13.08× faster |
| all | 3 elements | 1,699.7 | 127.3 | 13.35× faster |
| 3D vector length (norm) | pre-existing rows | 1,055.1 | 78.4 | 13.46× faster |
| distance | 3 elements | 1,564.9 | 116.2 | 13.47× faster |
| linalg.norm | 3 elements | 1,054.8 | 78.3 | 13.47× faster |
| unique: axis=0, return counts | 512 × 2 | 196,532.1 | 14,499.1 | 13.55× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,954.5 | 216.1 | 13.67× faster |
| 2D vector distance | pre-existing rows | 1,573.5 | 115.0 | 13.68× faster |
| 2D vector length (norm) | pre-existing rows | 1,059.3 | 77.4 | 13.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,908.5 | 1,010.5 | 13.76× faster |
| 3D vector distance | pre-existing rows | 1,599.6 | 115.8 | 13.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,014.5 | 1,013.5 | 13.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,054.5 | 364.5 | 13.87× faster |
| 3D vector squared distance | pre-existing rows | 1,034.5 | 74.5 | 13.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,946.5 | 994.0 | 14.03× faster |
| argwhere | 3 elements | 2,060.0 | 146.8 | 14.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,831.5 | 983.5 | 14.06× faster |
| 2D vector squared distance | pre-existing rows | 1,036.9 | 73.5 | 14.11× faster |
| unique: axis=0, return index | 512 × 2 | 205,970.5 | 14,369.7 | 14.33× faster |
| random.randint | 3 elements | 4,107.3 | 282.2 | 14.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,718.0 | 323.0 | 14.61× faster |
| squared distance | 3 elements | 1,157.5 | 79.2 | 14.61× faster |
| Output reuse: mean | 8 × 3, float64 | 3,909.1 | 266.3 | 14.68× faster |
| normalize | 3 elements | 1,776.3 | 120.1 | 14.79× faster |
| roll | 3 elements | 5,630.1 | 370.1 | 15.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,298.0 | 804.5 | 15.29× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 231,189.1 | 14,943.6 | 15.47× faster |
| 3D vector normalization | pre-existing rows | 1,838.2 | 118.0 | 15.58× faster |
| 2D vector normalization | pre-existing rows | 1,835.7 | 115.5 | 15.89× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,612.5 | 163.2 | 16.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,527.0 | 767.5 | 16.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,145.5 | 739.5 | 16.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,432.0 | 753.0 | 16.51× faster |
| linspace | 3 elements | 4,098.5 | 248.0 | 16.53× faster |
| Output reuse: var | 8 × 3, float64 | 9,999.6 | 590.8 | 16.93× faster |
| unique: return counts | 8 elements | 8,871.5 | 518.0 | 17.13× faster |
| nanmin | 3 elements, finite/NaN | 2,430.5 | 140.0 | 17.36× faster |
| Output reuse: std | 8 × 3, float64 | 10,369.3 | 594.9 | 17.43× faster |
| nanmax | 3 elements, finite/NaN | 2,436.0 | 139.6 | 17.45× faster |
| Arguments: unique equal nan | 8 elements | 8,660.2 | 490.9 | 17.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,187.0 | 745.0 | 17.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,205.5 | 746.0 | 17.70× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,457.7 | 863.0 | 17.91× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,304.1 | 184.3 | 17.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,421.5 | 731.0 | 18.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,107.5 | 693.5 | 18.90× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,064.2 | 264.0 | 19.18× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,450.2 | 513.2 | 20.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,201.0 | 527.5 | 21.23× faster |
| Array protocol: contains | 3 int64 elements | 1,430.2 | 67.1 | 21.31× faster |
| Arguments: var correction | 8 × 3, float64 | 10,144.9 | 468.1 | 21.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,568.0 | 521.5 | 22.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,146.0 | 501.5 | 22.23× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,993.9 | 485.0 | 22.67× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,144.5 | 441.9 | 22.96× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,820.2 | 819.0 | 22.98× faster |
| Arguments: std correction | 8 × 3, float64 | 10,741.5 | 453.9 | 23.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,647.0 | 488.5 | 23.84× faster |
| Arguments: unique options | 8 elements | 18,839.3 | 787.3 | 23.93× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,827.3 | 445.0 | 24.33× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,891.0 | 522.0 | 24.70× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,974.5 | 522.5 | 24.83× faster |
| isclose | 3 elements | 13,481.5 | 514.8 | 26.19× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,315.5 | 538.0 | 26.61× faster |
| unique | 3 elements | 7,506.0 | 281.9 | 26.63× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,474.0 | 534.5 | 27.08× faster |
| std | 3 elements | 9,087.4 | 277.7 | 32.72× faster |
| allclose | 3 elements | 15,434.6 | 358.2 | 43.09× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,745.6 | 932.1 | 46.93× faster |
| unique: axis=0, return index | 8 × 2 | 33,033.4 | 668.7 | 49.40× faster |
| unique: axis=0, return counts | 8 × 2 | 40,111.9 | 692.4 | 57.93× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,669.3 | 907.1 | 59.17× faster |
| 3D vector cross product | pre-existing rows | 15,046.0 | 129.1 | 116.55× faster |
| cross | 3 elements | 15,318.3 | 124.7 | 122.84× faster |
| Array protocol: repr | 3 int64 elements | 19,543.4 | 99.1 | 197.21× faster |
| coplanar | 4 points | 20,171.1 | 71.8 | 280.93× faster |
| coplanar | 1,024 points | 1,205,364.4 | 1,695.6 | 710.88× faster |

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

# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 18:02 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1913/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.86× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ceil **NumPy wins** | 1,024 elements | 711.8 | 2,042.7 | 2.87× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 930.0 | 2,545.0 | 2.74× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 910.0 | 2,480.0 | 2.73× slower |
| trunc **NumPy wins** | 1,024 elements | 828.0 | 2,207.0 | 2.67× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 920.0 | 2,430.1 | 2.64× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 900.0 | 2,250.0 | 2.50× slower |
| floor **NumPy wins** | 1,024 elements | 736.9 | 1,791.9 | 2.43× slower |
| rint **NumPy wins** | 1,024 elements | 776.5 | 1,711.5 | 2.20× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 790.0 | 1,330.0 | 1.68× slower |
| fmin.different **NumPy wins** | 1,024 elements | 764.5 | 1,221.0 | 1.60× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,490.0 | 2,240.0 | 1.50× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,740.2 | 20,210.2 | 1.47× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,990.0 | 2,845.1 | 1.43× slower |
| fmax **NumPy wins** | 1,024 elements | 888.0 | 1,266.0 | 1.43× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,140.2 | 18,485.3 | 1.41× slower |
| isnan **NumPy wins** | 1,024 elements | 725.5 | 1,020.0 | 1.41× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,478.0 | 3,446.1 | 1.39× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,855.1 | 16,435.2 | 1.39× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,530.1 | 2,090.1 | 1.37× slower |
| fmin **NumPy wins** | 1,024 elements | 903.5 | 1,195.5 | 1.32× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 2,914.7 | 3,671.9 | 1.26× slower |
| maximum **NumPy wins** | 1,024 elements | 761.8 | 954.7 | 1.25× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 724.3 | 901.5 | 1.24× slower |
| minimum **NumPy wins** | 1,024 elements | 773.5 | 959.9 | 1.24× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,101.0 | 18,701.0 | 1.24× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 727.2 | 887.7 | 1.22× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,100.5 | 18,400.0 | 1.22× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 729.4 | 888.4 | 1.22× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,500.0 | 18,700.0 | 1.21× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 743.7 | 891.7 | 1.20× slower |
| vecdot **NumPy wins** | 1,024 elements | 811.0 | 972.0 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,200.0 | 20,600.5 | 1.20× slower |
| right shift **NumPy wins** | 1,024 elements | 860.9 | 1,021.1 | 1.19× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,221.1 | 7,325.1 | 1.18× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,900.0 | 18,700.0 | 1.18× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 785.0 | 920.0 | 1.17× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 22,301.0 | 26,100.0 | 1.17× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,000.5 | 18,500.0 | 1.16× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 3,000.0 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,001.0 | 18,400.5 | 1.15× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 785.9 | 903.0 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,101.0 | 18,500.0 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,000.0 | 20,600.0 | 1.14× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 768.0 | 876.5 | 1.14× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 17,810.2 | 20,275.2 | 1.14× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 776.2 | 883.4 | 1.14× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 22,600.0 | 25,700.5 | 1.14× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 779.3 | 885.6 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,500.0 | 18,750.5 | 1.14× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 1,023.8 | 1,155.4 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,000.5 | 20,300.0 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,400.5 | 19,600.5 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,001.0 | 25,900.0 | 1.13× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 835.0 | 940.0 | 1.13× slower |
| fromiter **NumPy wins** | 1,024 elements | 20,947.3 | 23,572.3 | 1.13× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,770.0 | 1,990.1 | 1.12× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 23,300.0 | 26,000.0 | 1.12× slower |
| argmax **NumPy wins** | 1,024 elements | 1,595.5 | 1,769.5 | 1.11× slower |
| argmin **NumPy wins** | 1,024 elements | 1,641.5 | 1,800.5 | 1.10× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,860.2 | 17,950.2 | 1.06× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,130.7 | 1,201.8 | 1.06× slower |
| divide **NumPy wins** | 1,024 elements | 945.3 | 991.1 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 114.5 | 119.0 | 1.04× slower |
| log10 **NumPy wins** | 1,024 elements | 9,232.6 | 9,555.1 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 115.0 | 119.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 115.5 | 119.5 | 1.03× slower |
| Array method: transpose **NumPy wins** | 1,024 elements | 315.5 | 325.5 | 1.03× slower |
| Array method: max **NumPy wins** | 1,024 elements | 883.3 | 910.6 | 1.03× slower |
| true divide **NumPy wins** | 1,024 elements | 952.5 | 980.7 | 1.03× slower |
| less **NumPy wins** | 1,024 elements | 600.3 | 617.8 | 1.03× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,745.0 | 4,880.0 | 1.03× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,745.0 | 1,790.1 | 1.03× slower |
| Array method: min **NumPy wins** | 1,024 elements | 889.9 | 911.9 | 1.02× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,838.1 | 1,882.1 | 1.02× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 47,700.5 | 48,801.0 | 1.02× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,595.0 | 1,620.0 | 1.02× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 48,101.0 | 48,801.0 | 1.01× slower |
| sinh **NumPy wins** | 1,024 elements | 14,419.7 | 14,619.7 | 1.01× slower |
| isinf **NumPy wins** | 1,024 elements | 747.0 | 756.5 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 23,100.5 | 23,300.0 | 1.01× slower |
| logical and **NumPy wins** | 1,024 elements | 1,808.5 | 1,810.2 | 1.00× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 30,065.4 | 30,080.4 | 1.00× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 21,590.3 | 21,595.3 | 1.00× slower |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 2,300.0 | same speed |
| Output reuse: logical xor | 512 × 3, float64 | 2,345.1 | 2,345.0 | 1.00× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,330.2 | 12,290.2 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 87.1 | 86.6 | 1.01× faster |
| exp | 1,024 elements | 5,561.6 | 5,516.6 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,800.5 | 18,500.0 | 1.02× faster |
| Output reuse: sin | 512 × 3, float64 | 9,250.1 | 9,085.1 | 1.02× faster |
| isfinite | 1,024 elements | 772.0 | 758.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 23,800.0 | 23,300.0 | 1.02× faster |
| cos | 1,024 elements | 7,224.2 | 7,063.8 | 1.02× faster |
| operator.left shift | 1,024 elements | 934.3 | 911.3 | 1.03× faster |
| less equal | 1,024 elements | 618.1 | 602.1 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,300.0 | 18,800.0 | 1.03× faster |
| left shift | 1,024 elements | 746.7 | 724.9 | 1.03× faster |
| arccos | 1,024 elements | 6,690.1 | 6,469.1 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,000.0 | 16,300.0 | 1.04× faster |
| arctan2 | 1,024 elements | 15,381.2 | 14,736.2 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 32,100.0 | 30,701.0 | 1.05× faster |
| integer equal | 1,024 elements, int64 | 685.9 | 656.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 13,000.0 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 7,490.1 | 7,155.1 | 1.05× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,460.1 | 9,990.1 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 16,600.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 134,063.8 | 127,789.7 | 1.05× faster |
| log1p | 1,024 elements | 7,184.6 | 6,840.1 | 1.05× faster |
| integer not equal | 1,024 elements, int64 | 701.6 | 667.4 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 112,032.5 | 106,532.4 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,890.1 | 8,450.1 | 1.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,050.5 | 4,800.0 | 1.05× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,320.2 | 8,850.2 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,800.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 21,915.2 | 20,760.2 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 180.0 | 170.0 | 1.06× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 33,301.0 | 31,400.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 25,002.3 | 23,567.3 | 1.06× faster |
| Array method: tolist | 3 elements | 212.4 | 200.1 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 271.2 | 255.4 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,950.0 | 16,850.5 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,800.0 | 16,700.0 | 1.07× faster |
| random.uniform | 1,024 elements | 8,073.1 | 7,567.6 | 1.07× faster |
| pow | 1,024 elements | 14,234.2 | 13,287.7 | 1.07× faster |
| Array method: transpose | 3 elements | 309.5 | 288.5 | 1.07× faster |
| sign | 1,024 elements | 1,235.6 | 1,150.9 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,201.0 | 13,200.5 | 1.08× faster |
| arcsinh | 1,024 elements | 22,933.8 | 21,241.8 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,700.0 | 17,300.0 | 1.08× faster |
| integer operator.equal | 1,024 elements, int64 | 705.2 | 652.3 | 1.08× faster |
| Array protocol: len | 3 int64 elements | 95.5 | 88.3 | 1.08× faster |
| arcsin | 1,024 elements | 6,670.6 | 6,162.6 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 4,800.0 | 1.08× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 12,450.5 | 1.08× faster |
| sin out | 512 elements | 3,410.1 | 3,140.1 | 1.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,760.1 | 8,985.2 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 5,150.5 | 1.09× faster |
| power | 1,024 elements | 14,540.2 | 13,334.2 | 1.09× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,400.0 | 19,600.0 | 1.09× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,050.0 | 15,550.5 | 1.10× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,050.5 | 15,550.5 | 1.10× faster |
| squeeze | 1 × 3 | 410.0 | 373.0 | 1.10× faster |
| square | 3 elements | 451.5 | 409.5 | 1.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 840.0 | 760.0 | 1.11× faster |
| Output reuse: degrees | 8 × 3, float64 | 465.0 | 420.0 | 1.11× faster |
| arctan | 1,024 elements | 7,641.6 | 6,900.6 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,300.0 | 15,600.5 | 1.11× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 12,800.0 | 1.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,100.0 | 13,600.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 200.0 | 180.0 | 1.11× faster |
| Output reuse: log1p | 8 × 3, float64 | 590.0 | 530.0 | 1.11× faster |
| pow | 3 elements | 454.6 | 407.6 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,450.5 | 14,701.0 | 1.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,550.5 | 13,000.0 | 1.12× faster |
| expm1 | 1,024 elements | 5,786.1 | 5,153.1 | 1.12× faster |
| Output reuse: sinh | 8 × 3, float64 | 730.0 | 650.0 | 1.12× faster |
| sin | 1,024 elements | 6,590.7 | 5,865.7 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| greater | 1,024 elements | 616.4 | 547.9 | 1.13× faster |
| Output reuse: tan | 512 × 3, float64 | 11,840.1 | 10,515.1 | 1.13× faster |
| Array method: tobytes | 3 elements | 158.7 | 140.7 | 1.13× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,400.5 | 16,300.0 | 1.13× faster |
| interp | 1,024 elements | 6,344.1 | 5,607.6 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 4,500.5 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 5,200.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 340.0 | 299.0 | 1.14× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,500.0 | 18,901.0 | 1.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 14,700.0 | 12,900.0 | 1.14× faster |
| bincount | 1,024 elements | 1,322.5 | 1,160.5 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.5 | 4,300.0 | 1.14× faster |
| greater equal | 1,024 elements | 620.0 | 544.0 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 109,023.4 | 95,195.8 | 1.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 630.0 | 550.0 | 1.15× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,925.1 | 7,770.1 | 1.15× faster |
| tan | 1,024 elements | 8,524.5 | 7,406.2 | 1.15× faster |
| not equal | 1,024 elements | 656.8 | 570.2 | 1.15× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 1,300.0 | 1.15× faster |
| equal | 1,024 elements | 629.7 | 545.6 | 1.15× faster |
| power | 3 elements | 430.9 | 373.1 | 1.15× faster |
| Output reuse: cos | 512 × 3, float64 | 8,780.2 | 7,600.1 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 85,932.6 | 74,299.5 | 1.16× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,400.0 | 12,400.0 | 1.16× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,280.1 | 5,395.0 | 1.16× faster |
| round | 1,024 elements | 1,933.3 | 1,658.3 | 1.17× faster |
| divmod | 1,024 elements | 9,568.6 | 8,203.5 | 1.17× faster |
| Output reuse: clip | 512 × 3, float64 | 3,320.0 | 2,845.1 | 1.17× faster |
| Output reuse: log | 512 × 3, float64 | 7,880.1 | 6,710.1 | 1.17× faster |
| log | 1,024 elements | 5,885.1 | 5,003.6 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 455.3 | 385.2 | 1.18× faster |
| Output reuse: log2 | 512 × 3, float64 | 8,090.1 | 6,840.1 | 1.18× faster |
| remainder | 1,024 elements | 7,619.2 | 6,401.3 | 1.19× faster |
| Output reuse: exp | 8 × 3, float64 | 550.0 | 460.0 | 1.20× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 460.0 | 1.20× faster |
| Output reuse: signbit | 512 × 3, float64 | 720.1 | 600.0 | 1.20× faster |
| round.decimals | 1,024 elements | 4,823.1 | 4,006.6 | 1.20× faster |
| Output reuse: arcsin | 8 × 3, float64 | 580.0 | 480.0 | 1.21× faster |
| remainder | 3 elements | 416.4 | 344.6 | 1.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,800.0 | 1.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 4,600.0 | 1.22× faster |
| sqrt out | 512 elements | 890.0 | 730.0 | 1.22× faster |
| floor divide | 1,024 elements | 8,611.7 | 7,057.2 | 1.22× faster |
| integer operator.not equal | 1,024 elements, int64 | 754.0 | 617.6 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| around.decimals | 1,024 elements | 4,897.1 | 4,000.5 | 1.22× faster |
| around | 1,024 elements | 2,053.0 | 1,671.5 | 1.23× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,500.0 | 1.23× faster |
| mod | 3 elements | 415.6 | 336.5 | 1.24× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,850.1 | 3,900.1 | 1.24× faster |
| Array method: reshape | 1,024 elements | 266.1 | 213.9 | 1.24× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| log2 | 1,024 elements | 6,071.6 | 4,845.6 | 1.25× faster |
| mod | 1,024 elements | 7,999.7 | 6,375.4 | 1.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,700.0 | 1.26× faster |
| Output reuse: equal | 512 × 3, float64 | 970.1 | 770.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.5 | 4,500.0 | 1.27× faster |
| Output reuse: log2 | 8 × 3, float64 | 560.0 | 440.0 | 1.27× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,565.0 | 3,585.0 | 1.27× faster |
| Output reuse: square | 8 × 3, float64 | 460.0 | 360.0 | 1.28× faster |
| Output reuse: greater | 512 × 3, float64 | 980.0 | 765.0 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 256.0 | 199.5 | 1.28× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.5 | 1.28× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: log | 8 × 3, float64 | 580.0 | 450.0 | 1.29× faster |
| Output reuse: arctan | 8 × 3, float64 | 620.0 | 480.0 | 1.29× faster |
| Output reuse: trunc | 8 × 3, float64 | 480.0 | 370.0 | 1.30× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 640.0 | 490.0 | 1.31× faster |
| Output reuse: less | 512 × 3, float64 | 980.0 | 750.0 | 1.31× faster |
| Output reuse: square | 512 × 3, float64 | 880.0 | 670.0 | 1.31× faster |
| Array method: ravel | 3 elements | 189.9 | 144.3 | 1.32× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,015.0 | 770.0 | 1.32× faster |
| Output reuse: not equal | 512 × 3, float64 | 990.0 | 750.0 | 1.32× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,495.0 | 1,130.0 | 1.32× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,400.0 | 1,800.0 | 1.33× faster |
| subtract | 1,024 elements | 701.2 | 523.9 | 1.34× faster |
| Arguments: bincount weights | 512 elements | 1,140.0 | 850.0 | 1.34× faster |
| Array method: ravel | 1,024 elements | 189.5 | 141.1 | 1.34× faster |
| Output reuse: floor divide | 8 × 3, float64 | 900.0 | 670.0 | 1.34× faster |
| flip | 1,024 elements | 606.5 | 450.5 | 1.35× faster |
| floor divide | 3 elements | 425.6 | 314.1 | 1.35× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,435.2 | 9,155.1 | 1.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 399.9 | 291.2 | 1.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,700.0 | 5,600.0 | 1.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,570.0 | 1,140.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 4,200.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 4,400.0 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,530.2 | 8,985.1 | 1.39× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,500.1 | 1,070.0 | 1.40× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,080.0 | 770.0 | 1.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 870.1 | 620.0 | 1.40× faster |
| empty | 1,024 elements | 227.4 | 162.0 | 1.40× faster |
| Array method: reshape | 3 elements | 266.3 | 189.5 | 1.41× faster |
| integer abs | 1,024 elements, int64 | 682.9 | 482.0 | 1.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 3,100.0 | 1.42× faster |
| Arguments: astype dtype | 8 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 833.0 | 581.4 | 1.43× faster |
| Arguments: fromiter count | 512 Python integers | 10,855.2 | 7,570.1 | 1.43× faster |
| signbit | 1,024 elements | 720.5 | 502.0 | 1.44× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,500.0 | 1,045.0 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 320.0 | 1.44× faster |
| square | 1,024 elements | 843.5 | 586.5 | 1.44× faster |
| empty | 3 elements | 202.5 | 139.3 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,100.0 | 1.45× faster |
| frombuffer.writable | 3 elements | 314.5 | 215.5 | 1.46× faster |
| zeros | 3 elements | 213.0 | 145.9 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,300.0 | 1.46× faster |
| concatenate | 3 elements | 656.5 | 449.0 | 1.46× faster |
| nvarray | 3 elements | 211.5 | 144.4 | 1.46× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 660.0 | 450.0 | 1.47× faster |
| integer multiply | 1,024 elements, int64 | 787.6 | 536.6 | 1.47× faster |
| unique | 1,024 elements | 12,416.2 | 8,456.7 | 1.47× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,060.0 | 720.0 | 1.47× faster |
| Output reuse: divide | 512 × 3, float64 | 1,590.0 | 1,080.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 4,200.0 | 1.48× faster |
| flip | 3 elements | 654.0 | 443.0 | 1.48× faster |
| float64 | scalar 3 | 206.0 | 139.5 | 1.48× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,150.0 | 1.48× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,385.0 | 1,610.0 | 1.48× faster |
| add | 1,024 elements | 816.4 | 549.4 | 1.49× faster |
| multiply | 1,024 elements | 832.4 | 559.8 | 1.49× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 4,100.0 | 1.49× faster |
| integer maximum | 1,024 elements, int64 | 835.5 | 560.8 | 1.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,750.5 | 5,200.0 | 1.49× faster |
| integer absolute | 1,024 elements, int64 | 699.2 | 468.8 | 1.49× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,540.0 | 1,030.0 | 1.50× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,570.0 | 1,050.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| trunc | 3 elements | 567.5 | 375.0 | 1.51× faster |
| Output reuse: power | 8 × 3, float64 | 1,060.0 | 700.0 | 1.51× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,700.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 2,700.0 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,580.0 | 1,040.0 | 1.52× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 1,150.0 | 1.52× faster |
| float64 | scalar 1,024 | 207.0 | 136.0 | 1.52× faster |
| concatenate | 1,024 elements | 1,111.5 | 728.5 | 1.53× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,680.0 | 1,100.0 | 1.53× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,730.0 | 1,780.0 | 1.53× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,300.0 | 1.54× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,760.1 | 2,440.0 | 1.54× faster |
| fmax | 3 elements | 456.5 | 296.0 | 1.54× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,230.2 | 7,920.1 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| degrees | 3 elements | 405.1 | 260.9 | 1.55× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,430.0 | 920.0 | 1.55× faster |
| integer operator.absolute | 1,024 elements, int64 | 720.3 | 462.2 | 1.56× faster |
| zeros | 1,024 elements | 351.0 | 224.7 | 1.56× faster |
| Arguments: take clip | 512 × 3, float64 | 2,865.1 | 1,830.1 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| log | 3 elements | 467.5 | 297.5 | 1.57× faster |
| hypot | 1,024 elements | 9,666.1 | 6,151.0 | 1.57× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,180.0 | 750.0 | 1.57× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,120.0 | 710.0 | 1.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 950.0 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,900.0 | 1.58× faster |
| Array method: prod | 1,024 elements | 2,013.5 | 1,272.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.5 | 1,200.0 | 1.58× faster |
| iterable | 1,024 elements | 207.5 | 130.5 | 1.59× faster |
| atleast 1d | 1,024 elements | 355.5 | 223.5 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 4,400.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 430.0 | 270.0 | 1.59× faster |
| Array method: astype | 1,024 elements | 931.4 | 582.2 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 3,000.0 | 1.60× faster |
| Arguments: transpose axes | 8 × 3, float64 | 650.0 | 405.0 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 610.0 | 380.0 | 1.61× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,025.8 | 38,545.5 | 1.61× faster |
| integer operator.multiply | 1,024 elements, int64 | 947.1 | 588.2 | 1.61× faster |
| iterable | 3 elements | 211.0 | 130.5 | 1.62× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,620.1 | 1,000.0 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| log1p | 3 elements | 452.5 | 278.5 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,550.5 | 2,800.0 | 1.63× faster |
| copysign | 3 elements | 440.0 | 270.5 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,850.5 | 4,200.0 | 1.63× faster |
| integer operator.subtract | 1,024 elements, int64 | 760.9 | 466.2 | 1.63× faster |
| arctan | 3 elements | 454.5 | 278.0 | 1.63× faster |
| logical xor | 3 elements | 459.6 | 280.9 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| random.seed | seed value | 1,722.5 | 1,051.0 | 1.64× faster |
| logical or | 3 elements | 432.3 | 262.7 | 1.65× faster |
| Output reuse: invert | 512 × 3, int64 | 840.0 | 510.0 | 1.65× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,421.9 | 3,290.7 | 1.65× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,325.1 | 2,625.0 | 1.65× faster |
| log2 | 3 elements | 442.0 | 268.0 | 1.65× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,540.8 | 38,500.5 | 1.65× faster |
| array | 3 elements | 369.3 | 223.1 | 1.66× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,510.0 | 2,120.0 | 1.66× faster |
| Output reuse: sin | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| rad2deg | 3 elements | 371.6 | 223.9 | 1.66× faster |
| atleast 1d | 3 elements | 371.0 | 223.5 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| take | 1,024 elements | 2,487.0 | 1,487.0 | 1.67× faster |
| multiply | 3 elements | 400.1 | 239.2 | 1.67× faster |
| atleast 2d | 1,024 elements | 631.0 | 377.0 | 1.67× faster |
| fabs | 3 elements | 443.5 | 264.5 | 1.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,050.5 | 4,200.0 | 1.68× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,385.1 | 1,420.0 | 1.68× faster |
| Array method: copy | 3 elements | 299.9 | 178.4 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,950.5 | 2,350.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,850.0 | 1.68× faster |
| log10 | 3 elements | 481.0 | 285.0 | 1.69× faster |
| Output reuse: arccos | 8 × 3, float64 | 600.0 | 355.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 4,200.0 | 1.69× faster |
| Array method: flatten | 3 elements | 298.5 | 176.5 | 1.69× faster |
| ascontiguousarray | 1,024 elements | 205.5 | 121.5 | 1.69× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,600.0 | 1.69× faster |
| Arguments: transpose axes | 512 × 3, float64 | 660.0 | 390.0 | 1.69× faster |
| Output reuse: rint | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| bincount | 3 elements | 445.5 | 263.0 | 1.69× faster |
| radians | 3 elements | 374.6 | 221.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,300.0 | 1.70× faster |
| Output reuse: cos | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,240.0 | 730.0 | 1.70× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,370.0 | 805.0 | 1.70× faster |
| subtract | 3 elements | 397.1 | 233.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,400.0 | 6,100.0 | 1.70× faster |
| frombuffer.writable | 1,024 elements | 304.5 | 178.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.0 | 5,800.0 | 1.71× faster |
| Arguments: empty like shape | 8 × 3, float64 | 495.0 | 290.0 | 1.71× faster |
| Arguments: fromiter count | 8 Python integers | 890.1 | 520.1 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,100.0 | 5,900.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,300.0 | 6,000.0 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,300.0 | 2,500.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,550.5 | 900.0 | 1.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| Output reuse: add | 512 × 3, float64 | 1,140.0 | 660.0 | 1.73× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,210.0 | 700.0 | 1.73× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,110.0 | 640.0 | 1.73× faster |
| ptp | 1,024 elements | 3,132.5 | 1,804.0 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,751.0 | 1,008.0 | 1.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.5 | 950.0 | 1.74× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,130.0 | 650.0 | 1.74× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,010.1 | 580.0 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,220.1 | 700.0 | 1.74× faster |
| add | 3 elements | 404.4 | 232.0 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,696.0 | 39,105.5 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,500.0 | 1.76× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,215.0 | 690.0 | 1.76× faster |
| isfinite | 3 elements | 464.0 | 263.5 | 1.76× faster |
| deg2rad | 3 elements | 416.8 | 235.6 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,600.0 | 2,600.0 | 1.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| arcsin | 3 elements | 476.0 | 267.5 | 1.78× faster |
| where(condition): 1d | 512 elements | 1,460.0 | 820.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,350.5 | 3,000.0 | 1.78× faster |
| expm1 | 3 elements | 465.0 | 260.0 | 1.79× faster |
| rint | 3 elements | 470.5 | 262.5 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 4,909.2 | 2,732.7 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 900.0 | 500.0 | 1.80× faster |
| nvarray | 1,024 elements | 348.9 | 193.7 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 875.1 | 485.0 | 1.80× faster |
| Output reuse: ceil | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 721.1 | 398.0 | 1.81× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,450.0 | 800.0 | 1.81× faster |
| repeat | 1,024 elements | 3,144.0 | 1,732.5 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,200.0 | 1.82× faster |
| atleast 2d | 3 elements | 646.5 | 355.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,300.0 | 5,100.0 | 1.82× faster |
| sinh | 3 elements | 476.0 | 260.5 | 1.83× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,890.1 | 1,580.0 | 1.83× faster |
| integer add | 1,024 elements, int64 | 724.9 | 396.2 | 1.83× faster |
| bitwise and | 1,024 elements | 797.0 | 435.6 | 1.83× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,650.1 | 2,540.0 | 1.83× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,251.0 | 38,310.5 | 1.83× faster |
| true divide | 3 elements | 387.6 | 211.1 | 1.84× faster |
| var | 1,024 elements | 13,373.2 | 7,278.6 | 1.84× faster |
| fromiter | 3 elements | 778.5 | 423.5 | 1.84× faster |
| divide | 3 elements | 392.5 | 213.1 | 1.84× faster |
| Output reuse: divide | 8 × 3, float64 | 700.0 | 380.0 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,400.0 | 12,700.0 | 1.84× faster |
| bitwise or | 1,024 elements | 774.1 | 418.8 | 1.85× faster |
| arcsinh | 3 elements | 467.0 | 252.5 | 1.85× faster |
| normalize | 1,024 elements | 3,272.4 | 1,769.1 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 26,600.0 | 14,350.5 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,450.5 | 2,400.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,100.0 | 1.86× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,430.1 | 770.0 | 1.86× faster |
| integer power | 1,024 elements, int64 | 2,051.7 | 1,103.3 | 1.86× faster |
| logical or | 1,024 elements | 2,142.9 | 1,152.2 | 1.86× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 430.0 | 1.86× faster |
| empty like | 3 elements | 365.0 | 196.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 26,500.0 | 14,200.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,400.5 | 12,000.0 | 1.87× faster |
| var | 3 elements | 11,387.2 | 6,098.6 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,000.0 | 12,300.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,350.5 | 5,000.0 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,200.0 | 3,300.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 2,500.0 | 1.88× faster |
| sin out | 8 elements | 470.0 | 250.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,300.5 | 3,350.5 | 1.88× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 34,500.4 | 18,315.2 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,500.0 | 3,450.5 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 2,083.1 | 1,104.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.5 | 2,800.0 | 1.89× faster |
| Arguments: take clip | 8 × 3, float64 | 1,450.0 | 765.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,350.5 | 12,300.0 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 950.0 | 500.0 | 1.90× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,200.0 | 1.91× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,285.0 | 670.0 | 1.92× faster |
| integer negative | 1,024 elements, int64 | 631.0 | 328.1 | 1.92× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,175.0 | 1,650.0 | 1.92× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,880.2 | 6,690.1 | 1.93× faster |
| Array method: prod | 3 elements | 763.5 | 396.5 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,700.0 | 1.93× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| Arguments: empty like shape | 512 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 803.7 | 416.1 | 1.93× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,380.1 | 2,260.0 | 1.94× faster |
| operator.xor | 1,024 elements | 774.8 | 399.3 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,300.0 | 12,000.0 | 1.94× faster |
| arctan2 | 3 elements | 438.6 | 225.8 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 700.0 | 360.0 | 1.94× faster |
| frombuffer | 1,024 elements | 352.0 | 181.0 | 1.94× faster |
| where(condition): 2d | 8 × 2 | 740.0 | 380.0 | 1.95× faster |
| bitwise xor | 1,024 elements | 762.8 | 391.6 | 1.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 420.0 | 1.95× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,200.0 | 1.95× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 220.0 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 2,316.4 | 1,184.9 | 1.95× faster |
| frombuffer | 3 elements | 351.0 | 179.5 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.5 | 2,300.0 | 1.96× faster |
| matmul | 1,024 elements | 910.9 | 465.4 | 1.96× faster |
| Output reuse: abs | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| Output reuse: sqrt | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| integer operator.add | 1,024 elements, int64 | 762.1 | 388.9 | 1.96× faster |
| 3D vector subtraction | pre-existing rows | 474.4 | 241.7 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,400.0 | 11,900.0 | 1.97× faster |
| Arguments: bincount weights | 8 elements | 650.0 | 330.0 | 1.97× faster |
| Output reuse: add | 8 × 3, float64 | 710.0 | 360.0 | 1.97× faster |
| Output reuse: multiply | 8 × 3, float64 | 710.0 | 360.0 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 615.0 | 310.0 | 1.98× faster |
| fmin.different | 3 elements | 391.5 | 197.0 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,650.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sqrt out | 8 elements | 480.0 | 240.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,700.0 | 2,350.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,060.0 | 530.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,600.5 | 2,300.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,050.5 | 10,500.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,500.5 | 9,700.0 | 2.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 449.1 | 223.2 | 2.01× faster |
| integer true divide | 1,024 elements, int64 | 2,561.0 | 1,271.6 | 2.01× faster |
| arccos | 3 elements | 443.3 | 219.8 | 2.02× faster |
| isscalar | 1,024 elements | 828.0 | 410.0 | 2.02× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,545.0 | 1,260.1 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 473.1 | 234.2 | 2.02× faster |
| ndim | 3 elements | 320.5 | 158.5 | 2.02× faster |
| isnan | 3 elements | 457.0 | 226.0 | 2.02× faster |
| 3D vector addition | pre-existing rows | 462.3 | 228.4 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 400.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,900.5 | 11,800.5 | 2.03× faster |
| signbit | 3 elements | 469.5 | 231.5 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 392.5 | 193.5 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 600.5 | 296.0 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,450.5 | 1,700.0 | 2.03× faster |
| ndim | 1,024 elements | 321.0 | 158.0 | 2.03× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 630.0 | 310.0 | 2.03× faster |
| isinf | 3 elements | 461.5 | 227.0 | 2.03× faster |
| integer divide | 1,024 elements, int64 | 2,587.2 | 1,271.1 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,900.0 | 10,250.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 4,800.5 | 2.04× faster |
| 2D vector addition | pre-existing rows | 454.9 | 222.8 | 2.04× faster |
| Output reuse: isinf | 8 × 3, float64 | 480.0 | 235.0 | 2.04× faster |
| Output reuse: signbit | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,550.5 | 11,000.0 | 2.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 32,975.4 | 16,070.2 | 2.05× faster |
| Array method: copy | 1,024 elements | 505.3 | 246.1 | 2.05× faster |
| size | 3 elements | 362.0 | 176.0 | 2.06× faster |
| size | 1,024 elements | 361.0 | 175.5 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,150.5 | 2,500.0 | 2.06× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,350.0 | 1,140.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,200.5 | 9,300.0 | 2.06× faster |
| dot | 1,024 elements | 731.5 | 353.8 | 2.07× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,895.0 | 1,400.0 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,800.0 | 2.07× faster |
| maximum | 3 elements | 445.9 | 215.2 | 2.07× faster |
| where(condition): 2d | 512 × 2 | 5,210.1 | 2,510.1 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,550.5 | 9,900.0 | 2.08× faster |
| negative | 1,024 elements | 682.3 | 328.6 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 422.0 | 203.2 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,800.0 | 5,200.0 | 2.08× faster |
| invert | 1,024 elements | 666.8 | 320.9 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,500.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,000.0 | 2,400.0 | 2.08× faster |
| Output reuse: negative | 8 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| logical not | 1,024 elements | 2,138.8 | 1,025.3 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| 3D vector component-wise multiplication | pre-existing rows | 471.3 | 225.7 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,600.0 | 2,200.0 | 2.09× faster |
| diagonal | 1 × 3 | 941.0 | 449.5 | 2.09× faster |
| isscalar | 3 elements | 857.0 | 409.0 | 2.10× faster |
| Output reuse: stack | 512 × 3, float64 | 8,060.1 | 3,845.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,700.0 | 5,100.0 | 2.10× faster |
| integer power | 3 elements, int64 | 404.3 | 192.6 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,768.1 | 1,318.1 | 2.10× faster |
| integer greater equal | 3 elements, int64 | 405.9 | 193.1 | 2.10× faster |
| bitwise or | 3 elements | 409.5 | 194.8 | 2.10× faster |
| bitwise not | 1,024 elements | 636.3 | 302.6 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 950.0 | 2.11× faster |
| integer less | 3 elements, int64 | 403.8 | 191.7 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,500.0 | 12,100.0 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,700.0 | 2.11× faster |
| integer pow | 3 elements, int64 | 406.8 | 192.6 | 2.11× faster |
| Output reuse: take | 8 × 3, float64 | 2,070.0 | 980.0 | 2.11× faster |
| integer greater | 3 elements, int64 | 408.8 | 193.5 | 2.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 33,120.4 | 15,675.2 | 2.11× faster |
| abs | 1,024 elements | 683.8 | 323.4 | 2.11× faster |
| sin | 3 elements | 379.2 | 179.3 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,600.0 | 2.12× faster |
| integer operator.negative | 1,024 elements, int64 | 683.0 | 322.8 | 2.12× faster |
| tan | 3 elements | 386.6 | 182.5 | 2.12× faster |
| ceil | 3 elements | 411.8 | 194.1 | 2.12× faster |
| exp | 3 elements | 485.0 | 228.5 | 2.12× faster |
| arange | 3 elements | 459.7 | 216.5 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| integer multiply | 3 elements, int64 | 407.7 | 191.5 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,725.2 | 5,965.1 | 2.13× faster |
| logical and | 3 elements | 445.5 | 208.6 | 2.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,200.0 | 2.14× faster |
| Output reuse: fabs | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| Output reuse: vecdot | 8 × 3, float64 | 930.0 | 435.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,700.0 | 5,000.0 | 2.14× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,361.1 | 635.6 | 2.14× faster |
| hypot | 3 elements | 420.2 | 196.2 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,500.0 | 2,100.0 | 2.14× faster |
| equal | 3 elements | 415.7 | 193.9 | 2.14× faster |
| right shift | 3 elements | 398.6 | 185.9 | 2.14× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 874.1 | 407.3 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.0 | 1,700.0 | 2.15× faster |
| integer less equal | 3 elements, int64 | 406.8 | 189.4 | 2.15× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 33,770.4 | 15,720.2 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,700.0 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,450.5 | 4,850.5 | 2.15× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,350.0 | 11,300.0 | 2.15× faster |
| integer equal | 3 elements, int64 | 409.9 | 190.2 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| not equal | 3 elements | 409.8 | 189.9 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,400.0 | 2,500.0 | 2.16× faster |
| sign | 3 elements | 379.0 | 175.4 | 2.16× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,300.0 | 2,450.0 | 2.16× faster |
| bitwise invert | 3 elements | 391.5 | 180.7 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,550.0 | 2,100.0 | 2.17× faster |
| invert | 3 elements | 387.9 | 179.0 | 2.17× faster |
| less | 3 elements | 409.1 | 188.6 | 2.17× faster |
| cos | 3 elements | 408.2 | 188.0 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 448.4 | 206.4 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| column stack | 1,024 elements | 3,295.0 | 1,515.0 | 2.17× faster |
| integer mod | 3 elements, int64 | 427.4 | 196.5 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,150.0 | 13,400.0 | 2.18× faster |
| Array method: flatten | 1,024 elements | 532.6 | 244.8 | 2.18× faster |
| Output reuse: concatenate | 8 × 3, float64 | 980.0 | 450.0 | 2.18× faster |
| operator.divmod | 3 elements | 1,121.4 | 514.4 | 2.18× faster |
| logical not | 3 elements | 397.5 | 182.3 | 2.18× faster |
| left shift | 3 elements | 415.6 | 190.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| bitwise invert | 1,024 elements | 664.6 | 304.1 | 2.19× faster |
| diagonal | 32 × 32 | 978.5 | 447.5 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,660.0 | 2,130.1 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,750.0 | 11,300.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,100.0 | 2.19× faster |
| Arguments: tobytes order | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| minimum | 3 elements | 427.8 | 195.2 | 2.19× faster |
| 2D vector component-wise division | pre-existing rows | 445.4 | 202.5 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| Array protocol: pickle | 1,024 int64 elements | 9,484.6 | 4,309.7 | 2.20× faster |
| squared distance | 1,024 elements | 1,690.7 | 766.8 | 2.20× faster |
| arange | 1,024 elements | 747.6 | 338.7 | 2.21× faster |
| empty like | 1,024 elements | 407.5 | 184.5 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,440.0 | 2,460.0 | 2.21× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| greater | 3 elements | 417.9 | 188.6 | 2.22× faster |
| integer divmod | 3 elements, int64 | 1,003.9 | 452.8 | 2.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,300.0 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,300.0 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,300.0 | 2.22× faster |
| bitwise xor | 3 elements | 417.7 | 188.1 | 2.22× faster |
| integer remainder | 3 elements, int64 | 424.0 | 190.9 | 2.22× faster |
| integer add | 3 elements, int64 | 402.7 | 181.3 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,250.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| integer subtract | 3 elements, int64 | 407.0 | 182.9 | 2.23× faster |
| bitwise not | 3 elements | 379.4 | 170.4 | 2.23× faster |
| integer positive | 3 elements, int64 | 372.1 | 166.9 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,300.0 | 9,550.5 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,700.0 | 2,550.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,200.0 | 10,350.5 | 2.24× faster |
| clip | 1,024 elements | 3,159.7 | 1,408.8 | 2.24× faster |
| interp.periodic | 1,024 elements | 39,088.5 | 17,402.7 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| bitwise and | 3 elements | 430.2 | 191.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,650.5 | 9,150.5 | 2.26× faster |
| random.randint | 1,024 elements | 13,744.2 | 6,088.6 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,200.0 | 2,300.0 | 2.26× faster |
| Array method: all | 1,024 elements | 1,615.0 | 713.9 | 2.26× faster |
| nonzero | 1,024 elements | 3,237.0 | 1,426.5 | 2.27× faster |
| integer absolute | 3 elements, int64 | 374.7 | 165.1 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 8,637.2 | 3,803.5 | 2.27× faster |
| copy | 3 elements | 614.5 | 270.5 | 2.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,550.5 | 2,000.0 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,800.0 | 2.28× faster |
| positive | 3 elements | 373.5 | 163.9 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,300.0 | 3,200.0 | 2.28× faster |
| integer abs | 3 elements, int64 | 375.7 | 164.5 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,580.0 | 690.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,100.0 | 2.29× faster |
| integer maximum | 3 elements, int64 | 410.5 | 179.2 | 2.29× faster |
| integer not equal | 3 elements, int64 | 433.7 | 189.2 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,450.0 | 1,500.0 | 2.30× faster |
| Output reuse: right shift | 8 × 3, int64 | 830.0 | 360.0 | 2.31× faster |
| operator.matmul | 1,024 elements | 893.5 | 387.5 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,601.0 | 8,500.5 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 30,450.5 | 13,200.0 | 2.31× faster |
| integer minimum | 3 elements, int64 | 407.9 | 176.6 | 2.31× faster |
| absolute | 1,024 elements | 689.1 | 298.2 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,200.0 | 2.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 350.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 23,150.0 | 10,000.0 | 2.31× faster |
| Array method: astype | 3 elements | 454.8 | 196.4 | 2.32× faster |
| amax | 1,024 elements | 1,923.7 | 830.6 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,200.0 | 2.32× faster |
| integer negative | 3 elements, int64 | 391.4 | 168.4 | 2.32× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,770.1 | 1,190.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,300.0 | 10,000.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| integer operator.invert | 1,024 elements, int64 | 676.7 | 289.8 | 2.34× faster |
| sqrt | 3 elements | 363.7 | 155.6 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 26,901.0 | 11,500.0 | 2.34× faster |
| integer operator.remainder | 3 elements, int64 | 497.6 | 212.7 | 2.34× faster |
| amin | 1,024 elements | 1,937.4 | 827.7 | 2.34× faster |
| greater equal | 3 elements | 440.9 | 188.0 | 2.35× faster |
| absolute | 3 elements | 375.7 | 160.0 | 2.35× faster |
| squared length | 1,024 elements | 815.8 | 347.3 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,201.0 | 10,300.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,500.0 | 10,000.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,800.0 | 11,400.0 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 850.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 31,300.0 | 13,301.0 | 2.35× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 930.0 | 395.0 | 2.35× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 700.0 | 2.36× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,200.5 | 11,100.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,550.5 | 1,500.0 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,350.0 | 2.38× faster |
| abs | 3 elements | 376.1 | 157.8 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,300.0 | 8,500.0 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,800.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,500.0 | 2,300.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,500.0 | 2,300.0 | 2.39× faster |
| inner | 1,024 elements | 973.0 | 405.5 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 27,150.0 | 11,300.0 | 2.40× faster |
| transpose | 1 × 3 | 562.5 | 234.0 | 2.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,350.5 | 9,700.0 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,000.0 | 3,300.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,950.5 | 4,100.0 | 2.43× faster |
| fmin | 3 elements | 642.0 | 264.5 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,600.0 | 3,950.0 | 2.43× faster |
| 2D vector absolute value | pre-existing rows | 394.6 | 162.2 | 2.43× faster |
| integer operator.greater equal | 3 elements, int64 | 467.5 | 191.9 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| result type | 1,024 elements | 264.1 | 108.3 | 2.44× faster |
| Output reuse: hypot | 8 × 3, float64 | 880.0 | 360.0 | 2.44× faster |
| cumprod | 1,024 elements | 5,656.8 | 2,314.0 | 2.44× faster |
| less equal | 3 elements | 470.1 | 192.3 | 2.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,000.5 | 9,400.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,650.0 | 1,900.0 | 2.45× faster |
| result type | 3 elements | 267.8 | 109.4 | 2.45× faster |
| transpose | 16 × 64 | 569.5 | 231.5 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 650.0 | 2.46× faster |
| array split | 1,024 elements | 10,140.1 | 4,111.1 | 2.47× faster |
| operator.floordiv | 3 elements | 504.3 | 204.3 | 2.47× faster |
| integer operator.greater | 3 elements, int64 | 458.4 | 185.1 | 2.48× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,640.1 | 1,060.0 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 394.7 | 158.4 | 2.49× faster |
| integer operator.equal | 3 elements, int64 | 467.6 | 187.1 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,250.0 | 2,500.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.5 | 2,200.0 | 2.50× faster |
| integer operator.power | 3 elements, int64 | 581.7 | 232.3 | 2.50× faster |
| isneginf | 1,024 elements | 2,225.5 | 887.0 | 2.51× faster |
| integer operator.not equal | 3 elements, int64 | 467.7 | 186.4 | 2.51× faster |
| integer operator.less equal | 3 elements, int64 | 465.0 | 185.3 | 2.51× faster |
| negative | 3 elements | 444.4 | 176.7 | 2.51× faster |
| divmod | 3 elements | 1,024.9 | 407.2 | 2.52× faster |
| Output reuse: minimum | 8 × 3, float64 | 730.1 | 290.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,500.0 | 2.52× faster |
| random.rand | 3 elements | 685.0 | 271.5 | 2.52× faster |
| 2D vector unary plus | pre-existing rows | 407.5 | 161.2 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 407.4 | 161.0 | 2.53× faster |
| shape | 3 elements | 331.5 | 131.0 | 2.53× faster |
| shape | 1,024 elements | 331.5 | 131.0 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 757.6 | 298.6 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| in-place mod | 1,024 elements | 8,400.0 | 3,300.0 | 2.55× faster |
| prod | 1,024 elements | 2,825.0 | 1,109.5 | 2.55× faster |
| nonzero | 3 elements | 738.5 | 289.5 | 2.55× faster |
| Output reuse: maximum | 8 × 3, float64 | 740.0 | 290.0 | 2.55× faster |
| integer operator.bitwise and | 3 elements, int64 | 502.8 | 197.0 | 2.55× faster |
| Output reuse: take | 512 × 3, float64 | 4,135.0 | 1,620.1 | 2.55× faster |
| operator.left shift | 3 elements | 536.5 | 210.2 | 2.55× faster |
| where | 1,024 elements | 1,795.2 | 702.5 | 2.56× faster |
| integer operator.positive | 3 elements, int64 | 420.5 | 164.5 | 2.56× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,790.1 | 1,090.0 | 2.56× faster |
| copysign | 1,024 elements | 1,338.0 | 522.5 | 2.56× faster |
| integer operator.bitwise or | 3 elements, int64 | 470.6 | 183.3 | 2.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,601.0 | 1,400.0 | 2.57× faster |
| bool | scalar 1,024 | 309.0 | 120.0 | 2.58× faster |
| array equiv | 1,024 elements | 2,882.5 | 1,117.5 | 2.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.5 | 1,550.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,200.0 | 2.58× faster |
| bool | scalar 3 | 310.0 | 120.0 | 2.58× faster |
| nanmax | 1,024 elements, finite/NaN | 3,717.5 | 1,438.0 | 2.59× faster |
| integer divmod | 1,024 elements, int64 | 9,617.4 | 3,714.3 | 2.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,701.0 | 2,200.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,300.0 | 3,200.0 | 2.59× faster |
| integer operator.less | 3 elements, int64 | 482.1 | 185.6 | 2.60× faster |
| flatnonzero | 1,024 elements | 4,056.1 | 1,560.5 | 2.60× faster |
| operator.xor | 3 elements | 514.2 | 197.8 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| copy | 1,024 elements | 947.5 | 363.5 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,050.5 | 5,000.0 | 2.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 650.0 | 2.62× faster |
| integer operator.add | 3 elements, int64 | 466.6 | 178.4 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| integer remainder | 1,024 elements, int64 | 8,038.5 | 3,068.5 | 2.62× faster |
| unravel index | 3 elements | 889.5 | 339.5 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,550.5 | 2,500.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,200.0 | 2.62× faster |
| integer operator.multiply | 3 elements, int64 | 502.2 | 191.3 | 2.63× faster |
| array equal | 1,024 elements | 2,507.0 | 952.5 | 2.63× faster |
| Arguments: interp period | 512 elements | 18,270.3 | 6,940.1 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 421.5 | 159.9 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,400.5 | 2.64× faster |
| operator.divmod | 1,024 elements | 10,771.1 | 4,076.5 | 2.64× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 280.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 690.1 | 260.0 | 2.65× faster |
| integer operator.subtract | 3 elements, int64 | 475.2 | 179.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,900.0 | 4,100.0 | 2.66× faster |
| fliplr | 3 elements | 511.0 | 192.0 | 2.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,080.0 | 405.0 | 2.67× faster |
| split | 1,024 elements | 11,933.7 | 4,469.1 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,700.5 | 7,750.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,300.0 | 3,100.0 | 2.68× faster |
| column stack | 3 elements | 1,996.0 | 744.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,600.0 | 2.69× faster |
| integer operator.invert | 3 elements, int64 | 438.6 | 163.0 | 2.69× faster |
| reshape | 1,024 elements | 998.5 | 371.0 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| Array method: sum | 1,024 elements | 933.0 | 346.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,800.0 | 4,000.0 | 2.70× faster |
| Output reuse: fmax | 8 × 3, float64 | 730.0 | 270.0 | 2.70× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 270.0 | 2.70× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,110.0 | 780.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,600.0 | 1,700.0 | 2.71× faster |
| integer operator.remainder | 1,024 elements, int64 | 9,867.6 | 3,643.2 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 700.5 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,100.5 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.negative | 3 elements, int64 | 444.7 | 163.8 | 2.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,300.0 | 9,300.0 | 2.72× faster |
| nanmin | 1,024 elements, finite/NaN | 3,673.0 | 1,349.5 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,450.0 | 3,100.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,000.0 | 3,300.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,650.5 | 9,000.0 | 2.74× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,795.0 | 1,020.0 | 2.74× faster |
| around.decimals | 3 elements | 3,228.0 | 1,178.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,650.0 | 600.0 | 2.75× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 800.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 770.0 | 280.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,901.0 | 10,500.5 | 2.75× faster |
| floor | 3 elements | 568.4 | 206.3 | 2.76× faster |
| operator.right shift | 3 elements | 562.3 | 203.8 | 2.76× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 690.1 | 250.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,950.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| round.decimals | 3 elements | 3,237.5 | 1,164.5 | 2.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,450.0 | 1,600.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,600.5 | 9,200.0 | 2.78× faster |
| integer mod | 1,024 elements, int64 | 8,500.9 | 3,054.7 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,020.0 | 725.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| Array method: max | 3 elements | 643.6 | 230.3 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,100.0 | 3,250.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| eye | 2 × 2 | 1,211.0 | 432.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,350.0 | 1,900.0 | 2.82× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.5 | 2.83× faster |
| Array method: min | 3 elements | 653.2 | 230.6 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.5 | 1,800.0 | 2.83× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 23,000.5 | 8,100.5 | 2.84× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D vector negation | pre-existing rows | 455.3 | 159.1 | 2.86× faster |
| diag | 32 elements | 1,722.5 | 601.0 | 2.87× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,150.0 | 400.0 | 2.88× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,960.1 | 1,370.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,150.0 | 740.0 | 2.91× faster |
| integer floor divide | 1,024 elements, int64 | 8,131.4 | 2,795.5 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 550.0 | 2.91× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,370.0 | 470.0 | 2.91× faster |
| vstack | 1,024 elements | 3,133.5 | 1,074.5 | 2.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| Output reuse: round | 8 × 3, float64 | 1,400.0 | 480.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,001.0 | 9,600.0 | 2.92× faster |
| array split | 3 elements | 9,328.6 | 3,195.5 | 2.92× faster |
| interp.unordered | 3 elements | 850.0 | 291.0 | 2.92× faster |
| 3D vector negation | pre-existing rows | 459.5 | 157.2 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,100.0 | 7,200.0 | 2.93× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 750.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 31,400.5 | 10,700.0 | 2.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,600.5 | 2.94× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,145.1 | 730.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| integer positive | 1,024 elements, int64 | 676.1 | 229.2 | 2.95× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,420.1 | 820.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,320.2 | 5,855.1 | 2.96× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,490.0 | 840.0 | 2.96× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,450.0 | 1,500.0 | 2.97× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 456.0 | 153.5 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,701.0 | 9,300.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 31,100.0 | 10,400.0 | 2.99× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,500.5 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| diag | 3 elements | 1,477.0 | 490.5 | 3.01× faster |
| integer operator.positive | 1,024 elements, int64 | 697.8 | 231.7 | 3.01× faster |
| integer divide | 3 elements, int64 | 957.9 | 317.8 | 3.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,501.0 | 6,800.0 | 3.01× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,040.0 | 1,340.0 | 3.01× faster |
| integer true divide | 3 elements, int64 | 949.2 | 314.8 | 3.02× faster |
| rollaxis | 16 × 64 | 1,412.0 | 467.5 | 3.02× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 235.0 | 3.02× faster |
| intp | scalar 1,024 | 356.5 | 117.5 | 3.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,350.0 | 3.04× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.5 | 1,300.0 | 3.04× faster |
| reshape | 3 elements | 1,011.0 | 332.5 | 3.04× faster |
| operator.floordiv | 1,024 elements | 8,971.4 | 2,946.3 | 3.04× faster |
| Array method: any | 3 elements | 1,412.5 | 462.0 | 3.06× faster |
| interp | 3 elements | 906.0 | 296.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| degrees | 1,024 elements | 1,837.6 | 598.1 | 3.07× faster |
| intp | scalar 3 | 359.5 | 117.0 | 3.07× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 650.0 | 3.08× faster |
| split | 3 elements | 10,809.6 | 3,509.6 | 3.08× faster |
| rad2deg | 1,024 elements | 1,804.6 | 578.4 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.5 | 1,200.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| eye | 32 × 32 | 1,753.5 | 556.5 | 3.15× faster |
| vstack | 3 elements | 2,367.5 | 749.5 | 3.16× faster |
| integer operator.true divide | 3 elements, int64 | 1,037.1 | 327.9 | 3.16× faster |
| array equiv | 3 elements | 2,131.0 | 673.5 | 3.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| count nonzero | 3 elements | 449.0 | 141.0 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,300.0 | 3.19× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,940.0 | 920.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,125.1 | 1,590.1 | 3.22× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,000.1 | 620.0 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| int64 | scalar 1,024 | 383.5 | 117.5 | 3.26× faster |
| isposinf | 1,024 elements | 2,897.0 | 886.5 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.5 | 1,300.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| Arguments: index range | 512 × 3, float64 | 28,605.4 | 8,700.1 | 3.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,410.5 | 10,687.7 | 3.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| Output reuse: clip | 8 × 3, float64 | 2,520.0 | 760.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: positive | 512 × 3, float64 | 1,135.1 | 340.0 | 3.34× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,610.0 | 1,080.0 | 3.34× faster |
| int64 | scalar 3 | 393.0 | 117.5 | 3.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| sort | 3 elements, non-monotonic | 1,072.0 | 319.5 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Array protocol: iter | 3 int64 elements | 772.8 | 227.1 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,350.0 | 3.41× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,450.5 | 1,300.0 | 3.42× faster |
| distance | 1,024 elements | 2,901.2 | 842.5 | 3.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,550.5 | 1,900.0 | 3.45× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,000.0 | 580.0 | 3.45× faster |
| flatnonzero | 3 elements | 1,421.0 | 411.5 | 3.45× faster |
| Output reuse: stack | 8 × 3, float64 | 3,180.0 | 920.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,900.0 | 4,000.0 | 3.48× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,600.0 | 4,200.0 | 3.48× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,495.0 | 430.0 | 3.48× faster |
| trace | 1 × 3 | 1,508.0 | 432.0 | 3.49× faster |
| Array protocol: iter | 1,024 int64 elements | 36,276.0 | 10,378.1 | 3.50× faster |
| count nonzero | 1,024 elements | 965.5 | 276.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,550.0 | 1,300.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 800.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,950.5 | 1,700.0 | 3.50× faster |
| fliplr | 1,024 elements | 550.0 | 157.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,500.5 | 3.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,705.1 | 3,025.0 | 3.54× faster |
| searchsorted | 1,024 elements | 14,041.2 | 3,960.6 | 3.55× faster |
| trace | 32 × 32 | 1,606.0 | 452.5 | 3.55× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,710.1 | 1,040.0 | 3.57× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,400.0 | 3.57× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,410.1 | 2,070.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,950.5 | 1,100.0 | 3.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,200.0 | 4,500.0 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,050.5 | 3,900.0 | 3.60× faster |
| outer | 1,024 elements | 13,394.7 | 3,690.0 | 3.63× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,340.0 | 1,195.1 | 3.63× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 550.0 | 3.64× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,000.0 | 550.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 15,300.0 | 4,200.0 | 3.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,300.5 | 4,200.0 | 3.64× faster |
| broadcast arrays | 1,024 elements | 1,755.5 | 481.5 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,250.5 | 3,900.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 15,400.0 | 4,200.0 | 3.67× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 300.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 989.7 | 269.5 | 3.67× faster |
| stack | 1,024 elements | 3,434.2 | 934.5 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,001.0 | 3,800.0 | 3.68× faster |
| rollaxis | 1 × 3 | 1,317.0 | 357.0 | 3.69× faster |
| 2D vector addition | indexed row, tuple as left operand | 991.1 | 268.5 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,800.0 | 4,000.0 | 3.70× faster |
| matmul | 3 elements | 797.3 | 215.4 | 3.70× faster |
| array equal | 3 elements | 1,954.5 | 528.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,700.0 | 4,500.0 | 3.71× faster |
| frombuffer.offset | 1,024 elements | 690.5 | 185.5 | 3.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,670.1 | 985.1 | 3.73× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,620.0 | 1,240.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| diff | 1,024 elements | 3,676.0 | 983.5 | 3.74× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,680.0 | 980.0 | 3.76× faster |
| positive | 1,024 elements | 884.5 | 235.1 | 3.76× faster |
| broadcast arrays | 3 elements | 1,682.0 | 447.0 | 3.76× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,580.0 | 685.0 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,901.0 | 1,300.0 | 3.77× faster |
| frombuffer.offset | 3 elements | 697.5 | 185.0 | 3.77× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,930.0 | 510.0 | 3.78× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 984.5 | 260.1 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,000.0 | 2,100.0 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 998.2 | 262.0 | 3.81× faster |
| ravel multi index | 3 elements | 1,032.0 | 270.5 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,000.5 | 3,650.5 | 3.84× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,050.5 | 3,400.0 | 3.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,450.5 | 3,500.0 | 3.84× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,925.0 | 500.0 | 3.85× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,310.0 | 340.0 | 3.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: radians | 512 × 3, float64 | 2,430.0 | 630.0 | 3.86× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,710.0 | 960.0 | 3.86× faster |
| Array method: sum | 3 elements | 629.2 | 162.8 | 3.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,150.0 | 2,100.0 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 990.5 | 255.0 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 996.0 | 255.9 | 3.89× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.5 | 1,400.0 | 3.89× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,325.1 | 340.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,050.0 | 3,600.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,100.0 | 3.91× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,460.1 | 2,420.0 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 3,400.0 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| broadcast shapes | 1,024 elements | 1,554.5 | 396.0 | 3.93× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,058.4 | 269.6 | 3.93× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,775.1 | 960.0 | 3.93× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 995.6 | 252.8 | 3.94× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,395.0 | 1,115.0 | 3.94× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,004.7 | 254.3 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,800.0 | 4,500.0 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,450.0 | 3,400.0 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,024.6 | 258.5 | 3.96× faster |
| cumsum | 1,024 elements | 4,446.6 | 1,118.0 | 3.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,901.0 | 4,500.0 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,012.1 | 253.4 | 3.99× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,040.0 | 260.0 | 4.00× faster |
| Array method: any | 1,024 elements | 1,817.0 | 453.5 | 4.01× faster |
| moveaxis | 1 × 3 | 4,074.1 | 1,014.5 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,030.8 | 256.3 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,039.4 | 258.4 | 4.02× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,021.0 | 253.6 | 4.03× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,900.5 | 3,700.0 | 4.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,550.5 | 3,600.0 | 4.04× faster |
| full | 1,024 elements | 1,150.0 | 284.5 | 4.04× faster |
| Arguments: searchsorted right | 512 elements | 1,295.0 | 320.0 | 4.05× faster |
| broadcast shapes | 3 elements | 1,599.0 | 393.5 | 4.06× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,040.0 | 255.9 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,033.1 | 254.2 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,300.0 | 4.08× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 2,020.0 | 495.0 | 4.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,300.0 | 3,500.0 | 4.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 3,500.0 | 4.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| take | 3 elements | 1,289.0 | 315.0 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,100.5 | 3,200.0 | 4.09× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,650.0 | 400.0 | 4.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,700.5 | 3,800.0 | 4.13× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| vecdot | 3 elements | 736.0 | 177.5 | 4.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,150.0 | 1,000.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,700.0 | 3,300.0 | 4.15× faster |
| identity | 2 × 2 | 2,020.5 | 485.0 | 4.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 18,000.0 | 4,300.0 | 4.19× faster |
| integer operator.matmul | 3 elements, int64 | 821.2 | 194.9 | 4.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,600.0 | 3,700.0 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,500.0 | 3,200.0 | 4.22× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,300.1 | 2,200.0 | 4.23× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,270.1 | 1,010.0 | 4.23× faster |
| linspace: dtype=int64 | 512 samples | 8,550.2 | 2,020.0 | 4.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,200.5 | 1,700.0 | 4.24× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,200.0 | 4.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,950.5 | 1,400.0 | 4.25× faster |
| interp.unordered | 1,024 elements | 56,858.3 | 13,367.7 | 4.25× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 802.9 | 187.9 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.5 | 1,100.0 | 4.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,575.1 | 1,070.0 | 4.28× faster |
| ix  | 1,024 elements | 3,068.9 | 717.3 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,000.0 | 700.0 | 4.29× faster |
| where | 3 elements | 887.4 | 206.7 | 4.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,420.1 | 330.0 | 4.30× faster |
| identity | 32 × 32 | 2,434.5 | 565.5 | 4.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 1,300.0 | 4.31× faster |
| diff | 3 elements | 2,848.5 | 661.0 | 4.31× faster |
| expand dims | 1,024 elements | 2,368.0 | 546.5 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,430.0 | 330.0 | 4.33× faster |
| stack | 3 elements | 2,579.8 | 594.9 | 4.34× faster |
| full like | 1,024 elements | 1,370.5 | 316.0 | 4.34× faster |
| Output reuse: sum | 512 × 3, float64 | 9,050.1 | 2,085.0 | 4.34× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.0 | 2,900.5 | 4.38× faster |
| all | 1,024 elements | 2,761.4 | 628.8 | 4.39× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,450.1 | 330.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,850.0 | 1,100.0 | 4.41× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,850.0 | 1,100.0 | 4.41× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 815.1 | 184.8 | 4.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,500.0 | 1,700.0 | 4.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| ix  | 3 elements | 3,062.5 | 692.8 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,100.0 | 700.0 | 4.43× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 823.8 | 185.9 | 4.43× faster |
| 2D vector subtraction | existing row, tuple as left operand | 830.7 | 187.4 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,400.0 | 3,000.0 | 4.47× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,350.5 | 750.0 | 4.47× faster |
| repeat | 3 elements | 1,310.5 | 293.0 | 4.47× faster |
| 2D vector addition | existing row, tuple as right operand | 809.6 | 180.9 | 4.48× faster |
| 3D vector addition | existing row, tuple as left operand | 840.9 | 187.1 | 4.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 841.5 | 186.4 | 4.51× faster |
| full | 3 elements | 794.0 | 175.5 | 4.52× faster |
| 2D vector subtraction | existing row, tuple as right operand | 818.9 | 180.8 | 4.53× faster |
| 3D vector subtraction | existing row, tuple as left operand | 847.4 | 186.8 | 4.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 3,500.0 | 4.54× faster |
| 3D vector subtraction | existing row, tuple as right operand | 844.3 | 185.8 | 4.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 821.3 | 180.4 | 4.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,500.5 | 3,400.0 | 4.56× faster |
| 2D vector addition | existing row, tuple as left operand | 833.5 | 182.7 | 4.56× faster |
| hstack | 1,024 elements | 2,464.7 | 539.9 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| fabs | 1,024 elements | 2,002.5 | 438.0 | 4.57× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 11,420.2 | 2,480.1 | 4.60× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,625.0 | 570.0 | 4.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 33,440.4 | 7,260.1 | 4.61× faster |
| Arguments: prod dtype | 512 × 3, float64 | 10,125.1 | 2,195.1 | 4.61× faster |
| Arguments: unique equal nan | 512 elements | 13,580.2 | 2,915.0 | 4.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,200.5 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,270.0 | 700.0 | 4.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,420.0 | 730.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,500.0 | 1,600.0 | 4.69× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,240.1 | 690.0 | 4.70× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 858.6 | 182.6 | 4.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,405.0 | 510.0 | 4.72× faster |
| ones | 1,024 elements | 1,336.4 | 283.1 | 4.72× faster |
| 3D vector addition | existing row, tuple as right operand | 860.6 | 182.0 | 4.73× faster |
| full like | 3 elements | 979.5 | 207.0 | 4.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 400.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,305.0 | 900.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,350.0 | 700.0 | 4.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,350.0 | 700.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,350.5 | 700.0 | 4.79× faster |
| 2D vector cross product | pre-existing rows | 530.2 | 109.9 | 4.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 11,640.2 | 2,410.1 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,450.0 | 300.0 | 4.83× faster |
| unique: return index | 512 elements | 15,100.2 | 3,120.0 | 4.84× faster |
| unique: return counts | 512 elements | 14,970.2 | 3,090.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,460.0 | 710.0 | 4.87× faster |
| Arguments: searchsorted right | 8 elements | 1,270.1 | 260.0 | 4.88× faster |
| Output reuse: var | 512 × 3, float64 | 29,370.4 | 6,010.1 | 4.89× faster |
| Arguments: index range | 8 × 3, float64 | 3,130.0 | 640.0 | 4.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 30,100.5 | 6,150.0 | 4.89× faster |
| deg2rad | 1,024 elements | 1,928.0 | 393.1 | 4.90× faster |
| Output reuse: std | 512 × 3, float64 | 31,470.4 | 6,405.1 | 4.91× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,950.5 | 600.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,450.5 | 700.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 1,500.0 | 4.93× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,300.1 | 870.0 | 4.94× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,195.4 | 6,305.1 | 4.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,950.5 | 1,000.0 | 4.95× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,770.0 | 760.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,450.0 | 1,500.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,200.0 | 1,650.5 | 4.97× faster |
| radians | 1,024 elements | 1,803.5 | 361.3 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.5 | 600.0 | 5.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,120.1 | 1,420.0 | 5.01× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 923.4 | 183.9 | 5.02× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,570.0 | 710.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,050.5 | 1,400.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,050.5 | 1,400.0 | 5.04× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,730.0 | 540.0 | 5.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,450.0 | 3,450.0 | 5.06× faster |
| zeros like: dtype=bool | 8 elements | 1,270.1 | 250.0 | 5.08× faster |
| cross | 1,024 × 3 | 30,292.4 | 5,957.9 | 5.08× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,530.0 | 300.0 | 5.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,675.1 | 720.0 | 5.10× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,150.1 | 420.0 | 5.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,150.5 | 1,200.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,505.1 | 680.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| indices | 32 × 32 | 4,163.6 | 804.5 | 5.18× faster |
| broadcast to | 3 elements | 3,375.5 | 651.5 | 5.18× faster |
| inner | 3 elements | 838.0 | 161.5 | 5.19× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 250.0 | 5.20× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,360.1 | 1,800.0 | 5.20× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,290.0 | 440.0 | 5.20× faster |
| moveaxis | 16 × 64 | 4,820.6 | 924.5 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.5 | 1,400.0 | 5.21× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,400.0 | 650.0 | 5.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 32,935.5 | 6,285.1 | 5.24× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,500.4 | 5,815.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,150.5 | 600.0 | 5.25× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,950.5 | 5,700.0 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 230.0 | 5.30× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,305.1 | 810.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 900.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 900.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.5 | 600.0 | 5.33× faster |
| outer | 3 elements | 2,316.5 | 434.0 | 5.34× faster |
| broadcast to | 1,024 elements | 3,518.0 | 659.0 | 5.34× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,285.1 | 800.1 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 1,400.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| array | 1,024 elements | 28,365.9 | 5,238.9 | 5.41× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,090.1 | 940.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,250.5 | 600.0 | 5.42× faster |
| Arguments: std correction | 512 × 3, float64 | 33,255.4 | 6,135.1 | 5.42× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 900.5 | 5.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,000.0 | 550.0 | 5.45× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,350.1 | 430.0 | 5.47× faster |
| Arguments: var correction | 512 × 3, float64 | 31,880.4 | 5,815.1 | 5.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: var dtype | 512 × 3, float64 | 31,815.5 | 5,770.1 | 5.51× faster |
| operator.matmul | 3 elements | 835.5 | 151.0 | 5.53× faster |
| zeros like: dtype=int | 8 elements | 1,330.0 | 240.0 | 5.54× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 15,865.2 | 2,860.0 | 5.55× faster |
| Array method: all | 3 elements | 1,287.0 | 231.8 | 5.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 900.0 | 5.56× faster |
| ones like | 3 elements | 1,352.5 | 242.5 | 5.58× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,350.0 | 600.0 | 5.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,350.0 | 600.0 | 5.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,350.5 | 600.0 | 5.58× faster |
| Array method: mean | 1,024 elements | 3,365.5 | 601.0 | 5.60× faster |
| determinant | 32 × 32 | 10,984.1 | 1,948.1 | 5.64× faster |
| linalg.det | 32 × 32 | 10,891.1 | 1,923.8 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.5 | 600.0 | 5.67× faster |
| meshgrid | two 32-element vectors | 17,589.2 | 3,102.0 | 5.67× faster |
| zeros like: dtype=bool | 512 elements | 1,420.0 | 250.0 | 5.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| ones like | 1,024 elements | 1,688.5 | 295.5 | 5.71× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,895.9 | 12,050.2 | 5.72× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,925.2 | 3,480.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,735.1 | 1,350.0 | 5.73× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,610.1 | 1,500.1 | 5.74× faster |
| random.uniform | 3 elements | 2,073.5 | 359.0 | 5.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 22,180.3 | 3,830.1 | 5.79× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,945.1 | 1,370.0 | 5.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| Output reuse: prod | 512 × 3, float64 | 8,820.1 | 1,495.0 | 5.90× faster |
| dot | 3 elements | 625.0 | 105.7 | 5.91× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,840.0 | 310.0 | 5.94× faster |
| linspace: dtype=float64 | 512 samples | 6,945.1 | 1,160.0 | 5.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,000.0 | 6.00× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,990.9 | 10,985.2 | 6.01× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,975.9 | 11,615.2 | 6.02× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 240.0 | 6.04× faster |
| sum | 1,024 elements | 2,058.6 | 339.8 | 6.06× faster |
| ravel multi index | 1,024 elements | 5,135.1 | 845.0 | 6.08× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,590.0 | 590.0 | 6.08× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 21,950.5 | 3,600.0 | 6.10× faster |
| 3D vector dot product | pre-existing rows | 650.5 | 106.5 | 6.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,840.1 | 300.0 | 6.13× faster |
| zeros like: dtype=int | 512 elements | 1,600.1 | 260.0 | 6.15× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,505.1 | 1,380.0 | 6.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,700.0 | 600.0 | 6.17× faster |
| 2D vector dot product | pre-existing rows | 644.4 | 104.3 | 6.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,000.0 | 6.20× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 28,550.0 | 4,600.0 | 6.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.5 | 900.0 | 6.22× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,450.5 | 5,850.1 | 6.23× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,620.1 | 580.0 | 6.24× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,297.8 | 3,239.0 | 6.27× faster |
| zeros like: dtype=float | 512 elements | 1,640.0 | 260.0 | 6.31× faster |
| Output reuse: mean | 512 × 3, float64 | 13,010.2 | 2,060.0 | 6.32× faster |
| expand dims | 3 elements | 2,958.5 | 461.5 | 6.41× faster |
| Array protocol: contains | 1,024 int64 elements | 3,060.9 | 476.0 | 6.43× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,110.8 | 9,635.1 | 6.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 500.0 | 6.50× faster |
| 3D vector squared length | pre-existing rows | 691.9 | 106.2 | 6.52× faster |
| ptp | 3 elements | 2,381.0 | 361.5 | 6.59× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,070.1 | 1,070.0 | 6.61× faster |
| 2D vector squared length | pre-existing rows | 692.3 | 104.3 | 6.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 900.0 | 6.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,000.5 | 900.0 | 6.67× faster |
| ones | 3 elements | 972.5 | 145.7 | 6.67× faster |
| squared length | 3 elements | 695.5 | 104.0 | 6.69× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 700.0 | 6.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,440.1 | 810.0 | 6.72× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,490.0 | 370.0 | 6.73× faster |
| argmin | 3 elements | 1,480.0 | 219.5 | 6.74× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,941.8 | 2,924.5 | 6.82× faster |
| argmax | 3 elements | 1,361.0 | 199.5 | 6.82× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,415.0 | 790.0 | 6.85× faster |
| around | 3 elements | 1,464.0 | 211.5 | 6.92× faster |
| searchsorted | 3 elements | 1,213.5 | 175.0 | 6.93× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,740.0 | 250.0 | 6.96× faster |
| isneginf | 3 elements | 1,565.0 | 224.5 | 6.97× faster |
| Array method: mean | 3 elements | 3,005.0 | 430.5 | 6.98× faster |
| hstack | 3 elements | 1,741.4 | 248.3 | 7.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,050.5 | 1,700.0 | 7.09× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 450.0 | 7.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,000.0 | 700.0 | 7.14× faster |
| diagflat | 32 elements | 5,260.1 | 733.0 | 7.18× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,390.0 | 750.0 | 7.19× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,040.0 | 420.0 | 7.24× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,810.1 | 250.0 | 7.24× faster |
| linspace: dtype=bool | 512 samples | 7,900.1 | 1,090.0 | 7.25× faster |
| std | 1,024 elements | 13,804.7 | 1,904.5 | 7.25× faster |
| meshgrid | two 3-element vectors | 16,720.7 | 2,306.0 | 7.25× faster |
| argwhere | 1,024 elements | 6,347.9 | 875.3 | 7.25× faster |
| argsort | 3 elements, non-monotonic | 1,633.5 | 225.0 | 7.26× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,100.0 | 700.0 | 7.29× faster |
| mean | 3 elements | 4,188.6 | 573.5 | 7.30× faster |
| Output reuse: prod | 8 × 3, float64 | 2,230.0 | 305.1 | 7.31× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,975.0 | 270.0 | 7.31× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,705.2 | 2,010.1 | 7.32× faster |
| Output reuse: amin | 512 × 3, float64 | 18,540.3 | 2,510.0 | 7.39× faster |
| Output reuse: amax | 512 × 3, float64 | 18,950.2 | 2,550.0 | 7.43× faster |
| Output reuse: sum | 8 × 3, float64 | 2,390.0 | 320.0 | 7.47× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,610.1 | 750.0 | 7.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,000.0 | 400.0 | 7.50× faster |
| cumsum | 3 elements | 1,911.5 | 254.0 | 7.53× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,040.1 | 935.1 | 7.53× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,805.1 | 1,030.0 | 7.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,650.5 | 1,800.0 | 7.58× faster |
| round | 3 elements | 1,433.2 | 188.3 | 7.61× faster |
| nansum | 1,024 elements, finite/NaN | 8,150.6 | 1,068.5 | 7.63× faster |
| linspace: endpoint=False | 512 samples | 5,650.0 | 740.0 | 7.64× faster |
| Arguments: interp period | 8 elements | 11,490.1 | 1,500.0 | 7.66× faster |
| indices | 2 × 2 | 2,641.5 | 344.5 | 7.67× faster |
| Output reuse: amin | 8 × 3, float64 | 2,540.0 | 330.0 | 7.70× faster |
| zeros like | 1,024 elements | 1,584.8 | 205.8 | 7.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,900.5 | 1,800.0 | 7.72× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 1,850.0 | 7.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 500.0 | 7.80× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,415.8 | 7,830.1 | 7.84× faster |
| zeros like | 3 elements | 1,191.4 | 151.5 | 7.86× faster |
| isclose | 1,024 elements | 21,541.8 | 2,730.0 | 7.89× faster |
| Output reuse: amax | 8 × 3, float64 | 2,610.0 | 330.0 | 7.91× faster |
| linspace: retstep=True | 512 samples | 6,235.0 | 780.0 | 7.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,935.0 | 240.0 | 8.06× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,400.9 | 7,730.1 | 8.07× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,745.8 | 7,625.1 | 8.10× faster |
| Output reuse: all | 8 × 3, float64 | 2,455.0 | 300.0 | 8.18× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,140.1 | 750.0 | 8.19× faster |
| interp.periodic | 3 elements | 11,339.7 | 1,384.5 | 8.19× faster |
| diagflat | 3 elements | 4,908.1 | 598.5 | 8.20× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,365.8 | 7,585.1 | 8.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,450.7 | 7,020.1 | 8.33× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,175.4 | 3,370.0 | 8.36× faster |
| prod | 3 elements | 1,581.0 | 188.0 | 8.41× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,080.7 | 6,785.1 | 8.41× faster |
| Output reuse: any | 8 × 3, float64 | 2,450.0 | 290.0 | 8.45× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,050.1 | 715.0 | 8.46× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,740.0 | 440.0 | 8.50× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,265.1 | 1,090.0 | 8.50× faster |
| linspace | 1,024 elements | 6,724.1 | 788.7 | 8.53× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,040.8 | 6,770.1 | 8.57× faster |
| linspace: dtype=int64 | 8 samples | 7,305.1 | 840.0 | 8.70× faster |
| Arguments: unique options | 512 elements | 34,720.5 | 3,990.1 | 8.70× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 1,640.6 | 186.3 | 8.81× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,510.1 | 735.0 | 8.86× faster |
| isposinf | 3 elements | 1,991.5 | 224.0 | 8.89× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,115.8 | 6,630.0 | 9.07× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,285.8 | 6,540.0 | 9.22× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,500.0 | 270.0 | 9.26× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,415.1 | 680.0 | 9.43× faster |
| mean | 1,024 elements | 3,677.0 | 383.5 | 9.59× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,901.0 | 2,900.0 | 9.62× faster |
| unique: return index | 8 elements | 6,200.1 | 640.0 | 9.69× faster |
| tile | 1,024 elements | 5,190.6 | 535.5 | 9.69× faster |
| any | 3 elements | 3,661.5 | 377.5 | 9.70× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,060.5 | 3,560.0 | 9.85× faster |
| clip | 3 elements | 2,485.7 | 252.0 | 9.86× faster |
| squared distance | 3 elements | 1,127.4 | 113.9 | 9.90× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,490.1 | 250.0 | 9.96× faster |
| 3D vector squared distance | pre-existing rows | 1,156.5 | 114.9 | 10.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,100.0 | 1,400.0 | 10.07× faster |
| amin | 3 elements | 1,656.3 | 163.9 | 10.11× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,825.2 | 1,170.0 | 10.11× faster |
| amax | 3 elements | 1,663.6 | 164.4 | 10.12× faster |
| 2D vector squared distance | pre-existing rows | 1,156.6 | 114.0 | 10.15× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,865.8 | 5,800.1 | 10.15× faster |
| Array protocol: repr | 1,024 int64 elements | 45,837.6 | 4,449.4 | 10.30× faster |
| cumprod | 3 elements | 1,941.4 | 187.6 | 10.35× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,195.8 | 5,710.1 | 10.37× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,510.1 | 240.0 | 10.46× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,550.0 | 2,900.0 | 10.53× faster |
| Output reuse: all | 512 × 3, float64 | 8,645.1 | 820.0 | 10.54× faster |
| linspace: dtype=float64 | 8 samples | 6,455.1 | 610.0 | 10.58× faster |
| linspace: dtype=bool | 8 samples | 6,830.1 | 645.0 | 10.59× faster |
| determinant | 3 × 3 | 3,270.8 | 306.7 | 10.66× faster |
| sum | 3 elements | 1,762.5 | 164.8 | 10.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,000.0 | 1,300.0 | 10.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,000.0 | 1,300.0 | 10.77× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,800.0 | 260.0 | 10.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,835.9 | 5,785.0 | 10.86× faster |
| linalg.det | 3 × 3 | 3,337.0 | 306.0 | 10.91× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,730.0 | 340.0 | 10.97× faster |
| linspace: retstep=True | 8 samples | 5,825.1 | 530.0 | 10.99× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,850.1 | 350.0 | 11.00× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,175.8 | 5,710.1 | 11.06× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 60,255.8 | 5,415.0 | 11.13× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,895.8 | 5,730.1 | 11.15× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,750.9 | 5,765.1 | 11.23× faster |
| linspace: endpoint=False | 8 samples | 5,200.0 | 450.0 | 11.56× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,205.0 | 190.0 | 11.61× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,150.0 | 270.0 | 11.67× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 26,810.4 | 2,220.1 | 12.08× faster |
| linalg.norm | 3 elements | 1,518.5 | 124.1 | 12.24× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 27,265.4 | 2,210.0 | 12.34× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,790.1 | 385.0 | 12.44× faster |
| any | 1,024 elements | 3,294.0 | 263.5 | 12.50× faster |
| allclose | 1,024 elements | 25,079.3 | 1,992.0 | 12.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,400.5 | 1,300.0 | 12.62× faster |
| 2D vector length (norm) | pre-existing rows | 1,517.8 | 120.3 | 12.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 28,330.4 | 2,240.0 | 12.65× faster |
| 3D vector length (norm) | pre-existing rows | 1,523.6 | 119.9 | 12.71× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,845.1 | 380.0 | 12.75× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,301.0 | 2,200.0 | 12.86× faster |
| Output reuse: any | 512 × 3, float64 | 8,115.1 | 630.1 | 12.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,250.5 | 1,100.0 | 12.96× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,800.5 | 2,300.0 | 12.96× faster |
| distance | 3 elements | 2,176.6 | 166.3 | 13.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,900.5 | 1,200.0 | 13.25× faster |
| 2D vector distance | pre-existing rows | 2,193.0 | 164.9 | 13.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,450.5 | 1,300.0 | 13.42× faster |
| 3D vector distance | pre-existing rows | 2,241.4 | 166.4 | 13.47× faster |
| all | 3 elements | 2,272.8 | 168.7 | 13.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,000.5 | 1,100.0 | 13.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,800.0 | 1,100.0 | 14.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,400.0 | 1,200.0 | 14.50× faster |
| unravel index | 1,024 elements | 15,030.7 | 1,036.0 | 14.51× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,215.1 | 280.0 | 15.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 22,185.3 | 1,460.0 | 15.20× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,520.0 | 230.0 | 15.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,400.0 | 1,000.0 | 15.40× faster |
| normalize | 3 elements | 2,371.3 | 151.8 | 15.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,250.5 | 400.0 | 15.63× faster |
| Output reuse: mean | 8 × 3, float64 | 5,210.0 | 330.0 | 15.79× faster |
| 3D vector normalization | pre-existing rows | 2,483.0 | 155.3 | 15.99× faster |
| 2D vector normalization | pre-existing rows | 2,489.5 | 153.6 | 16.21× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 350,539.7 | 21,605.3 | 16.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 400.0 | 16.25× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,950.0 | 240.0 | 16.46× faster |
| argwhere | 3 elements | 3,033.1 | 183.4 | 16.54× faster |
| roll | 1,024 elements | 10,221.1 | 611.5 | 16.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,950.5 | 800.0 | 17.44× faster |
| tile | 3 elements | 4,510.1 | 257.5 | 17.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,300.0 | 800.0 | 17.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,400.0 | 800.0 | 18.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,500.0 | 800.0 | 18.12× faster |
| nanmin | 3 elements, finite/NaN | 3,291.5 | 181.0 | 18.19× faster |
| Output reuse: std | 8 × 3, float64 | 11,885.1 | 650.0 | 18.28× faster |
| nanmax | 3 elements, finite/NaN | 3,328.5 | 180.0 | 18.49× faster |
| random.randint | 3 elements | 6,555.1 | 352.5 | 18.60× faster |
| Output reuse: var | 8 × 3, float64 | 11,415.2 | 610.0 | 18.71× faster |
| nansum | 3 elements, finite/NaN | 6,892.6 | 366.5 | 18.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,050.5 | 800.0 | 18.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,100.0 | 800.0 | 18.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,150.5 | 800.0 | 18.94× faster |
| linspace | 3 elements | 5,895.2 | 311.0 | 18.96× faster |
| roll | 3 elements | 9,410.6 | 491.5 | 19.15× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,285.1 | 320.0 | 19.64× faster |
| Array protocol: contains | 3 int64 elements | 2,266.6 | 115.4 | 19.64× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,975.2 | 600.0 | 19.96× faster |
| Arguments: unique equal nan | 8 elements | 10,895.1 | 520.0 | 20.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,900.0 | 700.0 | 21.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 600.0 | 21.50× faster |
| unique: axis=0, return counts | 512 × 2 | 242,053.3 | 11,155.2 | 21.70× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,140.2 | 920.0 | 21.89× faster |
| unique: return counts | 8 elements | 11,870.2 | 530.0 | 22.40× faster |
| unique: axis=0, return index | 512 × 2 | 253,048.4 | 11,110.2 | 22.78× faster |
| Arguments: var correction | 8 × 3, float64 | 11,475.2 | 500.0 | 22.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,801.0 | 550.0 | 23.27× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 276,943.7 | 11,775.2 | 23.52× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,235.1 | 520.0 | 23.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,650.5 | 600.0 | 24.42× faster |
| Arguments: std correction | 8 × 3, float64 | 12,380.1 | 495.0 | 25.01× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,650.1 | 465.0 | 25.05× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,060.2 | 480.0 | 25.13× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,200.0 | 600.0 | 25.33× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,500.0 | 600.0 | 25.83× faster |
| unique | 3 elements | 8,801.0 | 332.8 | 26.45× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,500.5 | 600.0 | 27.50× faster |
| Arguments: unique options | 8 elements | 22,090.3 | 780.0 | 28.32× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,500.5 | 600.0 | 29.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 23,130.3 | 790.0 | 29.28× faster |
| isclose | 3 elements | 19,007.8 | 589.0 | 32.27× faster |
| std | 3 elements | 12,396.7 | 352.5 | 35.17× faster |
| allclose | 3 elements | 19,751.8 | 365.5 | 54.04× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 56,745.8 | 990.0 | 57.32× faster |
| unique: axis=0, return index | 8 × 2 | 46,485.7 | 670.0 | 69.38× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 66,195.8 | 870.0 | 76.09× faster |
| unique: axis=0, return counts | 8 × 2 | 53,345.7 | 680.0 | 78.45× faster |
| cross | 3 elements | 21,880.8 | 159.4 | 137.27× faster |
| 3D vector cross product | pre-existing rows | 22,197.3 | 157.1 | 141.29× faster |
| Array protocol: repr | 3 int64 elements | 31,605.4 | 182.7 | 172.99× faster |
| coplanar | 4 points | 29,081.9 | 74.0 | 393.00× faster |
| coplanar | 1,024 points | 1,313,992.5 | 1,550.5 | 847.46× faster |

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

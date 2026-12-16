# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 17:11 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1904/1997**
Median nvarray vs NumPy: **2.61× faster** · Average nvarray vs NumPy: **4.72× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ceil **NumPy wins** | 1,024 elements | 649.2 | 1,944.4 | 3.00× slower |
| floor **NumPy wins** | 1,024 elements | 656.6 | 1,663.8 | 2.53× slower |
| rint **NumPy wins** | 1,024 elements | 684.0 | 1,701.5 | 2.49× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 1,030.0 | 2,555.1 | 2.48× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,380.0 | 3,310.0 | 2.40× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 1,040.0 | 2,430.0 | 2.34× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 1,040.0 | 2,430.0 | 2.34× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,510.0 | 3,455.1 | 2.29× slower |
| trunc **NumPy wins** | 1,024 elements | 787.5 | 1,753.5 | 2.23× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 1,020.0 | 2,220.0 | 2.18× slower |
| fmin.different **NumPy wins** | 1,024 elements | 741.5 | 1,596.5 | 2.15× slower |
| fmin **NumPy wins** | 1,024 elements | 836.5 | 1,800.0 | 2.15× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,720.0 | 3,410.1 | 1.98× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,730.0 | 3,410.0 | 1.97× slower |
| maximum **NumPy wins** | 1,024 elements | 770.0 | 1,421.7 | 1.85× slower |
| minimum **NumPy wins** | 1,024 elements | 772.8 | 1,388.2 | 1.80× slower |
| fmax **NumPy wins** | 1,024 elements | 879.0 | 1,569.5 | 1.79× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,680.0 | 2,740.0 | 1.63× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,905.2 | 20,405.3 | 1.58× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 830.0 | 1,310.1 | 1.58× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,780.0 | 2,805.0 | 1.58× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 512 × 3, float64 | 4,680.1 | 7,355.1 | 1.57× slower |
| isnan **NumPy wins** | 1,024 elements | 603.5 | 887.0 | 1.47× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,960.0 | 2,850.1 | 1.45× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 3,155.5 | 4,547.5 | 1.44× slower |
| integer minimum **NumPy wins** | 1,024 elements, int64 | 760.1 | 1,031.3 | 1.36× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,600.0 | 23,600.0 | 1.27× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 14,560.2 | 18,330.2 | 1.26× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 724.8 | 907.6 | 1.25× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,276.4 | 4,091.9 | 1.25× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,880.1 | 16,070.3 | 1.25× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 729.6 | 908.0 | 1.24× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,410.2 | 20,190.3 | 1.23× slower |
| right shift **NumPy wins** | 1,024 elements | 900.6 | 1,103.8 | 1.23× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 729.7 | 893.6 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,600.0 | 19,100.0 | 1.22× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,800.0 | 20,500.0 | 1.22× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 727.1 | 884.7 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,950.5 | 18,900.0 | 1.18× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 22,800.0 | 27,001.0 | 1.18× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,200.0 | 2,600.0 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,650.5 | 23,000.5 | 1.17× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 22,400.0 | 26,200.0 | 1.17× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 770.5 | 899.7 | 1.17× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 866.2 | 1,004.9 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,500.5 | 22,601.0 | 1.16× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 773.7 | 896.7 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,100.0 | 17,401.0 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,700.5 | 22,701.0 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,200.0 | 19,800.0 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,400.0 | 18,701.0 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,900.0 | 20,300.0 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,100.0 | 20,500.5 | 1.13× slower |
| Array method: tolist **NumPy wins** | 3 elements | 217.0 | 244.6 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 23,601.0 | 26,600.0 | 1.13× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 795.0 | 893.5 | 1.12× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,570.1 | 5,100.1 | 1.12× slower |
| isfinite **NumPy wins** | 1,024 elements | 679.0 | 755.5 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,401.0 | 25,801.0 | 1.10× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 839.2 | 919.1 | 1.10× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,084.1 | 1,182.7 | 1.09× slower |
| vecdot **NumPy wins** | 1,024 elements | 853.0 | 928.0 | 1.09× slower |
| bincount **NumPy wins** | 1,024 elements | 1,315.0 | 1,421.0 | 1.08× slower |
| divide **NumPy wins** | 1,024 elements | 943.4 | 1,015.0 | 1.08× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,860.0 | 2,000.1 | 1.08× slower |
| true divide **NumPy wins** | 1,024 elements | 1,204.4 | 1,293.7 | 1.07× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 2,000.0 | 1.05× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 23,101.0 | 24,300.0 | 1.05× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,400.0 | 18,300.0 | 1.05× slower |
| argmax **NumPy wins** | 1,024 elements | 1,657.0 | 1,741.0 | 1.05× slower |
| argmin **NumPy wins** | 1,024 elements | 1,709.5 | 1,793.5 | 1.05× slower |
| logical and **NumPy wins** | 1,024 elements | 1,617.6 | 1,694.1 | 1.05× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 900.1 | 940.0 | 1.04× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,954.1 | 7,196.1 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 120.5 | 124.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.5 | 124.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 120.5 | 124.5 | 1.03× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 910.0 | 940.0 | 1.03× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 144,079.4 | 148,347.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 120.5 | 124.0 | 1.03× slower |
| Array method: transpose **NumPy wins** | 1,024 elements | 328.0 | 336.5 | 1.03× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,599.7 | 1,638.6 | 1.02× slower |
| Array method: max **NumPy wins** | 1,024 elements | 865.5 | 881.0 | 1.02× slower |
| Array method: tobytes **NumPy wins** | 3 elements | 167.6 | 170.0 | 1.01× slower |
| Array method: min **NumPy wins** | 1,024 elements | 874.7 | 886.5 | 1.01× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 54,850.0 | 55,501.0 | 1.01× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,950.5 | 5,000.0 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 23,600.0 | 23,701.0 | 1.00× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 55,401.0 | 55,501.0 | 1.00× slower |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 190.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 200.0 | 200.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 80.7 | 80.6 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 81.3 | 80.8 | 1.01× faster |
| integer equal | 1,024 elements, int64 | 664.9 | 660.7 | 1.01× faster |
| left shift | 1,024 elements | 744.4 | 733.4 | 1.01× faster |
| Array method: tolist | 1,024 elements | 28,885.4 | 28,418.9 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 5,200.5 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,950.0 | 4,850.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 36,900.0 | 36,150.5 | 1.02× faster |
| Arguments: asarray copy | 512 × 3, float64 | 205.0 | 200.0 | 1.03× faster |
| log10 | 1,024 elements | 8,576.1 | 8,366.1 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,500.0 | 18,800.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 18,401.0 | 1.04× faster |
| integer not equal | 1,024 elements, int64 | 693.0 | 666.8 | 1.04× faster |
| isinf | 1,024 elements | 720.0 | 689.0 | 1.04× faster |
| Array method: transpose | 3 elements | 328.5 | 314.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 2,000.5 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 21,000.0 | 20,000.5 | 1.05× faster |
| arcsinh | 1,024 elements | 18,178.2 | 17,294.7 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,200.5 | 15,300.0 | 1.06× faster |
| power | 3 elements | 441.6 | 416.5 | 1.06× faster |
| power | 1,024 elements | 14,417.2 | 13,588.2 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,800.0 | 20,501.0 | 1.06× faster |
| arctan | 1,024 elements | 6,361.6 | 5,977.6 | 1.06× faster |
| log1p | 1,024 elements | 6,766.6 | 6,351.6 | 1.07× faster |
| pow | 1,024 elements | 14,537.2 | 13,628.2 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,700.0 | 18,400.0 | 1.07× faster |
| sinh | 1,024 elements | 11,679.2 | 10,903.6 | 1.07× faster |
| integer operator.equal | 1,024 elements, int64 | 708.9 | 660.9 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,600.0 | 19,200.0 | 1.07× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 38,900.0 | 36,201.0 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,200.0 | 16,000.0 | 1.07× faster |
| arcsin | 1,024 elements | 6,419.6 | 5,966.6 | 1.08× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 1,020.0 | 1.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 20,600.5 | 19,100.0 | 1.08× faster |
| Arguments: astype copy | 8 × 3, float64 | 205.0 | 190.0 | 1.08× faster |
| remainder | 3 elements | 436.0 | 403.8 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 21,000.0 | 19,401.0 | 1.08× faster |
| operator.left shift | 1,024 elements | 784.2 | 721.8 | 1.09× faster |
| logical not | 1,024 elements | 1,126.9 | 1,036.7 | 1.09× faster |
| pow | 3 elements | 448.9 | 412.6 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 413.4 | 379.6 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 15,700.0 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,750.5 | 15,350.5 | 1.09× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 575.0 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,650.5 | 5,150.5 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| equal | 1,024 elements | 600.5 | 545.6 | 1.10× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 31,690.5 | 28,720.4 | 1.10× faster |
| divmod | 1,024 elements | 9,468.3 | 8,553.3 | 1.11× faster |
| mod | 3 elements | 423.3 | 382.3 | 1.11× faster |
| random.uniform | 1,024 elements | 8,467.1 | 7,641.1 | 1.11× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,740.0 | 1,570.0 | 1.11× faster |
| less equal | 1,024 elements | 605.3 | 545.6 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,500.0 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,500.0 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| arctan2 | 1,024 elements | 15,711.2 | 14,127.2 | 1.11× faster |
| integer operator.not equal | 1,024 elements, int64 | 741.8 | 666.5 | 1.11× faster |
| less | 1,024 elements | 608.1 | 546.0 | 1.11× faster |
| expm1 | 1,024 elements | 5,504.6 | 4,939.6 | 1.11× faster |
| sin | 1,024 elements | 6,938.6 | 6,213.9 | 1.12× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,900.0 | 18,700.0 | 1.12× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,900.5 | 14,201.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 112,085.5 | 100,070.3 | 1.12× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,330.2 | 11,885.1 | 1.12× faster |
| log | 1,024 elements | 5,361.1 | 4,779.1 | 1.12× faster |
| arccos | 1,024 elements | 6,668.8 | 5,936.3 | 1.12× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 22,050.5 | 19,600.0 | 1.13× faster |
| not equal | 1,024 elements | 623.8 | 554.3 | 1.13× faster |
| sin out | 512 elements | 3,410.1 | 3,025.0 | 1.13× faster |
| exp | 1,024 elements | 5,622.6 | 4,986.6 | 1.13× faster |
| tan | 1,024 elements | 8,393.6 | 7,441.5 | 1.13× faster |
| Arguments: astype copy | 512 × 3, float64 | 220.0 | 195.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 359.5 | 318.0 | 1.13× faster |
| greater | 1,024 elements | 615.8 | 544.0 | 1.13× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,700.0 | 1,500.0 | 1.13× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,022.7 | 16,754.2 | 1.14× faster |
| Output reuse: sinh | 512 × 3, float64 | 19,155.2 | 16,850.2 | 1.14× faster |
| Array method: tobytes | 1,024 elements | 296.2 | 260.4 | 1.14× faster |
| greater equal | 1,024 elements | 622.4 | 545.9 | 1.14× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 14,100.0 | 1.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 13,650.5 | 11,900.5 | 1.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 18,100.0 | 15,700.0 | 1.15× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 12,000.0 | 1.16× faster |
| round | 1,024 elements | 2,212.1 | 1,905.6 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 14,600.5 | 12,500.5 | 1.17× faster |
| Output reuse: sign | 512 × 3, float64 | 2,010.0 | 1,720.0 | 1.17× faster |
| Output reuse: power | 512 × 3, float64 | 24,310.3 | 20,790.3 | 1.17× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,795.1 | 8,370.1 | 1.17× faster |
| round.decimals | 1,024 elements | 4,642.6 | 3,966.0 | 1.17× faster |
| mod | 1,024 elements | 7,624.5 | 6,511.6 | 1.17× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 850.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,800.0 | 1.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,800.0 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| sqrt out | 512 elements | 870.0 | 735.0 | 1.18× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,660.1 | 2,240.0 | 1.19× faster |
| interp | 1,024 elements | 6,287.1 | 5,291.6 | 1.19× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,150.0 | 20,300.0 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 4,700.0 | 1.19× faster |
| unique | 1,024 elements | 12,345.2 | 10,357.6 | 1.19× faster |
| around | 1,024 elements | 2,000.0 | 1,677.0 | 1.19× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 3,100.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 92,236.7 | 76,818.5 | 1.20× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 23,565.3 | 19,555.3 | 1.21× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,220.0 | 1,840.0 | 1.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,380.1 | 7,765.2 | 1.21× faster |
| Output reuse: arccos | 512 × 3, float64 | 10,630.2 | 8,755.1 | 1.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 4,600.0 | 1.22× faster |
| floor divide | 1,024 elements | 8,580.1 | 7,040.8 | 1.22× faster |
| Array method: reshape | 1,024 elements | 268.0 | 219.7 | 1.22× faster |
| sign | 1,024 elements | 1,573.8 | 1,289.1 | 1.22× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,310.1 | 8,440.1 | 1.22× faster |
| Output reuse: sin | 512 × 3, float64 | 10,410.2 | 8,520.1 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,989.8 | 16,337.7 | 1.22× faster |
| log2 | 1,024 elements | 5,653.6 | 4,609.1 | 1.23× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 142,868.9 | 116,403.5 | 1.23× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 260.5 | 212.0 | 1.23× faster |
| remainder | 1,024 elements | 8,622.6 | 7,011.6 | 1.23× faster |
| trunc | 3 elements | 449.5 | 365.0 | 1.23× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 470.0 | 1.23× faster |
| Output reuse: tan | 512 × 3, float64 | 12,740.2 | 10,260.2 | 1.24× faster |
| Output reuse: log | 512 × 3, float64 | 8,310.1 | 6,660.0 | 1.25× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,020.0 | 810.0 | 1.26× faster |
| Output reuse: clip | 512 × 3, float64 | 3,225.0 | 2,560.1 | 1.26× faster |
| square | 3 elements | 420.0 | 332.0 | 1.27× faster |
| Output reuse: arctan | 8 × 3, float64 | 640.0 | 505.0 | 1.27× faster |
| Output reuse: degrees | 8 × 3, float64 | 520.0 | 410.0 | 1.27× faster |
| floor divide | 3 elements | 429.3 | 337.8 | 1.27× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,210.1 | 4,880.1 | 1.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 700.0 | 550.0 | 1.27× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,450.1 | 3,490.1 | 1.28× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: log2 | 512 × 3, float64 | 8,785.1 | 6,800.1 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 4,400.0 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| Output reuse: sinh | 8 × 3, float64 | 780.0 | 600.0 | 1.30× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 980.0 | 750.0 | 1.31× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,300.0 | 1.31× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,095.0 | 830.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 4,750.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,200.0 | 1.33× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 300.0 | 1.33× faster |
| Output reuse: signbit | 512 × 3, float64 | 800.0 | 600.0 | 1.33× faster |
| Array method: ravel | 1,024 elements | 188.2 | 140.7 | 1.34× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,500.1 | 1,120.1 | 1.34× faster |
| Output reuse: log1p | 8 × 3, float64 | 660.0 | 490.1 | 1.35× faster |
| Output reuse: expm1 | 8 × 3, float64 | 620.0 | 460.0 | 1.35× faster |
| Array method: ravel | 3 elements | 188.6 | 139.6 | 1.35× faster |
| Output reuse: square | 8 × 3, float64 | 500.0 | 370.0 | 1.35× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,360.0 | 1,000.0 | 1.36× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,290.2 | 9,770.2 | 1.36× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,320.2 | 9,790.1 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 4,400.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,700.0 | 1.37× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 404.3 | 294.7 | 1.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 4,300.0 | 1.37× faster |
| integer maximum | 1,024 elements, int64 | 789.6 | 575.0 | 1.37× faster |
| Arguments: fromiter count | 512 Python integers | 10,615.1 | 7,720.1 | 1.37× faster |
| around.decimals | 1,024 elements | 6,283.6 | 4,566.6 | 1.38× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,500.1 | 1,090.0 | 1.38× faster |
| Output reuse: log | 8 × 3, float64 | 620.0 | 450.0 | 1.38× faster |
| add | 1,024 elements | 727.2 | 527.8 | 1.38× faster |
| multiply | 1,024 elements | 813.0 | 588.4 | 1.38× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 440.0 | 1.39× faster |
| nvarray | 3 elements | 203.5 | 146.4 | 1.39× faster |
| signbit | 1,024 elements | 616.0 | 442.5 | 1.39× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,100.0 | 1,500.0 | 1.40× faster |
| Output reuse: log2 | 8 × 3, float64 | 630.0 | 450.0 | 1.40× faster |
| empty | 1,024 elements | 277.2 | 197.9 | 1.40× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 784.5 | 559.1 | 1.40× faster |
| integer remainder | 3 elements, int64 | 477.8 | 339.7 | 1.41× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,070.1 | 760.0 | 1.41× faster |
| integer abs | 1,024 elements, int64 | 684.2 | 485.2 | 1.41× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 793.0 | 561.5 | 1.41× faster |
| Output reuse: exp | 8 × 3, float64 | 650.0 | 460.0 | 1.41× faster |
| Array method: reshape | 3 elements | 264.2 | 186.9 | 1.41× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| Output reuse: trunc | 8 × 3, float64 | 525.0 | 370.0 | 1.42× faster |
| Output reuse: less | 512 × 3, float64 | 1,080.0 | 760.0 | 1.42× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,825.2 | 8,315.1 | 1.42× faster |
| concatenate | 3 elements | 673.5 | 473.5 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: greater | 512 × 3, float64 | 1,100.0 | 770.0 | 1.43× faster |
| Arguments: take clip | 512 × 3, float64 | 2,865.1 | 2,005.1 | 1.43× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,690.0 | 1,880.0 | 1.43× faster |
| true divide | 3 elements | 402.1 | 279.9 | 1.44× faster |
| fromiter | 1,024 elements | 21,091.8 | 14,679.2 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,250.0 | 1.44× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,600.1 | 1,110.0 | 1.44× faster |
| Output reuse: arcsin | 8 × 3, float64 | 680.0 | 470.0 | 1.45× faster |
| Output reuse: equal | 512 × 3, float64 | 1,105.0 | 760.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,100.0 | 1.45× faster |
| zeros | 3 elements | 205.2 | 140.8 | 1.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 4,800.0 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,400.0 | 15,351.0 | 1.46× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,110.0 | 760.0 | 1.46× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,110.0 | 760.0 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| squeeze | 1 × 3 | 353.5 | 241.5 | 1.46× faster |
| cos | 1,024 elements | 9,562.6 | 6,529.3 | 1.46× faster |
| integer absolute | 1,024 elements, int64 | 686.6 | 468.7 | 1.46× faster |
| empty | 3 elements | 236.2 | 160.7 | 1.47× faster |
| float64 | scalar 1,024 | 195.5 | 132.5 | 1.48× faster |
| Output reuse: square | 512 × 3, float64 | 1,005.1 | 680.0 | 1.48× faster |
| Output reuse: log1p | 512 × 3, float64 | 14,815.2 | 10,010.2 | 1.48× faster |
| Array method: prod | 1,024 elements | 1,987.0 | 1,342.5 | 1.48× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,660.0 | 1,120.1 | 1.48× faster |
| flip | 1,024 elements | 560.5 | 378.0 | 1.48× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,560.0 | 1,050.0 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 3,150.0 | 1.49× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.5 | 1,200.0 | 1.50× faster |
| float64 | scalar 3 | 200.5 | 133.5 | 1.50× faster |
| iterable | 1,024 elements | 180.5 | 120.0 | 1.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,070.0 | 710.0 | 1.51× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 4,500.0 | 1.51× faster |
| square | 1,024 elements | 751.5 | 496.5 | 1.51× faster |
| flip | 3 elements | 559.0 | 369.0 | 1.51× faster |
| iterable | 3 elements | 180.0 | 118.0 | 1.53× faster |
| zeros | 1,024 elements | 338.4 | 221.4 | 1.53× faster |
| array | 3 elements | 360.6 | 235.3 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,900.0 | 4,500.0 | 1.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,800.0 | 1.54× faster |
| random.seed | seed value | 1,710.0 | 1,110.5 | 1.54× faster |
| subtract | 1,024 elements | 869.3 | 563.7 | 1.54× faster |
| Array method: flatten | 3 elements | 350.1 | 226.7 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 1,000.0 | 1.55× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 650.0 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| where(condition): 1d | 8 elements | 405.0 | 260.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,450.5 | 6,700.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,500.0 | 1.56× faster |
| concatenate | 1,024 elements | 1,175.5 | 753.0 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| multiply | 3 elements | 406.8 | 259.1 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,600.0 | 6,100.0 | 1.57× faster |
| Array method: astype | 1,024 elements | 891.8 | 564.8 | 1.58× faster |
| nvarray | 1,024 elements | 308.8 | 195.4 | 1.58× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,100.0 | 2,590.1 | 1.58× faster |
| atleast 1d | 3 elements | 346.5 | 218.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 4,400.0 | 1.59× faster |
| hypot | 1,024 elements | 9,715.6 | 6,091.2 | 1.60× faster |
| atleast 1d | 1,024 elements | 355.0 | 222.5 | 1.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,950.0 | 3,100.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 4,300.0 | 1.60× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 61,690.9 | 38,405.5 | 1.61× faster |
| integer operator.multiply | 1,024 elements, int64 | 894.1 | 556.4 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,350.0 | 2,700.0 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,550.0 | 2,200.0 | 1.61× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,200.0 | 2,600.0 | 1.62× faster |
| divide | 3 elements | 389.4 | 240.5 | 1.62× faster |
| Array method: copy | 3 elements | 281.6 | 173.4 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| degrees | 3 elements | 390.3 | 239.3 | 1.63× faster |
| 3D vector component-wise multiplication | pre-existing rows | 449.1 | 275.0 | 1.63× faster |
| Output reuse: remainder | 8 × 3, float64 | 965.1 | 590.1 | 1.64× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 62,900.9 | 38,340.5 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| integer multiply | 1,024 elements, int64 | 868.3 | 526.3 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,600.0 | 1.65× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 685.0 | 410.0 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 1,790.0 | 1,070.0 | 1.67× faster |
| radians | 3 elements | 395.8 | 236.5 | 1.67× faster |
| deg2rad | 3 elements | 403.9 | 241.3 | 1.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 4,300.0 | 1.67× faster |
| Output reuse: logical not | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 800.0 | 1.69× faster |
| subtract | 3 elements | 413.1 | 244.7 | 1.69× faster |
| take | 1,024 elements | 2,288.0 | 1,353.0 | 1.69× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,150.0 | 680.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,150.0 | 6,000.5 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,400.0 | 2,600.0 | 1.69× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,445.4 | 18,580.2 | 1.69× faster |
| Output reuse: invert | 512 × 3, int64 | 830.0 | 490.0 | 1.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.5 | 2,300.0 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 560.0 | 330.1 | 1.70× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,785.2 | 6,940.1 | 1.70× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,480.0 | 1,460.0 | 1.70× faster |
| logical or | 1,024 elements | 1,627.5 | 957.9 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.5 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 970.0 | 570.0 | 1.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,260.0 | 740.0 | 1.70× faster |
| rad2deg | 3 elements | 409.0 | 240.2 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,400.0 | 6,100.0 | 1.70× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,330.1 | 780.0 | 1.71× faster |
| Arguments: transpose axes | 8 × 3, float64 | 640.0 | 375.1 | 1.71× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,865.1 | 2,260.0 | 1.71× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| frombuffer.writable | 3 elements | 297.5 | 173.5 | 1.71× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,220.0 | 710.0 | 1.72× faster |
| add | 3 elements | 403.0 | 234.5 | 1.72× faster |
| Output reuse: power | 8 × 3, float64 | 1,170.0 | 680.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,000.5 | 2,900.0 | 1.72× faster |
| Output reuse: exp | 512 × 3, float64 | 12,605.1 | 7,310.1 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,500.0 | 2,600.0 | 1.73× faster |
| where(condition): 2d | 8 × 2 | 710.1 | 410.0 | 1.73× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| ptp | 1,024 elements | 3,032.5 | 1,747.5 | 1.74× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,615.9 | 39,370.5 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,255.0 | 720.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,701.0 | 13,000.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: fromiter count | 8 Python integers | 910.0 | 520.0 | 1.75× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,430.0 | 1,960.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.5 | 400.0 | 1.75× faster |
| frombuffer.writable | 1,024 elements | 304.0 | 173.5 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,500.0 | 3,700.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,200.0 | 14,900.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 2,600.0 | 1.77× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,230.0 | 2,390.1 | 1.77× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,494.7 | 3,104.1 | 1.77× faster |
| copysign | 3 elements | 452.0 | 254.5 | 1.78× faster |
| bitwise or | 1,024 elements | 765.2 | 430.7 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| dot | 1,024 elements | 733.2 | 411.8 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 444.5 | 249.6 | 1.78× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,810.1 | 1,575.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,800.0 | 1.79× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,930.9 | 38,550.5 | 1.79× faster |
| sin out | 8 elements | 465.1 | 260.0 | 1.79× faster |
| integer negative | 1,024 elements, int64 | 605.9 | 338.2 | 1.79× faster |
| Output reuse: radians | 8 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.5 | 2,900.0 | 1.79× faster |
| Arguments: bincount weights | 8 elements | 610.0 | 340.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,401.0 | 13,600.0 | 1.79× faster |
| bitwise and | 1,024 elements | 755.5 | 421.0 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,450.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,850.5 | 14,350.5 | 1.80× faster |
| logical xor | 3 elements | 400.5 | 222.2 | 1.80× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 595.0 | 330.0 | 1.80× faster |
| Output reuse: sin | 8 × 3, float64 | 650.0 | 360.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,700.0 | 14,200.0 | 1.81× faster |
| integer operator.subtract | 1,024 elements, int64 | 750.6 | 414.3 | 1.81× faster |
| linalg.norm | 1,024 elements | 1,626.4 | 897.5 | 1.81× faster |
| log2 | 3 elements | 449.0 | 247.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| sqrt out | 8 elements | 420.0 | 230.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,851.0 | 14,701.0 | 1.83× faster |
| 2D vector subtraction | pre-existing rows | 444.3 | 242.7 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.5 | 900.0 | 1.83× faster |
| var | 1,024 elements | 13,259.7 | 7,230.1 | 1.83× faster |
| isscalar | 1,024 elements | 806.5 | 439.0 | 1.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 2,500.0 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 451.2 | 245.2 | 1.84× faster |
| Output reuse: hypot | 512 × 3, float64 | 13,775.2 | 7,450.1 | 1.85× faster |
| fabs | 3 elements | 425.0 | 229.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,900.5 | 13,400.0 | 1.86× faster |
| isscalar | 3 elements | 821.0 | 441.0 | 1.86× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,620.1 | 2,480.1 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,850.0 | 2,600.0 | 1.87× faster |
| empty like | 3 elements | 385.5 | 206.5 | 1.87× faster |
| bincount | 3 elements | 444.5 | 238.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,900.0 | 5,300.0 | 1.87× faster |
| logical or | 3 elements | 406.7 | 217.4 | 1.87× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,530.1 | 2,420.1 | 1.87× faster |
| 3D vector addition | pre-existing rows | 451.4 | 240.9 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 2,122.0 | 1,131.3 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,500.0 | 1.88× faster |
| where(condition): 2d | 512 × 2 | 5,700.1 | 3,030.0 | 1.88× faster |
| integer power | 1,024 elements, int64 | 2,233.8 | 1,186.4 | 1.88× faster |
| Output reuse: rint | 8 × 3, float64 | 490.0 | 260.0 | 1.88× faster |
| sinh | 3 elements | 449.5 | 238.5 | 1.88× faster |
| Array protocol: unpickle | 3 int64 elements | 4,854.3 | 2,575.4 | 1.88× faster |
| matmul | 1,024 elements | 924.6 | 490.0 | 1.89× faster |
| integer subtract | 1,024 elements, int64 | 787.3 | 416.9 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| integer operator.power | 1,024 elements, int64 | 2,141.8 | 1,128.6 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,950.0 | 1.90× faster |
| integer floor divide | 3 elements, int64 | 435.1 | 229.1 | 1.90× faster |
| Output reuse: abs | 512 × 3, float64 | 990.0 | 520.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,400.0 | 2,300.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,400.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,600.0 | 5,000.0 | 1.92× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 30,740.4 | 16,005.2 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 730.0 | 380.0 | 1.92× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 30,730.4 | 15,990.2 | 1.92× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,250.0 | 650.0 | 1.92× faster |
| 2D vector addition | pre-existing rows | 450.0 | 233.7 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,750.5 | 10,250.5 | 1.93× faster |
| rint | 3 elements | 383.5 | 199.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,600.5 | 11,700.0 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 580.0 | 300.0 | 1.93× faster |
| exp | 3 elements | 471.0 | 243.5 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 800.0 | 1.94× faster |
| fmin | 3 elements | 520.0 | 268.0 | 1.94× faster |
| var | 3 elements | 11,477.2 | 5,913.6 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,750.5 | 900.0 | 1.95× faster |
| arctan2 | 3 elements | 438.0 | 225.0 | 1.95× faster |
| arctan | 3 elements | 422.5 | 217.0 | 1.95× faster |
| arcsinh | 3 elements | 484.0 | 248.5 | 1.95× faster |
| repeat | 1,024 elements | 3,000.5 | 1,540.5 | 1.95× faster |
| 3D vector component-wise division | pre-existing rows | 429.8 | 220.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,700.5 | 11,100.0 | 1.95× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,210.1 | 1,130.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,300.0 | 1.96× faster |
| fmax | 3 elements | 504.5 | 257.5 | 1.96× faster |
| integer add | 1,024 elements, int64 | 855.0 | 436.1 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.0 | 5,250.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 2,700.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,800.0 | 12,100.5 | 1.97× faster |
| integer divide | 1,024 elements, int64 | 2,489.8 | 1,264.5 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 22,650.5 | 11,500.0 | 1.97× faster |
| Arguments: take clip | 8 × 3, float64 | 1,320.1 | 670.0 | 1.97× faster |
| Output reuse: arccos | 8 × 3, float64 | 690.0 | 350.0 | 1.97× faster |
| frombuffer | 1,024 elements | 347.0 | 176.0 | 1.97× faster |
| log10 | 3 elements | 456.5 | 231.5 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,500.5 | 11,900.0 | 1.97× faster |
| Arguments: tobytes order | 8 × 3, float64 | 445.0 | 225.1 | 1.98× faster |
| bitwise invert | 1,024 elements | 632.5 | 319.8 | 1.98× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,700.0 | 4,900.0 | 1.98× faster |
| expm1 | 3 elements | 444.5 | 224.5 | 1.98× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,150.0 | 2,600.0 | 1.98× faster |
| Output reuse: stack | 512 × 3, float64 | 8,020.1 | 4,045.0 | 1.98× faster |
| ndim | 3 elements | 272.0 | 137.0 | 1.99× faster |
| operator.xor | 1,024 elements | 768.2 | 386.8 | 1.99× faster |
| arcsin | 3 elements | 439.0 | 220.5 | 1.99× faster |
| bitwise xor | 1,024 elements | 766.0 | 383.4 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 750.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 650.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: negative | 512 × 3, float64 | 1,000.0 | 500.0 | 2.00× faster |
| frombuffer | 3 elements | 352.0 | 176.0 | 2.00× faster |
| Array method: flatten | 1,024 elements | 532.7 | 266.2 | 2.00× faster |
| negative | 1,024 elements | 618.2 | 308.6 | 2.00× faster |
| 2D vector unary plus | pre-existing rows | 401.5 | 199.9 | 2.01× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,526.6 | 1,257.7 | 2.01× faster |
| Array method: astype | 3 elements | 381.0 | 189.5 | 2.01× faster |
| Array method: copy | 1,024 elements | 479.9 | 238.4 | 2.01× faster |
| atleast 2d | 3 elements | 659.5 | 327.5 | 2.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 35,560.5 | 17,650.3 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,600.0 | 12,201.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,100.0 | 5,000.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.5 | 4,800.5 | 2.02× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,142.2 | 4,018.8 | 2.03× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,250.1 | 2,590.1 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 616.5 | 304.0 | 2.03× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,740.0 | 1,350.0 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,601.0 | 11,600.0 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 2,400.0 | 2.04× faster |
| Output reuse: sqrt | 8 × 3, float64 | 490.0 | 240.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D vector component-wise division | pre-existing rows | 435.5 | 212.8 | 2.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,100.5 | 2.05× faster |
| signbit | 3 elements | 412.5 | 201.5 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,650.0 | 5,200.0 | 2.05× faster |
| log1p | 3 elements | 467.0 | 228.0 | 2.05× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,725.1 | 1,330.0 | 2.05× faster |
| integer true divide | 1,024 elements, int64 | 2,735.0 | 1,334.2 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,151.0 | 10,800.0 | 2.05× faster |
| size | 1,024 elements | 320.0 | 156.0 | 2.05× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,466.6 | 714.4 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,850.0 | 900.0 | 2.06× faster |
| fmin.different | 3 elements | 405.5 | 197.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| normalize | 1,024 elements | 3,469.8 | 1,683.9 | 2.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,100.5 | 4,900.0 | 2.06× faster |
| isinf | 3 elements | 435.0 | 211.0 | 2.06× faster |
| ndim | 1,024 elements | 282.5 | 137.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,320.0 | 640.0 | 2.06× faster |
| invert | 1,024 elements | 620.4 | 300.7 | 2.06× faster |
| bitwise invert | 3 elements | 366.8 | 177.7 | 2.06× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 910.0 | 440.0 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| integer power | 3 elements, int64 | 434.6 | 209.4 | 2.08× faster |
| abs | 1,024 elements | 661.3 | 318.5 | 2.08× faster |
| maximum | 3 elements | 412.6 | 198.7 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| atleast 2d | 1,024 elements | 665.0 | 320.0 | 2.08× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,320.0 | 635.0 | 2.08× faster |
| Output reuse: multiply | 8 × 3, float64 | 790.0 | 380.0 | 2.08× faster |
| integer operator.add | 1,024 elements, int64 | 809.2 | 389.1 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| diagonal | 32 × 32 | 865.5 | 416.0 | 2.08× faster |
| 3D vector unary plus | pre-existing rows | 398.0 | 191.1 | 2.08× faster |
| Output reuse: abs | 8 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| diagonal | 1 × 3 | 868.5 | 416.5 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,501.0 | 12,700.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,300.0 | 2.09× faster |
| integer less | 3 elements, int64 | 405.5 | 194.2 | 2.09× faster |
| log | 3 elements | 469.0 | 224.5 | 2.09× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,170.1 | 560.0 | 2.09× faster |
| sin | 3 elements | 407.2 | 194.8 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,250.5 | 13,500.0 | 2.09× faster |
| arange | 3 elements | 453.6 | 216.7 | 2.09× faster |
| right shift | 3 elements | 424.1 | 202.6 | 2.09× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,350.1 | 1,600.1 | 2.09× faster |
| integer operator.negative | 1,024 elements, int64 | 682.6 | 325.9 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,800.0 | 10,400.0 | 2.10× faster |
| integer less equal | 3 elements, int64 | 405.2 | 193.1 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,050.5 | 500.0 | 2.10× faster |
| size | 3 elements | 329.0 | 156.5 | 2.10× faster |
| integer mod | 3 elements, int64 | 437.1 | 207.8 | 2.10× faster |
| Output reuse: isnan | 8 × 3, float64 | 505.0 | 240.0 | 2.10× faster |
| squared distance | 1,024 elements | 1,653.5 | 785.1 | 2.11× faster |
| Output reuse: add | 512 × 3, float64 | 1,370.0 | 650.0 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,300.5 | 13,900.0 | 2.11× faster |
| floor | 3 elements | 398.0 | 188.8 | 2.11× faster |
| bitwise or | 3 elements | 400.8 | 190.0 | 2.11× faster |
| bitwise not | 1,024 elements | 668.8 | 316.8 | 2.11× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,620.1 | 1,240.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,355.1 | 640.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| integer greater equal | 3 elements, int64 | 411.9 | 194.5 | 2.12× faster |
| arccos | 3 elements | 373.3 | 176.2 | 2.12× faster |
| logical and | 3 elements | 404.0 | 190.6 | 2.12× faster |
| Output reuse: sign | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| cos | 3 elements | 440.5 | 207.7 | 2.12× faster |
| integer greater | 3 elements, int64 | 411.1 | 193.6 | 2.12× faster |
| left shift | 3 elements | 403.1 | 189.8 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| Output reuse: isinf | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| bitwise and | 3 elements | 399.5 | 187.8 | 2.13× faster |
| integer divmod | 3 elements, int64 | 967.8 | 454.6 | 2.13× faster |
| Output reuse: signbit | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| Output reuse: divide | 8 × 3, float64 | 790.0 | 370.0 | 2.14× faster |
| random.randint | 1,024 elements | 13,411.2 | 6,280.1 | 2.14× faster |
| squeeze | 1 × 16 × 64 | 366.5 | 171.5 | 2.14× faster |
| isfinite | 3 elements | 440.5 | 206.0 | 2.14× faster |
| equal | 3 elements | 412.0 | 192.6 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,350.0 | 2,500.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| integer equal | 3 elements, int64 | 406.5 | 189.6 | 2.14× faster |
| tan | 3 elements | 386.7 | 180.2 | 2.15× faster |
| integer pow | 3 elements, int64 | 424.4 | 197.7 | 2.15× faster |
| arange | 1,024 elements | 737.2 | 343.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| hypot | 3 elements | 418.3 | 194.5 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 650.0 | 2.15× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 905.0 | 420.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,100.0 | 9,300.0 | 2.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,950.0 | 900.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 520.0 | 240.0 | 2.17× faster |
| integer subtract | 3 elements, int64 | 405.9 | 187.2 | 2.17× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 890.0 | 410.0 | 2.17× faster |
| operator.divmod | 3 elements | 1,020.3 | 469.2 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 23,250.5 | 10,650.5 | 2.18× faster |
| integer multiply | 3 elements, int64 | 404.3 | 185.0 | 2.19× faster |
| Output reuse: subtract | 8 × 3, float64 | 810.0 | 370.0 | 2.19× faster |
| sqrt | 3 elements | 387.3 | 176.9 | 2.19× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,100.0 | 2.19× faster |
| greater | 3 elements | 418.4 | 190.9 | 2.19× faster |
| minimum | 3 elements | 431.4 | 196.4 | 2.20× faster |
| not equal | 3 elements | 415.9 | 189.3 | 2.20× faster |
| integer absolute | 3 elements, int64 | 368.1 | 167.4 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| 3D vector absolute value | pre-existing rows | 383.6 | 174.1 | 2.20× faster |
| isnan | 3 elements | 425.5 | 193.0 | 2.20× faster |
| 2D vector absolute value | pre-existing rows | 381.5 | 172.9 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.0 | 950.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| less | 3 elements | 416.8 | 188.5 | 2.21× faster |
| interp.periodic | 1,024 elements | 38,683.0 | 17,494.2 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,300.0 | 3,300.0 | 2.21× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| integer abs | 3 elements, int64 | 369.4 | 166.8 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,100.0 | 2,300.0 | 2.22× faster |
| integer positive | 3 elements, int64 | 375.9 | 169.4 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 450.5 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: positive | 8 × 3, float64 | 500.0 | 225.0 | 2.22× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 890.0 | 400.0 | 2.23× faster |
| positive | 3 elements | 374.9 | 168.4 | 2.23× faster |
| empty like | 1,024 elements | 441.0 | 198.0 | 2.23× faster |
| invert | 3 elements | 373.5 | 167.6 | 2.23× faster |
| integer operator.positive | 3 elements, int64 | 429.7 | 192.8 | 2.23× faster |
| logical not | 3 elements | 381.9 | 171.2 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,501.0 | 10,500.0 | 2.24× faster |
| bitwise xor | 3 elements | 422.9 | 188.8 | 2.24× faster |
| squared length | 1,024 elements | 784.3 | 349.4 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,500.5 | 11,800.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| Output reuse: add | 8 × 3, float64 | 810.1 | 360.0 | 2.25× faster |
| integer not equal | 3 elements, int64 | 431.0 | 191.5 | 2.25× faster |
| operator.matmul | 1,024 elements | 876.5 | 388.0 | 2.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,300.0 | 2.26× faster |
| Output reuse: fabs | 8 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| integer minimum | 3 elements, int64 | 409.7 | 181.2 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 31,550.5 | 13,950.5 | 2.26× faster |
| integer negative | 3 elements, int64 | 386.1 | 170.7 | 2.26× faster |
| absolute | 1,024 elements | 662.2 | 292.7 | 2.26× faster |
| inner | 1,024 elements | 844.0 | 373.0 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.5 | 1,700.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,600.0 | 13,500.0 | 2.27× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,100.0 | 4,000.0 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 27,550.0 | 12,100.0 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,350.5 | 11,550.5 | 2.28× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,050.0 | 460.0 | 2.28× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,700.0 | 10,800.5 | 2.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,330.1 | 2,330.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,550.0 | 3,300.0 | 2.29× faster |
| 3D vector negation | pre-existing rows | 434.0 | 189.5 | 2.29× faster |
| less equal | 3 elements | 433.6 | 189.2 | 2.29× faster |
| bitwise not | 3 elements | 411.6 | 179.6 | 2.29× faster |
| Array protocol: pickle | 3 int64 elements | 7,515.0 | 3,273.7 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,700.0 | 12,500.5 | 2.30× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,320.0 | 1,010.0 | 2.30× faster |
| amax | 1,024 elements | 2,151.1 | 935.6 | 2.30× faster |
| greater equal | 3 elements | 440.6 | 191.5 | 2.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,600.0 | 3,300.0 | 2.30× faster |
| integer add | 3 elements, int64 | 442.1 | 191.9 | 2.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,400.0 | 3,200.5 | 2.31× faster |
| integer maximum | 3 elements, int64 | 422.6 | 182.2 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 27,500.5 | 11,850.5 | 2.32× faster |
| Array method: all | 1,024 elements | 1,611.4 | 692.9 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,050.0 | 450.0 | 2.33× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,590.0 | 680.0 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,350.5 | 10,400.0 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,600.0 | 4,100.0 | 2.34× faster |
| integer operator.greater equal | 3 elements, int64 | 472.9 | 201.9 | 2.34× faster |
| Output reuse: negative | 8 × 3, float64 | 520.0 | 220.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,050.0 | 3,400.0 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,900.0 | 800.0 | 2.38× faster |
| integer operator.equal | 3 elements, int64 | 473.6 | 198.9 | 2.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,600.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,500.0 | 2,300.5 | 2.39× faster |
| integer operator.absolute | 3 elements, int64 | 479.4 | 200.5 | 2.39× faster |
| absolute | 3 elements | 377.6 | 157.8 | 2.39× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,030.0 | 430.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| integer operator.power | 3 elements, int64 | 464.5 | 193.4 | 2.40× faster |
| column stack | 1,024 elements | 3,155.5 | 1,311.5 | 2.41× faster |
| abs | 3 elements | 375.5 | 155.9 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,200.0 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,930.1 | 800.0 | 2.41× faster |
| operator.right shift | 3 elements | 447.4 | 185.1 | 2.42× faster |
| amin | 1,024 elements | 1,939.1 | 802.2 | 2.42× faster |
| Array method: sum | 1,024 elements | 909.4 | 375.9 | 2.42× faster |
| ceil | 3 elements | 446.4 | 183.9 | 2.43× faster |
| Arguments: interp period | 512 elements | 17,830.2 | 7,330.1 | 2.43× faster |
| cumprod | 1,024 elements | 5,374.8 | 2,206.0 | 2.44× faster |
| array split | 1,024 elements | 9,469.1 | 3,878.5 | 2.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 27,850.5 | 11,400.5 | 2.44× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 799.6 | 327.0 | 2.45× faster |
| copy | 3 elements | 587.0 | 240.0 | 2.45× faster |
| Output reuse: take | 8 × 3, float64 | 2,280.1 | 930.0 | 2.45× faster |
| integer operator.not equal | 3 elements, int64 | 465.5 | 189.8 | 2.45× faster |
| 2D vector negation | pre-existing rows | 435.1 | 177.3 | 2.45× faster |
| Output reuse: invert | 8 × 3, int64 | 540.0 | 220.0 | 2.45× faster |
| result type | 3 elements | 263.1 | 107.1 | 2.46× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 300.0 | 2.47× faster |
| result type | 1,024 elements | 267.2 | 108.3 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,800.0 | 2.47× faster |
| operator.left shift | 3 elements | 462.8 | 187.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,500.0 | 2.48× faster |
| integer operator.bitwise or | 3 elements, int64 | 467.3 | 187.4 | 2.49× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| in-place mod | 1,024 elements | 8,000.5 | 3,200.0 | 2.50× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,027.3 | 3,210.7 | 2.50× faster |
| copysign | 1,024 elements | 1,293.5 | 516.5 | 2.50× faster |
| clip | 1,024 elements | 3,204.1 | 1,277.8 | 2.51× faster |
| divmod | 3 elements | 987.0 | 393.6 | 2.51× faster |
| where(condition): 1d | 512 elements | 1,605.0 | 640.0 | 2.51× faster |
| integer operator.less | 3 elements, int64 | 471.0 | 187.2 | 2.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,350.0 | 2.52× faster |
| operator.floordiv | 3 elements | 472.0 | 187.3 | 2.52× faster |
| integer operator.less equal | 3 elements, int64 | 508.8 | 201.9 | 2.52× faster |
| integer mod | 1,024 elements, int64 | 9,153.7 | 3,632.1 | 2.52× faster |
| operator.xor | 3 elements | 456.4 | 180.8 | 2.52× faster |
| shape | 3 elements | 300.5 | 119.0 | 2.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,780.0 | 1,100.1 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,700.0 | 2.53× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,050.0 | 810.0 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,500.0 | 2.53× faster |
| isneginf | 1,024 elements | 2,108.5 | 832.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,050.0 | 2.54× faster |
| negative | 3 elements | 409.2 | 160.9 | 2.54× faster |
| integer operator.bitwise and | 3 elements, int64 | 480.1 | 188.7 | 2.54× faster |
| integer operator.greater | 3 elements, int64 | 489.1 | 192.2 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,900.0 | 3,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 2,000.0 | 2.55× faster |
| where | 1,024 elements | 1,747.5 | 685.1 | 2.55× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 290.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,050.5 | 10,600.0 | 2.55× faster |
| Output reuse: take | 512 × 3, float64 | 4,020.1 | 1,575.0 | 2.55× faster |
| integer operator.multiply | 3 elements, int64 | 464.1 | 181.5 | 2.56× faster |
| nonzero | 3 elements | 680.5 | 266.0 | 2.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| Output reuse: maximum | 8 × 3, float64 | 820.0 | 320.0 | 2.56× faster |
| Output reuse: minimum | 8 × 3, float64 | 820.0 | 320.0 | 2.56× faster |
| prod | 1,024 elements | 2,845.5 | 1,110.0 | 2.56× faster |
| sign | 3 elements | 528.5 | 205.8 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,600.0 | 4,900.0 | 2.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 350.0 | 2.57× faster |
| bool | scalar 3 | 303.5 | 118.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,900.0 | 11,200.0 | 2.58× faster |
| integer operator.subtract | 3 elements, int64 | 464.8 | 180.0 | 2.58× faster |
| bool | scalar 1,024 | 303.5 | 117.5 | 2.58× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| integer operator.add | 3 elements, int64 | 464.7 | 179.8 | 2.58× faster |
| integer operator.remainder | 3 elements, int64 | 491.7 | 189.8 | 2.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,750.0 | 2,200.0 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 23,000.0 | 8,800.0 | 2.61× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: cos | 512 × 3, float64 | 19,460.2 | 7,440.1 | 2.62× faster |
| Output reuse: right shift | 8 × 3, int64 | 890.1 | 340.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,750.0 | 4,100.0 | 2.62× faster |
| copy | 1,024 elements | 838.0 | 319.5 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,450.0 | 9,700.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,200.5 | 1,600.0 | 2.63× faster |
| Output reuse: left shift | 8 × 3, int64 | 920.0 | 350.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,500.0 | 1,700.0 | 2.65× faster |
| split | 1,024 elements | 10,566.1 | 3,971.1 | 2.66× faster |
| integer operator.invert | 3 elements, int64 | 462.6 | 173.8 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,700.5 | 7,400.5 | 2.66× faster |
| unravel index | 3 elements | 838.0 | 314.5 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.0 | 2,000.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,700.5 | 4,000.0 | 2.68× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,800.1 | 1,420.1 | 2.68× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,900.0 | 3,300.5 | 2.70× faster |
| Arguments: index range | 512 × 3, float64 | 27,600.3 | 10,230.1 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,100.5 | 3,000.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,950.0 | 3,300.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,250.0 | 8,200.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,090.0 | 770.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,950.5 | 7,700.0 | 2.72× faster |
| Output reuse: hypot | 8 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,950.5 | 9,900.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 2,000.0 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| operator.divmod | 1,024 elements | 9,360.4 | 3,422.9 | 2.73× faster |
| Array method: min | 3 elements | 638.4 | 232.9 | 2.74× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,830.1 | 1,030.0 | 2.75× faster |
| shape | 1,024 elements | 312.0 | 113.5 | 2.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 800.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,450.0 | 10,700.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,850.0 | 2.76× faster |
| integer floor divide | 1,024 elements, int64 | 8,532.9 | 3,092.1 | 2.76× faster |
| integer operator.negative | 3 elements, int64 | 459.7 | 166.5 | 2.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,790.0 | 1,370.0 | 2.77× faster |
| array equiv | 1,024 elements | 2,703.0 | 972.0 | 2.78× faster |
| Array method: max | 3 elements | 626.4 | 225.2 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| nanmin | 1,024 elements, finite/NaN | 3,763.5 | 1,350.0 | 2.79× faster |
| nanmax | 1,024 elements, finite/NaN | 3,791.1 | 1,358.5 | 2.79× faster |
| integer divmod | 1,024 elements, int64 | 9,594.6 | 3,436.5 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,850.5 | 2,450.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 31,400.5 | 11,200.0 | 2.80× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,905.3 | 6,020.1 | 2.81× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,320.0 | 470.0 | 2.81× faster |
| transpose | 1 × 3 | 517.0 | 184.0 | 2.81× faster |
| fromiter | 3 elements | 1,099.0 | 391.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.5 | 1,400.0 | 2.82× faster |
| rad2deg | 1,024 elements | 1,834.7 | 647.9 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| reshape | 1,024 elements | 878.0 | 308.5 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,310.2 | 3,620.1 | 2.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| array split | 3 elements | 8,385.1 | 2,937.0 | 2.85× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| Output reuse: fmin | 8 × 3, float64 | 830.1 | 290.0 | 2.86× faster |
| integer divide | 3 elements, int64 | 917.9 | 320.3 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,442.8 | 502.9 | 2.87× faster |
| nonzero | 1,024 elements | 3,107.5 | 1,083.0 | 2.87× faster |
| transpose | 16 × 64 | 508.5 | 177.0 | 2.87× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,070.0 | 720.0 | 2.88× faster |
| integer positive | 1,024 elements, int64 | 678.1 | 235.6 | 2.88× faster |
| Array method: prod | 3 elements | 874.0 | 303.5 | 2.88× faster |
| round.decimals | 3 elements | 3,184.0 | 1,104.5 | 2.88× faster |
| diag | 3 elements | 1,256.0 | 434.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| random.rand | 3 elements | 1,240.0 | 428.0 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,450.5 | 500.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,450.5 | 10,100.0 | 2.92× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,955.0 | 670.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| diag | 32 elements | 1,572.0 | 537.5 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| Output reuse: fmax | 8 × 3, float64 | 880.0 | 300.0 | 2.93× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,380.0 | 470.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 31,150.5 | 10,600.0 | 2.94× faster |
| column stack | 3 elements | 1,965.5 | 667.0 | 2.95× faster |
| array equal | 1,024 elements | 2,395.5 | 803.0 | 2.98× faster |
| integer remainder | 1,024 elements, int64 | 10,214.0 | 3,415.3 | 2.99× faster |
| interp.unordered | 3 elements | 852.5 | 285.0 | 2.99× faster |
| count nonzero | 3 elements | 407.0 | 136.0 | 2.99× faster |
| integer true divide | 3 elements, int64 | 989.3 | 330.3 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| vstack | 1,024 elements | 3,121.5 | 1,040.0 | 3.00× faster |
| operator.floordiv | 1,024 elements | 7,911.1 | 2,620.3 | 3.02× faster |
| around.decimals | 3 elements | 3,170.0 | 1,045.5 | 3.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.5 | 1,500.0 | 3.03× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 760.0 | 250.0 | 3.04× faster |
| integer operator.positive | 1,024 elements, int64 | 879.0 | 288.7 | 3.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,400.0 | 3.07× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 511.5 | 166.0 | 3.08× faster |
| degrees | 1,024 elements | 1,930.8 | 626.3 | 3.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| integer operator.true divide | 3 elements, int64 | 989.6 | 319.5 | 3.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| intp | scalar 1,024 | 358.0 | 115.0 | 3.11× faster |
| interp | 3 elements | 942.0 | 302.0 | 3.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,250.0 | 3.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,250.0 | 2,000.0 | 3.12× faster |
| split | 3 elements | 9,698.6 | 3,099.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,500.0 | 9,050.0 | 3.15× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,260.1 | 1,670.0 | 3.15× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,300.0 | 9,300.0 | 3.15× faster |
| int64 | scalar 3 | 359.5 | 114.0 | 3.15× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,800.0 | 570.0 | 3.16× faster |
| Output reuse: copysign | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| isposinf | 1,024 elements | 2,522.5 | 797.0 | 3.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,950.1 | 930.0 | 3.17× faster |
| reshape | 3 elements | 899.5 | 283.5 | 3.17× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,780.1 | 560.0 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,111.5 | 11,005.2 | 3.19× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,150.5 | 1,300.0 | 3.19× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,220.0 | 690.0 | 3.22× faster |
| Output reuse: round | 8 × 3, float64 | 1,580.0 | 490.0 | 3.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,810.1 | 560.0 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,430.1 | 745.1 | 3.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,550.5 | 2,000.0 | 3.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 31,450.0 | 9,600.5 | 3.28× faster |
| array equiv | 3 elements | 1,930.5 | 588.0 | 3.28× faster |
| Output reuse: not equal | 8 × 3, float64 | 790.0 | 240.1 | 3.29× faster |
| Output reuse: less equal | 8 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| Array method: any | 3 elements | 1,487.5 | 451.5 | 3.29× faster |
| sort | 3 elements, non-monotonic | 1,019.0 | 308.5 | 3.30× faster |
| searchsorted | 1,024 elements | 14,071.2 | 4,257.6 | 3.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| Output reuse: less | 8 × 3, float64 | 795.0 | 240.0 | 3.31× faster |
| Output reuse: equal | 8 × 3, float64 | 795.1 | 240.0 | 3.31× faster |
| eye | 2 × 2 | 1,312.5 | 394.5 | 3.33× faster |
| intp | scalar 3 | 381.5 | 114.5 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: greater | 8 × 3, float64 | 800.0 | 240.0 | 3.33× faster |
| Output reuse: greater equal | 8 × 3, float64 | 800.0 | 240.0 | 3.33× faster |
| flatnonzero | 1,024 elements | 3,924.1 | 1,174.5 | 3.34× faster |
| eye | 32 × 32 | 1,628.5 | 486.5 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,700.5 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| int64 | scalar 1,024 | 384.0 | 114.5 | 3.35× faster |
| fliplr | 3 elements | 480.5 | 143.0 | 3.36× faster |
| Array protocol: iter | 3 int64 elements | 763.2 | 227.0 | 3.36× faster |
| fliplr | 1,024 elements | 481.0 | 143.0 | 3.36× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| vstack | 3 elements | 2,377.0 | 702.0 | 3.39× faster |
| stack | 1,024 elements | 3,411.7 | 1,006.7 | 3.39× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,300.5 | 3,900.0 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,700.0 | 4,300.0 | 3.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,175.1 | 1,220.1 | 3.42× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,740.0 | 800.0 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,800.0 | 4,300.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,550.0 | 1,900.0 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,100.1 | 2,050.0 | 3.46× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| Output reuse: positive | 512 × 3, float64 | 1,270.1 | 365.0 | 3.48× faster |
| frombuffer.offset | 3 elements | 687.5 | 197.0 | 3.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.0 | 2,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,640.1 | 1,040.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 15,100.0 | 4,300.0 | 3.51× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,380.1 | 1,240.0 | 3.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| frombuffer.offset | 1,024 elements | 690.0 | 194.5 | 3.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,010.1 | 1,130.0 | 3.55× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,200.0 | 4,000.0 | 3.55× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,950.0 | 1,110.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,950.5 | 4,200.0 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,050.5 | 4,500.0 | 3.57× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,950.5 | 3,900.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,840.0 | 1,070.0 | 3.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,950.5 | 1,100.0 | 3.59× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,201.0 | 4,500.0 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.5 | 1,500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,500.5 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,700.5 | 4,600.0 | 3.63× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,450.1 | 950.0 | 3.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 550.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.5 | 1,100.0 | 3.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.5 | 1,400.0 | 3.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,950.5 | 4,100.0 | 3.65× faster |
| matmul | 3 elements | 787.0 | 215.7 | 3.65× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,740.0 | 750.0 | 3.65× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 965.1 | 263.5 | 3.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 600.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,350.5 | 3,900.0 | 3.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,600.0 | 3.69× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 979.1 | 265.5 | 3.69× faster |
| array equal | 3 elements | 1,704.5 | 462.0 | 3.69× faster |
| outer | 1,024 elements | 12,826.2 | 3,472.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,375.1 | 370.0 | 3.72× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 953.2 | 256.2 | 3.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,850.0 | 1,300.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,300.5 | 4,100.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 930.3 | 248.6 | 3.74× faster |
| Array method: sum | 3 elements | 660.7 | 176.2 | 3.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,400.0 | 3.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| count nonzero | 1,024 elements | 977.0 | 260.5 | 3.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,900.0 | 2,100.0 | 3.76× faster |
| integer operator.invert | 1,024 elements, int64 | 1,294.0 | 343.7 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,000.2 | 265.1 | 3.77× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 986.3 | 260.7 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,000.0 | 3,700.0 | 3.78× faster |
| positive | 1,024 elements | 879.5 | 232.2 | 3.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 42,100.5 | 11,100.5 | 3.79× faster |
| Arguments: searchsorted right | 512 elements | 1,290.0 | 340.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,450.5 | 3,800.0 | 3.80× faster |
| ravel multi index | 3 elements | 981.0 | 257.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,105.0 | 1,075.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 950.2 | 248.5 | 3.82× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,430.1 | 2,460.1 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,800.0 | 3,600.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,800.0 | 3,600.0 | 3.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,150.0 | 300.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,600.5 | 3,800.0 | 3.84× faster |
| Output reuse: clip | 8 × 3, float64 | 2,925.0 | 760.0 | 3.85× faster |
| stack | 3 elements | 2,554.7 | 662.8 | 3.85× faster |
| Array protocol: iter | 1,024 int64 elements | 36,266.5 | 9,403.6 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: index range | 8 × 3, float64 | 2,970.1 | 770.0 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,005.2 | 260.5 | 3.86× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,625.0 | 680.0 | 3.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,016.5 | 262.9 | 3.87× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,020.2 | 263.6 | 3.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,100.0 | 3,900.0 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 970.3 | 250.6 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,530.0 | 910.1 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,200.0 | 3,400.0 | 3.88× faster |
| 2D vector addition | indexed row, tuple as left operand | 967.2 | 249.0 | 3.88× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,400.0 | 360.0 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 969.5 | 249.2 | 3.89× faster |
| trace | 32 × 32 | 1,513.0 | 388.5 | 3.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,800.5 | 3,800.0 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 987.8 | 253.0 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,250.0 | 3,900.0 | 3.91× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,795.1 | 2,760.1 | 3.91× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,410.0 | 360.0 | 3.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,900.0 | 3,800.0 | 3.92× faster |
| trace | 1 × 3 | 1,558.5 | 396.5 | 3.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,210.1 | 1,070.0 | 3.93× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,630.1 | 2,700.0 | 3.94× faster |
| 2D vector addition | indexed row, tuple as right operand | 980.8 | 249.1 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,021.7 | 258.1 | 3.96× faster |
| broadcast arrays | 1,024 elements | 1,617.5 | 408.0 | 3.96× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,055.1 | 2,280.0 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,500.0 | 4,400.0 | 3.98× faster |
| Output reuse: stack | 8 × 3, float64 | 3,540.1 | 890.0 | 3.98× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,895.1 | 2,230.1 | 3.99× faster |
| diff | 1,024 elements | 3,617.6 | 905.5 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,800.5 | 4,450.0 | 4.00× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 782.8 | 195.2 | 4.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,900.0 | 3,450.0 | 4.03× faster |
| where | 3 elements | 847.8 | 209.6 | 4.04× faster |
| broadcast shapes | 1,024 elements | 1,427.5 | 352.5 | 4.05× faster |
| determinant | 32 × 32 | 10,432.1 | 2,573.2 | 4.05× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,850.5 | 700.0 | 4.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,300.0 | 4.08× faster |
| distance | 1,024 elements | 3,314.7 | 812.0 | 4.08× faster |
| full like | 1,024 elements | 1,354.0 | 331.0 | 4.09× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,500.5 | 3,300.0 | 4.09× faster |
| broadcast arrays | 3 elements | 1,633.0 | 398.5 | 4.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,605.1 | 2,585.0 | 4.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,490.0 | 850.0 | 4.11× faster |
| linspace: dtype=int64 | 512 samples | 8,270.1 | 2,010.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| full | 1,024 elements | 1,197.5 | 290.0 | 4.13× faster |
| Arguments: unique equal nan | 512 elements | 13,425.2 | 3,250.0 | 4.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,450.0 | 1,800.0 | 4.14× faster |
| integer operator.matmul | 3 elements, int64 | 858.1 | 207.3 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector subtraction | existing row, tuple as left operand | 801.0 | 193.2 | 4.15× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,120.0 | 510.0 | 4.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,995.4 | 7,455.1 | 4.16× faster |
| broadcast shapes | 3 elements | 1,474.0 | 353.0 | 4.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,800.5 | 3,300.0 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 3,800.0 | 4.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,550.5 | 1,800.0 | 4.19× faster |
| rollaxis | 16 × 64 | 868.5 | 207.0 | 4.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,250.5 | 1,250.5 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,250.5 | 4,100.0 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,000.5 | 3,800.0 | 4.21× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,160.0 | 750.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 798.3 | 189.2 | 4.22× faster |
| cumsum | 1,024 elements | 4,585.1 | 1,085.5 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,800.0 | 3,500.0 | 4.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| rollaxis | 1 × 3 | 876.0 | 207.0 | 4.23× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 815.6 | 192.2 | 4.24× faster |
| interp.unordered | 1,024 elements | 55,416.2 | 13,055.2 | 4.24× faster |
| flatnonzero | 3 elements | 1,545.5 | 364.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D vector addition | existing row, tuple as left operand | 800.8 | 187.9 | 4.26× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,450.0 | 340.0 | 4.26× faster |
| Array method: any | 1,024 elements | 1,982.0 | 463.5 | 4.28× faster |
| 2D vector subtraction | existing row, tuple as right operand | 793.8 | 185.3 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,455.1 | 1,035.0 | 4.30× faster |
| 3D vector subtraction | existing row, tuple as left operand | 830.1 | 192.7 | 4.31× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,070.0 | 480.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 750.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| in-place bitwise and | 1,024 elements | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.5 | 1,200.0 | 4.33× faster |
| 3D vector addition | existing row, tuple as left operand | 828.3 | 190.9 | 4.34× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,130.0 | 260.0 | 4.35× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 798.6 | 183.5 | 4.35× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,050.5 | 700.0 | 4.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 838.7 | 192.0 | 4.37× faster |
| 2D vector addition | existing row, tuple as right operand | 801.4 | 183.2 | 4.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,250.0 | 1,200.0 | 4.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,300.0 | 4.38× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,470.0 | 335.0 | 4.39× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| hstack | 1,024 elements | 2,724.5 | 619.1 | 4.40× faster |
| 3D vector addition | existing row, tuple as right operand | 822.8 | 186.6 | 4.41× faster |
| moveaxis | 1 × 3 | 3,661.0 | 829.5 | 4.41× faster |
| 3D vector subtraction | existing row, tuple as right operand | 849.2 | 192.3 | 4.42× faster |
| ix  | 3 elements | 3,329.9 | 753.5 | 4.42× faster |
| vecdot | 3 elements | 743.5 | 168.0 | 4.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 817.0 | 184.6 | 4.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| linalg.det | 32 × 32 | 11,182.1 | 2,509.6 | 4.46× faster |
| take | 3 elements | 1,128.0 | 253.0 | 4.46× faster |
| all | 1,024 elements | 3,194.8 | 716.1 | 4.46× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,300.0 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 833.9 | 186.9 | 4.46× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 826.2 | 185.1 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| cross | 1,024 × 3 | 30,875.4 | 6,900.8 | 4.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,050.0 | 4.48× faster |
| Arguments: var correction | 512 × 3, float64 | 29,030.4 | 6,470.1 | 4.49× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,640.1 | 810.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,585.4 | 6,790.1 | 4.50× faster |
| Arguments: searchsorted right | 8 elements | 1,270.0 | 280.0 | 4.54× faster |
| Arguments: std correction | 512 × 3, float64 | 30,415.4 | 6,680.1 | 4.55× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,445.1 | 3,170.1 | 4.56× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,705.1 | 1,470.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 1,500.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| ones | 1,024 elements | 1,282.3 | 280.5 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.5 | 700.0 | 4.57× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,480.1 | 760.0 | 4.58× faster |
| diff | 3 elements | 2,797.5 | 610.5 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,545.4 | 6,430.1 | 4.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| Output reuse: radians | 512 × 3, float64 | 2,760.0 | 600.0 | 4.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,450.0 | 1,400.0 | 4.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,035.0 | 875.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,200.1 | 910.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,200.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.5 | 1,500.0 | 4.63× faster |
| radians | 1,024 elements | 1,916.0 | 413.4 | 4.63× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,755.0 | 810.0 | 4.64× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| unique: return counts | 512 elements | 15,230.2 | 3,270.0 | 4.66× faster |
| moveaxis | 16 × 64 | 3,713.0 | 796.0 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,925.1 | 1,910.0 | 4.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,300.0 | 4.69× faster |
| zeros like: dtype=bool | 8 elements | 1,220.0 | 260.0 | 4.69× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,535.4 | 6,500.1 | 4.70× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| identity | 2 × 2 | 1,943.0 | 412.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| fabs | 1,024 elements | 1,822.0 | 386.0 | 4.72× faster |
| ix  | 1,024 elements | 3,317.0 | 702.3 | 4.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| repeat | 3 elements | 1,110.5 | 234.5 | 4.74× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,615.4 | 6,235.1 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,650.5 | 1,400.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,650.5 | 1,400.0 | 4.75× faster |
| Output reuse: std | 512 × 3, float64 | 29,595.4 | 6,210.1 | 4.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,290.0 | 480.0 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,350.5 | 700.0 | 4.79× faster |
| identity | 32 × 32 | 2,480.5 | 516.5 | 4.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,950.1 | 820.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,880.0 | 800.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D vector cross product | pre-existing rows | 535.3 | 110.0 | 4.87× faster |
| expand dims | 1,024 elements | 2,055.0 | 421.5 | 4.88× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,955.1 | 810.0 | 4.88× faster |
| Output reuse: var | 512 × 3, float64 | 28,545.4 | 5,835.1 | 4.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,450.5 | 5,200.0 | 4.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,200.0 | 650.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 750.0 | 4.93× faster |
| expand dims | 3 elements | 2,042.0 | 413.0 | 4.94× faster |
| deg2rad | 1,024 elements | 1,941.2 | 391.4 | 4.96× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,350.5 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,950.5 | 1,400.0 | 4.96× faster |
| Output reuse: sum | 512 × 3, float64 | 10,130.1 | 2,030.1 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,400.0 | 680.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| full | 3 elements | 899.0 | 179.5 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,050.0 | 1,400.0 | 5.04× faster |
| unique: return index | 512 elements | 14,960.2 | 2,970.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,050.5 | 1,200.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| full like | 3 elements | 1,098.5 | 215.5 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| indices | 32 × 32 | 4,007.1 | 784.5 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,250.0 | 5.12× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,195.1 | 1,600.0 | 5.12× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,950.1 | 770.0 | 5.13× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,400.5 | 4,950.5 | 5.13× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,525.2 | 3,775.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| zeros like: dtype=float | 8 elements | 1,350.0 | 260.0 | 5.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| Arguments: unique options | 512 elements | 34,545.4 | 6,640.1 | 5.20× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,440.1 | 660.0 | 5.21× faster |
| inner | 3 elements | 746.0 | 143.0 | 5.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| in-place bitwise xor | 3 elements | 1,050.0 | 200.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.5 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Array method: all | 3 elements | 1,210.4 | 228.6 | 5.29× faster |
| broadcast to | 3 elements | 2,956.5 | 558.0 | 5.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| zeros like: dtype=int | 8 elements | 1,280.0 | 240.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,610.1 | 1,420.0 | 5.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| operator.matmul | 3 elements | 794.0 | 147.0 | 5.40× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,755.1 | 880.0 | 5.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| array | 1,024 elements | 28,389.4 | 5,213.3 | 5.45× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,725.0 | 500.1 | 5.45× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,500.0 | 4,300.0 | 5.47× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,500.0 | 640.0 | 5.47× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,605.2 | 1,390.0 | 5.47× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,970.1 | 1,450.1 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,050.0 | 1,100.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,925.3 | 3,440.1 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| zeros like: dtype=bool | 512 elements | 1,360.0 | 240.0 | 5.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,250.0 | 1,100.0 | 5.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| Array method: mean | 1,024 elements | 3,607.5 | 629.5 | 5.73× faster |
| meshgrid | two 32-element vectors | 17,447.7 | 3,005.5 | 5.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,930.9 | 11,850.2 | 5.82× faster |
| ones like | 1,024 elements | 1,874.0 | 322.0 | 5.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,020.0 | 850.0 | 5.91× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,750.1 | 1,140.0 | 5.92× faster |
| Output reuse: prod | 512 × 3, float64 | 8,905.1 | 1,500.0 | 5.94× faster |
| zeros like: dtype=int | 512 elements | 1,550.0 | 260.0 | 5.96× faster |
| argwhere | 1,024 elements | 6,224.3 | 1,043.9 | 5.96× faster |
| broadcast to | 1,024 elements | 3,282.0 | 550.0 | 5.97× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,995.0 | 500.0 | 5.99× faster |
| ravel multi index | 1,024 elements | 4,790.1 | 794.5 | 6.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,050.0 | 1,000.0 | 6.05× faster |
| Output reuse: cumprod | 8 × 3, float64 | 3,030.1 | 500.0 | 6.06× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 58,270.8 | 9,610.1 | 6.06× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,330.9 | 11,265.1 | 6.07× faster |
| 3D vector dot product | pre-existing rows | 655.8 | 108.1 | 6.07× faster |
| Output reuse: ptp | 512 × 3, float64 | 34,845.5 | 5,710.1 | 6.10× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,455.1 | 1,055.0 | 6.12× faster |
| linspace: dtype=float64 | 512 samples | 6,830.1 | 1,110.0 | 6.15× faster |
| outer | 3 elements | 2,203.0 | 356.0 | 6.19× faster |
| ptp | 3 elements | 2,237.5 | 361.0 | 6.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D vector dot product | pre-existing rows | 668.1 | 107.4 | 6.22× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,400.0 | 3,600.0 | 6.22× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,780.0 | 910.0 | 6.35× faster |
| sum | 1,024 elements | 2,189.3 | 344.5 | 6.36× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,960.1 | 780.0 | 6.36× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 61,520.9 | 9,520.1 | 6.46× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,010.1 | 310.0 | 6.48× faster |
| zeros like: dtype=float | 512 elements | 1,690.0 | 260.0 | 6.50× faster |
| ones | 3 elements | 944.6 | 144.7 | 6.53× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,950.1 | 450.0 | 6.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 700.0 | 6.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 700.0 | 6.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Array protocol: contains | 1,024 int64 elements | 2,392.0 | 360.8 | 6.63× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,355.2 | 2,000.0 | 6.68× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,220.0 | 780.0 | 6.69× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,050.0 | 305.0 | 6.72× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,120.8 | 8,460.2 | 6.75× faster |
| around | 3 elements | 1,387.5 | 205.0 | 6.77× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,560.0 | 230.0 | 6.78× faster |
| squared length | 3 elements | 710.4 | 104.3 | 6.81× faster |
| Output reuse: mean | 512 × 3, float64 | 13,820.2 | 2,000.1 | 6.91× faster |
| Output reuse: amin | 512 × 3, float64 | 17,405.2 | 2,510.0 | 6.93× faster |
| Output reuse: amax | 512 × 3, float64 | 17,730.2 | 2,540.1 | 6.98× faster |
| Arguments: interp period | 8 elements | 11,040.1 | 1,580.0 | 6.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 400.0 | 7.00× faster |
| random.uniform | 3 elements | 2,270.5 | 322.0 | 7.05× faster |
| linspace: dtype=bool | 512 samples | 7,550.1 | 1,070.1 | 7.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,000.5 | 1,700.0 | 7.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 650.0 | 7.08× faster |
| dot | 3 elements | 736.9 | 104.1 | 7.08× faster |
| meshgrid | two 3-element vectors | 15,921.7 | 2,246.5 | 7.09× faster |
| 2D vector squared length | pre-existing rows | 755.6 | 106.3 | 7.11× faster |
| 3D vector squared length | pre-existing rows | 760.6 | 106.2 | 7.16× faster |
| argmax | 3 elements | 1,404.5 | 195.0 | 7.20× faster |
| isneginf | 3 elements | 1,518.5 | 210.0 | 7.23× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,170.0 | 300.0 | 7.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| ones like | 3 elements | 1,513.0 | 208.0 | 7.27× faster |
| Array method: mean | 3 elements | 3,087.0 | 420.5 | 7.34× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,540.1 | 1,020.0 | 7.39× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| nansum | 1,024 elements, finite/NaN | 8,238.6 | 1,113.0 | 7.40× faster |
| argmin | 3 elements | 1,514.5 | 204.5 | 7.41× faster |
| diagflat | 32 elements | 4,875.1 | 657.5 | 7.41× faster |
| zeros like | 1,024 elements | 1,508.9 | 203.1 | 7.43× faster |
| argsort | 3 elements, non-monotonic | 1,682.5 | 225.5 | 7.46× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,465.1 | 330.0 | 7.47× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,020.0 | 270.0 | 7.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.5 | 400.0 | 7.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,660.0 | 485.0 | 7.55× faster |
| hstack | 3 elements | 1,944.9 | 256.5 | 7.58× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,415.8 | 7,830.1 | 7.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 500.0 | 7.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,930.1 | 780.0 | 7.60× faster |
| zeros like | 3 elements | 1,141.1 | 149.7 | 7.62× faster |
| linspace: endpoint=False | 512 samples | 5,440.0 | 710.0 | 7.66× faster |
| searchsorted | 3 elements | 1,284.0 | 167.5 | 7.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,650.5 | 2,000.0 | 7.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,200.0 | 1,800.0 | 7.89× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,000.1 | 760.0 | 7.89× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,090.7 | 6,970.1 | 7.90× faster |
| Output reuse: sum | 8 × 3, float64 | 2,610.0 | 330.0 | 7.91× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,015.8 | 7,655.1 | 7.97× faster |
| round | 3 elements | 1,365.4 | 171.0 | 7.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 450.0 | 8.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,965.8 | 7,600.1 | 8.02× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,090.0 | 260.0 | 8.04× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,720.8 | 6,925.1 | 8.05× faster |
| diagflat | 3 elements | 4,460.1 | 549.5 | 8.12× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,435.4 | 3,360.1 | 8.17× faster |
| Output reuse: prod | 8 × 3, float64 | 2,540.1 | 310.0 | 8.19× faster |
| isclose | 1,024 elements | 22,210.8 | 2,700.5 | 8.22× faster |
| linspace: dtype=int64 | 8 samples | 6,910.1 | 840.0 | 8.23× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,165.9 | 7,390.1 | 8.28× faster |
| std | 1,024 elements | 14,552.2 | 1,757.5 | 8.28× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,045.1 | 730.0 | 8.28× faster |
| indices | 2 × 2 | 2,876.0 | 346.5 | 8.30× faster |
| interp.periodic | 3 elements | 11,605.2 | 1,395.0 | 8.32× faster |
| linspace | 1,024 elements | 6,610.8 | 793.8 | 8.33× faster |
| prod | 3 elements | 1,673.0 | 199.5 | 8.39× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,355.0 | 280.0 | 8.41× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,375.7 | 6,820.1 | 8.41× faster |
| linspace: retstep=True | 512 samples | 6,190.1 | 730.0 | 8.48× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,960.1 | 700.0 | 8.51× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,970.0 | 230.0 | 8.57× faster |
| Output reuse: all | 8 × 3, float64 | 2,660.1 | 310.0 | 8.58× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,510.2 | 1,100.0 | 8.65× faster |
| Output reuse: amax | 8 × 3, float64 | 2,855.1 | 330.0 | 8.65× faster |
| Output reuse: amin | 8 × 3, float64 | 2,870.1 | 330.0 | 8.70× faster |
| Output reuse: any | 8 × 3, float64 | 2,700.0 | 310.0 | 8.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,300.0 | 1,700.0 | 9.00× faster |
| unique: return index | 8 elements | 5,740.1 | 635.0 | 9.04× faster |
| cumsum | 3 elements | 2,059.0 | 225.5 | 9.13× faster |
| isposinf | 3 elements | 1,878.0 | 205.0 | 9.16× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,190.5 | 3,690.0 | 9.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 39,001.0 | 4,100.0 | 9.51× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,001.0 | 2,900.0 | 9.66× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,610.1 | 270.0 | 9.67× faster |
| mean | 1,024 elements | 3,894.1 | 402.5 | 9.67× faster |
| amin | 3 elements | 1,596.4 | 162.6 | 9.82× faster |
| cumprod | 3 elements | 1,864.3 | 189.4 | 9.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,750.5 | 1,600.0 | 9.84× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,245.8 | 5,890.1 | 9.89× faster |
| clip | 3 elements | 2,483.5 | 250.3 | 9.92× faster |
| any | 3 elements | 2,523.0 | 251.5 | 10.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,075.8 | 5,780.1 | 10.05× faster |
| determinant | 3 × 3 | 3,134.6 | 310.3 | 10.10× faster |
| amax | 3 elements | 1,826.6 | 178.7 | 10.22× faster |
| tile | 1,024 elements | 4,756.1 | 464.0 | 10.25× faster |
| Array protocol: repr | 1,024 int64 elements | 45,148.4 | 4,399.1 | 10.26× faster |
| Output reuse: all | 512 × 3, float64 | 8,230.1 | 800.0 | 10.29× faster |
| 3D vector squared distance | pre-existing rows | 1,212.6 | 117.5 | 10.32× faster |
| squared distance | 3 elements | 1,184.7 | 114.4 | 10.36× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,100.0 | 2,900.0 | 10.38× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,910.0 | 280.0 | 10.39× faster |
| 2D vector squared distance | pre-existing rows | 1,202.3 | 115.3 | 10.43× faster |
| linspace: dtype=bool | 8 samples | 6,570.1 | 630.0 | 10.43× faster |
| linalg.det | 3 × 3 | 3,599.5 | 344.2 | 10.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,025.8 | 5,920.1 | 10.48× faster |
| sum | 3 elements | 1,741.2 | 165.5 | 10.52× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 66,855.9 | 6,330.1 | 10.56× faster |
| linspace: dtype=float64 | 8 samples | 6,145.1 | 580.0 | 10.60× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,610.1 | 245.0 | 10.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,605.8 | 5,875.1 | 10.66× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 62,820.8 | 5,750.1 | 10.93× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,595.9 | 5,820.1 | 10.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,300.0 | 1,400.0 | 10.93× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,080.0 | 190.0 | 10.95× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,955.9 | 5,840.0 | 11.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,700.0 | 1,400.0 | 11.21× faster |
| linspace: retstep=True | 8 samples | 5,670.1 | 500.0 | 11.34× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,900.0 | 430.0 | 11.40× faster |
| Output reuse: any | 512 × 3, float64 | 7,680.1 | 670.0 | 11.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,000.0 | 1,200.0 | 11.67× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,045.4 | 2,230.0 | 11.68× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,050.1 | 430.0 | 11.74× faster |
| linspace: endpoint=False | 8 samples | 5,285.1 | 450.0 | 11.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,100.0 | 1,200.0 | 11.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,100.0 | 1,200.0 | 11.75× faster |
| Output reuse: nanmax | 8 × 3, float64 | 4,115.1 | 350.0 | 11.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 30,360.4 | 2,570.1 | 11.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 25,785.4 | 2,180.0 | 11.83× faster |
| Output reuse: nanmin | 8 × 3, float64 | 4,035.1 | 340.0 | 11.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.5 | 500.0 | 12.00× faster |
| any | 1,024 elements | 2,897.5 | 239.5 | 12.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,100.5 | 1,400.0 | 12.21× faster |
| allclose | 1,024 elements | 25,349.8 | 2,061.0 | 12.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,050.5 | 1,300.0 | 12.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,450.0 | 1,400.0 | 12.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,100.5 | 1,200.0 | 12.58× faster |
| distance | 3 elements | 2,286.0 | 181.5 | 12.60× faster |
| 2D vector distance | pre-existing rows | 2,136.4 | 169.4 | 12.61× faster |
| linalg.norm | 3 elements | 1,517.5 | 119.5 | 12.70× faster |
| 3D vector distance | pre-existing rows | 2,188.2 | 171.4 | 12.77× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,755.0 | 290.0 | 12.95× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,630.1 | 280.0 | 12.96× faster |
| 3D vector length (norm) | pre-existing rows | 1,609.7 | 122.7 | 13.12× faster |
| 2D vector length (norm) | pre-existing rows | 1,615.3 | 122.4 | 13.20× faster |
| all | 3 elements | 2,877.8 | 212.7 | 13.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 1,100.0 | 13.64× faster |
| mean | 3 elements | 3,246.5 | 235.0 | 13.81× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,515.0 | 250.0 | 14.06× faster |
| unravel index | 1,024 elements | 14,602.2 | 1,024.5 | 14.25× faster |
| nansum | 3 elements, finite/NaN | 4,806.6 | 330.5 | 14.54× faster |
| argwhere | 3 elements | 2,789.0 | 191.1 | 14.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,645.2 | 1,450.1 | 14.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,120.1 | 270.0 | 15.26× faster |
| normalize | 3 elements | 2,475.6 | 157.0 | 15.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,200.0 | 950.0 | 16.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,000.5 | 1,000.0 | 16.00× faster |
| roll | 1,024 elements | 10,162.1 | 631.0 | 16.10× faster |
| random.randint | 3 elements | 8,306.1 | 500.5 | 16.60× faster |
| 3D vector normalization | pre-existing rows | 2,619.7 | 156.8 | 16.71× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 343,944.6 | 20,500.3 | 16.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,150.5 | 900.0 | 16.83× faster |
| Output reuse: mean | 8 × 3, float64 | 5,730.0 | 340.0 | 16.85× faster |
| tile | 3 elements | 3,897.0 | 231.0 | 16.87× faster |
| 2D vector normalization | pre-existing rows | 2,638.0 | 154.9 | 17.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,200.5 | 1,000.0 | 17.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,300.0 | 1,000.0 | 17.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 900.0 | 17.44× faster |
| linspace | 3 elements | 5,347.8 | 306.2 | 17.47× faster |
| Arguments: var correction | 8 × 3, float64 | 10,930.2 | 620.0 | 17.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,150.0 | 900.0 | 17.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 18,100.0 | 1,000.0 | 18.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,800.0 | 700.0 | 18.29× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,915.1 | 590.1 | 18.50× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,945.2 | 590.0 | 18.55× faster |
| Array protocol: contains | 3 int64 elements | 1,894.2 | 101.0 | 18.75× faster |
| nanmin | 3 elements, finite/NaN | 3,269.5 | 174.0 | 18.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 15,100.0 | 800.0 | 18.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,250.0 | 700.0 | 18.93× faster |
| unique: axis=0, return counts | 512 × 2 | 239,788.2 | 12,385.2 | 19.36× faster |
| nanmax | 3 elements, finite/NaN | 3,429.5 | 175.5 | 19.54× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,775.1 | 340.0 | 19.93× faster |
| Output reuse: std | 8 × 3, float64 | 13,460.1 | 660.0 | 20.39× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,470.1 | 560.0 | 20.48× faster |
| unique: axis=0, return index | 512 × 2 | 254,998.4 | 12,420.1 | 20.53× faster |
| Arguments: unique equal nan | 8 elements | 10,895.1 | 530.0 | 20.56× faster |
| Arguments: std correction | 8 × 3, float64 | 11,565.2 | 560.0 | 20.65× faster |
| Output reuse: var | 8 × 3, float64 | 13,720.2 | 660.0 | 20.79× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,605.2 | 550.0 | 21.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,950.0 | 700.0 | 21.36× faster |
| roll | 3 elements | 9,647.6 | 444.5 | 21.70× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,325.2 | 890.0 | 21.71× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 278,998.7 | 12,720.1 | 21.93× faster |
| unique: return counts | 8 elements | 11,420.2 | 520.0 | 21.96× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,150.5 | 600.0 | 25.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,400.5 | 600.0 | 25.67× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,075.3 | 860.0 | 25.67× faster |
| Arguments: unique options | 8 elements | 22,310.3 | 830.0 | 26.88× faster |
| unique | 3 elements | 9,100.0 | 329.3 | 27.63× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,650.5 | 600.0 | 27.75× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,650.0 | 600.0 | 29.42× faster |
| isclose | 3 elements | 17,919.7 | 553.0 | 32.40× faster |
| std | 3 elements | 12,343.7 | 329.0 | 37.52× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 55,425.7 | 1,000.0 | 55.43× faster |
| allclose | 3 elements | 20,918.8 | 348.5 | 60.03× faster |
| unique: axis=0, return index | 8 × 2 | 46,005.6 | 720.1 | 63.89× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 63,890.9 | 930.0 | 68.70× faster |
| unique: axis=0, return counts | 8 × 2 | 51,700.7 | 740.0 | 69.87× faster |
| cross | 3 elements | 21,277.3 | 175.6 | 121.17× faster |
| 3D vector cross product | pre-existing rows | 22,549.3 | 162.6 | 138.68× faster |
| Array protocol: repr | 3 int64 elements | 31,322.4 | 162.1 | 193.23× faster |
| coplanar | 4 points | 34,496.5 | 86.0 | 401.12× faster |
| coplanar | 1,024 points | 1,429,735.6 | 1,725.0 | 828.83× faster |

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

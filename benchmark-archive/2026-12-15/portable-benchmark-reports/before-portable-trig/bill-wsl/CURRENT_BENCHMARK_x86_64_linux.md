# nvarray full benchmark (x86_64, linux)

**2026-12-15 12:45 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1921/1997**
Median nvarray vs NumPy: **2.61× faster** · Average nvarray vs NumPy: **4.89× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 875.0 | 2,310.0 | 2.64× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 880.0 | 2,320.1 | 2.64× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 920.1 | 2,410.0 | 2.62× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 900.0 | 2,280.0 | 2.53× slower |
| ceil **NumPy wins** | 1,024 elements | 668.1 | 1,620.4 | 2.43× slower |
| trunc **NumPy wins** | 1,024 elements | 779.5 | 1,871.0 | 2.40× slower |
| floor **NumPy wins** | 1,024 elements | 709.7 | 1,695.1 | 2.39× slower |
| rint **NumPy wins** | 1,024 elements | 739.5 | 1,503.5 | 2.03× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,860.2 | 19,240.3 | 1.50× slower |
| log1p **NumPy wins** | 1,024 elements | 7,202.1 | 9,950.6 | 1.38× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,895.1 | 2,580.1 | 1.36× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,900.1 | 17,455.2 | 1.35× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,415.1 | 15,410.2 | 1.35× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 716.4 | 889.4 | 1.24× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 718.6 | 887.2 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 19,500.5 | 23,900.0 | 1.23× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,800.5 | 20,500.0 | 1.22× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 2,800.0 | 1.22× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,500.0 | 21,200.0 | 1.21× slower |
| random.rand **NumPy wins** | 1,024 elements | 5,824.1 | 7,030.1 | 1.21× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,500.0 | 21,100.5 | 1.21× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,800.0 | 21,400.0 | 1.20× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,310.1 | 11,175.1 | 1.20× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,200.0 | 1.20× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 729.3 | 874.9 | 1.20× slower |
| right shift **NumPy wins** | 1,024 elements | 821.1 | 981.7 | 1.20× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 704.3 | 838.7 | 1.19× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 796.8 | 941.8 | 1.18× slower |
| log **NumPy wins** | 1,024 elements | 5,565.6 | 6,548.1 | 1.18× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 763.9 | 895.7 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 20,400.0 | 23,700.5 | 1.16× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,695.1 | 12,365.2 | 1.16× slower |
| log2 **NumPy wins** | 1,024 elements | 5,761.1 | 6,655.1 | 1.16× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 832.4 | 957.7 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 20,550.5 | 23,600.5 | 1.15× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,762.1 | 7,727.1 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,300.0 | 20,900.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,300.0 | 20,800.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 20,900.0 | 23,700.0 | 1.13× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,305.1 | 9,395.2 | 1.13× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 780.8 | 882.0 | 1.13× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 800.0 | 900.0 | 1.12× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 784.0 | 881.9 | 1.12× slower |
| arctan **NumPy wins** | 1,024 elements | 6,039.1 | 6,793.1 | 1.12× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,900.0 | 17,800.0 | 1.12× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,510.1 | 8,390.1 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,800.0 | 21,001.0 | 1.12× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,100.0 | 15,701.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,900.0 | 19,900.5 | 1.11× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,350.5 | 15,800.0 | 1.10× slower |
| vecdot **NumPy wins** | 1,024 elements | 883.5 | 966.0 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,800.0 | 20,501.0 | 1.09× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,200.5 | 17,500.0 | 1.08× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 2,050.0 | 1.08× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,785.3 | 17,745.2 | 1.06× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,870.1 | 8,215.1 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,701.0 | 19,500.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 112.0 | 116.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 112.5 | 116.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 112.0 | 115.0 | 1.03× slower |
| power **NumPy wins** | 1,024 elements | 14,044.5 | 14,420.5 | 1.03× slower |
| pow **NumPy wins** | 1,024 elements | 15,483.5 | 15,894.5 | 1.03× slower |
| divide **NumPy wins** | 1,024 elements | 935.6 | 953.9 | 1.02× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,100.0 | 17,400.0 | 1.02× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,150.0 | 17,400.0 | 1.01× slower |
| mod **NumPy wins** | 3 elements | 417.4 | 423.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 79.2 | 80.2 | 1.01× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,685.2 | 9,790.2 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 114.5 | 115.5 | 1.01× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 22,010.3 | 22,180.3 | 1.01× slower |
| isfinite **NumPy wins** | 1,024 elements | 677.5 | 680.0 | 1.00× slower |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 180.0 | 180.0 | same speed |
| Arguments: round decimals | 512 × 3, float64 | 4,710.1 | 4,695.1 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 79.8 | 79.5 | 1.00× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,450.5 | 13,300.0 | 1.01× faster |
| expm1 | 1,024 elements | 5,773.1 | 5,706.1 | 1.01× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,570.0 | 1,550.0 | 1.01× faster |
| integer equal | 1,024 elements, int64 | 706.1 | 694.8 | 1.02× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 13,900.0 | 13,500.0 | 1.03× faster |
| Array method: tolist | 1,024 elements | 24,083.3 | 23,117.3 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,470.3 | 21,545.3 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 126,945.3 | 121,551.2 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 107,214.5 | 101,938.4 | 1.05× faster |
| exp | 1,024 elements | 5,617.6 | 5,327.1 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Array method: tolist | 3 elements | 202.4 | 191.5 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 180.0 | 170.0 | 1.06× faster |
| left shift | 1,024 elements | 765.3 | 720.6 | 1.06× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 800.0 | 1.06× faster |
| integer not equal | 1,024 elements, int64 | 663.9 | 624.4 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 427.9 | 401.3 | 1.07× faster |
| logical not | 1,024 elements | 1,163.7 | 1,074.0 | 1.08× faster |
| pow | 3 elements | 458.7 | 421.4 | 1.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,000.0 | 2,750.5 | 1.09× faster |
| Array method: transpose | 3 elements | 286.5 | 262.5 | 1.09× faster |
| random.uniform | 1,024 elements | 7,768.1 | 7,105.6 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 257.2 | 234.9 | 1.09× faster |
| operator.left shift | 1,024 elements | 753.7 | 688.3 | 1.10× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 690.0 | 1.10× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| integer operator.not equal | 1,024 elements, int64 | 738.0 | 663.2 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| fmin | 1,024 elements | 901.0 | 806.0 | 1.12× faster |
| log1p | 3 elements | 466.0 | 416.5 | 1.12× faster |
| true divide | 1,024 elements | 1,044.5 | 933.2 | 1.12× faster |
| integer operator.equal | 1,024 elements, int64 | 738.4 | 659.7 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 313.5 | 278.0 | 1.13× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,505.1 | 7,530.1 | 1.13× faster |
| Array method: tobytes | 3 elements | 148.3 | 131.0 | 1.13× faster |
| Output reuse: log1p | 8 × 3, float64 | 600.0 | 530.0 | 1.13× faster |
| power | 3 elements | 417.5 | 368.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 299.0 | 263.0 | 1.14× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,245.1 | 5,485.1 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 104,091.4 | 91,407.3 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 205.0 | 180.0 | 1.14× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,440.0 | 2,140.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,476.3 | 2,170.5 | 1.14× faster |
| Output reuse: log | 8 × 3, float64 | 560.0 | 490.1 | 1.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,800.0 | 1.14× faster |
| interp | 1,024 elements | 6,030.1 | 5,271.6 | 1.14× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,600.1 | 3,980.1 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 83,893.2 | 72,329.5 | 1.16× faster |
| fmin.different | 1,024 elements | 826.5 | 710.5 | 1.16× faster |
| Output reuse: arctan | 8 × 3, float64 | 560.0 | 480.0 | 1.17× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,500.0 | 1,280.0 | 1.17× faster |
| arctan2 | 1,024 elements | 15,196.2 | 12,966.2 | 1.17× faster |
| bincount | 1,024 elements | 1,320.0 | 1,124.5 | 1.17× faster |
| fmax | 1,024 elements | 887.0 | 751.5 | 1.18× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,480.0 | 1,250.0 | 1.18× faster |
| divmod | 1,024 elements | 9,733.1 | 8,214.4 | 1.18× faster |
| Output reuse: exp | 512 × 3, float64 | 7,575.1 | 6,350.1 | 1.19× faster |
| remainder | 1,024 elements | 7,389.3 | 6,167.8 | 1.20× faster |
| around.decimals | 1,024 elements | 4,367.6 | 3,638.0 | 1.20× faster |
| round | 1,024 elements | 1,814.9 | 1,494.1 | 1.21× faster |
| remainder | 3 elements | 403.4 | 331.0 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 3,100.5 | 1.23× faster |
| Array method: reshape | 1,024 elements | 248.7 | 202.7 | 1.23× faster |
| Output reuse: exp | 8 × 3, float64 | 540.0 | 440.0 | 1.23× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 440.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 227.5 | 184.0 | 1.24× faster |
| Output reuse: log2 | 8 × 3, float64 | 570.0 | 460.0 | 1.24× faster |
| round.decimals | 1,024 elements | 4,540.6 | 3,662.1 | 1.24× faster |
| Output reuse: log10 | 8 × 3, float64 | 620.0 | 500.0 | 1.24× faster |
| arccos | 1,024 elements | 6,657.1 | 5,348.0 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,200.0 | 1.25× faster |
| Output reuse: arcsin | 8 × 3, float64 | 600.0 | 480.0 | 1.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,320.0 | 3,435.0 | 1.26× faster |
| around | 1,024 elements | 1,820.5 | 1,439.5 | 1.26× faster |
| Output reuse: square | 8 × 3, float64 | 430.0 | 340.0 | 1.26× faster |
| trunc | 3 elements | 433.0 | 339.0 | 1.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,729.3 | 14,612.2 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 890.0 | 690.0 | 1.29× faster |
| square | 3 elements | 433.5 | 334.5 | 1.30× faster |
| floor divide | 1,024 elements | 8,679.4 | 6,694.2 | 1.30× faster |
| log10 | 1,024 elements | 8,656.6 | 6,676.6 | 1.30× faster |
| isinf | 1,024 elements | 713.5 | 550.0 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,826.5 | 2,176.3 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,390.0 | 1,070.0 | 1.30× faster |
| unique | 1,024 elements | 12,189.2 | 9,370.7 | 1.30× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 600.0 | 460.0 | 1.30× faster |
| logical and | 1,024 elements | 1,605.8 | 1,215.3 | 1.32× faster |
| Output reuse: isnan | 512 × 3, float64 | 740.0 | 560.0 | 1.32× faster |
| flip | 1,024 elements | 564.0 | 426.0 | 1.32× faster |
| not equal | 1,024 elements | 591.8 | 446.3 | 1.33× faster |
| add | 1,024 elements | 710.6 | 535.0 | 1.33× faster |
| Array method: ravel | 1,024 elements | 176.1 | 132.2 | 1.33× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 2,700.0 | 1.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 4,800.0 | 1.33× faster |
| Array method: ravel | 3 elements | 190.8 | 143.1 | 1.33× faster |
| squeeze | 1 × 3 | 355.0 | 266.0 | 1.33× faster |
| floor divide | 3 elements | 418.3 | 311.5 | 1.34× faster |
| Output reuse: trunc | 8 × 3, float64 | 470.0 | 350.0 | 1.34× faster |
| Output reuse: floor divide | 8 × 3, float64 | 860.0 | 640.1 | 1.34× faster |
| integer maximum | 1,024 elements, int64 | 764.8 | 559.0 | 1.37× faster |
| subtract | 1,024 elements | 781.6 | 570.9 | 1.37× faster |
| integer minimum | 1,024 elements, int64 | 765.7 | 558.0 | 1.37× faster |
| vector norm: ord=3, axis=0 | 512 elements | 11,770.1 | 8,540.1 | 1.38× faster |
| logical xor | 1,024 elements | 1,599.0 | 1,159.2 | 1.38× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 11,795.2 | 8,540.1 | 1.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,520.1 | 1,100.0 | 1.38× faster |
| Output reuse: less | 512 × 3, float64 | 1,010.0 | 730.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,300.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,300.0 | 1.38× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,005.0 | 725.0 | 1.39× faster |
| less equal | 1,024 elements | 620.6 | 447.5 | 1.39× faster |
| equal | 1,024 elements | 640.4 | 461.0 | 1.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 4,600.0 | 1.39× faster |
| Output reuse: signbit | 512 × 3, float64 | 710.0 | 510.0 | 1.39× faster |
| greater | 1,024 elements | 633.3 | 454.1 | 1.39× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,020.0 | 730.0 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,160.0 | 830.0 | 1.40× faster |
| zeros | 1,024 elements | 319.8 | 228.6 | 1.40× faster |
| less | 1,024 elements | 628.5 | 449.2 | 1.40× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,500.0 | 1.40× faster |
| nvarray | 3 elements | 201.4 | 143.3 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 450.0 | 320.0 | 1.41× faster |
| isnan | 1,024 elements | 609.5 | 433.0 | 1.41× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,015.1 | 720.0 | 1.41× faster |
| zeros | 3 elements | 203.7 | 144.4 | 1.41× faster |
| Output reuse: equal | 512 × 3, float64 | 1,030.0 | 730.0 | 1.41× faster |
| greater equal | 1,024 elements | 638.1 | 452.2 | 1.41× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 290.0 | 1.41× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,020.0 | 720.1 | 1.42× faster |
| atleast 1d | 1,024 elements | 361.5 | 255.0 | 1.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,484.3 | 13,732.2 | 1.42× faster |
| Array method: reshape | 3 elements | 247.9 | 174.7 | 1.42× faster |
| fromiter | 1,024 elements | 20,261.8 | 14,275.2 | 1.42× faster |
| Output reuse: power | 8 × 3, float64 | 1,000.0 | 700.1 | 1.43× faster |
| sqrt | 1,024 elements | 1,114.5 | 779.1 | 1.43× faster |
| flip | 3 elements | 560.0 | 390.0 | 1.44× faster |
| empty | 1,024 elements | 224.2 | 156.0 | 1.44× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,770.0 | 1,230.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 840.0 | 580.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 3,100.0 | 1.45× faster |
| Output reuse: greater | 512 × 3, float64 | 1,060.1 | 730.0 | 1.45× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 420.0 | 1.45× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,060.2 | 8,260.2 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 4,100.0 | 1.46× faster |
| Arguments: fromiter count | 512 Python integers | 10,910.2 | 7,440.1 | 1.47× faster |
| Array method: prod | 1,024 elements | 1,787.0 | 1,217.5 | 1.47× faster |
| Output reuse: sign | 512 × 3, float64 | 1,750.0 | 1,190.0 | 1.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,700.0 | 1,155.0 | 1.47× faster |
| float64 | scalar 1,024 | 199.5 | 135.5 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,385.0 | 940.1 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 3,050.0 | 1.48× faster |
| float64 | scalar 3 | 201.5 | 136.5 | 1.48× faster |
| empty | 3 elements | 199.3 | 134.8 | 1.48× faster |
| Output reuse: sinh | 8 × 3, float64 | 710.1 | 480.0 | 1.48× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,390.0 | 1,615.0 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 2,500.0 | 1.48× faster |
| Output reuse: invert | 512 × 3, int64 | 740.0 | 500.0 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 445.0 | 300.0 | 1.48× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,100.0 | 740.0 | 1.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| Output reuse: divide | 512 × 3, float64 | 1,565.1 | 1,040.0 | 1.50× faster |
| signbit | 1,024 elements | 616.5 | 407.0 | 1.51× faster |
| multiply | 1,024 elements | 795.7 | 524.6 | 1.52× faster |
| where(condition): 1d | 8 elements | 410.0 | 270.0 | 1.52× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,250.0 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,140.0 | 750.0 | 1.52× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,600.0 | 1,050.0 | 1.52× faster |
| sign | 1,024 elements | 1,230.2 | 802.3 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,000.0 | 2,600.0 | 1.54× faster |
| iterable | 3 elements | 182.5 | 118.5 | 1.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,140.0 | 740.0 | 1.54× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,110.0 | 720.1 | 1.54× faster |
| iterable | 1,024 elements | 183.5 | 119.0 | 1.54× faster |
| nvarray | 1,024 elements | 307.6 | 199.4 | 1.54× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 1,000.0 | 1.55× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 55,395.8 | 35,735.5 | 1.55× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,135.0 | 730.0 | 1.55× faster |
| Array method: astype | 1,024 elements | 831.1 | 533.6 | 1.56× faster |
| Arguments: take clip | 512 × 3, float64 | 2,900.1 | 1,860.0 | 1.56× faster |
| minimum | 1,024 elements | 723.3 | 463.6 | 1.56× faster |
| square | 1,024 elements | 749.0 | 479.5 | 1.56× faster |
| hypot | 1,024 elements | 9,531.7 | 6,094.7 | 1.56× faster |
| maximum | 1,024 elements | 733.8 | 466.1 | 1.57× faster |
| sqrt out | 512 elements | 820.0 | 520.0 | 1.58× faster |
| random.seed | seed value | 1,623.0 | 1,029.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| atleast 1d | 3 elements | 362.5 | 228.5 | 1.59× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 11,400.0 | 1.61× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,800.0 | 1.61× faster |
| Array method: flatten | 3 elements | 270.0 | 168.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 812.6 | 505.5 | 1.61× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,870.1 | 1,785.0 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 900.0 | 1.61× faster |
| Array method: copy | 3 elements | 268.8 | 165.8 | 1.62× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 57,770.7 | 35,570.5 | 1.62× faster |
| mod | 1,024 elements | 9,856.2 | 6,067.3 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 2,400.0 | 1.62× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,240.0 | 760.1 | 1.63× faster |
| rad2deg | 3 elements | 364.0 | 222.9 | 1.63× faster |
| degrees | 3 elements | 362.9 | 221.6 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,540.0 | 940.0 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,100.5 | 2,500.0 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,305.0 | 1,400.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 1,000.0 | 1.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.5 | 1,000.0 | 1.65× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,150.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 2,600.0 | 1.65× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 2,900.0 | 1.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 18,800.0 | 11,350.0 | 1.66× faster |
| take | 1,024 elements | 2,351.0 | 1,418.0 | 1.66× faster |
| Output reuse: isfinite | 512 × 3, float64 | 780.0 | 470.0 | 1.66× faster |
| deg2rad | 3 elements | 364.2 | 219.0 | 1.66× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,465.2 | 7,480.1 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,085.0 | 650.1 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,100.5 | 15,000.0 | 1.67× faster |
| integer operator.multiply | 1,024 elements, int64 | 868.6 | 518.4 | 1.68× faster |
| concatenate | 1,024 elements | 1,176.0 | 701.0 | 1.68× faster |
| radians | 3 elements | 368.1 | 218.7 | 1.68× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 950.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,900.0 | 1.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 930.0 | 550.0 | 1.69× faster |
| concatenate | 3 elements | 711.5 | 420.0 | 1.69× faster |
| array | 3 elements | 370.6 | 218.5 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,650.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| multiply | 3 elements | 382.3 | 224.7 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,300.0 | 3,700.0 | 1.70× faster |
| atleast 2d | 1,024 elements | 598.5 | 351.5 | 1.70× faster |
| Output reuse: arccos | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| Arguments: transpose axes | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| add | 3 elements | 396.4 | 232.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 30,700.0 | 17,900.0 | 1.72× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,030.0 | 600.0 | 1.72× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,020.1 | 2,340.0 | 1.72× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,302.2 | 3,079.2 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,800.0 | 1.72× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 62,680.8 | 36,385.5 | 1.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,600.0 | 1.73× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| log2 | 3 elements | 398.5 | 229.5 | 1.74× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,115.1 | 6,960.1 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,750.0 | 5,600.0 | 1.74× faster |
| Arguments: bincount weights | 8 elements | 610.0 | 350.0 | 1.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,200.0 | 17,900.0 | 1.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,300.0 | 14,500.0 | 1.74× faster |
| subtract | 3 elements | 395.1 | 225.9 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| sinh | 1,024 elements | 11,743.7 | 6,709.6 | 1.75× faster |
| atleast 2d | 3 elements | 599.5 | 341.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,400.0 | 2,500.0 | 1.76× faster |
| where(condition): 1d | 512 elements | 1,410.0 | 800.0 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 520.0 | 295.0 | 1.76× faster |
| log10 | 3 elements | 406.5 | 230.0 | 1.77× faster |
| Arguments: transpose axes | 8 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| Arguments: fromiter count | 8 Python integers | 920.0 | 520.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 5,700.0 | 1.77× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 25,901.0 | 14,600.5 | 1.77× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,100.0 | 14,700.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 20,800.0 | 11,700.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 2,700.0 | 1.78× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,120.0 | 630.0 | 1.78× faster |
| fabs | 3 elements | 433.5 | 243.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,800.5 | 5,500.5 | 1.78× faster |
| Array method: max | 1,024 elements | 880.2 | 493.6 | 1.78× faster |
| Output reuse: negative | 512 × 3, float64 | 840.0 | 470.0 | 1.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 32,080.4 | 17,945.2 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,300.0 | 2,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,300.0 | 2,400.0 | 1.79× faster |
| fromiter | 3 elements | 753.5 | 420.0 | 1.79× faster |
| Array method: min | 1,024 elements | 974.2 | 542.5 | 1.80× faster |
| integer absolute | 1,024 elements, int64 | 689.8 | 383.9 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,000.0 | 1.80× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 64,410.8 | 35,775.4 | 1.80× faster |
| copysign | 3 elements | 481.0 | 266.5 | 1.80× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 375.5 | 207.7 | 1.81× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 850.0 | 470.0 | 1.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| empty like | 3 elements | 348.0 | 192.0 | 1.81× faster |
| integer abs | 1,024 elements, int64 | 690.3 | 380.4 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,600.0 | 11,900.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.0 | 5,600.0 | 1.82× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,805.0 | 1,540.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,100.0 | 2,250.0 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,900.0 | 14,200.0 | 1.82× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,515.1 | 2,465.1 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 900.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| true divide | 3 elements | 401.9 | 219.2 | 1.83× faster |
| logical xor | 3 elements | 399.8 | 217.7 | 1.84× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 790.0 | 430.0 | 1.84× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 796.9 | 433.7 | 1.84× faster |
| logical or | 3 elements | 402.1 | 218.4 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,050.5 | 2,200.0 | 1.84× faster |
| integer negative | 1,024 elements, int64 | 610.2 | 331.4 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| integer operator.subtract | 1,024 elements, int64 | 741.9 | 402.4 | 1.84× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,180.0 | 640.0 | 1.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 2,600.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,600.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,500.0 | 11,600.0 | 1.85× faster |
| var | 1,024 elements | 12,727.2 | 6,861.6 | 1.85× faster |
| divide | 3 elements | 387.5 | 208.9 | 1.85× faster |
| var | 3 elements | 10,203.1 | 5,494.6 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: abs | 512 × 3, float64 | 910.1 | 490.0 | 1.86× faster |
| bincount | 3 elements | 454.0 | 244.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,350.5 | 12,000.0 | 1.86× faster |
| expm1 | 3 elements | 458.5 | 246.0 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,905.2 | 6,380.1 | 1.87× faster |
| Array protocol: unpickle | 3 int64 elements | 4,828.5 | 2,587.6 | 1.87× faster |
| repeat | 1,024 elements | 2,853.0 | 1,527.5 | 1.87× faster |
| 3D vector subtraction | pre-existing rows | 389.8 | 208.6 | 1.87× faster |
| rint | 3 elements | 406.5 | 217.5 | 1.87× faster |
| normalize | 1,024 elements | 3,144.9 | 1,682.4 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,250.0 | 14,000.0 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| sin out | 8 elements | 450.0 | 240.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| frombuffer.writable | 3 elements | 303.0 | 161.5 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,664.1 | 885.0 | 1.88× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,200.0 | 1,700.0 | 1.88× faster |
| integer power | 3 elements, int64 | 379.3 | 201.4 | 1.88× faster |
| fmin | 3 elements | 487.5 | 258.5 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,800.0 | 1.89× faster |
| Output reuse: add | 512 × 3, float64 | 1,190.0 | 630.0 | 1.89× faster |
| integer operator.absolute | 1,024 elements, int64 | 718.1 | 379.4 | 1.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: cos | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 26,200.0 | 13,800.0 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 950.0 | 500.0 | 1.90× faster |
| sqrt out | 8 elements | 400.0 | 210.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,301.0 | 13,800.0 | 1.91× faster |
| isscalar | 3 elements | 856.5 | 449.0 | 1.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 29,965.4 | 15,705.2 | 1.91× faster |
| 3D vector addition | pre-existing rows | 393.2 | 206.0 | 1.91× faster |
| 2D vector subtraction | pre-existing rows | 389.6 | 204.0 | 1.91× faster |
| arctan | 3 elements | 416.5 | 218.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.5 | 2,300.0 | 1.91× faster |
| integer pow | 3 elements, int64 | 375.8 | 196.2 | 1.92× faster |
| 2D vector addition | pre-existing rows | 387.6 | 202.3 | 1.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 390.4 | 203.7 | 1.92× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,800.0 | 1.92× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,170.0 | 610.1 | 1.92× faster |
| sinh | 3 elements | 421.0 | 219.5 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,700.0 | 2,450.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 470.0 | 245.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,600.0 | 5,000.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,500.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,800.5 | 2,500.0 | 1.92× faster |
| bitwise xor | 1,024 elements | 736.5 | 383.4 | 1.92× faster |
| bitwise or | 1,024 elements | 736.5 | 383.1 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,600.0 | 1.92× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 790.0 | 410.0 | 1.93× faster |
| where(condition): 2d | 8 × 2 | 695.0 | 360.0 | 1.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 814.1 | 421.6 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,700.0 | 11,750.5 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 580.0 | 300.0 | 1.93× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 580.0 | 300.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 445.0 | 230.0 | 1.93× faster |
| bitwise and | 1,024 elements | 744.9 | 384.8 | 1.94× faster |
| integer add | 1,024 elements, int64 | 711.6 | 367.1 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,500.0 | 4,900.0 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| log | 3 elements | 491.5 | 253.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,500.5 | 9,000.0 | 1.94× faster |
| integer operator.add | 1,024 elements, int64 | 794.1 | 408.2 | 1.95× faster |
| integer subtract | 1,024 elements, int64 | 712.9 | 366.1 | 1.95× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.5 | 2,000.0 | 1.95× faster |
| isscalar | 1,024 elements | 837.0 | 428.5 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 2,300.0 | 1.96× faster |
| Output reuse: ceil | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 30,160.4 | 15,385.2 | 1.96× faster |
| exp | 3 elements | 471.0 | 239.5 | 1.97× faster |
| arcsin | 3 elements | 473.0 | 240.5 | 1.97× faster |
| diagonal | 32 × 32 | 921.5 | 468.0 | 1.97× faster |
| operator.xor | 1,024 elements | 686.9 | 348.5 | 1.97× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 13,601.0 | 6,900.0 | 1.97× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 350.0 | 1.97× faster |
| Output reuse: divide | 8 × 3, float64 | 710.0 | 360.0 | 1.97× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| ndim | 1,024 elements | 285.5 | 144.5 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,450.5 | 2,250.5 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 410.2 | 206.8 | 1.98× faster |
| Output reuse: sinh | 512 × 3, float64 | 18,045.2 | 9,070.1 | 1.99× faster |
| fmax | 3 elements | 525.5 | 264.0 | 1.99× faster |
| bitwise invert | 1,024 elements | 632.7 | 317.6 | 1.99× faster |
| ndim | 3 elements | 287.0 | 144.0 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,200.0 | 6,600.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 450.0 | 225.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,101.0 | 11,050.0 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,460.1 | 730.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,800.5 | 900.0 | 2.00× faster |
| bitwise or | 3 elements | 393.1 | 196.3 | 2.00× faster |
| matmul | 1,024 elements | 914.1 | 453.6 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,400.5 | 11,600.0 | 2.02× faster |
| Array method: astype | 3 elements | 366.6 | 181.7 | 2.02× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 2,600.0 | 2.02× faster |
| empty like | 1,024 elements | 365.0 | 180.5 | 2.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,050.0 | 2,000.0 | 2.02× faster |
| squeeze | 1 × 16 × 64 | 362.0 | 178.5 | 2.03× faster |
| Output reuse: multiply | 8 × 3, float64 | 710.0 | 350.0 | 2.03× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 340.0 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,800.0 | 13,200.0 | 2.03× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,845.1 | 1,400.0 | 2.03× faster |
| arctan2 | 3 elements | 431.2 | 211.9 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,800.0 | 2.04× faster |
| logical or | 1,024 elements | 1,599.8 | 785.3 | 2.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| Arguments: take clip | 8 × 3, float64 | 1,420.0 | 695.1 | 2.04× faster |
| bitwise not | 1,024 elements | 642.7 | 314.4 | 2.04× faster |
| Output reuse: abs | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| Output reuse: concatenate | 8 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Output reuse: isnan | 8 × 3, float64 | 440.0 | 215.0 | 2.05× faster |
| in-place mod | 1,024 elements | 8,200.0 | 4,000.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,000.0 | 11,200.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,100.0 | 9,300.0 | 2.05× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,949.7 | 3,869.9 | 2.05× faster |
| size | 3 elements | 325.0 | 158.0 | 2.06× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 31,860.4 | 15,480.2 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,200.0 | 9,800.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,400.0 | 1,160.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,350.0 | 5,000.0 | 2.07× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,200.0 | 9,750.5 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 23,000.5 | 11,100.0 | 2.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 6,700.0 | 2.07× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,390.0 | 670.0 | 2.07× faster |
| tan | 3 elements | 375.4 | 180.7 | 2.08× faster |
| diagonal | 1 × 3 | 886.0 | 426.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 2,500.0 | 2.08× faster |
| sin | 3 elements | 376.1 | 180.8 | 2.08× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,915.0 | 1,400.0 | 2.08× faster |
| isinf | 3 elements | 418.0 | 200.0 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,600.0 | 13,201.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.5 | 2,150.5 | 2.09× faster |
| Output reuse: stack | 512 × 3, float64 | 7,430.1 | 3,550.1 | 2.09× faster |
| Array method: copy | 1,024 elements | 469.3 | 224.1 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| Output reuse: positive | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| Output reuse: invert | 8 × 3, int64 | 440.0 | 210.0 | 2.10× faster |
| 3D vector component-wise division | pre-existing rows | 383.5 | 182.8 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| 2D vector component-wise division | pre-existing rows | 377.3 | 179.5 | 2.10× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,400.0 | 7,800.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| right shift | 3 elements | 381.7 | 181.2 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 24,650.5 | 11,700.0 | 2.11× faster |
| where(condition): 2d | 512 × 2 | 4,980.1 | 2,360.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: sin | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| integer operator.negative | 1,024 elements, int64 | 685.8 | 324.6 | 2.11× faster |
| dot | 1,024 elements | 725.7 | 342.7 | 2.12× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,020.1 | 2,370.1 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,500.0 | 2.12× faster |
| arcsinh | 3 elements | 502.5 | 237.0 | 2.12× faster |
| integer remainder | 1,024 elements, int64 | 7,475.5 | 3,524.7 | 2.12× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 579.5 | 273.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| negative | 1,024 elements | 623.0 | 293.1 | 2.13× faster |
| Array method: flatten | 1,024 elements | 482.2 | 226.8 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,490.0 | 700.1 | 2.13× faster |
| signbit | 3 elements | 438.5 | 206.0 | 2.13× faster |
| frombuffer | 1,024 elements | 355.5 | 167.0 | 2.13× faster |
| integer mod | 1,024 elements, int64 | 7,482.5 | 3,514.6 | 2.13× faster |
| hypot | 3 elements | 410.9 | 192.9 | 2.13× faster |
| integer greater | 3 elements, int64 | 400.6 | 187.9 | 2.13× faster |
| Output reuse: concatenate | 512 × 3, float64 | 4,990.1 | 2,340.0 | 2.13× faster |
| integer equal | 3 elements, int64 | 406.9 | 190.8 | 2.13× faster |
| integer less equal | 3 elements, int64 | 392.9 | 184.2 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| integer greater equal | 3 elements, int64 | 400.0 | 187.4 | 2.13× faster |
| integer less | 3 elements, int64 | 384.3 | 180.0 | 2.14× faster |
| Output reuse: isinf | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,891.6 | 3,688.9 | 2.14× faster |
| size | 1,024 elements | 337.0 | 157.5 | 2.14× faster |
| copy | 3 elements | 564.0 | 263.5 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 210.1 | 2.14× faster |
| operator.divmod | 3 elements | 952.9 | 444.8 | 2.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 900.0 | 420.0 | 2.14× faster |
| logical and | 3 elements | 405.5 | 189.2 | 2.14× faster |
| logical not | 3 elements | 366.0 | 170.5 | 2.15× faster |
| left shift | 3 elements | 396.4 | 184.6 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,900.0 | 4,600.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 650.0 | 2.15× faster |
| maximum | 3 elements | 409.6 | 190.1 | 2.15× faster |
| integer remainder | 3 elements, int64 | 396.8 | 183.9 | 2.16× faster |
| minimum | 3 elements | 413.7 | 191.6 | 2.16× faster |
| cos | 3 elements | 393.2 | 182.1 | 2.16× faster |
| Output reuse: clip | 512 × 3, float64 | 3,110.0 | 1,440.1 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 2,450.5 | 2.16× faster |
| integer mod | 3 elements, int64 | 396.8 | 183.4 | 2.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,451.0 | 11,301.0 | 2.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,600.0 | 2.17× faster |
| arccos | 3 elements | 381.1 | 175.8 | 2.17× faster |
| frombuffer | 3 elements | 361.0 | 166.5 | 2.17× faster |
| not equal | 3 elements | 399.3 | 184.1 | 2.17× faster |
| bitwise and | 3 elements | 393.5 | 181.4 | 2.17× faster |
| cumprod | 1,024 elements | 5,591.2 | 2,574.4 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 403.1 | 185.4 | 2.17× faster |
| isfinite | 3 elements | 442.5 | 203.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,401.0 | 10,300.0 | 2.17× faster |
| Output reuse: tan | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| integer divide | 1,024 elements, int64 | 2,360.8 | 1,081.7 | 2.18× faster |
| integer divmod | 3 elements, int64 | 919.3 | 421.2 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,700.0 | 4,900.0 | 2.18× faster |
| random.randint | 1,024 elements | 12,963.7 | 5,936.1 | 2.18× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,382.3 | 632.7 | 2.18× faster |
| integer true divide | 1,024 elements, int64 | 2,343.2 | 1,072.1 | 2.19× faster |
| fmin.different | 3 elements | 447.0 | 204.5 | 2.19× faster |
| Output reuse: left shift | 8 × 3, int64 | 765.1 | 350.0 | 2.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,750.0 | 800.0 | 2.19× faster |
| floor | 3 elements | 412.4 | 188.5 | 2.19× faster |
| less | 3 elements | 405.9 | 185.5 | 2.19× faster |
| Output reuse: negative | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| integer add | 3 elements, int64 | 378.9 | 172.9 | 2.19× faster |
| integer subtract | 3 elements, int64 | 378.8 | 172.8 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,600.0 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,600.0 | 2.19× faster |
| nonzero | 1,024 elements | 3,155.0 | 1,437.5 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 16,901.0 | 7,700.5 | 2.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,100.0 | 4,600.0 | 2.20× faster |
| integer positive | 3 elements, int64 | 364.4 | 165.8 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,900.5 | 4,500.0 | 2.20× faster |
| equal | 3 elements | 407.6 | 185.2 | 2.20× faster |
| isnan | 3 elements | 424.0 | 192.5 | 2.20× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,850.0 | 2,200.0 | 2.20× faster |
| Array protocol: pickle | 3 int64 elements | 7,293.8 | 3,308.2 | 2.20× faster |
| ceil | 3 elements | 396.5 | 179.8 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,725.0 | 2,140.0 | 2.21× faster |
| Output reuse: vecdot | 8 × 3, float64 | 940.0 | 425.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,700.0 | 9,800.0 | 2.21× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,550.0 | 700.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,850.0 | 10,300.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,900.0 | 8,500.0 | 2.22× faster |
| operator.matmul | 1,024 elements | 861.5 | 387.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,200.5 | 2.23× faster |
| integer power | 1,024 elements, int64 | 1,955.7 | 878.2 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,200.0 | 2.23× faster |
| Output reuse: right shift | 8 × 3, int64 | 780.0 | 350.0 | 2.23× faster |
| bitwise xor | 3 elements | 405.9 | 182.1 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| arange | 3 elements | 469.8 | 210.5 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,800.0 | 2,150.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,700.5 | 13,300.0 | 2.23× faster |
| squared distance | 1,024 elements | 1,695.0 | 758.0 | 2.24× faster |
| sign | 3 elements | 377.3 | 168.7 | 2.24× faster |
| integer not equal | 3 elements, int64 | 400.0 | 178.4 | 2.24× faster |
| positive | 3 elements | 363.3 | 162.0 | 2.24× faster |
| bitwise not | 3 elements | 364.4 | 162.4 | 2.24× faster |
| Arguments: tobytes order | 8 × 3, float64 | 460.0 | 205.0 | 2.24× faster |
| integer multiply | 3 elements, int64 | 388.1 | 172.8 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 400.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,850.0 | 2,600.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 3,200.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| integer pow | 1,024 elements, int64 | 1,960.5 | 871.1 | 2.25× faster |
| bitwise invert | 3 elements | 363.7 | 161.6 | 2.25× faster |
| array split | 1,024 elements | 9,062.6 | 4,026.1 | 2.25× faster |
| integer absolute | 3 elements, int64 | 369.0 | 163.9 | 2.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,150.0 | 4,500.0 | 2.26× faster |
| integer operator.invert | 1,024 elements, int64 | 647.5 | 287.0 | 2.26× faster |
| greater | 3 elements | 423.2 | 187.5 | 2.26× faster |
| Output reuse: fabs | 8 × 3, float64 | 475.0 | 210.0 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,400.5 | 9,900.5 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| integer abs | 3 elements, int64 | 369.7 | 163.0 | 2.27× faster |
| arange | 1,024 elements | 748.5 | 330.0 | 2.27× faster |
| integer operator.power | 1,024 elements, int64 | 2,074.8 | 914.2 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,250.5 | 9,800.0 | 2.27× faster |
| inner | 1,024 elements | 923.5 | 405.0 | 2.28× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,505.1 | 660.0 | 2.28× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,620.0 | 710.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.5 | 1,400.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,450.5 | 13,300.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,400.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,400.0 | 2.29× faster |
| column stack | 1,024 elements | 3,128.0 | 1,364.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.5 | 1,700.0 | 2.29× faster |
| interp.periodic | 1,024 elements | 35,446.0 | 15,431.7 | 2.30× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,601.2 | 1,132.1 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,300.0 | 2.30× faster |
| invert | 3 elements | 372.8 | 161.7 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| integer maximum | 3 elements, int64 | 405.7 | 175.8 | 2.31× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,050.5 | 6,950.5 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,600.0 | 11,500.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 26,600.5 | 11,500.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,900.0 | 2.32× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,155.0 | 930.1 | 2.32× faster |
| less equal | 3 elements | 432.7 | 186.6 | 2.32× faster |
| integer minimum | 3 elements, int64 | 406.7 | 175.0 | 2.32× faster |
| integer negative | 3 elements, int64 | 383.7 | 164.6 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,100.0 | 900.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| copy | 1,024 elements | 826.0 | 354.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.5 | 1,800.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,500.0 | 11,350.5 | 2.33× faster |
| greater equal | 3 elements | 431.7 | 184.6 | 2.34× faster |
| operator.floordiv | 1,024 elements | 7,504.1 | 3,207.7 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,000.0 | 9,401.0 | 2.34× faster |
| abs | 1,024 elements | 658.0 | 281.1 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,000.5 | 11,100.0 | 2.34× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,390.0 | 1,020.0 | 2.34× faster |
| integer operator.power | 3 elements, int64 | 451.1 | 192.3 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,550.5 | 11,300.0 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 3,100.0 | 2.35× faster |
| integer operator.bitwise or | 3 elements, int64 | 454.5 | 193.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,650.5 | 11,300.0 | 2.36× faster |
| divmod | 3 elements | 948.5 | 402.1 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 335.7 | 142.1 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,200.0 | 2.36× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 300.0 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,350.0 | 3,100.0 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| Array method: all | 1,024 elements | 1,603.3 | 672.8 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: take | 8 × 3, float64 | 2,150.0 | 900.0 | 2.39× faster |
| absolute | 1,024 elements | 672.8 | 281.3 | 2.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,900.0 | 3,300.0 | 2.39× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,895.1 | 2,460.1 | 2.40× faster |
| frombuffer.writable | 1,024 elements | 387.0 | 161.5 | 2.40× faster |
| squared length | 1,024 elements | 824.5 | 343.7 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| sqrt | 3 elements | 369.2 | 153.7 | 2.40× faster |
| absolute | 3 elements | 368.9 | 153.1 | 2.41× faster |
| invert | 1,024 elements | 689.7 | 286.1 | 2.41× faster |
| abs | 3 elements | 369.6 | 152.9 | 2.42× faster |
| operator.floordiv | 3 elements | 427.5 | 176.7 | 2.42× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 16,701.0 | 6,900.0 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D vector absolute value | pre-existing rows | 339.8 | 139.8 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,500.0 | 3,900.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,450.5 | 5,100.0 | 2.44× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,400.5 | 1,800.0 | 2.44× faster |
| split | 1,024 elements | 10,160.6 | 4,155.1 | 2.45× faster |
| integer operator.less equal | 3 elements, int64 | 452.6 | 185.0 | 2.45× faster |
| sin out | 512 elements | 3,370.1 | 1,370.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,150.0 | 2,500.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,150.5 | 2,500.0 | 2.46× faster |
| integer operator.greater | 3 elements, int64 | 458.6 | 186.3 | 2.46× faster |
| integer operator.remainder | 3 elements, int64 | 468.2 | 190.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| result type | 3 elements | 263.2 | 106.7 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| flatnonzero | 1,024 elements | 3,852.5 | 1,557.5 | 2.47× faster |
| arcsinh | 1,024 elements | 19,047.3 | 7,696.6 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 354.5 | 143.2 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,200.0 | 2,100.5 | 2.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,100.0 | 2.48× faster |
| integer operator.bitwise and | 3 elements, int64 | 456.4 | 184.3 | 2.48× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,650.1 | 1,070.0 | 2.48× faster |
| result type | 1,024 elements | 264.7 | 106.8 | 2.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,500.0 | 2.48× faster |
| integer operator.less | 3 elements, int64 | 466.8 | 188.0 | 2.48× faster |
| operator.right shift | 3 elements | 430.4 | 173.2 | 2.48× faster |
| integer operator.not equal | 3 elements, int64 | 461.1 | 185.4 | 2.49× faster |
| integer operator.greater equal | 3 elements, int64 | 458.2 | 184.1 | 2.49× faster |
| 3D vector unary plus | pre-existing rows | 358.9 | 144.1 | 2.49× faster |
| integer divmod | 1,024 elements, int64 | 9,082.5 | 3,634.1 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,750.0 | 3,900.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 850.0 | 340.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,750.5 | 1,900.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.5 | 1,700.0 | 2.50× faster |
| integer operator.equal | 3 elements, int64 | 459.8 | 183.5 | 2.51× faster |
| where | 1,024 elements | 1,798.1 | 716.6 | 2.51× faster |
| Array method: prod | 3 elements | 709.0 | 282.5 | 2.51× faster |
| Output reuse: cos | 512 × 3, float64 | 8,760.1 | 3,490.0 | 2.51× faster |
| shape | 3 elements | 299.0 | 119.0 | 2.51× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 290.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,550.5 | 2,200.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.5 | 2,100.0 | 2.52× faster |
| operator.left shift | 3 elements | 432.8 | 171.2 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.5 | 2.53× faster |
| shape | 1,024 elements | 300.0 | 118.5 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,350.0 | 10,800.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,650.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,900.0 | 3,100.0 | 2.55× faster |
| copysign | 1,024 elements | 1,365.5 | 535.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,150.5 | 2,400.0 | 2.56× faster |
| bool | scalar 1,024 | 309.0 | 120.5 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,800.0 | 700.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.multiply | 3 elements, int64 | 463.0 | 179.9 | 2.57× faster |
| Output reuse: take | 512 × 3, float64 | 3,900.0 | 1,515.1 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,350.0 | 1,300.5 | 2.58× faster |
| integer operator.subtract | 3 elements, int64 | 456.9 | 177.1 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,000.0 | 3,100.0 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| bool | scalar 3 | 312.5 | 120.5 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 32,950.0 | 12,700.0 | 2.59× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,960.1 | 755.1 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.add | 3 elements, int64 | 460.4 | 176.9 | 2.60× faster |
| array split | 3 elements | 8,048.1 | 3,091.5 | 2.60× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 45,600.0 | 17,500.0 | 2.61× faster |
| integer operator.positive | 3 elements, int64 | 414.9 | 159.1 | 2.61× faster |
| Arguments: interp period | 512 elements | 17,515.3 | 6,715.0 | 2.61× faster |
| operator.xor | 3 elements | 512.4 | 196.3 | 2.61× faster |
| operator.divmod | 1,024 elements | 9,058.0 | 3,465.3 | 2.61× faster |
| integer operator.invert | 3 elements, int64 | 418.2 | 159.7 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| reshape | 1,024 elements | 906.5 | 345.5 | 2.62× faster |
| random.rand | 3 elements | 683.5 | 260.5 | 2.62× faster |
| around.decimals | 3 elements | 2,830.5 | 1,076.0 | 2.63× faster |
| argmax | 1,024 elements | 1,607.0 | 610.0 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 417.1 | 157.8 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,250.5 | 8,400.0 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,250.5 | 10,650.5 | 2.65× faster |
| nanmax | 1,024 elements, finite/NaN | 3,407.1 | 1,278.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| in-place floor divide | 3 elements | 1,200.0 | 450.0 | 2.67× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,550.0 | 1,700.0 | 2.68× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 46,050.5 | 17,200.0 | 2.68× faster |
| Output reuse: sin | 512 × 3, float64 | 9,440.1 | 3,520.1 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,050.0 | 3,000.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,250.5 | 6,800.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 260.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,500.5 | 3,900.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,700.5 | 8,800.0 | 2.69× faster |
| integer operator.negative | 3 elements, int64 | 434.7 | 161.0 | 2.70× faster |
| Output reuse: tan | 512 × 3, float64 | 11,815.2 | 4,370.1 | 2.70× faster |
| Output reuse: fmax | 8 × 3, float64 | 730.0 | 270.0 | 2.70× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 270.0 | 2.70× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,760.1 | 1,020.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 22,500.5 | 8,300.0 | 2.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| interp | 3 elements | 874.5 | 322.0 | 2.72× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,360.0 | 500.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| negative | 3 elements | 417.0 | 152.9 | 2.73× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,655.1 | 1,340.0 | 2.73× faster |
| nonzero | 3 elements | 725.0 | 265.5 | 2.73× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 260.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| unravel index | 3 elements | 859.0 | 313.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 800.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| integer floor divide | 1,024 elements, int64 | 7,512.7 | 2,719.2 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,930.0 | 1,420.0 | 2.77× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,630.0 | 950.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,970.0 | 710.0 | 2.77× faster |
| prod | 1,024 elements | 3,069.0 | 1,103.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,650.5 | 10,600.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: copysign | 8 × 3, float64 | 700.0 | 250.0 | 2.80× faster |
| sin | 1,024 elements | 6,503.2 | 2,322.5 | 2.80× faster |
| column stack | 3 elements | 2,034.0 | 726.0 | 2.80× faster |
| integer divide | 3 elements, int64 | 858.5 | 306.3 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,950.0 | 3,900.0 | 2.81× faster |
| integer true divide | 3 elements, int64 | 864.8 | 307.7 | 2.81× faster |
| 2D vector negation | pre-existing rows | 386.6 | 137.3 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,350.0 | 1,900.0 | 2.82× faster |
| Array method: max | 3 elements | 630.3 | 223.8 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,700.0 | 9,100.0 | 2.82× faster |
| 3D vector negation | pre-existing rows | 388.5 | 137.3 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| tan | 1,024 elements | 8,374.3 | 2,952.2 | 2.84× faster |
| integer positive | 1,024 elements, int64 | 674.4 | 237.7 | 2.84× faster |
| split | 3 elements | 9,037.1 | 3,178.0 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| array equiv | 1,024 elements | 2,613.5 | 916.5 | 2.85× faster |
| round.decimals | 3 elements | 2,955.0 | 1,036.0 | 2.85× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 685.0 | 240.0 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,450.0 | 1,900.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,451.0 | 10,600.0 | 2.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,200.0 | 3,200.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,601.0 | 8,900.0 | 2.88× faster |
| count nonzero | 3 elements | 400.0 | 139.0 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,700.0 | 2.88× faster |
| diag | 32 elements | 1,576.5 | 545.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.5 | 1,900.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.5 | 1,900.0 | 2.90× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,450.5 | 2.90× faster |
| cos | 1,024 elements | 6,787.1 | 2,341.3 | 2.90× faster |
| nanmin | 1,024 elements, finite/NaN | 4,352.6 | 1,499.0 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,650.0 | 2.91× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| Array method: min | 3 elements | 689.7 | 236.0 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,900.1 | 650.0 | 2.92× faster |
| Array method: sum | 1,024 elements | 931.6 | 318.3 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| transpose | 16 × 64 | 542.5 | 183.5 | 2.96× faster |
| Output reuse: less | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,050.5 | 1,700.0 | 2.97× faster |
| eye | 2 × 2 | 1,260.5 | 422.0 | 2.99× faster |
| isneginf | 1,024 elements | 2,055.5 | 688.0 | 2.99× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.5 | 2,200.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.5 | 1,400.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.5 | 1,400.0 | 3.00× faster |
| ptp | 1,024 elements | 2,910.0 | 968.5 | 3.00× faster |
| vstack | 1,024 elements | 3,102.5 | 1,029.0 | 3.02× faster |
| array equal | 1,024 elements | 2,186.0 | 723.5 | 3.02× faster |
| Array protocol: iter | 3 int64 elements | 743.6 | 245.7 | 3.03× faster |
| transpose | 1 × 3 | 561.0 | 185.0 | 3.03× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,280.0 | 750.0 | 3.04× faster |
| degrees | 1,024 elements | 1,743.0 | 573.1 | 3.04× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,885.3 | 5,540.1 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,500.0 | 1,800.0 | 3.06× faster |
| integer operator.true divide | 3 elements, int64 | 946.4 | 309.5 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,050.0 | 1,650.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| Output reuse: greater | 8 × 3, float64 | 705.0 | 230.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,350.0 | 440.0 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,400.5 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,850.5 | 1,900.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,550.5 | 1,150.5 | 3.09× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,935.1 | 950.0 | 3.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,801.0 | 2,200.0 | 3.09× faster |
| diag | 3 elements | 1,371.0 | 439.5 | 3.12× faster |
| reshape | 3 elements | 895.5 | 287.0 | 3.12× faster |
| Output reuse: positive | 512 × 3, float64 | 1,030.0 | 330.0 | 3.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.5 | 1,600.0 | 3.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 660.9 | 211.3 | 3.13× faster |
| Arguments: index range | 512 × 3, float64 | 28,120.4 | 8,985.1 | 3.13× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,410.0 | 770.0 | 3.13× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 482.5 | 154.0 | 3.13× faster |
| rad2deg | 1,024 elements | 1,771.7 | 565.0 | 3.14× faster |
| interp.unordered | 3 elements | 1,038.0 | 330.5 | 3.14× faster |
| fliplr | 1,024 elements | 457.0 | 145.0 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 30,635.4 | 9,710.1 | 3.16× faster |
| Output reuse: round | 8 × 3, float64 | 1,420.0 | 450.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.5 | 1,900.0 | 3.16× faster |
| integer operator.positive | 1,024 elements, int64 | 705.4 | 223.2 | 3.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,350.5 | 2,000.0 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,700.0 | 3.18× faster |
| array equiv | 3 elements | 1,949.0 | 613.5 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,390.1 | 1,065.0 | 3.18× faster |
| fliplr | 3 elements | 461.0 | 144.5 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,850.5 | 6,800.0 | 3.21× faster |
| vstack | 3 elements | 2,415.0 | 750.5 | 3.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,755.1 | 1,460.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| eye | 32 × 32 | 1,663.0 | 506.0 | 3.29× faster |
| distance | 1,024 elements | 2,766.1 | 839.5 | 3.29× faster |
| int64 | scalar 1,024 | 387.5 | 117.5 | 3.30× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,580.1 | 1,990.1 | 3.31× faster |
| trace | 32 × 32 | 1,450.0 | 435.5 | 3.33× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,000.0 | 600.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| intp | scalar 3 | 390.0 | 117.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.5 | 600.0 | 3.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,272.0 | 10,576.6 | 3.33× faster |
| stack | 1,024 elements | 3,357.8 | 1,006.1 | 3.34× faster |
| sort | 3 elements, non-monotonic | 1,005.0 | 301.0 | 3.34× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,040.0 | 610.0 | 3.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| intp | scalar 1,024 | 394.0 | 117.5 | 3.35× faster |
| int64 | scalar 3 | 394.0 | 117.0 | 3.37× faster |
| argmin | 1,024 elements | 1,637.0 | 485.5 | 3.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,140.0 | 1,220.0 | 3.39× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.5 | 1,000.0 | 3.40× faster |
| Array protocol: iter | 1,024 int64 elements | 35,958.0 | 10,564.1 | 3.40× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,200.5 | 6,500.0 | 3.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| outer | 1,024 elements | 11,454.7 | 3,324.0 | 3.45× faster |
| isposinf | 1,024 elements | 2,542.0 | 737.0 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,800.5 | 8,050.5 | 3.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| Output reuse: stack | 8 × 3, float64 | 2,980.1 | 860.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,650.5 | 4,200.0 | 3.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,550.0 | 1,300.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 15,050.0 | 4,300.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,900.0 | 8,250.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,250.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,800.0 | 4,200.5 | 3.52× faster |
| Output reuse: clip | 8 × 3, float64 | 2,540.0 | 720.0 | 3.53× faster |
| searchsorted | 1,024 elements | 14,038.2 | 3,972.6 | 3.53× faster |
| Array method: any | 3 elements | 1,348.0 | 380.5 | 3.54× faster |
| count nonzero | 1,024 elements | 934.5 | 262.5 | 3.56× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 22,500.5 | 6,300.0 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,100.0 | 4,500.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,701.0 | 4,100.0 | 3.59× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,660.1 | 1,020.0 | 3.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,380.0 | 660.0 | 3.61× faster |
| trace | 1 × 3 | 1,443.5 | 399.5 | 3.61× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,700.0 | 1,300.0 | 3.62× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,545.1 | 980.0 | 3.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.0 | 2,100.0 | 3.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,850.5 | 4,100.0 | 3.62× faster |
| diff | 1,024 elements | 3,314.0 | 914.5 | 3.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,350.0 | 3.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,855.1 | 2,985.1 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,400.0 | 4,500.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,650.0 | 1,000.0 | 3.65× faster |
| array equal | 3 elements | 1,676.5 | 459.0 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,950.5 | 4,350.5 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| broadcast arrays | 3 elements | 1,601.5 | 436.5 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,350.0 | 4,450.5 | 3.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,530.1 | 960.0 | 3.68× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,570.1 | 970.0 | 3.68× faster |
| variable-count repeat | 512 elements, float64, contiguous | 16,200.0 | 4,400.0 | 3.68× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,750.5 | 4,000.0 | 3.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,800.0 | 4,000.0 | 3.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,405.1 | 1,190.1 | 3.70× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,565.1 | 960.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| matmul | 3 elements | 795.0 | 212.1 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,570.1 | 2,280.0 | 3.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,800.5 | 4,200.0 | 3.76× faster |
| flatnonzero | 3 elements | 1,360.0 | 361.5 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 3,400.0 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,700.0 | 3,900.0 | 3.77× faster |
| positive | 1,024 elements | 855.5 | 226.4 | 3.78× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,150.5 | 4,000.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,300.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| frombuffer.offset | 1,024 elements | 652.5 | 171.5 | 3.80× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,865.0 | 490.1 | 3.81× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,335.1 | 350.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,300.0 | 3.82× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,380.1 | 2,190.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 3,500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,600.0 | 3.83× faster |
| Output reuse: radians | 512 × 3, float64 | 2,265.0 | 590.0 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,300.5 | 4,500.0 | 3.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,000.0 | 6,500.0 | 3.85× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,885.0 | 490.0 | 3.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,100.0 | 2,100.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,350.0 | 350.0 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 922.8 | 238.3 | 3.87× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,185.1 | 1,080.0 | 3.88× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,550.5 | 400.0 | 3.88× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,910.0 | 490.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,650.0 | 3,500.0 | 3.90× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 733.6 | 187.9 | 3.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,300.0 | 3,400.0 | 3.91× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 942.3 | 240.8 | 3.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,350.0 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 741.4 | 188.7 | 3.93× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 6,450.0 | 3.94× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 765.3 | 193.4 | 3.96× faster |
| broadcast arrays | 1,024 elements | 1,632.5 | 412.5 | 3.96× faster |
| ravel multi index | 3 elements | 1,023.5 | 258.0 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,300.5 | 4,350.5 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 912.6 | 229.2 | 3.98× faster |
| ix  | 1,024 elements | 2,911.3 | 731.1 | 3.98× faster |
| full | 1,024 elements | 1,140.0 | 286.0 | 3.99× faster |
| full like | 1,024 elements | 1,320.5 | 331.0 | 3.99× faster |
| 2D vector addition | indexed row, tuple as right operand | 925.5 | 231.9 | 3.99× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 902.6 | 225.9 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,300.5 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,200.0 | 4,300.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| broadcast shapes | 3 elements | 1,436.5 | 358.5 | 4.01× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 893.0 | 222.6 | 4.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 773.7 | 192.8 | 4.01× faster |
| stack | 3 elements | 2,529.8 | 629.1 | 4.02× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 912.0 | 226.6 | 4.02× faster |
| 2D vector addition | indexed row, tuple as left operand | 905.4 | 224.9 | 4.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,100.0 | 3,500.0 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,100.0 | 3,500.0 | 4.03× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,100.0 | 520.0 | 4.04× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,375.0 | 340.0 | 4.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,550.5 | 3,100.0 | 4.05× faster |
| rollaxis | 1 × 3 | 852.5 | 210.5 | 4.05× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 933.8 | 230.1 | 4.06× faster |
| 3D vector addition | indexed row, tuple as right operand | 933.5 | 229.7 | 4.06× faster |
| moveaxis | 16 × 64 | 3,522.5 | 866.5 | 4.07× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 923.8 | 227.2 | 4.07× faster |
| rollaxis | 16 × 64 | 856.0 | 210.5 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 916.6 | 225.1 | 4.07× faster |
| determinant | 32 × 32 | 10,104.6 | 2,477.9 | 4.08× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,020.0 | 250.0 | 4.08× faster |
| 3D vector addition | indexed row, tuple as left operand | 933.1 | 228.6 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,300.0 | 3,500.0 | 4.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,300.0 | 3,000.0 | 4.10× faster |
| linalg.det | 32 × 32 | 10,006.4 | 2,438.3 | 4.10× faster |
| broadcast shapes | 1,024 elements | 1,473.5 | 359.0 | 4.10× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 919.4 | 223.9 | 4.11× faster |
| where | 3 elements | 872.0 | 212.1 | 4.11× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 945.9 | 229.8 | 4.12× faster |
| frombuffer.offset | 3 elements | 702.0 | 170.5 | 4.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 750.0 | 4.13× faster |
| ix  | 3 elements | 2,929.9 | 708.3 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 945.6 | 228.0 | 4.15× faster |
| Array method: sum | 3 elements | 628.3 | 151.4 | 4.15× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.5 | 1,300.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,300.0 | 3,200.0 | 4.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,300.0 | 1,500.0 | 4.20× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,330.1 | 1,030.0 | 4.20× faster |
| vecdot | 3 elements | 760.0 | 180.5 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.5 | 700.0 | 4.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| linspace: dtype=int64 | 512 samples | 8,195.1 | 1,930.0 | 4.25× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,580.1 | 2,485.1 | 4.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,700.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| integer operator.matmul | 3 elements, int64 | 827.1 | 192.6 | 4.29× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,690.4 | 6,910.1 | 4.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,050.5 | 3,500.0 | 4.30× faster |
| amax | 1,024 elements | 1,936.3 | 449.6 | 4.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,650.5 | 3,400.0 | 4.31× faster |
| all | 1,024 elements | 2,715.6 | 629.3 | 4.32× faster |
| Arguments: searchsorted right | 512 elements | 1,340.0 | 310.0 | 4.32× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,220.1 | 2,350.1 | 4.35× faster |
| moveaxis | 1 × 3 | 3,696.6 | 849.5 | 4.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D vector addition | existing row, tuple as left operand | 761.7 | 174.3 | 4.37× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,500.0 | 800.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,693.1 | 1,069.5 | 4.39× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,720.1 | 2,210.1 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 250.0 | 4.40× faster |
| 2D vector subtraction | existing row, tuple as left operand | 750.4 | 170.4 | 4.40× faster |
| full | 3 elements | 761.0 | 172.5 | 4.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| amin | 1,024 elements | 1,959.6 | 443.2 | 4.42× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 737.7 | 166.8 | 4.42× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,460.0 | 330.0 | 4.42× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,460.0 | 330.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,750.0 | 620.0 | 4.44× faster |
| identity | 2 × 2 | 1,951.5 | 439.0 | 4.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,450.5 | 1,000.0 | 4.45× faster |
| take | 3 elements | 1,226.5 | 275.0 | 4.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| interp.unordered | 1,024 elements | 53,822.2 | 12,009.2 | 4.48× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,010.1 | 670.0 | 4.49× faster |
| 3D vector subtraction | existing row, tuple as left operand | 775.7 | 172.6 | 4.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,950.5 | 1,100.0 | 4.50× faster |
| 2D vector subtraction | existing row, tuple as right operand | 745.5 | 165.5 | 4.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,700.1 | 820.0 | 4.51× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,065.1 | 900.0 | 4.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,890.0 | 860.0 | 4.52× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,030.1 | 890.0 | 4.53× faster |
| identity | 32 × 32 | 2,438.0 | 537.0 | 4.54× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 767.9 | 169.1 | 4.54× faster |
| ones | 1,024 elements | 1,313.2 | 289.1 | 4.54× faster |
| radians | 1,024 elements | 1,780.0 | 391.4 | 4.55× faster |
| 2D vector addition | existing row, tuple as right operand | 738.3 | 162.3 | 4.55× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 742.1 | 163.0 | 4.55× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,380.1 | 1,400.0 | 4.56× faster |
| unique: return counts | 512 elements | 14,220.2 | 3,120.1 | 4.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| hstack | 1,024 elements | 2,441.5 | 533.9 | 4.57× faster |
| 3D vector subtraction | existing row, tuple as right operand | 776.0 | 169.4 | 4.58× faster |
| diff | 3 elements | 2,735.5 | 596.5 | 4.59× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 767.4 | 167.0 | 4.60× faster |
| 3D vector addition | existing row, tuple as left operand | 790.7 | 171.9 | 4.60× faster |
| 2D vector cross product | pre-existing rows | 468.7 | 101.7 | 4.61× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| Output reuse: std | 512 × 3, float64 | 28,835.4 | 6,240.1 | 4.62× faster |
| zeros like: dtype=bool | 8 elements | 1,160.0 | 250.0 | 4.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 21,350.0 | 4,600.0 | 4.64× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.5 | 700.0 | 4.64× faster |
| Array method: any | 1,024 elements | 1,748.5 | 376.0 | 4.65× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 3D vector addition | existing row, tuple as right operand | 774.0 | 165.7 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.5 | 1,100.0 | 4.73× faster |
| Arguments: unique equal nan | 512 elements | 13,500.2 | 2,850.1 | 4.74× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,850.0 | 600.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| repeat | 3 elements | 1,110.0 | 232.0 | 4.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.5 | 4.82× faster |
| Arguments: searchsorted right | 8 elements | 1,350.0 | 280.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| full like | 3 elements | 987.5 | 203.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,400.0 | 700.0 | 4.86× faster |
| Arguments: index range | 8 × 3, float64 | 3,110.0 | 640.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,050.0 | 1,450.0 | 4.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,280.0 | 880.0 | 4.86× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,140.0 | 440.0 | 4.86× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,405.0 | 700.0 | 4.86× faster |
| fabs | 1,024 elements | 1,912.5 | 391.0 | 4.89× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,530.1 | 720.0 | 4.90× faster |
| Output reuse: sum | 512 × 3, float64 | 9,760.1 | 1,990.0 | 4.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.5 | 1,100.0 | 4.91× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,855.1 | 780.0 | 4.94× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,225.0 | 450.0 | 4.94× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,720.1 | 550.0 | 4.95× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,750.4 | 6,210.1 | 4.95× faster |
| deg2rad | 1,024 elements | 1,779.4 | 358.4 | 4.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.5 | 1,200.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.5 | 700.0 | 5.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 51,600.5 | 10,300.0 | 5.01× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,050.5 | 1,600.0 | 5.03× faster |
| inner | 3 elements | 795.0 | 158.0 | 5.03× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,700.0 | 4,500.0 | 5.04× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,535.0 | 700.0 | 5.05× faster |
| expand dims | 3 elements | 2,121.5 | 419.5 | 5.06× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,865.2 | 2,930.0 | 5.07× faster |
| Arguments: std correction | 512 × 3, float64 | 30,855.4 | 6,070.1 | 5.08× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,055.1 | 600.0 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| cross | 1,024 × 3 | 29,789.4 | 5,839.2 | 5.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,930.1 | 770.0 | 5.10× faster |
| zeros like: dtype=float | 8 elements | 1,175.1 | 230.0 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| Array method: mean | 1,024 elements | 3,148.5 | 613.5 | 5.13× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,465.1 | 480.0 | 5.14× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,100.1 | 1,770.1 | 5.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,580.0 | 500.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.5 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.5 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.5 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.5 | 600.0 | 5.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 32,560.4 | 6,300.1 | 5.17× faster |
| unique: return index | 512 elements | 14,020.2 | 2,710.1 | 5.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,040.1 | 780.0 | 5.18× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,060.1 | 1,360.0 | 5.19× faster |
| ones like | 1,024 elements | 1,662.0 | 320.0 | 5.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| broadcast to | 3 elements | 3,016.5 | 576.0 | 5.24× faster |
| Arguments: var correction | 512 × 3, float64 | 30,215.4 | 5,765.1 | 5.24× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| indices | 32 × 32 | 4,266.1 | 810.0 | 5.27× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,725.4 | 5,630.1 | 5.28× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,590.0 | 300.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| operator.matmul | 3 elements | 784.5 | 147.5 | 5.32× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,070.1 | 765.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.5 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 1,300.0 | 5.35× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,315.0 | 620.0 | 5.35× faster |
| expand dims | 1,024 elements | 2,241.0 | 419.0 | 5.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,305.0 | 430.0 | 5.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| zeros like: dtype=int | 8 elements | 1,180.1 | 220.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| zeros like: dtype=bool | 512 elements | 1,300.0 | 240.0 | 5.42× faster |
| Arguments: var ddof | 512 × 3, float64 | 31,010.4 | 5,720.1 | 5.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,050.0 | 1,300.0 | 5.42× faster |
| Array method: all | 3 elements | 1,252.9 | 230.3 | 5.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,150.5 | 1,300.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,750.5 | 500.0 | 5.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,050.5 | 4,000.0 | 5.51× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,170.1 | 1,480.0 | 5.52× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,300.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,300.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.5 | 1,300.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.5 | 1,300.0 | 5.54× faster |
| array | 1,024 elements | 27,685.0 | 4,998.3 | 5.54× faster |
| Output reuse: var | 512 × 3, float64 | 31,805.5 | 5,740.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,100.0 | 5.55× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,280.0 | 590.0 | 5.56× faster |
| broadcast to | 1,024 elements | 2,991.5 | 538.0 | 5.56× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,000.5 | 5.60× faster |
| meshgrid | two 32-element vectors | 17,836.2 | 3,184.5 | 5.60× faster |
| outer | 3 elements | 2,117.5 | 377.5 | 5.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,250.5 | 1,100.0 | 5.68× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,470.1 | 1,490.0 | 5.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| ptp | 3 elements | 2,248.0 | 384.5 | 5.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,800.0 | 820.0 | 5.85× faster |
| dot | 3 elements | 611.3 | 104.2 | 5.87× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 62,820.8 | 10,695.2 | 5.87× faster |
| Output reuse: nanmax | 512 × 3, float64 | 21,410.3 | 3,635.1 | 5.89× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,830.0 | 310.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,100.0 | 5.91× faster |
| ravel multi index | 1,024 elements | 4,660.6 | 782.0 | 5.96× faster |
| zeros like: dtype=int | 512 elements | 1,490.0 | 250.0 | 5.96× faster |
| zeros like: dtype=float | 512 elements | 1,490.1 | 250.0 | 5.96× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 54,595.7 | 9,150.2 | 5.97× faster |
| 2D vector dot product | pre-existing rows | 583.1 | 97.6 | 5.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,100.0 | 6.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,755.1 | 790.0 | 6.02× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 63,015.8 | 10,430.2 | 6.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,450.5 | 900.0 | 6.06× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,640.1 | 600.0 | 6.07× faster |
| clip | 1,024 elements | 3,140.2 | 514.6 | 6.10× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,495.1 | 1,060.0 | 6.13× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,690.1 | 1,250.0 | 6.15× faster |
| sum | 1,024 elements | 2,149.7 | 347.7 | 6.18× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 55,460.7 | 8,955.1 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,000.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,000.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,000.0 | 6.20× faster |
| around | 3 elements | 1,283.5 | 205.5 | 6.25× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,375.0 | 220.0 | 6.25× faster |
| 3D vector dot product | pre-existing rows | 629.3 | 99.5 | 6.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,250.5 | 500.0 | 6.50× faster |
| Output reuse: ptp | 512 × 3, float64 | 38,200.5 | 5,870.1 | 6.51× faster |
| argmin | 3 elements | 1,419.0 | 218.0 | 6.51× faster |
| random.uniform | 3 elements | 2,035.5 | 311.5 | 6.53× faster |
| Output reuse: nanmin | 512 × 3, float64 | 21,375.3 | 3,270.0 | 6.54× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,840.0 | 280.0 | 6.57× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,930.1 | 750.0 | 6.57× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,715.1 | 1,020.0 | 6.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Array protocol: contains | 1,024 int64 elements | 2,334.4 | 352.3 | 6.63× faster |
| meshgrid | two 3-element vectors | 15,980.7 | 2,398.0 | 6.66× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 450.0 | 6.67× faster |
| ones like | 3 elements | 1,271.5 | 190.5 | 6.67× faster |
| Output reuse: mean | 512 × 3, float64 | 13,410.2 | 2,000.0 | 6.71× faster |
| 2D vector squared length | pre-existing rows | 635.6 | 94.5 | 6.73× faster |
| ones | 3 elements | 962.7 | 142.9 | 6.74× faster |
| Arguments: interp period | 8 elements | 11,150.1 | 1,650.0 | 6.76× faster |
| Output reuse: prod | 512 × 3, float64 | 9,525.1 | 1,400.0 | 6.80× faster |
| searchsorted | 3 elements | 1,192.0 | 174.5 | 6.83× faster |
| 3D vector squared length | pre-existing rows | 648.9 | 94.7 | 6.85× faster |
| squared length | 3 elements | 705.0 | 102.7 | 6.86× faster |
| linspace: dtype=float64 | 512 samples | 6,680.1 | 960.0 | 6.96× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,110.1 | 1,020.0 | 6.97× faster |
| linspace: dtype=bool | 512 samples | 7,290.1 | 1,040.0 | 7.01× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,925.0 | 700.1 | 7.03× faster |
| hstack | 3 elements | 1,628.2 | 231.3 | 7.04× faster |
| Output reuse: prod | 8 × 3, float64 | 2,325.0 | 330.0 | 7.05× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,880.1 | 680.0 | 7.18× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,460.1 | 340.0 | 7.24× faster |
| Array method: mean | 3 elements | 2,641.5 | 365.0 | 7.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| argwhere | 1,024 elements | 6,224.8 | 852.4 | 7.30× faster |
| Output reuse: sum | 8 × 3, float64 | 2,490.0 | 340.0 | 7.32× faster |
| diagflat | 32 elements | 4,684.6 | 638.5 | 7.34× faster |
| isneginf | 3 elements | 1,488.5 | 202.5 | 7.35× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,840.0 | 250.0 | 7.36× faster |
| argmax | 3 elements | 1,497.5 | 203.0 | 7.38× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,930.0 | 260.0 | 7.42× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,980.1 | 400.0 | 7.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,500.0 | 600.0 | 7.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| argsort | 3 elements, non-monotonic | 1,610.5 | 214.5 | 7.51× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,560.1 | 740.0 | 7.51× faster |
| Output reuse: amin | 8 × 3, float64 | 2,600.1 | 345.0 | 7.54× faster |
| interp.periodic | 3 elements | 10,297.6 | 1,365.5 | 7.54× faster |
| std | 1,024 elements | 12,912.7 | 1,705.0 | 7.57× faster |
| Output reuse: amax | 512 × 3, float64 | 19,885.3 | 2,615.0 | 7.60× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,680.0 | 220.0 | 7.64× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,780.1 | 1,145.0 | 7.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,600.0 | 1,500.5 | 7.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,650.0 | 600.0 | 7.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: amax | 8 × 3, float64 | 2,645.0 | 340.0 | 7.78× faster |
| zeros like | 3 elements | 1,188.8 | 152.8 | 7.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,500.0 | 2,100.0 | 7.86× faster |
| zeros like | 1,024 elements | 1,602.1 | 201.6 | 7.95× faster |
| Output reuse: nansum | 512 × 3, float64 | 15,520.2 | 1,950.1 | 7.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| linspace: endpoint=False | 512 samples | 5,445.1 | 680.0 | 8.01× faster |
| Array protocol: repr | 1,024 int64 elements | 44,626.6 | 5,571.2 | 8.01× faster |
| diagflat | 3 elements | 4,554.1 | 567.0 | 8.03× faster |
| indices | 2 × 2 | 2,767.0 | 339.5 | 8.15× faster |
| linspace: dtype=int64 | 8 samples | 6,610.1 | 810.0 | 8.16× faster |
| Output reuse: all | 8 × 3, float64 | 2,535.0 | 310.0 | 8.18× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,615.1 | 440.0 | 8.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 450.0 | 8.22× faster |
| Output reuse: amin | 512 × 3, float64 | 19,985.3 | 2,420.0 | 8.26× faster |
| round | 3 elements | 1,348.0 | 163.0 | 8.27× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,915.4 | 3,240.0 | 8.31× faster |
| Output reuse: any | 8 × 3, float64 | 2,585.1 | 310.0 | 8.34× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,925.1 | 230.0 | 8.37× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,740.1 | 685.1 | 8.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,100.5 | 1,900.0 | 8.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,301.0 | 1,800.0 | 8.50× faster |
| prod | 3 elements | 1,804.0 | 212.0 | 8.51× faster |
| linspace: retstep=True | 512 samples | 6,130.1 | 720.0 | 8.51× faster |
| isclose | 1,024 elements | 21,591.3 | 2,531.0 | 8.53× faster |
| cumsum | 3 elements | 1,934.5 | 226.5 | 8.54× faster |
| linspace | 1,024 elements | 6,673.9 | 781.3 | 8.54× faster |
| unique: return index | 8 elements | 5,370.0 | 610.0 | 8.80× faster |
| isposinf | 3 elements | 1,866.5 | 207.5 | 9.00× faster |
| Arguments: unique options | 512 elements | 35,160.5 | 3,905.1 | 9.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,865.0 | 650.0 | 9.02× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,695.1 | 630.0 | 9.04× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,445.5 | 3,605.1 | 9.55× faster |
| tile | 1,024 elements | 4,475.6 | 464.0 | 9.65× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,515.1 | 1,190.0 | 9.68× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,400.0 | 2,800.0 | 9.79× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,455.0 | 250.0 | 9.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,750.5 | 1,700.0 | 9.85× faster |
| clip | 3 elements | 2,395.5 | 242.4 | 9.88× faster |
| mean | 1,024 elements | 3,960.6 | 399.0 | 9.93× faster |
| sum | 3 elements | 1,753.2 | 175.4 | 10.00× faster |
| amax | 3 elements | 1,667.7 | 166.4 | 10.02× faster |
| any | 3 elements | 2,476.0 | 245.0 | 10.11× faster |
| 3D vector squared distance | pre-existing rows | 1,071.6 | 105.6 | 10.15× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,560.0 | 350.0 | 10.17× faster |
| squared distance | 3 elements | 1,153.0 | 113.3 | 10.18× faster |
| amin | 3 elements | 1,699.4 | 166.3 | 10.22× faster |
| cumprod | 3 elements | 1,893.5 | 184.1 | 10.29× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,390.0 | 230.1 | 10.39× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,605.0 | 250.0 | 10.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,800.0 | 1,500.0 | 10.53× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,800.1 | 360.0 | 10.56× faster |
| linspace: endpoint=False | 8 samples | 4,670.1 | 440.0 | 10.61× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,850.5 | 2,800.0 | 10.66× faster |
| determinant | 3 × 3 | 3,068.2 | 287.3 | 10.68× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,510.0 | 235.0 | 10.68× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 53,920.7 | 5,025.1 | 10.73× faster |
| linspace: dtype=float64 | 8 samples | 5,910.1 | 550.0 | 10.75× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 53,040.7 | 4,930.1 | 10.76× faster |
| 2D vector squared distance | pre-existing rows | 1,099.7 | 102.2 | 10.76× faster |
| linalg.det | 3 × 3 | 3,101.3 | 284.6 | 10.90× faster |
| nansum | 1,024 elements, finite/NaN | 8,967.1 | 822.5 | 10.90× faster |
| linspace: dtype=bool | 8 samples | 6,330.1 | 580.0 | 10.91× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,185.1 | 200.0 | 10.93× faster |
| allclose | 1,024 elements | 24,680.8 | 2,229.5 | 11.07× faster |
| linspace: retstep=True | 8 samples | 5,355.1 | 480.0 | 11.16× faster |
| Output reuse: all | 512 × 3, float64 | 9,260.1 | 820.0 | 11.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,100.0 | 1,400.0 | 11.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,100.0 | 1,400.0 | 11.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,765.7 | 5,020.0 | 11.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 25,090.4 | 2,180.1 | 11.51× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 66,010.9 | 5,700.1 | 11.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 25,160.3 | 2,160.0 | 11.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,220.7 | 4,960.1 | 11.74× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,700.8 | 4,965.1 | 11.82× faster |
| any | 1,024 elements | 2,904.5 | 245.0 | 11.86× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 26,905.4 | 2,260.0 | 11.91× faster |
| 2D vector distance | pre-existing rows | 1,943.2 | 161.4 | 12.04× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,475.1 | 370.0 | 12.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.5 | 500.0 | 12.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,750.0 | 1,300.0 | 12.12× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,510.0 | 370.0 | 12.19× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,665.8 | 4,880.1 | 12.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,200.0 | 1,400.0 | 12.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,050.0 | 1,300.0 | 12.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 16,300.0 | 1,300.0 | 12.54× faster |
| distance | 3 elements | 2,053.5 | 162.1 | 12.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,710.8 | 5,000.1 | 12.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,650.5 | 1,300.0 | 12.81× faster |
| 3D vector distance | pre-existing rows | 1,950.7 | 151.6 | 12.87× faster |
| linalg.norm | 3 elements | 1,545.1 | 118.9 | 12.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,000.0 | 1,300.0 | 13.08× faster |
| Output reuse: any | 512 × 3, float64 | 8,660.1 | 660.0 | 13.12× faster |
| all | 3 elements | 2,276.0 | 172.1 | 13.22× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,440.0 | 260.0 | 13.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,400.0 | 1,300.0 | 13.38× faster |
| nansum | 3 elements, finite/NaN | 4,907.6 | 349.0 | 14.06× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,110.1 | 290.0 | 14.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 20,890.3 | 1,460.0 | 14.31× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,160.0 | 220.0 | 14.36× faster |
| unravel index | 1,024 elements | 14,107.7 | 976.5 | 14.45× faster |
| mean | 3 elements | 3,454.5 | 238.5 | 14.48× faster |
| 2D vector length (norm) | pre-existing rows | 1,613.0 | 110.1 | 14.65× faster |
| 3D vector length (norm) | pre-existing rows | 1,624.2 | 110.5 | 14.70× faster |
| Output reuse: mean | 8 × 3, float64 | 5,035.0 | 340.0 | 14.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,650.5 | 900.0 | 15.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,400.0 | 1,000.0 | 15.40× faster |
| normalize | 3 elements | 2,282.0 | 147.7 | 15.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,000.0 | 900.0 | 15.56× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,830.1 | 240.0 | 15.96× faster |
| argwhere | 3 elements | 2,923.5 | 180.8 | 16.17× faster |
| tile | 3 elements | 3,854.1 | 233.0 | 16.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,900.5 | 900.0 | 16.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,600.0 | 1,000.0 | 16.60× faster |
| Output reuse: var | 8 × 3, float64 | 11,115.2 | 660.0 | 16.84× faster |
| roll | 1,024 elements | 9,966.6 | 589.0 | 16.92× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,300.1 | 370.0 | 17.03× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 347,149.8 | 20,350.3 | 17.06× faster |
| nanmin | 3 elements, finite/NaN | 3,554.5 | 202.5 | 17.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 800.0 | 17.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,150.0 | 800.0 | 17.69× faster |
| linspace | 3 elements | 5,289.0 | 298.8 | 17.70× faster |
| nanmax | 3 elements, finite/NaN | 3,005.5 | 169.5 | 17.73× faster |
| Output reuse: std | 8 × 3, float64 | 12,115.1 | 680.0 | 17.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,501.0 | 800.0 | 18.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,801.0 | 800.0 | 18.50× faster |
| roll | 3 elements | 9,046.6 | 478.5 | 18.91× faster |
| Array protocol: contains | 3 int64 elements | 1,882.2 | 99.3 | 18.95× faster |
| 3D vector normalization | pre-existing rows | 2,615.1 | 136.7 | 19.13× faster |
| unique: axis=0, return counts | 512 × 2 | 221,507.9 | 11,505.2 | 19.25× faster |
| 2D vector normalization | pre-existing rows | 2,590.2 | 134.1 | 19.32× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,670.1 | 595.0 | 19.61× faster |
| Arguments: var correction | 8 × 3, float64 | 11,415.2 | 580.0 | 19.68× faster |
| random.randint | 3 elements | 6,272.6 | 308.0 | 20.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,350.5 | 700.0 | 20.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,301.0 | 600.0 | 20.50× faster |
| unique: axis=0, return index | 512 × 2 | 232,678.1 | 11,340.1 | 20.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,550.0 | 700.0 | 20.79× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,065.1 | 530.0 | 20.88× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 254,133.3 | 11,960.1 | 21.25× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,135.1 | 560.0 | 21.67× faster |
| Arguments: unique equal nan | 8 elements | 10,835.2 | 500.0 | 21.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 55,710.8 | 2,570.0 | 21.68× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,375.3 | 890.0 | 21.77× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,410.1 | 520.0 | 21.94× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 56,040.8 | 2,540.0 | 22.06× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 57,270.8 | 2,525.0 | 22.68× faster |
| mean function: out | 512 × 4 × 3, float64 | 57,310.7 | 2,520.1 | 22.74× faster |
| unique: return counts | 8 elements | 11,185.2 | 490.0 | 22.83× faster |
| Arguments: std correction | 8 × 3, float64 | 12,015.2 | 520.1 | 23.10× faster |
| sum function: out | 512 × 4 × 3, float64 | 52,410.7 | 2,150.0 | 24.38× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,270.3 | 830.0 | 25.63× faster |
| unique | 3 elements | 8,800.0 | 324.8 | 27.09× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 51,160.7 | 1,880.0 | 27.21× faster |
| sum method: out | 512 × 4 × 3, float64 | 51,480.7 | 1,880.1 | 27.38× faster |
| Arguments: unique options | 8 elements | 22,550.3 | 820.0 | 27.50× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,500.0 | 500.0 | 29.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 53,710.7 | 1,790.0 | 30.01× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,600.0 | 550.0 | 30.18× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,100.0 | 500.0 | 30.20× faster |
| isclose | 3 elements | 17,299.7 | 551.0 | 31.40× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,250.5 | 500.0 | 32.50× faster |
| std | 3 elements | 11,239.7 | 331.0 | 33.96× faster |
| allclose | 3 elements | 19,975.3 | 352.0 | 56.75× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 56,915.7 | 980.0 | 58.08× faster |
| unique: axis=0, return index | 8 × 2 | 43,730.6 | 680.0 | 64.31× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 62,185.8 | 880.0 | 70.67× faster |
| unique: axis=0, return counts | 8 × 2 | 50,645.7 | 680.0 | 74.48× faster |
| cross | 3 elements | 21,007.8 | 153.2 | 137.13× faster |
| 3D vector cross product | pre-existing rows | 19,997.8 | 145.6 | 137.35× faster |
| Array protocol: repr | 3 int64 elements | 31,120.4 | 163.2 | 190.69× faster |
| coplanar | 4 points | 27,016.9 | 71.5 | 377.86× faster |
| coplanar | 1,024 points | 1,292,869.7 | 1,465.0 | 882.50× faster |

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

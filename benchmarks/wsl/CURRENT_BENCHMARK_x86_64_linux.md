# nvarray full benchmark (x86_64, linux)

**2026-12-15 19:41 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1944/1997**
Median nvarray vs NumPy: **2.65× faster** · Average nvarray vs NumPy: **4.86× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,840.5 | 19,360.7 | 1.51× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,510.5 | 20,315.7 | 1.50× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,160.4 | 15,795.5 | 1.42× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 782.9 | 997.7 | 1.27× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 755.2 | 950.4 | 1.26× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 714.2 | 892.8 | 1.25× slower |
| right shift **NumPy wins** | 1,024 elements | 851.9 | 1,044.7 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,401.0 | 21,101.0 | 1.21× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,500.0 | 18,701.0 | 1.21× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,750.5 | 18,850.5 | 1.20× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 791.2 | 941.5 | 1.19× slower |
| isfinite **NumPy wins** | 1,024 elements | 668.5 | 791.5 | 1.18× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,347.7 | 7,460.3 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,900.5 | 21,001.0 | 1.17× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 739.8 | 866.7 | 1.17× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 736.8 | 863.0 | 1.17× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 743.9 | 859.0 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,300.5 | 21,001.0 | 1.15× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 819.8 | 940.5 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,201.0 | 18,500.5 | 1.14× slower |
| vecdot **NumPy wins** | 1,024 elements | 827.5 | 944.0 | 1.14× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 898.6 | 1,024.1 | 1.14× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,200.5 | 2,501.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,501.0 | 21,001.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,701.0 | 18,600.0 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 23,951.0 | 26,550.5 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,801.0 | 18,400.5 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 24,401.0 | 26,601.0 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,700.0 | 18,200.0 | 1.09× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 510.0 | 555.1 | 1.09× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,185.6 | 17,530.6 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,900.0 | 18,200.0 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,200.0 | 18,350.5 | 1.07× slower |
| bincount **NumPy wins** | 1,024 elements | 1,327.0 | 1,411.5 | 1.06× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 24,850.5 | 26,401.0 | 1.06× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 180.0 | 190.0 | 1.06× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,520.0 | 1,600.1 | 1.05× slower |
| fmin **NumPy wins** | 1,024 elements | 860.0 | 901.5 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 25,801.0 | 26,901.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 120.0 | 125.0 | 1.04× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 530.0 | 550.1 | 1.04× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 540.0 | 560.0 | 1.04× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 540.1 | 560.1 | 1.04× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,000.0 | 14,500.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 121.0 | 125.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.5 | 124.0 | 1.03× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 714.4 | 733.0 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 23,601.0 | 24,201.0 | 1.03× slower |
| Array method: tolist **NumPy wins** | 3 elements | 211.2 | 212.8 | 1.01× slower |
| Output reuse: log1p **NumPy wins** | 8 × 3, float64 | 560.0 | 560.1 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 190.0 | same speed |
| Output reuse: exp | 8 × 3, float64 | 540.0 | 540.0 | same speed |
| ascontiguousarray | 1,024 elements | 120.5 | 120.5 | same speed |
| Array protocol: len | 1,024 int64 elements | 80.1 | 79.8 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 80.5 | 80.1 | 1.00× faster |
| left shift | 1,024 elements | 735.3 | 725.7 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 21,520.7 | 21,235.7 | 1.01× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,532.6 | 2,496.9 | 1.01× faster |
| integer not equal | 1,024 elements, int64 | 669.4 | 653.1 | 1.02× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,440.1 | 2,360.1 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 141,511.9 | 136,118.7 | 1.04× faster |
| Array method: tolist | 1,024 elements | 25,545.4 | 24,423.8 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,970.7 | 19,985.7 | 1.05× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 1,900.0 | 1.05× faster |
| Output reuse: arcsin | 8 × 3, float64 | 580.0 | 550.0 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 180.0 | 170.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 121,715.7 | 114,144.4 | 1.07× faster |
| power | 1,024 elements | 14,554.0 | 13,643.5 | 1.07× faster |
| divmod | 1,024 elements | 10,028.8 | 9,387.6 | 1.07× faster |
| pow | 1,024 elements | 15,582.5 | 14,586.0 | 1.07× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 410.0 | 1.07× faster |
| fmin.different | 1,024 elements | 765.0 | 709.0 | 1.08× faster |
| fmax | 1,024 elements | 854.0 | 789.0 | 1.08× faster |
| logical not | 1,024 elements | 1,083.6 | 993.6 | 1.09× faster |
| Output reuse: log10 | 8 × 3, float64 | 600.0 | 550.0 | 1.09× faster |
| random.uniform | 1,024 elements | 8,256.8 | 7,551.3 | 1.09× faster |
| integer operator.equal | 1,024 elements, int64 | 698.8 | 637.6 | 1.10× faster |
| operator.left shift | 1,024 elements | 805.3 | 732.3 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 770.0 | 700.0 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 278.7 | 252.3 | 1.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,100.5 | 2,800.0 | 1.11× faster |
| pow | 3 elements | 453.5 | 409.5 | 1.11× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,350.1 | 1,210.0 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,525.1 | 1,360.1 | 1.12× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 970.1 | 1.12× faster |
| integer operator.not equal | 1,024 elements, int64 | 725.7 | 645.7 | 1.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 114,151.9 | 101,336.5 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 327.0 | 289.5 | 1.13× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,440.0 | 1,270.0 | 1.13× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.1 | 490.1 | 1.14× faster |
| Array method: transpose | 3 elements | 322.5 | 282.0 | 1.14× faster |
| Array method: tobytes | 3 elements | 157.9 | 138.0 | 1.14× faster |
| power | 3 elements | 434.7 | 379.5 | 1.15× faster |
| Array method: transpose | 1,024 elements | 324.0 | 281.5 | 1.15× faster |
| interp | 1,024 elements | 6,333.7 | 5,466.7 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 91,607.7 | 78,634.7 | 1.16× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 180.0 | 1.17× faster |
| Output reuse: less | 512 × 3, float64 | 910.1 | 780.0 | 1.17× faster |
| integer minimum | 1,024 elements, int64 | 845.4 | 723.6 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 475.0 | 403.6 | 1.18× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,490.1 | 1,260.0 | 1.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,700.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 15,701.0 | 13,201.0 | 1.19× faster |
| Output reuse: sinh | 8 × 3, float64 | 670.0 | 560.0 | 1.20× faster |
| remainder | 1,024 elements | 7,652.5 | 6,395.3 | 1.20× faster |
| square | 3 elements | 408.5 | 339.5 | 1.20× faster |
| Output reuse: cos | 8 × 3, float64 | 530.0 | 440.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 243.5 | 201.5 | 1.21× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 760.0 | 1.21× faster |
| Output reuse: arccos | 8 × 3, float64 | 570.0 | 470.0 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 680.0 | 1.22× faster |
| Output reuse: less equal | 512 × 3, float64 | 940.1 | 770.1 | 1.22× faster |
| Output reuse: sin | 8 × 3, float64 | 540.0 | 440.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 266.6 | 217.1 | 1.23× faster |
| isinf | 1,024 elements | 657.5 | 535.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.1 | 170.0 | 1.24× faster |
| Output reuse: isnan | 512 × 3, float64 | 730.0 | 590.0 | 1.24× faster |
| Output reuse: not equal | 512 × 3, float64 | 930.0 | 750.0 | 1.24× faster |
| Output reuse: greater | 512 × 3, float64 | 930.0 | 750.0 | 1.24× faster |
| Output reuse: equal | 512 × 3, float64 | 920.1 | 740.0 | 1.24× faster |
| floor divide | 1,024 elements | 9,700.3 | 7,799.5 | 1.24× faster |
| integer maximum | 1,024 elements, int64 | 777.8 | 624.2 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| mod | 1,024 elements | 8,003.8 | 6,381.1 | 1.25× faster |
| mod | 3 elements | 428.8 | 341.6 | 1.26× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.0 | 310.0 | 1.26× faster |
| remainder | 3 elements | 429.9 | 341.6 | 1.26× faster |
| maximum | 1,024 elements | 754.2 | 598.7 | 1.26× faster |
| Output reuse: floor divide | 8 × 3, float64 | 840.1 | 665.1 | 1.26× faster |
| Output reuse: square | 8 × 3, float64 | 430.0 | 340.0 | 1.26× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,900.0 | 1.28× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,660.1 | 3,645.1 | 1.28× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,040.1 | 810.0 | 1.28× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,370.2 | 3,400.1 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 450.0 | 1.29× faster |
| trunc | 1,024 elements | 765.0 | 592.5 | 1.29× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,300.1 | 1,000.0 | 1.30× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,120.1 | 860.1 | 1.30× faster |
| floor divide | 3 elements | 466.9 | 357.9 | 1.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 735.0 | 1.31× faster |
| Output reuse: sign | 512 × 3, float64 | 1,620.0 | 1,240.0 | 1.31× faster |
| less equal | 1,024 elements | 603.6 | 462.0 | 1.31× faster |
| equal | 1,024 elements | 740.3 | 566.2 | 1.31× faster |
| trunc | 3 elements | 451.5 | 344.5 | 1.31× faster |
| less | 1,024 elements | 599.5 | 457.1 | 1.31× faster |
| Output reuse: trunc | 512 × 3, float64 | 905.0 | 690.0 | 1.31× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,976.2 | 2,268.8 | 1.31× faster |
| Output reuse: tan | 8 × 3, float64 | 580.0 | 440.0 | 1.32× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,695.2 | 4,310.2 | 1.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,310.1 | 990.0 | 1.32× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 340.0 | 1.32× faster |
| not equal | 1,024 elements | 621.7 | 469.3 | 1.32× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,560.0 | 1,170.0 | 1.33× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,100.1 | 3,070.1 | 1.34× faster |
| logical and | 1,024 elements | 1,634.9 | 1,222.5 | 1.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,450.0 | 1.35× faster |
| Array method: ravel | 1,024 elements | 189.7 | 140.7 | 1.35× faster |
| greater | 1,024 elements | 639.3 | 473.1 | 1.35× faster |
| Output reuse: negative | 512 × 3, float64 | 800.0 | 590.0 | 1.36× faster |
| Output reuse: square | 512 × 3, float64 | 870.0 | 640.0 | 1.36× faster |
| Output reuse: abs | 512 × 3, float64 | 860.0 | 630.0 | 1.37× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,245.5 | 10,415.4 | 1.37× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,690.1 | 1,235.1 | 1.37× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,220.5 | 10,375.3 | 1.37× faster |
| Array method: ravel | 3 elements | 192.4 | 140.1 | 1.37× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 4,800.0 | 1.38× faster |
| Output reuse: signbit | 512 × 3, float64 | 720.0 | 520.0 | 1.38× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,650.1 | 1,910.0 | 1.39× faster |
| nvarray | 3 elements | 205.0 | 147.4 | 1.39× faster |
| logical xor | 1,024 elements | 1,630.9 | 1,171.8 | 1.39× faster |
| isnan | 1,024 elements | 604.0 | 433.5 | 1.39× faster |
| greater equal | 1,024 elements | 661.2 | 474.1 | 1.39× faster |
| divide | 1,024 elements | 1,040.6 | 745.7 | 1.40× faster |
| random.seed | seed value | 1,634.1 | 1,168.5 | 1.40× faster |
| squeeze | 1 × 3 | 352.5 | 252.0 | 1.40× faster |
| multiply | 1,024 elements | 785.9 | 560.3 | 1.40× faster |
| concatenate | 1,024 elements | 1,093.5 | 779.0 | 1.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 825.0 | 585.0 | 1.41× faster |
| Arguments: empty like shape | 8 × 3, float64 | 480.0 | 340.0 | 1.41× faster |
| true divide | 1,024 elements | 951.4 | 673.0 | 1.41× faster |
| Array method: reshape | 3 elements | 262.9 | 185.9 | 1.41× faster |
| sqrt | 1,024 elements | 1,110.6 | 784.1 | 1.42× faster |
| zeros | 3 elements | 205.1 | 144.8 | 1.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,600.0 | 1.42× faster |
| fromiter | 1,024 elements | 21,377.7 | 14,998.5 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| subtract | 1,024 elements | 765.4 | 535.2 | 1.43× faster |
| empty | 3 elements | 203.7 | 141.8 | 1.44× faster |
| flip | 1,024 elements | 566.0 | 393.0 | 1.44× faster |
| flip | 3 elements | 568.0 | 393.5 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: divide | 512 × 3, float64 | 1,490.0 | 1,020.0 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 950.0 | 650.0 | 1.46× faster |
| Output reuse: power | 8 × 3, float64 | 980.0 | 670.1 | 1.46× faster |
| Output reuse: logical not | 8 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| unique | 1,024 elements | 12,450.4 | 8,485.7 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,550.5 | 3,100.0 | 1.47× faster |
| float64 | scalar 3 | 205.5 | 139.5 | 1.47× faster |
| Arguments: take clip | 512 × 3, float64 | 2,860.1 | 1,940.0 | 1.47× faster |
| integer abs | 1,024 elements, int64 | 677.3 | 458.6 | 1.48× faster |
| integer absolute | 1,024 elements, int64 | 672.9 | 455.6 | 1.48× faster |
| Arguments: fromiter count | 512 Python integers | 10,695.3 | 7,230.3 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,500.1 | 1,010.1 | 1.49× faster |
| float64 | scalar 1,024 | 206.5 | 139.0 | 1.49× faster |
| empty | 1,024 elements | 242.1 | 162.4 | 1.49× faster |
| add | 1,024 elements | 794.0 | 530.4 | 1.50× faster |
| Array method: prod | 1,024 elements | 1,960.1 | 1,307.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 450.0 | 300.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.5 | 3,000.0 | 1.50× faster |
| sign | 1,024 elements | 1,288.7 | 858.6 | 1.50× faster |
| Arguments: fromiter count | 8 Python integers | 890.0 | 590.0 | 1.51× faster |
| hypot | 1,024 elements | 8,921.8 | 5,907.6 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,800.0 | 4,500.0 | 1.51× faster |
| Arguments: bincount weights | 8 elements | 590.0 | 390.0 | 1.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 695.9 | 457.9 | 1.52× faster |
| square | 1,024 elements | 751.0 | 493.5 | 1.52× faster |
| signbit | 1,024 elements | 623.5 | 408.0 | 1.53× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,300.0 | 1.54× faster |
| concatenate | 3 elements | 642.0 | 416.5 | 1.54× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| integer operator.multiply | 1,024 elements, int64 | 864.6 | 558.3 | 1.55× faster |
| Array method: astype | 1,024 elements | 893.3 | 576.3 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| iterable | 1,024 elements | 184.5 | 118.5 | 1.56× faster |
| minimum | 1,024 elements | 735.9 | 471.4 | 1.56× faster |
| sqrt out | 512 elements | 890.0 | 570.0 | 1.56× faster |
| Array method: min | 1,024 elements | 885.9 | 566.5 | 1.56× faster |
| zeros | 1,024 elements | 348.0 | 222.5 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,150.5 | 1.56× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,585.1 | 2,930.1 | 1.56× faster |
| floor | 1,024 elements | 647.4 | 412.8 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| atleast 1d | 3 elements | 362.0 | 230.0 | 1.57× faster |
| integer multiply | 1,024 elements, int64 | 831.9 | 527.9 | 1.58× faster |
| Output reuse: rint | 512 × 3, float64 | 900.0 | 570.0 | 1.58× faster |
| Output reuse: floor | 512 × 3, float64 | 900.1 | 570.0 | 1.58× faster |
| iterable | 3 elements | 182.5 | 115.5 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| array | 3 elements | 361.1 | 227.4 | 1.59× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,700.0 | 1.59× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,190.0 | 745.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,000.5 | 2,500.0 | 1.60× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,810.1 | 2,380.1 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,601.0 | 1,000.0 | 1.60× faster |
| Output reuse: hypot | 512 × 3, float64 | 11,930.4 | 7,450.3 | 1.60× faster |
| Array method: flatten | 3 elements | 287.7 | 179.6 | 1.60× faster |
| where(condition): 1d | 8 elements | 505.0 | 315.0 | 1.60× faster |
| bitwise and | 1,024 elements | 755.2 | 470.8 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,650.5 | 6,000.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 1,800.0 | 1.61× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,430.2 | 2,740.1 | 1.62× faster |
| Arguments: transpose axes | 8 × 3, float64 | 680.0 | 420.0 | 1.62× faster |
| Arguments: transpose axes | 512 × 3, float64 | 680.0 | 420.0 | 1.62× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,560.1 | 1,580.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 364.0 | 224.5 | 1.62× faster |
| degrees | 3 elements | 358.0 | 220.6 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| take | 1,024 elements | 2,463.6 | 1,515.1 | 1.63× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,660.0 | 1,020.0 | 1.63× faster |
| Array method: max | 1,024 elements | 882.8 | 541.6 | 1.63× faster |
| Array method: copy | 3 elements | 286.6 | 175.5 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| Output reuse: ceil | 512 × 3, float64 | 900.1 | 550.0 | 1.64× faster |
| ceil | 1,024 elements | 690.4 | 421.4 | 1.64× faster |
| Output reuse: isfinite | 512 × 3, float64 | 770.1 | 470.0 | 1.64× faster |
| abs | 1,024 elements | 660.4 | 401.7 | 1.64× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,675.4 | 7,090.2 | 1.65× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,120.1 | 680.0 | 1.65× faster |
| absolute | 1,024 elements | 658.6 | 399.8 | 1.65× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,340.1 | 1,420.1 | 1.65× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,140.1 | 690.0 | 1.65× faster |
| deg2rad | 3 elements | 357.8 | 216.4 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 2,900.5 | 1.65× faster |
| rint | 1,024 elements | 746.5 | 451.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 6,100.0 | 1.66× faster |
| Output reuse: invert | 512 × 3, int64 | 830.0 | 500.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| rad2deg | 3 elements | 364.9 | 218.9 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,250.5 | 750.0 | 1.67× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,312.2 | 37,926.3 | 1.67× faster |
| subtract | 3 elements | 397.8 | 238.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,350.5 | 2,600.0 | 1.67× faster |
| nvarray | 1,024 elements | 337.5 | 200.9 | 1.68× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 65,087.3 | 38,736.3 | 1.68× faster |
| radians | 3 elements | 367.5 | 218.5 | 1.68× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,401.0 | 2,600.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 3,600.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 3,600.0 | 1.69× faster |
| var | 1,024 elements | 13,183.5 | 7,772.3 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| sin out | 8 elements | 460.0 | 270.0 | 1.70× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,210.0 | 710.0 | 1.70× faster |
| multiply | 3 elements | 400.5 | 234.5 | 1.71× faster |
| fromiter | 3 elements | 794.5 | 465.0 | 1.71× faster |
| frombuffer.writable | 3 elements | 308.5 | 180.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,600.0 | 5,600.5 | 1.71× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 700.0 | 1.71× faster |
| fabs | 3 elements | 386.5 | 225.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,500.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.5 | 2,500.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,201.0 | 12,901.0 | 1.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 900.0 | 1.72× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 845.0 | 490.1 | 1.72× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 750.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 590.0 | 340.0 | 1.74× faster |
| Output reuse: add | 512 × 3, float64 | 1,130.1 | 650.0 | 1.74× faster |
| fmax | 3 elements | 459.0 | 264.0 | 1.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,401.0 | 12,301.0 | 1.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,350.5 | 2,500.0 | 1.74× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,411.5 | 3,108.3 | 1.74× faster |
| round.decimals | 1,024 elements | 4,707.2 | 2,700.6 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,300.0 | 3,600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,701.0 | 12,400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.5 | 1,000.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,401.0 | 800.0 | 1.75× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 415.4 | 237.1 | 1.75× faster |
| var | 3 elements | 11,111.9 | 6,322.7 | 1.76× faster |
| add | 3 elements | 404.6 | 229.9 | 1.76× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,500.0 | 1.76× faster |
| sqrt out | 8 elements | 440.0 | 250.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,400.0 | 2,500.0 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,050.5 | 2,300.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 850.5 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,550.5 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,100.0 | 5,700.0 | 1.77× faster |
| log2 | 1,024 elements | 5,561.2 | 3,137.1 | 1.77× faster |
| Arguments: take clip | 8 × 3, float64 | 1,330.0 | 750.0 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,800.0 | 1.78× faster |
| around.decimals | 1,024 elements | 4,824.7 | 2,710.6 | 1.78× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,140.1 | 640.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,800.0 | 1.79× faster |
| fmin | 3 elements | 484.5 | 269.5 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 990.0 | 550.1 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 750.0 | 1.80× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,860.4 | 7,140.3 | 1.80× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,801.0 | 8,200.5 | 1.80× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,210.1 | 670.0 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 2,600.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,700.5 | 12,001.0 | 1.81× faster |
| bincount | 3 elements | 421.0 | 232.5 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,101.0 | 12,200.5 | 1.81× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.5 | 800.0 | 1.81× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,407.5 | 38,826.3 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,501.0 | 12,400.0 | 1.81× faster |
| repeat | 1,024 elements | 2,821.1 | 1,552.1 | 1.82× faster |
| true divide | 3 elements | 392.2 | 215.6 | 1.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,310.0 | 720.0 | 1.82× faster |
| empty like | 3 elements | 367.5 | 201.5 | 1.82× faster |
| sinh | 3 elements | 434.5 | 238.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,200.0 | 2,300.0 | 1.83× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| divide | 3 elements | 404.2 | 221.3 | 1.83× faster |
| right shift | 3 elements | 394.3 | 215.7 | 1.83× faster |
| copysign | 3 elements | 470.0 | 256.5 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,401.0 | 12,200.0 | 1.84× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,140.1 | 620.0 | 1.84× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 70,157.4 | 38,126.3 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 3,900.0 | 1.85× faster |
| atleast 2d | 3 elements | 628.0 | 340.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.5 | 2,950.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,751.0 | 12,301.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,901.0 | 10,200.5 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,351.0 | 12,601.0 | 1.85× faster |
| Output reuse: sign | 8 × 3, float64 | 445.0 | 240.0 | 1.85× faster |
| integer mod | 3 elements, int64 | 507.4 | 273.3 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,640.1 | 1,420.1 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 336.5 | 181.0 | 1.86× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 360.0 | 1.86× faster |
| Output reuse: divide | 8 × 3, float64 | 670.1 | 360.0 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 4,860.2 | 2,610.8 | 1.86× faster |
| Output reuse: round | 512 × 3, float64 | 2,030.1 | 1,090.1 | 1.86× faster |
| rint | 3 elements | 421.0 | 226.0 | 1.86× faster |
| arange | 1,024 elements | 755.6 | 405.5 | 1.86× faster |
| log10 | 3 elements | 430.5 | 231.0 | 1.86× faster |
| expm1 | 3 elements | 412.0 | 221.0 | 1.86× faster |
| logical or | 3 elements | 411.3 | 220.4 | 1.87× faster |
| Output reuse: positive | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| 3D vector subtraction | pre-existing rows | 444.3 | 237.4 | 1.87× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 771.7 | 412.3 | 1.87× faster |
| 3D vector addition | pre-existing rows | 441.8 | 235.8 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.0 | 400.0 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,501.0 | 2,400.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,001.0 | 10,650.5 | 1.88× faster |
| matmul | 1,024 elements | 893.9 | 475.7 | 1.88× faster |
| arctan2 | 3 elements | 430.4 | 228.9 | 1.88× faster |
| where(condition): 2d | 512 × 2 | 6,020.2 | 3,200.1 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 2,128.3 | 1,130.6 | 1.88× faster |
| logical xor | 3 elements | 415.5 | 220.7 | 1.88× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 776.3 | 411.9 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.5 | 1,750.0 | 1.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 444.3 | 235.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: add | 8 × 3, float64 | 680.1 | 360.0 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,390.1 | 735.0 | 1.89× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,086.1 | 16,420.6 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 950.0 | 1.89× faster |
| 2D vector subtraction | pre-existing rows | 444.2 | 233.4 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,001.0 | 10,500.0 | 1.90× faster |
| where(condition): 2d | 8 × 2 | 840.0 | 440.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,200.0 | 1.91× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 220.0 | 1.91× faster |
| integer negative | 1,024 elements, int64 | 615.0 | 322.1 | 1.91× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,610.1 | 1,890.1 | 1.91× faster |
| arctan | 3 elements | 397.5 | 208.0 | 1.91× faster |
| 2D vector addition | pre-existing rows | 442.1 | 231.3 | 1.91× faster |
| integer pow | 3 elements, int64 | 416.3 | 217.7 | 1.91× faster |
| Output reuse: isfinite | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| linalg.norm | 1,024 elements | 1,678.0 | 876.9 | 1.91× faster |
| bitwise xor | 1,024 elements | 808.5 | 422.5 | 1.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 350.0 | 1.91× faster |
| Output reuse: negative | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| normalize | 1,024 elements | 3,250.0 | 1,691.4 | 1.92× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 750.0 | 390.0 | 1.92× faster |
| integer operator.power | 1,024 elements, int64 | 2,036.1 | 1,057.8 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.5 | 2,700.0 | 1.93× faster |
| atleast 2d | 1,024 elements | 631.0 | 327.5 | 1.93× faster |
| log1p | 3 elements | 431.0 | 223.5 | 1.93× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,350.0 | 700.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,050.5 | 2,100.0 | 1.93× faster |
| signbit | 3 elements | 422.5 | 219.0 | 1.93× faster |
| isscalar | 3 elements | 889.5 | 461.0 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 445.4 | 230.8 | 1.93× faster |
| integer divmod | 3 elements, int64 | 1,020.5 | 528.2 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,300.5 | 10,500.0 | 1.93× faster |
| integer add | 1,024 elements, int64 | 740.2 | 382.8 | 1.93× faster |
| integer subtract | 1,024 elements, int64 | 737.9 | 381.6 | 1.93× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 755.0 | 390.0 | 1.94× faster |
| Output reuse: concatenate | 8 × 3, float64 | 910.1 | 470.0 | 1.94× faster |
| integer greater | 3 elements, int64 | 399.4 | 206.0 | 1.94× faster |
| log | 3 elements | 435.5 | 224.5 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,850.5 | 2,500.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 592.5 | 305.0 | 1.94× faster |
| bitwise or | 1,024 elements | 810.4 | 416.3 | 1.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,900.5 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 438.5 | 225.2 | 1.95× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.1 | 220.0 | 1.96× faster |
| Output reuse: stack | 512 × 3, float64 | 7,880.3 | 4,030.1 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,300.0 | 1.96× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.5 | 2,300.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,501.0 | 2,300.0 | 1.96× faster |
| Output reuse: take | 8 × 3, float64 | 1,850.1 | 945.1 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,400.0 | 4,800.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.5 | 2,600.0 | 1.96× faster |
| log1p | 1,024 elements | 6,811.2 | 3,469.1 | 1.96× faster |
| arcsinh | 3 elements | 460.5 | 234.5 | 1.96× faster |
| Arguments: empty like shape | 512 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 590.0 | 300.0 | 1.97× faster |
| Output reuse: log2 | 512 × 3, float64 | 7,715.3 | 3,920.2 | 1.97× faster |
| fmin.different | 3 elements | 407.5 | 207.0 | 1.97× faster |
| log | 1,024 elements | 5,456.2 | 2,770.6 | 1.97× faster |
| diagonal | 32 × 32 | 880.0 | 446.5 | 1.97× faster |
| tan | 3 elements | 375.1 | 190.3 | 1.97× faster |
| frombuffer | 1,024 elements | 355.0 | 179.5 | 1.98× faster |
| integer power | 1,024 elements, int64 | 2,235.5 | 1,130.3 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,300.0 | 4,701.0 | 1.98× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,068.1 | 4,043.8 | 2.00× faster |
| ndim | 1,024 elements | 284.5 | 142.5 | 2.00× faster |
| negative | 1,024 elements | 595.6 | 298.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 900.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 900.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: tobytes order | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.5 | 2,300.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.5 | 800.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,201.0 | 1,600.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.5 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.5 | 700.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.5 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,601.0 | 800.0 | 2.00× faster |
| ndim | 3 elements | 284.5 | 142.0 | 2.00× faster |
| Array method: astype | 3 elements | 394.5 | 196.8 | 2.00× faster |
| integer true divide | 1,024 elements, int64 | 2,801.2 | 1,394.7 | 2.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 9,900.5 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,501.0 | 9,700.0 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,901.0 | 9,400.0 | 2.01× faster |
| isnan | 3 elements | 389.5 | 193.5 | 2.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 7,201.0 | 2.01× faster |
| Array method: flatten | 1,024 elements | 493.8 | 245.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,950.0 | 9,400.0 | 2.02× faster |
| sin | 3 elements | 366.6 | 181.6 | 2.02× faster |
| squeeze | 1 × 16 × 64 | 354.5 | 175.5 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,900.0 | 4,900.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.0 | 4,900.0 | 2.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,601.0 | 9,700.0 | 2.02× faster |
| isfinite | 3 elements | 409.5 | 202.5 | 2.02× faster |
| ceil | 3 elements | 401.1 | 198.1 | 2.02× faster |
| integer operator.negative | 1,024 elements, int64 | 651.8 | 321.9 | 2.02× faster |
| bitwise invert | 1,024 elements | 594.3 | 293.3 | 2.03× faster |
| arcsin | 3 elements | 460.0 | 227.0 | 2.03× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.1 | 375.0 | 2.03× faster |
| operator.xor | 1,024 elements | 793.3 | 390.3 | 2.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,500.0 | 7,601.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,200.5 | 9,900.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.5 | 2,200.0 | 2.05× faster |
| copy | 3 elements | 567.0 | 277.0 | 2.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,100.5 | 2.05× faster |
| log2 | 3 elements | 446.5 | 218.0 | 2.05× faster |
| bitwise not | 1,024 elements | 618.7 | 302.0 | 2.05× faster |
| bitwise xor | 3 elements | 429.2 | 209.5 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,470.2 | 2,180.1 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,950.0 | 2.05× faster |
| logical or | 1,024 elements | 1,630.9 | 794.6 | 2.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.5 | 1,900.0 | 2.05× faster |
| integer greater equal | 3 elements, int64 | 431.4 | 209.6 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| isscalar | 1,024 elements | 846.5 | 411.0 | 2.06× faster |
| integer power | 3 elements, int64 | 431.7 | 209.4 | 2.06× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 31,201.1 | 15,115.5 | 2.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 754.9 | 365.7 | 2.06× faster |
| integer less | 3 elements, int64 | 393.5 | 190.6 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,050.5 | 9,700.5 | 2.07× faster |
| invert | 1,024 elements | 605.6 | 292.8 | 2.07× faster |
| Array method: copy | 1,024 elements | 509.1 | 246.1 | 2.07× faster |
| arccos | 3 elements | 368.5 | 178.1 | 2.07× faster |
| empty like | 1,024 elements | 401.5 | 194.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,400.5 | 2.07× faster |
| diagonal | 1 × 3 | 907.0 | 437.5 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,410.0 | 680.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,600.0 | 2.08× faster |
| Output reuse: log | 512 × 3, float64 | 7,500.3 | 3,610.1 | 2.08× faster |
| frombuffer | 3 elements | 372.0 | 179.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,200.0 | 2,500.0 | 2.08× faster |
| exp | 3 elements | 462.0 | 222.0 | 2.08× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,336.4 | 641.5 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,350.0 | 2.09× faster |
| bitwise or | 3 elements | 428.4 | 205.4 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,251.0 | 12,100.0 | 2.09× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 48,001.0 | 23,001.0 | 2.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,050.5 | 7,200.0 | 2.09× faster |
| integer less equal | 3 elements, int64 | 400.1 | 191.4 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,200.0 | 2.09× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,758.0 | 1,316.0 | 2.10× faster |
| interp.periodic | 1,024 elements | 38,882.8 | 18,530.1 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,050.5 | 500.0 | 2.10× faster |
| arange | 3 elements | 461.6 | 219.7 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 950.0 | 2.11× faster |
| floor | 3 elements | 393.3 | 186.8 | 2.11× faster |
| expm1 | 1,024 elements | 5,757.7 | 2,734.1 | 2.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,900.5 | 4,700.0 | 2.11× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,890.1 | 1,370.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.0 | 360.0 | 2.11× faster |
| size | 3 elements | 326.5 | 154.5 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,500.0 | 2.11× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 48,701.0 | 23,001.0 | 2.12× faster |
| 2D vector component-wise division | pre-existing rows | 432.0 | 204.0 | 2.12× faster |
| dot | 1,024 elements | 752.1 | 354.6 | 2.12× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,380.3 | 3,950.1 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,800.5 | 11,200.0 | 2.13× faster |
| sign | 3 elements | 385.4 | 181.1 | 2.13× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 39,021.4 | 18,335.6 | 2.13× faster |
| hypot | 3 elements | 429.0 | 201.5 | 2.13× faster |
| size | 1,024 elements | 320.5 | 150.5 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,900.5 | 2,300.0 | 2.13× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 750.5 | 2.13× faster |
| left shift | 3 elements | 397.0 | 186.1 | 2.13× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| Array method: all | 1,024 elements | 1,742.9 | 816.9 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.5 | 2,200.5 | 2.14× faster |
| Output reuse: ceil | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| vector norm: ord=1, axis=0 | 512 elements | 3,120.1 | 1,460.1 | 2.14× faster |
| maximum | 3 elements | 418.4 | 195.5 | 2.14× faster |
| less | 3 elements | 406.9 | 190.1 | 2.14× faster |
| not equal | 3 elements | 411.4 | 192.0 | 2.14× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| operator.divmod | 3 elements | 1,018.7 | 475.2 | 2.14× faster |
| isinf | 3 elements | 431.0 | 201.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,301.0 | 4,800.0 | 2.15× faster |
| 3D vector component-wise division | pre-existing rows | 446.2 | 207.8 | 2.15× faster |
| greater | 3 elements | 443.8 | 206.6 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,700.0 | 2.15× faster |
| logical and | 3 elements | 417.9 | 194.1 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,600.0 | 2.15× faster |
| Output reuse: vecdot | 8 × 3, float64 | 950.0 | 440.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,700.5 | 9,100.0 | 2.16× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,901.0 | 7,800.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,250.5 | 1,500.0 | 2.17× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,250.2 | 2,420.1 | 2.17× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| integer positive | 3 elements, int64 | 356.7 | 164.1 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| less equal | 3 elements | 439.4 | 202.1 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,400.0 | 2.18× faster |
| cos | 3 elements | 386.5 | 177.5 | 2.18× faster |
| integer divide | 1,024 elements, int64 | 2,970.1 | 1,363.5 | 2.18× faster |
| bitwise not | 3 elements | 367.4 | 168.6 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,101.0 | 10,600.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.5 | 2,500.0 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 2,201.0 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.5 | 2,200.0 | 2.18× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,901.0 | 8,201.0 | 2.18× faster |
| integer add | 3 elements, int64 | 399.3 | 182.8 | 2.18× faster |
| integer operator.add | 1,024 elements, int64 | 791.5 | 361.9 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,601.0 | 2,100.0 | 2.19× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 680.0 | 310.0 | 2.19× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,570.0 | 715.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,000.0 | 9,100.0 | 2.20× faster |
| integer multiply | 3 elements, int64 | 403.6 | 183.5 | 2.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.5 | 2,500.0 | 2.20× faster |
| column stack | 1,024 elements | 3,099.1 | 1,408.0 | 2.20× faster |
| integer equal | 3 elements, int64 | 452.7 | 205.2 | 2.21× faster |
| arcsin | 1,024 elements | 6,453.2 | 2,925.1 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,551.0 | 11,100.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,400.5 | 4,700.0 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,550.0 | 700.0 | 2.21× faster |
| logical not | 3 elements | 368.4 | 166.2 | 2.22× faster |
| integer subtract | 3 elements, int64 | 401.9 | 181.2 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,750.5 | 10,701.0 | 2.22× faster |
| minimum | 3 elements | 433.3 | 194.5 | 2.23× faster |
| equal | 3 elements | 496.1 | 222.5 | 2.23× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,230.3 | 4,580.1 | 2.23× faster |
| integer operator.invert | 1,024 elements, int64 | 653.0 | 292.3 | 2.23× faster |
| invert | 3 elements | 367.6 | 164.3 | 2.24× faster |
| integer remainder | 3 elements, int64 | 478.7 | 213.6 | 2.24× faster |
| Output reuse: clip | 512 × 3, float64 | 3,300.1 | 1,470.1 | 2.24× faster |
| bitwise invert | 3 elements | 368.2 | 164.0 | 2.25× faster |
| integer absolute | 3 elements, int64 | 362.0 | 160.9 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 810.1 | 360.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,350.5 | 600.0 | 2.25× faster |
| integer not equal | 3 elements, int64 | 463.6 | 205.5 | 2.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,950.0 | 2.26× faster |
| random.randint | 1,024 elements | 13,968.5 | 6,188.2 | 2.26× faster |
| integer abs | 3 elements, int64 | 366.4 | 162.3 | 2.26× faster |
| arctan | 1,024 elements | 6,430.7 | 2,847.1 | 2.26× faster |
| positive | 3 elements | 369.0 | 163.3 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,200.0 | 2,300.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,200.0 | 2,300.0 | 2.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 750.5 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 7,437.8 | 3,281.5 | 2.27× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,100.0 | 11,500.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,401.0 | 10,750.5 | 2.27× faster |
| where(condition): 1d | 512 elements | 1,710.1 | 750.0 | 2.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,250.5 | 2,300.0 | 2.28× faster |
| integer divmod | 1,024 elements, int64 | 11,237.4 | 4,919.3 | 2.28× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,001.0 | 11,801.0 | 2.29× faster |
| greater equal | 3 elements | 450.3 | 196.7 | 2.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 37,811.3 | 16,505.6 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 2,400.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,400.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,050.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,750.5 | 10,351.0 | 2.29× faster |
| inner | 1,024 elements | 951.5 | 414.5 | 2.30× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,951.0 | 7,800.0 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 650.5 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,300.0 | 10,101.0 | 2.31× faster |
| random.rand | 3 elements | 731.0 | 316.5 | 2.31× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,310.1 | 1,000.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,500.0 | 8,000.0 | 2.31× faster |
| 2D vector absolute value | pre-existing rows | 379.9 | 164.1 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,701.0 | 11,100.0 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,000.5 | 9,900.5 | 2.32× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,650.1 | 1,140.0 | 2.32× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,490.1 | 640.0 | 2.33× faster |
| sqrt | 3 elements | 359.4 | 154.2 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,565.1 | 670.0 | 2.34× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,801.0 | 9,700.0 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 382.3 | 162.6 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,550.5 | 8,300.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,200.0 | 7,301.0 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,650.5 | 700.0 | 2.36× faster |
| arcsinh | 1,024 elements | 18,392.1 | 7,759.3 | 2.37× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,000.5 | 9,700.5 | 2.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,600.0 | 3,200.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,101.0 | 9,701.0 | 2.38× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,690.3 | 3,645.1 | 2.38× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 310.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,501.0 | 11,100.0 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| absolute | 3 elements | 370.8 | 155.1 | 2.39× faster |
| squared distance | 1,024 elements | 2,153.0 | 898.1 | 2.40× faster |
| abs | 3 elements | 371.6 | 155.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 2,500.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,085.3 | 3,780.1 | 2.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,301.0 | 2,200.0 | 2.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,480.2 | 2,270.1 | 2.41× faster |
| Output reuse: take | 512 × 3, float64 | 3,940.2 | 1,630.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| operator.right shift | 3 elements | 460.1 | 189.6 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 280.0 | 2.43× faster |
| exp | 1,024 elements | 5,653.7 | 2,324.6 | 2.43× faster |
| sin out | 512 elements | 3,530.1 | 1,450.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,801.0 | 3,200.0 | 2.44× faster |
| integer operator.less | 3 elements, int64 | 451.7 | 185.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 900.0 | 2.44× faster |
| in-place mod | 1,024 elements | 8,100.0 | 3,300.0 | 2.45× faster |
| argmax | 1,024 elements | 1,716.6 | 698.5 | 2.46× faster |
| result type | 3 elements | 269.3 | 109.5 | 2.46× faster |
| Array method: min | 3 elements | 674.7 | 274.3 | 2.46× faster |
| integer operator.bitwise or | 3 elements, int64 | 445.7 | 181.1 | 2.46× faster |
| copy | 1,024 elements | 828.5 | 336.5 | 2.46× faster |
| integer operator.bitwise and | 3 elements, int64 | 449.2 | 182.4 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.5 | 1,800.0 | 2.47× faster |
| integer operator.equal | 3 elements, int64 | 450.5 | 182.2 | 2.47× faster |
| squared length | 1,024 elements | 1,115.2 | 450.9 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,701.0 | 1,900.0 | 2.47× faster |
| integer operator.less equal | 3 elements, int64 | 453.1 | 183.1 | 2.47× faster |
| operator.matmul | 1,024 elements | 959.0 | 387.5 | 2.47× faster |
| result type | 1,024 elements | 289.7 | 117.0 | 2.48× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| integer minimum | 3 elements, int64 | 497.9 | 201.0 | 2.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 2,200.0 | 2.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,350.5 | 1,350.5 | 2.48× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 18,501.0 | 7,450.5 | 2.48× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 6,000.0 | 2.48× faster |
| copysign | 1,024 elements | 1,331.5 | 534.5 | 2.49× faster |
| nonzero | 3 elements | 658.0 | 264.0 | 2.49× faster |
| integer operator.not equal | 3 elements, int64 | 456.0 | 182.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,250.5 | 3,700.0 | 2.50× faster |
| integer operator.power | 3 elements, int64 | 471.3 | 188.3 | 2.50× faster |
| integer operator.greater equal | 3 elements, int64 | 477.6 | 190.8 | 2.50× faster |
| operator.left shift | 3 elements | 467.5 | 186.7 | 2.50× faster |
| cumprod | 1,024 elements | 5,535.1 | 2,203.5 | 2.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,500.0 | 2.52× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 18,900.0 | 7,500.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,301.0 | 2,500.0 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.5 | 2,200.0 | 2.52× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,400.0 | 5,700.0 | 2.53× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,340.0 | 530.0 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| reshape | 1,024 elements | 876.5 | 346.5 | 2.53× faster |
| negative | 3 elements | 398.1 | 156.8 | 2.54× faster |
| integer negative | 3 elements, int64 | 397.1 | 156.4 | 2.54× faster |
| arccos | 1,024 elements | 6,663.8 | 2,622.9 | 2.54× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,116.0 | 11,050.4 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,650.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D vector unary plus | pre-existing rows | 424.9 | 166.9 | 2.55× faster |
| Output reuse: positive | 512 × 3, float64 | 1,070.0 | 420.0 | 2.55× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,395.1 | 940.1 | 2.55× faster |
| integer remainder | 1,024 elements, int64 | 8,877.9 | 3,483.8 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| integer operator.remainder | 3 elements, int64 | 469.2 | 183.9 | 2.55× faster |
| operator.floordiv | 3 elements | 483.8 | 189.6 | 2.55× faster |
| bool | scalar 1,024 | 309.0 | 121.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 411.7 | 161.0 | 2.56× faster |
| shape | 1,024 elements | 302.0 | 118.0 | 2.56× faster |
| bool | scalar 3 | 308.5 | 120.5 | 2.56× faster |
| 3D vector unary plus | pre-existing rows | 425.3 | 166.0 | 2.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,950.5 | 3,100.0 | 2.56× faster |
| integer operator.multiply | 3 elements, int64 | 450.9 | 175.8 | 2.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,650.5 | 2,200.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.positive | 3 elements, int64 | 410.6 | 159.1 | 2.58× faster |
| operator.xor | 3 elements | 479.7 | 185.8 | 2.58× faster |
| shape | 3 elements | 303.5 | 117.5 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,200.0 | 2.58× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,694.6 | 2,975.3 | 2.59× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 660.0 | 255.0 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,200.0 | 2.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,700.5 | 4,900.0 | 2.59× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 270.0 | 2.59× faster |
| integer operator.subtract | 3 elements, int64 | 448.3 | 172.9 | 2.59× faster |
| Array method: max | 3 elements | 662.7 | 255.3 | 2.60× faster |
| divmod | 3 elements | 1,090.0 | 419.8 | 2.60× faster |
| integer operator.add | 3 elements, int64 | 450.3 | 173.4 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,800.0 | 3,000.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| prod | 1,024 elements | 2,867.6 | 1,102.5 | 2.60× faster |
| integer mod | 1,024 elements, int64 | 8,842.0 | 3,398.4 | 2.60× faster |
| column stack | 3 elements | 1,985.1 | 760.0 | 2.61× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,450.5 | 1,700.0 | 2.62× faster |
| Output reuse: exp | 512 × 3, float64 | 7,450.3 | 2,845.1 | 2.62× faster |
| integer operator.invert | 3 elements, int64 | 419.7 | 160.2 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.5 | 800.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,700.5 | 3,300.0 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.5 | 1,650.0 | 2.64× faster |
| Array method: prod | 3 elements | 776.0 | 294.0 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,450.4 | 3,570.2 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| Arguments: interp period | 512 elements | 17,785.6 | 6,710.2 | 2.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,100.5 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,000.5 | 7,500.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.5 | 600.0 | 2.67× faster |
| Output reuse: cos | 512 × 3, float64 | 8,750.3 | 3,280.1 | 2.67× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,725.1 | 1,020.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,350.5 | 2,000.0 | 2.68× faster |
| vstack | 1,024 elements | 2,912.6 | 1,087.5 | 2.68× faster |
| Output reuse: less | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,680.6 | 6,215.2 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,051.0 | 9,700.5 | 2.69× faster |
| where | 1,024 elements | 1,890.0 | 703.4 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,450.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,851.0 | 7,000.5 | 2.69× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,400.5 | 7,200.0 | 2.69× faster |
| unravel index | 3 elements | 938.0 | 348.0 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,700.5 | 7,301.0 | 2.70× faster |
| integer maximum | 3 elements, int64 | 522.0 | 193.2 | 2.70× faster |
| integer operator.absolute | 3 elements, int64 | 423.7 | 156.8 | 2.70× faster |
| 3D vector negation | pre-existing rows | 435.1 | 161.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 1,550.5 | 2.71× faster |
| array equiv | 1,024 elements | 2,553.6 | 942.5 | 2.71× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,765.1 | 1,020.1 | 2.71× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,130.1 | 785.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,700.0 | 3,200.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,051.0 | 9,200.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,350.5 | 3,800.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 550.0 | 2.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.5 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 6,950.5 | 2.73× faster |
| nanmax | 1,024 elements, finite/NaN | 3,833.6 | 1,402.0 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 9,000.3 | 3,280.2 | 2.74× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,001.0 | 8,700.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,100.5 | 6,900.5 | 2.77× faster |
| Output reuse: copysign | 8 × 3, float64 | 665.0 | 240.0 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,000.0 | 1,800.0 | 2.78× faster |
| cos | 1,024 elements | 6,600.2 | 2,372.5 | 2.78× faster |
| 2D vector negation | pre-existing rows | 438.3 | 157.4 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,451.0 | 3,750.5 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,650.5 | 2.79× faster |
| bitwise and | 3 elements | 513.1 | 184.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: equal | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| transpose | 1 × 3 | 513.0 | 183.5 | 2.80× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,970.1 | 1,420.1 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,001.0 | 2,500.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,601.0 | 2,000.0 | 2.80× faster |
| transpose | 16 × 64 | 513.0 | 183.0 | 2.80× faster |
| operator.divmod | 1,024 elements | 9,953.1 | 3,544.1 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,740.2 | 1,330.0 | 2.81× faster |
| nanmin | 1,024 elements, finite/NaN | 3,867.1 | 1,375.0 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,500.0 | 1,600.0 | 2.81× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,070.0 | 380.0 | 2.82× faster |
| log10 | 1,024 elements | 8,662.3 | 3,065.6 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 515.9 | 182.3 | 2.83× faster |
| integer true divide | 3 elements, int64 | 990.5 | 349.9 | 2.83× faster |
| integer positive | 1,024 elements, int64 | 649.6 | 229.4 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| sin | 1,024 elements | 6,439.8 | 2,269.9 | 2.84× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,420.1 | 500.0 | 2.84× faster |
| Output reuse: fmax | 8 × 3, float64 | 740.0 | 260.0 | 2.85× faster |
| round.decimals | 3 elements | 3,127.6 | 1,096.0 | 2.85× faster |
| reshape | 3 elements | 909.5 | 318.5 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 660.1 | 230.0 | 2.87× faster |
| count nonzero | 3 elements | 400.5 | 139.5 | 2.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| Output reuse: round | 8 × 3, float64 | 1,325.1 | 460.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,851.0 | 9,600.0 | 2.90× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,090.1 | 720.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,400.5 | 8,401.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| around.decimals | 3 elements | 3,154.6 | 1,084.5 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,651.0 | 9,501.0 | 2.91× faster |
| Output reuse: greater | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 23,100.5 | 7,900.0 | 2.92× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,165.1 | 740.1 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| Array method: sum | 1,024 elements | 930.1 | 317.1 | 2.93× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,335.1 | 795.1 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,001.0 | 1,700.0 | 2.94× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 498.0 | 169.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| Output reuse: greater equal | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 2,400.0 | 2.96× faster |
| integer floor divide | 1,024 elements, int64 | 8,451.6 | 2,855.6 | 2.96× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.5 | 1,250.0 | 2.96× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,010.1 | 1,015.0 | 2.97× faster |
| integer divide | 3 elements, int64 | 931.3 | 314.0 | 2.97× faster |
| interp.unordered | 3 elements | 938.5 | 316.0 | 2.97× faster |
| Array protocol: iter | 3 int64 elements | 748.4 | 251.3 | 2.98× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,000.0 | 670.0 | 2.99× faster |
| nonzero | 1,024 elements | 3,187.6 | 1,067.0 | 2.99× faster |
| operator.floordiv | 1,024 elements | 8,031.5 | 2,680.1 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.5 | 1,600.0 | 3.00× faster |
| isneginf | 1,024 elements | 2,088.6 | 696.0 | 3.00× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,780.4 | 3,925.1 | 3.00× faster |
| intp | scalar 1,024 | 351.5 | 117.0 | 3.00× faster |
| integer operator.true divide | 3 elements, int64 | 971.4 | 323.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,851.0 | 8,901.0 | 3.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,050.5 | 2,000.0 | 3.03× faster |
| Arguments: index range | 512 × 3, float64 | 27,335.9 | 9,020.3 | 3.03× faster |
| diag | 3 elements | 1,299.0 | 427.0 | 3.04× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,801.0 | 1,900.0 | 3.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.5 | 1,800.0 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,300.0 | 8,600.0 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| array equal | 1,024 elements | 2,164.1 | 705.0 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| interp | 3 elements | 931.5 | 302.0 | 3.08× faster |
| integer operator.positive | 1,024 elements, int64 | 689.5 | 223.4 | 3.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,401.0 | 1,100.0 | 3.09× faster |
| eye | 2 × 2 | 1,226.5 | 396.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.5 | 1,400.0 | 3.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 1,950.5 | 3.13× faster |
| diag | 32 elements | 1,688.1 | 539.5 | 3.13× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,735.2 | 1,830.1 | 3.13× faster |
| fliplr | 1,024 elements | 454.5 | 144.5 | 3.15× faster |
| degrees | 1,024 elements | 1,741.3 | 553.3 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,050.5 | 5,100.0 | 3.15× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,085.3 | 3,200.1 | 3.15× faster |
| vstack | 3 elements | 2,364.1 | 749.5 | 3.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 754.4 | 238.8 | 3.16× faster |
| rad2deg | 1,024 elements | 1,749.7 | 553.6 | 3.16× faster |
| sort | 3 elements, non-monotonic | 1,027.5 | 325.0 | 3.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.5 | 1,500.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.5 | 600.0 | 3.17× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,390.1 | 1,070.0 | 3.17× faster |
| fliplr | 3 elements | 466.0 | 147.0 | 3.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| ptp | 1,024 elements | 2,967.6 | 932.5 | 3.18× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,340.1 | 420.0 | 3.19× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| searchsorted | 1,024 elements | 14,100.0 | 4,405.1 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| Array method: any | 3 elements | 1,476.1 | 458.0 | 3.22× faster |
| int64 | scalar 3 | 387.0 | 120.0 | 3.23× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,901.0 | 7,400.5 | 3.23× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,235.1 | 1,000.0 | 3.24× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,500.0 | 1,700.0 | 3.24× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,945.1 | 600.0 | 3.24× faster |
| Output reuse: stack | 8 × 3, float64 | 2,790.1 | 860.0 | 3.24× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.5 | 400.0 | 3.25× faster |
| array equiv | 3 elements | 1,987.6 | 611.0 | 3.25× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,520.1 | 1,080.0 | 3.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.5 | 1,100.0 | 3.27× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,204.7 | 10,719.4 | 3.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| flatnonzero | 1,024 elements | 3,937.6 | 1,198.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,250.5 | 1,900.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,250.5 | 1,900.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,950.0 | 1,200.0 | 3.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,700.5 | 3.29× faster |
| intp | scalar 3 | 375.5 | 114.0 | 3.29× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 23,800.5 | 7,201.0 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.5 | 1,800.0 | 3.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,600.5 | 3.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.5 | 1,900.0 | 3.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 450.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,001.0 | 1,500.0 | 3.33× faster |
| argmin | 1,024 elements | 1,602.6 | 478.0 | 3.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,400.5 | 3.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,050.5 | 1,800.0 | 3.36× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.5 | 1,600.0 | 3.38× faster |
| distance | 1,024 elements | 2,908.2 | 861.5 | 3.38× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,760.0 | 520.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,900.0 | 560.0 | 3.39× faster |
| int64 | scalar 1,024 | 389.0 | 114.5 | 3.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| isposinf | 1,024 elements | 2,530.6 | 743.0 | 3.41× faster |
| trace | 32 × 32 | 1,418.1 | 416.0 | 3.41× faster |
| stack | 1,024 elements | 3,725.1 | 1,092.6 | 3.41× faster |
| diff | 1,024 elements | 3,324.6 | 975.0 | 3.41× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,220.1 | 1,230.0 | 3.43× faster |
| eye | 32 × 32 | 1,736.6 | 505.0 | 3.44× faster |
| Array protocol: iter | 1,024 int64 elements | 35,901.7 | 10,422.4 | 3.44× faster |
| outer | 1,024 elements | 11,838.4 | 3,433.1 | 3.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,145.2 | 1,200.0 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.0 | 2,200.0 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.1 | 390.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,201.0 | 3,800.0 | 3.47× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,390.0 | 400.1 | 3.47× faster |
| Output reuse: clip | 8 × 3, float64 | 2,440.1 | 700.0 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,600.0 | 3,900.0 | 3.49× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,601.0 | 3,900.0 | 3.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,650.5 | 3,600.0 | 3.51× faster |
| tan | 1,024 elements | 8,492.6 | 2,414.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,400.0 | 3,800.0 | 3.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,500.5 | 4,100.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,501.0 | 4,100.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| count nonzero | 1,024 elements | 923.5 | 260.0 | 3.55× faster |
| trace | 1 × 3 | 1,424.5 | 400.5 | 3.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,701.0 | 1,600.0 | 3.56× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,820.1 | 790.0 | 3.57× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,650.5 | 4,100.0 | 3.57× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,601.0 | 3,800.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,800.5 | 3,850.0 | 3.58× faster |
| flatnonzero | 3 elements | 1,410.1 | 393.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,900.0 | 2,200.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,700.0 | 3.59× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| rollaxis | 16 × 64 | 849.5 | 235.5 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,300.0 | 3.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,401.0 | 3,700.0 | 3.62× faster |
| in-place bitwise xor | 1,024 elements | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: tan | 512 × 3, float64 | 11,515.4 | 3,170.1 | 3.63× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,890.0 | 520.0 | 3.63× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,310.2 | 2,000.1 | 3.65× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.1 | 610.1 | 3.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,230.1 | 1,155.1 | 3.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,020.0 | 550.1 | 3.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,190.1 | 1,140.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.5 | 3,400.0 | 3.68× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,920.0 | 520.0 | 3.69× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,660.1 | 990.0 | 3.70× faster |
| broadcast arrays | 1,024 elements | 1,552.6 | 419.5 | 3.70× faster |
| integer operator.matmul | 3 elements, int64 | 815.5 | 220.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| frombuffer.offset | 1,024 elements | 712.5 | 191.5 | 3.72× faster |
| array equal | 3 elements | 1,706.6 | 458.5 | 3.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.0 | 3,800.5 | 3.74× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 961.3 | 256.7 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,240.0 | 330.0 | 3.76× faster |
| positive | 1,024 elements | 859.1 | 228.3 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,300.0 | 3.77× faster |
| broadcast shapes | 3 elements | 1,354.5 | 359.0 | 3.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,150.5 | 1,100.0 | 3.77× faster |
| broadcast arrays | 3 elements | 1,579.1 | 418.5 | 3.77× faster |
| full like | 1,024 elements | 1,300.5 | 344.5 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,650.5 | 3,600.0 | 3.79× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,301.0 | 3,500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.5 | 1,000.0 | 3.80× faster |
| all | 1,024 elements | 2,880.9 | 757.7 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,700.5 | 3,600.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,701.0 | 3,600.0 | 3.81× faster |
| Arguments: index range | 8 × 3, float64 | 2,900.1 | 760.1 | 3.82× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,025.0 | 530.0 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,150.0 | 300.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.5 | 1,200.0 | 3.83× faster |
| matmul | 3 elements | 832.0 | 217.0 | 3.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,100.1 | 1,330.0 | 3.83× faster |
| ravel multi index | 3 elements | 1,053.5 | 273.5 | 3.85× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,100.5 | 3,400.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,650.5 | 3,800.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,750.5 | 3,300.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.5 | 3,800.5 | 3.87× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,240.0 | 320.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,801.0 | 3,300.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,600.5 | 3,500.0 | 3.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,450.5 | 1,400.0 | 3.89× faster |
| Array method: sum | 3 elements | 649.7 | 166.6 | 3.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,150.2 | 1,320.1 | 3.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,300.5 | 3,400.0 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| broadcast shapes | 1,024 elements | 1,404.5 | 358.5 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,900.5 | 1,250.5 | 3.92× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,020.4 | 260.2 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,700.5 | 4,000.5 | 3.92× faster |
| frombuffer.offset | 3 elements | 727.0 | 185.0 | 3.93× faster |
| full | 1,024 elements | 1,114.5 | 283.5 | 3.93× faster |
| Output reuse: radians | 512 × 3, float64 | 2,325.1 | 590.0 | 3.94× faster |
| vecdot | 3 elements | 835.5 | 211.0 | 3.96× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,350.4 | 2,360.1 | 3.96× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 33,301.0 | 8,400.0 | 3.96× faster |
| fabs | 1,024 elements | 1,892.6 | 477.0 | 3.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,013.4 | 253.6 | 4.00× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 977.1 | 244.5 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,000.0 | 250.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.5 | 700.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.5 | 250.0 | 4.00× faster |
| cumsum | 1,024 elements | 4,399.7 | 1,098.5 | 4.01× faster |
| amax | 1,024 elements | 2,001.9 | 497.6 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,950.5 | 3,200.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,601.0 | 3,600.0 | 4.06× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,055.5 | 259.8 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,009.2 | 248.4 | 4.06× faster |
| rollaxis | 1 × 3 | 846.0 | 207.5 | 4.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D vector addition | indexed row, tuple as left operand | 998.7 | 244.4 | 4.09× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,790.1 | 1,170.0 | 4.09× faster |
| Arguments: searchsorted right | 8 elements | 1,230.1 | 300.0 | 4.10× faster |
| Array method: any | 1,024 elements | 1,820.6 | 444.0 | 4.10× faster |
| sinh | 1,024 elements | 11,724.4 | 2,853.1 | 4.11× faster |
| diff | 3 elements | 2,676.6 | 650.0 | 4.12× faster |
| moveaxis | 1 × 3 | 3,496.6 | 849.0 | 4.12× faster |
| where | 3 elements | 886.8 | 214.9 | 4.13× faster |
| Arguments: searchsorted right | 512 elements | 1,280.0 | 310.0 | 4.13× faster |
| linspace: retstep=True | 512 samples | 7,295.3 | 1,765.1 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| stack | 3 elements | 2,923.9 | 705.0 | 4.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,160.4 | 2,205.1 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,500.5 | 3,000.0 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,601.0 | 3,500.0 | 4.17× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,033.4 | 247.1 | 4.18× faster |
| full like | 3 elements | 979.0 | 234.0 | 4.18× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 33,501.0 | 8,000.0 | 4.19× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,019.5 | 242.8 | 4.20× faster |
| ix  | 1,024 elements | 3,028.8 | 721.3 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,700.0 | 3,500.0 | 4.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.5 | 700.0 | 4.21× faster |
| moveaxis | 16 × 64 | 3,559.1 | 844.0 | 4.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| interp.unordered | 1,024 elements | 56,945.0 | 13,343.0 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| amin | 1,024 elements | 2,125.0 | 497.3 | 4.27× faster |
| hstack | 1,024 elements | 2,397.2 | 561.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,001.0 | 1,400.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,001.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,001.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,001.0 | 700.0 | 4.29× faster |
| ix  | 3 elements | 3,013.1 | 702.8 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,050.5 | 3,500.0 | 4.30× faster |
| full | 3 elements | 744.5 | 173.0 | 4.30× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,103.4 | 255.4 | 4.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,350.5 | 1,700.0 | 4.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,055.0 | 243.9 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: sum | 512 × 3, float64 | 8,765.3 | 2,015.0 | 4.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,850.5 | 2,950.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,050.5 | 700.0 | 4.36× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.5 | 700.0 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,050.5 | 700.0 | 4.36× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,705.1 | 620.0 | 4.36× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,495.3 | 2,400.1 | 4.37× faster |
| arctan2 | 1,024 elements | 15,056.5 | 3,427.0 | 4.39× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,870.1 | 880.0 | 4.40× faster |
| take | 3 elements | 1,216.5 | 276.0 | 4.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,070.5 | 242.1 | 4.42× faster |
| identity | 32 × 32 | 2,391.1 | 540.5 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,101.0 | 700.0 | 4.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,990.1 | 900.0 | 4.43× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,087.2 | 244.9 | 4.44× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 792.6 | 178.1 | 4.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,835.1 | 860.0 | 4.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,700.0 | 4.47× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,110.4 | 246.9 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.5 | 700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.5 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.5 | 700.0 | 4.50× faster |
| around | 1,024 elements | 1,902.6 | 422.5 | 4.50× faster |
| Array method: all | 3 elements | 1,252.8 | 277.8 | 4.51× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,110.1 | 246.0 | 4.51× faster |
| ones | 1,024 elements | 1,307.5 | 288.1 | 4.54× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 991.8 | 218.4 | 4.54× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| identity | 2 × 2 | 2,020.1 | 444.0 | 4.55× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,801.0 | 5,450.0 | 4.55× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,091.2 | 239.6 | 4.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,050.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,201.0 | 700.0 | 4.57× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,470.1 | 320.0 | 4.59× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,315.1 | 500.0 | 4.63× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,985.6 | 3,880.1 | 4.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,575.2 | 770.1 | 4.64× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,250.5 | 700.0 | 4.64× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 814.8 | 175.0 | 4.66× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,720.2 | 1,440.1 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| 2D vector addition | existing row, tuple as left operand | 843.1 | 179.8 | 4.69× faster |
| 2D vector cross product | pre-existing rows | 534.4 | 113.8 | 4.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 4,050.2 | 860.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| unique: return index | 512 elements | 15,220.5 | 3,225.1 | 4.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,550.1 | 750.0 | 4.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,320.1 | 700.0 | 4.74× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,490.3 | 2,000.1 | 4.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 4,190.2 | 880.1 | 4.76× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,910.4 | 2,290.1 | 4.76× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 650.5 | 4.77× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,885.3 | 1,860.0 | 4.78× faster |
| zeros like: dtype=bool | 8 elements | 1,390.0 | 290.1 | 4.79× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,840.1 | 800.0 | 4.80× faster |
| expand dims | 1,024 elements | 2,027.1 | 422.0 | 4.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.5 | 1,100.0 | 4.82× faster |
| Output reuse: std | 512 × 3, float64 | 30,111.0 | 6,235.2 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 600.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,900.0 | 600.0 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 866.2 | 179.2 | 4.83× faster |
| array | 1,024 elements | 28,484.5 | 5,887.2 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| radians | 1,024 elements | 1,773.8 | 365.1 | 4.86× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,580.1 | 530.0 | 4.87× faster |
| Output reuse: var | 512 × 3, float64 | 28,996.0 | 5,950.2 | 4.87× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,785.1 | 980.0 | 4.88× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 965.4 | 197.6 | 4.89× faster |
| round | 1,024 elements | 1,871.0 | 382.7 | 4.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.5 | 1,000.0 | 4.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| deg2rad | 1,024 elements | 1,783.4 | 362.1 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| indices | 32 × 32 | 4,143.1 | 838.5 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as right operand | 899.5 | 181.1 | 4.97× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,340.1 | 470.0 | 4.98× faster |
| 2D vector addition | existing row, tuple as right operand | 886.7 | 177.9 | 4.98× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,025.2 | 1,610.0 | 4.98× faster |
| repeat | 3 elements | 1,157.0 | 232.0 | 4.99× faster |
| broadcast to | 3 elements | 2,877.1 | 575.5 | 5.00× faster |
| cross | 1,024 × 3 | 29,856.0 | 5,971.3 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,500.0 | 700.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.5 | 1,400.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.5 | 1,200.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,001.0 | 600.0 | 5.00× faster |
| expand dims | 3 elements | 2,120.1 | 422.0 | 5.02× faster |
| 3D vector addition | existing row, tuple as right operand | 904.7 | 179.8 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,050.5 | 1,400.0 | 5.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 914.9 | 181.6 | 5.04× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,885.1 | 770.0 | 5.05× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,301.0 | 5,000.0 | 5.06× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,860.2 | 960.1 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 600.5 | 5.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.5 | 1,200.0 | 5.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,855.2 | 950.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,650.5 | 1,300.0 | 5.12× faster |
| broadcast to | 1,024 elements | 3,056.1 | 595.5 | 5.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,950.5 | 1,350.5 | 5.15× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,906.1 | 5,995.2 | 5.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.5 | 5.16× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,530.1 | 490.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: std correction | 512 × 3, float64 | 30,026.0 | 5,810.2 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,380.2 | 650.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,650.5 | 700.0 | 5.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.5 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| zeros like: dtype=int | 8 elements | 1,410.1 | 270.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.5 | 1,300.0 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,150.5 | 600.0 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,150.5 | 600.0 | 5.25× faster |
| inner | 3 elements | 819.0 | 155.5 | 5.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.5 | 1,300.0 | 5.27× faster |
| 2D vector subtraction | existing row, tuple as left operand | 956.3 | 180.2 | 5.31× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,991.0 | 5,620.2 | 5.34× faster |
| ravel multi index | 1,024 elements | 4,939.7 | 922.5 | 5.35× faster |
| zeros like: dtype=float | 8 elements | 1,420.1 | 265.1 | 5.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,901.0 | 1,100.0 | 5.36× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,275.5 | 2,660.1 | 5.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,131.0 | 5,420.2 | 5.37× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,440.1 | 640.0 | 5.38× faster |
| zeros like: dtype=bool | 512 elements | 1,560.0 | 290.0 | 5.38× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,601.0 | 4,200.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| Arguments: var correction | 512 × 3, float64 | 29,441.0 | 5,440.2 | 5.41× faster |
| meshgrid | two 32-element vectors | 17,962.1 | 3,315.1 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,050.5 | 1,300.0 | 5.42× faster |
| 3D vector subtraction | existing row, tuple as left operand | 997.1 | 183.5 | 5.43× faster |
| 3D vector addition | existing row, tuple as left operand | 989.1 | 181.8 | 5.44× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,470.2 | 1,370.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| determinant | 32 × 32 | 10,600.4 | 1,933.3 | 5.48× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,345.1 | 610.0 | 5.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.5 | 600.0 | 5.50× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,326.0 | 5,500.2 | 5.51× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.5 | 1,100.0 | 5.55× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 998.9 | 179.8 | 5.56× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,620.2 | 1,370.1 | 5.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,350.5 | 600.0 | 5.58× faster |
| linalg.det | 32 × 32 | 10,606.4 | 1,897.8 | 5.59× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 984.8 | 176.2 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,150.5 | 1,100.0 | 5.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 37,401.2 | 6,660.3 | 5.62× faster |
| outer | 3 elements | 2,112.1 | 374.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.5 | 600.0 | 5.67× faster |
| Array method: mean | 1,024 elements | 3,337.1 | 587.5 | 5.68× faster |
| ones like | 1,024 elements | 1,706.1 | 298.0 | 5.73× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,840.1 | 320.0 | 5.75× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,325.1 | 230.0 | 5.76× faster |
| Output reuse: ptp | 512 × 3, float64 | 34,761.2 | 5,950.2 | 5.84× faster |
| operator.matmul | 3 elements | 873.5 | 149.5 | 5.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,850.5 | 1,000.0 | 5.85× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,265.3 | 1,410.1 | 5.86× faster |
| zeros like: dtype=int | 512 elements | 1,760.0 | 300.0 | 5.87× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,901.0 | 1,000.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,050.0 | 5.90× faster |
| clip | 1,024 elements | 3,167.8 | 532.6 | 5.95× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,025.4 | 2,350.1 | 5.97× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,317.1 | 10,265.3 | 5.97× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 69,662.4 | 11,635.4 | 5.99× faster |
| array split | 1,024 elements | 9,388.8 | 1,567.5 | 5.99× faster |
| linspace: dtype=int64 | 512 samples | 9,835.3 | 1,640.1 | 6.00× faster |
| Arguments: interp period | 8 elements | 10,800.4 | 1,800.1 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| zeros like: dtype=float | 512 elements | 1,800.1 | 300.0 | 6.00× faster |
| Output reuse: mean | 512 × 3, float64 | 12,230.5 | 2,030.0 | 6.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 1,104.0 | 183.2 | 6.03× faster |
| dot | 3 elements | 643.2 | 106.4 | 6.05× faster |
| 3D vector dot product | pre-existing rows | 662.3 | 109.4 | 6.05× faster |
| 2D vector dot product | pre-existing rows | 659.9 | 109.0 | 6.05× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 70,202.5 | 11,555.4 | 6.08× faster |
| random.uniform | 3 elements | 2,142.1 | 352.5 | 6.08× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 21,901.0 | 3,600.0 | 6.08× faster |
| split | 1,024 elements | 10,329.9 | 1,695.1 | 6.09× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,032.7 | 3,437.6 | 6.12× faster |
| argmax | 3 elements | 1,414.0 | 230.5 | 6.13× faster |
| argwhere | 1,024 elements | 6,545.7 | 1,064.9 | 6.15× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,505.2 | 1,050.1 | 6.19× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,620.2 | 580.0 | 6.24× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,750.5 | 600.0 | 6.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,315.1 | 370.0 | 6.26× faster |
| Arguments: unique equal nan | 512 elements | 16,475.5 | 2,620.1 | 6.29× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.5 | 500.0 | 6.30× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,830.0 | 290.1 | 6.31× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,770.1 | 280.0 | 6.32× faster |
| array split | 3 elements | 8,429.3 | 1,332.5 | 6.33× faster |
| split | 3 elements | 9,334.8 | 1,460.6 | 6.39× faster |
| meshgrid | two 3-element vectors | 15,959.0 | 2,495.6 | 6.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,860.2 | 1,070.1 | 6.41× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,422.2 | 10,045.4 | 6.41× faster |
| Array protocol: contains | 1,024 int64 elements | 2,271.1 | 353.7 | 6.42× faster |
| argmin | 3 elements | 1,515.0 | 235.5 | 6.43× faster |
| ptp | 3 elements | 2,294.6 | 356.0 | 6.45× faster |
| ones | 3 elements | 954.0 | 147.1 | 6.49× faster |
| around | 3 elements | 1,403.5 | 215.0 | 6.53× faster |
| Array method: mean | 3 elements | 2,824.1 | 430.5 | 6.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 700.0 | 6.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 700.0 | 6.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,500.5 | 1,750.0 | 6.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,301.0 | 500.0 | 6.60× faster |
| Output reuse: amin | 512 × 3, float64 | 18,040.7 | 2,720.1 | 6.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,265.2 | 790.0 | 6.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,700.0 | 700.0 | 6.71× faster |
| 3D vector squared length | pre-existing rows | 712.6 | 106.1 | 6.72× faster |
| unique: return counts | 512 elements | 23,145.8 | 3,445.1 | 6.72× faster |
| Output reuse: prod | 512 × 3, float64 | 8,600.3 | 1,280.0 | 6.72× faster |
| sum | 1,024 elements | 2,174.9 | 320.5 | 6.79× faster |
| 2D vector squared length | pre-existing rows | 723.7 | 106.3 | 6.81× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,280.2 | 770.0 | 6.86× faster |
| squared length | 3 elements | 811.8 | 117.6 | 6.90× faster |
| searchsorted | 3 elements | 1,221.0 | 175.5 | 6.96× faster |
| hstack | 3 elements | 1,673.9 | 240.3 | 6.97× faster |
| ones like | 3 elements | 1,379.5 | 198.0 | 6.97× faster |
| linspace: dtype=float64 | 512 samples | 7,890.3 | 1,130.1 | 6.98× faster |
| argsort | 3 elements, non-monotonic | 1,606.6 | 230.0 | 6.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,385.7 | 2,730.1 | 7.10× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,990.1 | 420.0 | 7.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,710.3 | 1,080.0 | 7.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,250.1 | 310.1 | 7.26× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,560.7 | 2,655.1 | 7.37× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,615.1 | 490.1 | 7.38× faster |
| Output reuse: sum | 8 × 3, float64 | 2,305.1 | 310.0 | 7.44× faster |
| Output reuse: prod | 8 × 3, float64 | 2,160.1 | 290.1 | 7.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,201.0 | 1,900.0 | 7.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,301.0 | 1,900.0 | 7.53× faster |
| interp.periodic | 3 elements | 11,209.9 | 1,486.1 | 7.54× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,055.4 | 1,465.1 | 7.55× faster |
| zeros like | 1,024 elements | 1,543.7 | 204.3 | 7.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 500.0 | 7.60× faster |
| Output reuse: amax | 512 × 3, float64 | 18,235.7 | 2,380.1 | 7.66× faster |
| round | 3 elements | 1,294.9 | 169.0 | 7.66× faster |
| Output reuse: amin | 8 × 3, float64 | 2,455.1 | 320.0 | 7.67× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,770.0 | 230.0 | 7.70× faster |
| zeros like | 3 elements | 1,171.4 | 151.5 | 7.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| diagflat | 32 elements | 4,930.2 | 631.5 | 7.81× faster |
| isneginf | 3 elements | 1,546.1 | 198.0 | 7.81× faster |
| indices | 2 × 2 | 2,753.6 | 351.5 | 7.83× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,040.7 | 2,555.6 | 7.84× faster |
| Output reuse: amax | 8 × 3, float64 | 2,520.1 | 320.0 | 7.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.5 | 400.0 | 7.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,440.2 | 690.0 | 7.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,860.2 | 740.0 | 7.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 1,800.0 | 8.00× faster |
| Output reuse: all | 8 × 3, float64 | 2,360.1 | 295.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.5 | 400.0 | 8.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,215.3 | 1,150.1 | 8.01× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,345.2 | 660.1 | 8.10× faster |
| linspace: endpoint=False | 512 samples | 6,645.2 | 820.0 | 8.10× faster |
| Array protocol: repr | 1,024 int64 elements | 45,136.3 | 5,529.8 | 8.16× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,295.1 | 280.0 | 8.20× faster |
| Output reuse: any | 8 × 3, float64 | 2,380.1 | 290.0 | 8.21× faster |
| linspace: dtype=int64 | 8 samples | 8,150.2 | 990.0 | 8.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| prod | 3 elements | 1,686.1 | 203.5 | 8.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,265.0 | 270.0 | 8.39× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,020.0 | 240.0 | 8.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| linspace: array endpoints, axis=1 | 512 samples | 37,096.3 | 4,340.1 | 8.55× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,205.2 | 720.1 | 8.62× faster |
| linspace | 1,024 elements | 7,222.6 | 835.2 | 8.65× faster |
| diagflat | 3 elements | 4,512.7 | 517.5 | 8.72× faster |
| cumsum | 3 elements | 1,957.1 | 221.5 | 8.84× faster |
| isclose | 1,024 elements | 21,126.2 | 2,313.6 | 9.13× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,850.1 | 310.0 | 9.19× faster |
| isposinf | 3 elements | 1,875.1 | 203.0 | 9.24× faster |
| std | 1,024 elements | 14,078.5 | 1,520.0 | 9.26× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,210.2 | 670.0 | 9.27× faster |
| Arguments: unique options | 512 elements | 34,846.2 | 3,680.2 | 9.47× faster |
| tile | 1,024 elements | 4,374.1 | 460.0 | 9.51× faster |
| any | 3 elements | 2,557.6 | 267.0 | 9.58× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,310.1 | 240.0 | 9.63× faster |
| unique: return index, return counts, return inverse | 512 elements | 36,611.3 | 3,775.2 | 9.70× faster |
| amin | 3 elements | 1,840.1 | 188.6 | 9.76× faster |
| clip | 3 elements | 2,449.3 | 250.0 | 9.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,701.0 | 1,500.0 | 9.80× faster |
| unique: return index | 8 elements | 6,100.2 | 620.0 | 9.84× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,551.0 | 2,800.0 | 9.84× faster |
| linspace: endpoint=False | 8 samples | 5,535.2 | 560.0 | 9.88× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,847.1 | 5,910.3 | 10.13× faster |
| cumprod | 3 elements | 1,880.7 | 185.4 | 10.14× faster |
| mean | 1,024 elements | 3,822.1 | 376.0 | 10.17× faster |
| Output reuse: any | 512 × 3, float64 | 7,745.3 | 760.1 | 10.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,325.2 | 620.0 | 10.20× faster |
| 3D vector squared distance | pre-existing rows | 1,198.4 | 117.4 | 10.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,400.5 | 1,400.0 | 10.29× faster |
| amax | 3 elements | 1,704.8 | 165.5 | 10.30× faster |
| Output reuse: all | 512 × 3, float64 | 8,605.2 | 830.0 | 10.37× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,130.1 | 300.0 | 10.43× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,351.0 | 2,900.0 | 10.47× faster |
| determinant | 3 × 3 | 3,162.0 | 301.6 | 10.48× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,460.2 | 330.0 | 10.49× faster |
| nansum | 1,024 elements, finite/NaN | 8,332.8 | 791.0 | 10.53× faster |
| any | 1,024 elements | 2,928.6 | 276.5 | 10.59× faster |
| linalg.det | 3 × 3 | 3,193.2 | 301.0 | 10.61× faster |
| 2D vector squared distance | pre-existing rows | 1,224.8 | 115.4 | 10.61× faster |
| squared distance | 3 elements | 1,372.4 | 129.3 | 10.61× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 66,457.3 | 6,260.2 | 10.62× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,872.1 | 5,720.2 | 10.64× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,487.2 | 6,025.2 | 10.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,002.3 | 6,040.2 | 10.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,101.0 | 1,400.0 | 10.79× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,957.2 | 6,020.2 | 10.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,937.2 | 5,895.2 | 10.85× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,580.1 | 330.0 | 10.85× faster |
| sum | 3 elements | 1,952.7 | 178.7 | 10.93× faster |
| linspace: retstep=True | 8 samples | 6,460.3 | 590.0 | 10.95× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,280.1 | 290.0 | 11.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,142.2 | 5,460.2 | 11.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,101.0 | 1,200.0 | 11.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,180.9 | 2,220.1 | 11.79× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,805.1 | 320.0 | 11.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,300.0 | 1,200.0 | 11.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,350.5 | 1,200.0 | 11.96× faster |
| allclose | 1,024 elements | 24,743.4 | 2,058.6 | 12.02× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 31,711.1 | 2,630.1 | 12.06× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,550.2 | 460.0 | 12.07× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,450.2 | 450.0 | 12.11× faster |
| linalg.norm | 3 elements | 1,513.9 | 124.9 | 12.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,600.0 | 1,200.0 | 12.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 33,101.1 | 2,710.0 | 12.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,800.5 | 1,200.0 | 12.33× faster |
| linspace: dtype=bool | 512 samples | 15,615.6 | 1,255.1 | 12.44× faster |
| linspace: dtype=float64 | 8 samples | 8,745.3 | 700.0 | 12.49× faster |
| 3D vector length (norm) | pre-existing rows | 1,602.2 | 127.9 | 12.53× faster |
| 2D vector distance | pre-existing rows | 2,136.3 | 170.1 | 12.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,150.5 | 1,200.0 | 12.63× faster |
| 3D vector distance | pre-existing rows | 2,153.2 | 170.3 | 12.64× faster |
| distance | 3 elements | 2,180.4 | 171.7 | 12.70× faster |
| 2D vector length (norm) | pre-existing rows | 1,568.4 | 122.3 | 12.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,650.5 | 1,200.0 | 13.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,700.0 | 1,200.0 | 13.08× faster |
| mean | 3 elements | 3,218.6 | 243.5 | 13.22× faster |
| unravel index | 1,024 elements | 15,020.0 | 1,118.5 | 13.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 450.0 | 13.56× faster |
| nansum | 3 elements, finite/NaN | 4,834.7 | 348.0 | 13.89× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,601.0 | 2,200.0 | 13.91× faster |
| all | 3 elements | 2,375.5 | 170.3 | 13.95× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,300.5 | 1,900.0 | 14.37× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,760.1 | 260.1 | 14.46× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,570.2 | 310.0 | 14.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| normalize | 3 elements | 2,331.0 | 152.9 | 15.25× faster |
| linspace: dtype=bool | 8 samples | 11,295.4 | 740.1 | 15.26× faster |
| argwhere | 3 elements | 2,949.3 | 184.9 | 15.95× faster |
| 3D vector normalization | pre-existing rows | 2,529.9 | 158.4 | 15.97× faster |
| Output reuse: mean | 8 × 3, float64 | 4,970.2 | 310.0 | 16.03× faster |
| roll | 1,024 elements | 9,966.3 | 619.0 | 16.10× faster |
| 2D vector normalization | pre-existing rows | 2,497.8 | 154.7 | 16.15× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 339,956.7 | 20,760.7 | 16.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 29,721.0 | 1,810.1 | 16.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,201.0 | 800.0 | 16.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,400.0 | 800.0 | 16.75× faster |
| Array protocol: contains | 3 int64 elements | 1,829.5 | 109.1 | 16.77× faster |
| linspace | 3 elements | 5,360.4 | 314.7 | 17.03× faster |
| tile | 3 elements | 3,912.6 | 229.5 | 17.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,650.5 | 800.0 | 17.06× faster |
| Output reuse: var | 8 × 3, float64 | 11,105.4 | 640.0 | 17.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,901.0 | 800.0 | 17.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,200.5 | 800.0 | 17.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,500.5 | 800.0 | 18.13× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,970.3 | 325.0 | 18.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,751.0 | 800.0 | 18.44× faster |
| nanmax | 3 elements, finite/NaN | 3,384.1 | 181.0 | 18.70× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,460.4 | 610.0 | 18.79× faster |
| Output reuse: std | 8 × 3, float64 | 11,660.4 | 620.0 | 18.81× faster |
| Arguments: unique equal nan | 8 elements | 10,980.4 | 580.0 | 18.93× faster |
| Arguments: var correction | 8 × 3, float64 | 11,245.4 | 580.1 | 19.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,600.0 | 700.0 | 19.43× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,900.4 | 610.0 | 19.51× faster |
| random.randint | 3 elements | 6,581.2 | 334.5 | 19.67× faster |
| nanmin | 3 elements, finite/NaN | 3,492.6 | 177.5 | 19.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,201.0 | 600.0 | 20.34× faster |
| Arguments: std correction | 8 × 3, float64 | 11,525.4 | 560.0 | 20.58× faster |
| roll | 3 elements | 9,207.8 | 446.0 | 20.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,501.0 | 600.5 | 20.82× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,060.3 | 520.0 | 21.27× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 287,159.9 | 13,485.5 | 21.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,000.0 | 600.0 | 21.67× faster |
| unique: axis=0, return index | 512 × 2 | 276,299.5 | 12,730.5 | 21.70× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,600.4 | 530.0 | 21.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,501.0 | 600.0 | 22.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,357.1 | 2,720.1 | 22.92× faster |
| linspace: array endpoints, axis=1 | 8 samples | 23,995.9 | 1,040.0 | 23.07× faster |
| unique: axis=0, return counts | 512 × 2 | 261,389.1 | 11,230.4 | 23.28× faster |
| unique: return counts | 8 elements | 12,090.5 | 510.0 | 23.71× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,597.2 | 2,640.1 | 23.71× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 64,352.2 | 2,650.1 | 24.28× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,600.0 | 600.0 | 24.33× faster |
| mean function: out | 512 × 4 × 3, float64 | 63,902.2 | 2,615.0 | 24.44× faster |
| Arguments: unique options | 8 elements | 22,495.8 | 900.0 | 25.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,000.5 | 600.0 | 25.00× faster |
| unique | 3 elements | 8,901.0 | 336.6 | 26.44× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,922.0 | 2,210.1 | 27.11× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,651.0 | 600.0 | 27.75× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,051.0 | 600.0 | 28.42× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,167.0 | 1,930.1 | 29.62× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,737.0 | 1,930.1 | 30.95× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,627.1 | 1,850.1 | 31.69× faster |
| unique: return index, return counts, return inverse | 8 elements | 25,860.9 | 810.0 | 31.93× faster |
| isclose | 3 elements | 17,694.6 | 534.0 | 33.14× faster |
| std | 3 elements | 11,889.9 | 336.5 | 35.33× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 56,661.9 | 1,080.1 | 52.46× faster |
| allclose | 3 elements | 20,320.2 | 355.0 | 57.24× faster |
| unique: axis=0, return index | 8 × 2 | 48,416.7 | 810.0 | 59.77× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 66,457.3 | 910.0 | 73.03× faster |
| unique: axis=0, return counts | 8 × 2 | 62,642.1 | 820.0 | 76.39× faster |
| 3D vector cross product | pre-existing rows | 22,037.8 | 163.9 | 134.46× faster |
| cross | 3 elements | 21,799.2 | 160.3 | 135.99× faster |
| Array protocol: repr | 3 int64 elements | 32,216.1 | 171.5 | 187.85× faster |
| coplanar | 4 points | 29,441.0 | 78.5 | 375.04× faster |
| coplanar | 1,024 points | 1,351,265.1 | 1,736.1 | 778.33× faster |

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

# nvarray full benchmark (x86_64, linux)

**2026-12-16 00:50 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1955/1997**
Median nvarray vs NumPy: **2.63× faster** · Average nvarray vs NumPy: **4.53× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,831.3 | 18,730.3 | 1.26× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,679.5 | 16,221.6 | 1.19× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,404.9 | 1,613.2 | 1.15× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,405.4 | 1,581.8 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,200.0 | 29,312.5 | 1.12× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,068.5 | 29,016.5 | 1.11× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 602.1 | 666.6 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,102.0 | 29,657.0 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,431.0 | 20,158.5 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,004.5 | 18,487.0 | 1.09× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,127.7 | 2,306.0 | 1.08× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,294.6 | 69,572.5 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,068.0 | 18,463.0 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,065.0 | 20,412.5 | 1.07× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 3,972.5 | 4,252.0 | 1.07× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,091.5 | 67,515.5 | 1.07× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,429.0 | 29,329.5 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,563.5 | 20,913.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.0 | 87.5 | 1.07× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 520.1 | 551.7 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,808.5 | 20,950.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,919.5 | 17,890.5 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,920.0 | 17,861.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.7 | 87.3 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,883.5 | 18,859.5 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,932.0 | 18,836.0 | 1.05× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 517.7 | 542.6 | 1.05× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 636.7 | 665.7 | 1.05× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,642.5 | 18,422.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.8 | 86.4 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 87.0 | 1.04× slower |
| vecdot **NumPy wins** | 1,024 elements | 826.4 | 849.3 | 1.03× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 643.4 | 658.7 | 1.02× slower |
| remainder **NumPy wins** | 1,024 elements | 8,103.9 | 8,287.6 | 1.02× slower |
| mod **NumPy wins** | 1,024 elements | 8,107.1 | 8,270.3 | 1.02× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,828.1 | 69,764.3 | 1.01× slower |
| divmod **NumPy wins** | 1,024 elements | 10,249.9 | 10,378.4 | 1.01× slower |
| unique **NumPy wins** | 1,024 elements | 10,581.1 | 10,681.5 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,274.5 | 18,437.0 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,330.0 | 18,457.0 | 1.01× slower |
| minimum **NumPy wins** | 1,024 elements | 717.0 | 719.7 | 1.00× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,812.1 | 3,815.4 | 1.00× slower |
| integer operator.not equal | 1,024 elements, int64 | 664.3 | 658.0 | 1.01× faster |
| fmin.different | 1,024 elements | 677.9 | 671.0 | 1.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,241.2 | 67,474.2 | 1.01× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,949.0 | 3,884.0 | 1.02× faster |
| Output reuse: arctan | 8 × 3, float64 | 531.2 | 521.7 | 1.02× faster |
| integer less | 1,024 elements, int64 | 680.1 | 665.9 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,652.1 | 22,133.3 | 1.02× faster |
| fmin | 1,024 elements | 727.0 | 710.0 | 1.02× faster |
| pow | 1,024 elements | 16,741.8 | 16,344.9 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,115.2 | 24,486.9 | 1.03× faster |
| integer greater equal | 1,024 elements, int64 | 683.3 | 664.6 | 1.03× faster |
| integer less equal | 1,024 elements, int64 | 685.2 | 665.4 | 1.03× faster |
| Output reuse: arcsin | 8 × 3, float64 | 539.9 | 523.4 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,265.5 | 27,368.5 | 1.03× faster |
| Output reuse: log2 | 8 × 3, float64 | 550.8 | 532.6 | 1.03× faster |
| integer remainder | 1,024 elements, int64 | 8,411.5 | 8,127.6 | 1.03× faster |
| integer greater | 1,024 elements, int64 | 691.0 | 667.6 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,478.7 | 8,123.7 | 1.04× faster |
| floor divide | 1,024 elements | 9,052.3 | 8,662.6 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,510.7 | 8,110.0 | 1.05× faster |
| trunc | 1,024 elements | 641.5 | 610.4 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,127.4 | 60,060.1 | 1.05× faster |
| Array protocol: len | 3 int64 elements | 49.4 | 46.9 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 7,925.5 | 7,508.5 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,803.2 | 67,044.5 | 1.06× faster |
| power | 1,024 elements | 16,748.6 | 15,792.1 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,246.5 | 7,775.5 | 1.06× faster |
| Array method: tolist | 1,024 elements | 13,748.0 | 12,852.7 | 1.07× faster |
| in-place mod | 1,024 elements | 9,039.5 | 8,444.5 | 1.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,168.0 | 3,889.5 | 1.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,482.5 | 20,041.0 | 1.07× faster |
| Output reuse: expm1 | 8 × 3, float64 | 561.9 | 524.1 | 1.07× faster |
| integer operator.greater | 1,024 elements, int64 | 710.8 | 661.6 | 1.07× faster |
| integer operator.less | 1,024 elements, int64 | 709.0 | 658.7 | 1.08× faster |
| Array protocol: len | 1,024 int64 elements | 50.7 | 47.1 | 1.08× faster |
| Output reuse: log1p | 8 × 3, float64 | 584.2 | 541.9 | 1.08× faster |
| integer operator.less equal | 1,024 elements, int64 | 710.2 | 658.6 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 218.6 | 200.9 | 1.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,012.9 | 16,420.3 | 1.10× faster |
| Output reuse: isnan | 512 × 3, float64 | 647.1 | 588.9 | 1.10× faster |
| integer operator.greater equal | 1,024 elements, int64 | 725.3 | 658.8 | 1.10× faster |
| Output reuse: trunc | 512 × 3, float64 | 791.1 | 716.7 | 1.10× faster |
| power | 3 elements | 419.0 | 379.5 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,746.9 | 2,485.7 | 1.11× faster |
| normalize | 1,024 elements | 2,689.1 | 2,432.0 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.7 | 125.3 | 1.11× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,408.0 | 2,172.6 | 1.11× faster |
| integer maximum | 1,024 elements, int64 | 746.1 | 672.5 | 1.11× faster |
| Array method: tolist | 3 elements | 125.8 | 113.3 | 1.11× faster |
| pow | 3 elements | 423.4 | 380.5 | 1.11× faster |
| integer minimum | 1,024 elements, int64 | 748.8 | 672.8 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 288.7 | 259.2 | 1.11× faster |
| around.decimals | 1,024 elements | 3,502.9 | 3,124.7 | 1.12× faster |
| linalg.norm | 1,024 elements | 1,173.8 | 1,039.1 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.2 | 120.8 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.5 | 120.9 | 1.14× faster |
| round.decimals | 1,024 elements | 3,568.0 | 3,119.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 238.8 | 208.3 | 1.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 609.2 | 530.4 | 1.15× faster |
| mod | 3 elements | 400.0 | 347.4 | 1.15× faster |
| remainder | 3 elements | 400.6 | 347.3 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 140.4 | 121.5 | 1.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,887.5 | 4,214.0 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 141.4 | 121.6 | 1.16× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 896.0 | 768.0 | 1.17× faster |
| Output reuse: signbit | 512 × 3, float64 | 605.9 | 518.8 | 1.17× faster |
| fmax | 1,024 elements | 743.0 | 632.9 | 1.17× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,789.0 | 3,223.0 | 1.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,121.5 | 5,201.0 | 1.18× faster |
| logical and | 1,024 elements | 1,638.8 | 1,391.8 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,595.0 | 1,348.2 | 1.18× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 890.5 | 748.0 | 1.19× faster |
| subtract | 1,024 elements | 722.6 | 606.0 | 1.19× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,100.5 | 5,104.5 | 1.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,121.5 | 4,283.0 | 1.20× faster |
| integer divmod | 1,024 elements, int64 | 10,042.9 | 8,395.1 | 1.20× faster |
| bincount | 1,024 elements | 1,354.7 | 1,132.1 | 1.20× faster |
| operator.divmod | 1,024 elements | 10,080.3 | 8,416.9 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,753.0 | 3,113.0 | 1.21× faster |
| Array method: transpose | 3 elements | 253.2 | 209.2 | 1.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,810.0 | 1,493.5 | 1.21× faster |
| trunc | 3 elements | 376.7 | 310.3 | 1.21× faster |
| square | 3 elements | 371.1 | 304.6 | 1.22× faster |
| Array method: astype | 1,024 elements | 785.5 | 643.9 | 1.22× faster |
| Output reuse: degrees | 8 × 3, float64 | 413.4 | 338.3 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 792.6 | 647.8 | 1.22× faster |
| Array method: tobytes | 3 elements | 106.7 | 87.2 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,857.5 | 3,147.0 | 1.23× faster |
| bitwise and | 1,024 elements | 665.2 | 542.5 | 1.23× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,289.6 | 1,050.2 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 182.0 | 147.9 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,801.0 | 3,083.5 | 1.23× faster |
| maximum | 1,024 elements | 711.9 | 577.2 | 1.23× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,198.4 | 1,781.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,915.5 | 3,165.0 | 1.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,908.0 | 3,142.5 | 1.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,632.0 | 2,902.0 | 1.25× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,993.0 | 3,175.5 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,128.3 | 2,484.7 | 1.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,010.5 | 3,962.5 | 1.26× faster |
| isnan | 1,024 elements | 561.7 | 441.0 | 1.27× faster |
| Output reuse: square | 8 × 3, float64 | 398.6 | 312.7 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,453.4 | 51,347.6 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,634.1 | 45,931.3 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,540.5 | 9,814.5 | 1.28× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,280.3 | 1,778.0 | 1.28× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 518.0 | 403.5 | 1.28× faster |
| count nonzero | 1,024 elements | 783.4 | 609.8 | 1.28× faster |
| logical xor | 1,024 elements | 1,677.9 | 1,305.3 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,203.5 | 4,036.5 | 1.29× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,110.5 | 853.9 | 1.30× faster |
| Output reuse: ceil | 512 × 3, float64 | 781.0 | 600.1 | 1.30× faster |
| Output reuse: trunc | 8 × 3, float64 | 397.9 | 305.3 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 19,684.0 | 15,074.5 | 1.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,122.5 | 3,922.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,511.5 | 4,219.0 | 1.31× faster |
| Arguments: bincount weights | 512 elements | 1,049.3 | 803.0 | 1.31× faster |
| square | 1,024 elements | 627.0 | 479.5 | 1.31× faster |
| Output reuse: rint | 512 × 3, float64 | 768.3 | 586.5 | 1.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,570.5 | 4,249.0 | 1.31× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,405.8 | 1,070.5 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,804.2 | 9,734.6 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,105.5 | 6,160.0 | 1.32× faster |
| logical not | 1,024 elements | 1,098.1 | 832.9 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,020.5 | 6,078.5 | 1.32× faster |
| Array method: reshape | 1,024 elements | 208.2 | 157.7 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,716.5 | 9,626.4 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,669.5 | 4,290.5 | 1.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,328.5 | 4,026.0 | 1.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,274.3 | 962.2 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,892.5 | 2,934.0 | 1.33× faster |
| in-place power | 1,024 elements | 861.0 | 646.5 | 1.33× faster |
| divide | 1,024 elements | 966.8 | 725.3 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,300.5 | 6,222.5 | 1.33× faster |
| Output reuse: floor | 512 × 3, float64 | 784.8 | 587.9 | 1.33× faster |
| true divide | 1,024 elements | 970.7 | 727.1 | 1.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,207.5 | 3,149.5 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,758.5 | 15,418.5 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.4 | 116.1 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.0 | 115.7 | 1.35× faster |
| signbit | 1,024 elements | 544.2 | 403.4 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,566.5 | 6,316.0 | 1.36× faster |
| Output reuse: square | 512 × 3, float64 | 789.4 | 581.3 | 1.36× faster |
| Output reuse: sinh | 8 × 3, float64 | 711.9 | 523.7 | 1.36× faster |
| floor divide | 3 elements | 430.7 | 316.8 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,338.0 | 6,126.5 | 1.36× faster |
| Output reuse: sign | 512 × 3, float64 | 1,729.7 | 1,270.1 | 1.36× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 730.5 | 536.3 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,797.5 | 6,452.0 | 1.36× faster |
| operator.floordiv | 1,024 elements | 8,359.5 | 6,129.5 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,375.0 | 15,664.5 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,463.7 | 1,071.2 | 1.37× faster |
| rint | 1,024 elements | 620.5 | 454.1 | 1.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,520.5 | 4,038.0 | 1.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,504.5 | 2,558.5 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,017.5 | 2,929.5 | 1.37× faster |
| sqrt | 1,024 elements | 1,176.1 | 857.4 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,866.0 | 4,268.0 | 1.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,971.5 | 15,185.5 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 938.5 | 679.0 | 1.38× faster |
| Output reuse: round | 512 × 3, float64 | 1,431.1 | 1,034.1 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 8,298.9 | 5,986.2 | 1.39× faster |
| hypot | 1,024 elements | 9,162.6 | 6,603.9 | 1.39× faster |
| squeeze | 1 × 3 | 279.2 | 200.8 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,622.0 | 1,160.5 | 1.40× faster |
| Output reuse: arccos | 8 × 3, float64 | 541.8 | 387.4 | 1.40× faster |
| Array method: ravel | 1,024 elements | 139.8 | 99.9 | 1.40× faster |
| integer abs | 1,024 elements, int64 | 624.2 | 445.6 | 1.40× faster |
| Array method: ravel | 3 elements | 139.8 | 99.5 | 1.41× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 954.0 | 677.5 | 1.41× faster |
| isfinite | 1,024 elements | 604.0 | 428.7 | 1.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,690.5 | 2,616.0 | 1.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,709.8 | 3,337.8 | 1.41× faster |
| Array method: prod | 1,024 elements | 1,707.0 | 1,205.6 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,693.0 | 2,604.5 | 1.42× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,482.8 | 1,045.0 | 1.42× faster |
| Output reuse: cos | 8 × 3, float64 | 543.7 | 383.0 | 1.42× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,230.2 | 865.1 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,017.5 | 714.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,590.0 | 1,112.0 | 1.43× faster |
| integer absolute | 1,024 elements, int64 | 638.3 | 446.0 | 1.43× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,116.4 | 3,569.2 | 1.43× faster |
| add | 1,024 elements | 821.5 | 572.4 | 1.44× faster |
| frombuffer.writable | 1,024 elements | 235.4 | 163.9 | 1.44× faster |
| sign | 1,024 elements | 1,225.5 | 851.8 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,416.0 | 982.0 | 1.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,173.6 | 812.5 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 990.5 | 685.0 | 1.45× faster |
| Output reuse: abs | 512 × 3, float64 | 791.8 | 547.3 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,141.5 | 2,862.0 | 1.45× faster |
| integer multiply | 1,024 elements, int64 | 791.7 | 546.6 | 1.45× faster |
| Output reuse: tan | 8 × 3, float64 | 556.5 | 383.8 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,595.5 | 1,100.0 | 1.45× faster |
| float64 | scalar 1,024 | 132.0 | 91.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,986.0 | 2,745.5 | 1.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 851.3 | 585.7 | 1.45× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,097.5 | 754.3 | 1.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,174.3 | 806.6 | 1.46× faster |
| float64 | scalar 3 | 131.9 | 90.4 | 1.46× faster |
| concatenate | 1,024 elements | 995.9 | 679.1 | 1.47× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,118.0 | 761.5 | 1.47× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,260.5 | 856.5 | 1.47× faster |
| Output reuse: isinf | 512 × 3, float64 | 678.0 | 460.4 | 1.47× faster |
| Output reuse: power | 8 × 3, float64 | 1,031.2 | 698.3 | 1.48× faster |
| Arguments: astype dtype | 8 × 3, float64 | 395.7 | 267.1 | 1.48× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,693.0 | 3,166.0 | 1.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,187.0 | 16,972.4 | 1.48× faster |
| Output reuse: sin | 8 × 3, float64 | 562.0 | 378.7 | 1.48× faster |
| integer negative | 1,024 elements, int64 | 554.3 | 373.2 | 1.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,260.5 | 2,859.0 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,158.5 | 2,119.5 | 1.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 655.6 | 439.5 | 1.49× faster |
| floor | 1,024 elements | 628.2 | 420.6 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,778.5 | 3,199.0 | 1.49× faster |
| sqrt out | 512 elements | 788.6 | 527.6 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,001.5 | 14,037.0 | 1.50× faster |
| atleast 1d | 3 elements | 246.1 | 164.4 | 1.50× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 552.2 | 368.7 | 1.50× faster |
| frombuffer.writable | 3 elements | 245.8 | 164.1 | 1.50× faster |
| Output reuse: remainder | 8 × 3, float64 | 824.0 | 550.1 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,818.5 | 3,216.5 | 1.50× faster |
| atleast 1d | 1,024 elements | 245.4 | 163.8 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,369.0 | 11,593.0 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 10,263.8 | 6,848.7 | 1.50× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,036.7 | 691.5 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,393.0 | 929.0 | 1.50× faster |
| Array method: reshape | 3 elements | 208.7 | 139.1 | 1.50× faster |
| integer divide | 1,024 elements, int64 | 2,341.1 | 1,556.6 | 1.50× faster |
| ceil | 1,024 elements | 632.5 | 420.5 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,442.0 | 958.5 | 1.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,476.0 | 16,928.4 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,861.0 | 12,524.0 | 1.51× faster |
| iterable | 3 elements | 124.1 | 82.4 | 1.51× faster |
| integer true divide | 1,024 elements, int64 | 2,341.7 | 1,554.6 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,168.5 | 2,767.0 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,660.0 | 12,362.0 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,386.5 | 14,130.5 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,137.5 | 2,072.5 | 1.51× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,655.0 | 1,090.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,758.5 | 3,135.0 | 1.52× faster |
| fromiter | 1,024 elements | 20,064.9 | 13,205.3 | 1.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.0 | 928.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,726.0 | 10,977.0 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,953.5 | 11,781.0 | 1.52× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,429.5 | 936.5 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,785.0 | 3,130.5 | 1.53× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,201.5 | 17,121.9 | 1.53× faster |
| frombuffer | 3 elements | 249.6 | 163.0 | 1.53× faster |
| frombuffer | 1,024 elements | 250.0 | 163.1 | 1.53× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,560.0 | 1,017.0 | 1.53× faster |
| Output reuse: negative | 512 × 3, float64 | 690.3 | 449.9 | 1.53× faster |
| zeros | 1,024 elements | 286.0 | 186.0 | 1.54× faster |
| iterable | 1,024 elements | 127.2 | 82.7 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,015.5 | 13,661.5 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,450.0 | 11,986.0 | 1.54× faster |
| invert | 1,024 elements | 592.1 | 384.6 | 1.54× faster |
| negative | 1,024 elements | 594.0 | 385.0 | 1.54× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,643.8 | 2,358.1 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,175.0 | 760.0 | 1.55× faster |
| concatenate | 3 elements | 580.2 | 374.8 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,414.5 | 911.5 | 1.55× faster |
| integer operator.multiply | 1,024 elements, int64 | 840.9 | 541.7 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,519.5 | 976.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,432.0 | 919.0 | 1.56× faster |
| flip | 1,024 elements | 406.5 | 260.6 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,692.5 | 1,085.0 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,524.0 | 976.5 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,913.5 | 3,144.0 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 473.1 | 302.7 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,195.8 | 2,044.3 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,934.0 | 3,150.5 | 1.57× faster |
| bitwise invert | 1,024 elements | 603.2 | 384.9 | 1.57× faster |
| bitwise not | 1,024 elements | 602.7 | 384.3 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,563.5 | 11,793.5 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,839.5 | 1,168.5 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,487.5 | 942.0 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,711.0 | 11,204.0 | 1.58× faster |
| less equal | 1,024 elements | 564.0 | 356.1 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,980.0 | 2,509.5 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 472.9 | 298.1 | 1.59× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,147.0 | 723.0 | 1.59× faster |
| Output reuse: isfinite | 512 × 3, float64 | 729.1 | 459.4 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,425.0 | 13,492.0 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,059.5 | 2,551.5 | 1.59× faster |
| multiply | 1,024 elements | 861.7 | 541.6 | 1.59× faster |
| nvarray | 3 elements | 169.0 | 106.2 | 1.59× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,458.5 | 1,544.7 | 1.59× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,475.0 | 922.0 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,486.5 | 928.5 | 1.60× faster |
| zeros | 3 elements | 168.9 | 105.4 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.0 | 242.1 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,568.0 | 4,710.0 | 1.61× faster |
| empty | 3 elements | 169.3 | 105.3 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,190.0 | 2,603.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,970.5 | 3,086.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,906.0 | 4,903.0 | 1.61× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,195.5 | 739.0 | 1.62× faster |
| integer operator.invert | 1,024 elements, int64 | 613.9 | 379.2 | 1.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,469.0 | 2,739.5 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,954.5 | 2,421.0 | 1.63× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,175.5 | 719.0 | 1.63× faster |
| arange | 1,024 elements | 689.9 | 421.8 | 1.64× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,023.0 | 623.7 | 1.64× faster |
| Arguments: fromiter count | 8 Python integers | 700.4 | 427.0 | 1.64× faster |
| log | 1,024 elements | 6,097.8 | 3,717.5 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,187.5 | 2,548.5 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.0 | 735.5 | 1.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.5 | 910.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,367.5 | 12,339.0 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,785.5 | 4,106.0 | 1.65× faster |
| flip | 3 elements | 430.5 | 260.5 | 1.65× faster |
| Arguments: take clip | 8 × 3, float64 | 1,068.7 | 646.2 | 1.65× faster |
| diagonal | 32 × 32 | 620.9 | 374.7 | 1.66× faster |
| diagonal | 1 × 3 | 620.1 | 373.9 | 1.66× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,161.3 | 698.9 | 1.66× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,057.3 | 635.2 | 1.66× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,557.7 | 3,338.2 | 1.66× faster |
| Output reuse: logical not | 8 × 3, float64 | 416.3 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,819.0 | 4,090.5 | 1.67× faster |
| Array method: min | 1,024 elements | 738.3 | 442.8 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,197.5 | 718.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,351.5 | 2,608.5 | 1.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,006.5 | 2,399.9 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,176.1 | 703.9 | 1.67× faster |
| equal | 1,024 elements | 594.8 | 355.8 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,306.5 | 2,563.5 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,829.7 | 5,254.8 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,165.3 | 1,287.7 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,176.5 | 10,214.5 | 1.68× faster |
| ndim | 3 elements | 179.6 | 106.8 | 1.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,257.0 | 747.0 | 1.68× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,234.0 | 732.0 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,665.8 | 1,578.6 | 1.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,073.5 | 14,248.5 | 1.69× faster |
| ndim | 1,024 elements | 180.2 | 106.6 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,332.0 | 3,741.0 | 1.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,449.5 | 2,035.5 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,108.0 | 3,603.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,204.0 | 710.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,403.5 | 2,596.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.5 | 711.0 | 1.70× faster |
| Output reuse: invert | 512 × 3, int64 | 743.9 | 438.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 7,979.0 | 4,692.0 | 1.70× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,263.5 | 741.5 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.5 | 2,758.0 | 1.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,760.0 | 2,206.0 | 1.70× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,276.5 | 748.0 | 1.71× faster |
| random.rand | 1,024 elements | 6,178.8 | 3,620.5 | 1.71× faster |
| integer subtract | 1,024 elements, int64 | 701.8 | 411.2 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,258.0 | 737.0 | 1.71× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,147.1 | 671.5 | 1.71× faster |
| nvarray | 1,024 elements | 291.7 | 170.7 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 754.6 | 441.0 | 1.71× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 888.8 | 519.3 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 725.3 | 423.5 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,760.0 | 2,775.5 | 1.72× faster |
| array | 3 elements | 318.7 | 185.3 | 1.72× faster |
| indices | 32 × 32 | 3,164.2 | 1,836.1 | 1.72× faster |
| logical or | 1,024 elements | 1,626.2 | 943.3 | 1.72× faster |
| fromiter | 3 elements | 536.6 | 311.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,265.5 | 733.0 | 1.73× faster |
| less | 1,024 elements | 570.1 | 330.2 | 1.73× faster |
| in-place floor divide | 1,024 elements | 2,042.0 | 1,182.0 | 1.73× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,223.0 | 707.5 | 1.73× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,274.5 | 737.0 | 1.73× faster |
| copysign | 3 elements | 395.2 | 228.2 | 1.73× faster |
| interp.periodic | 1,024 elements | 37,895.3 | 21,875.1 | 1.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,780.5 | 2,181.0 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 421.5 | 243.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.0 | 637.0 | 1.73× faster |
| var | 1,024 elements | 10,320.5 | 5,946.7 | 1.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,153.0 | 12,764.0 | 1.74× faster |
| not equal | 1,024 elements | 573.7 | 330.2 | 1.74× faster |
| isinf | 1,024 elements | 590.1 | 339.6 | 1.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,273.0 | 732.5 | 1.74× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,648.0 | 2,673.5 | 1.74× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,833.5 | 2,204.6 | 1.74× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 963.5 | 554.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,283.0 | 12,234.5 | 1.74× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,268.5 | 729.0 | 1.74× faster |
| where(condition): 1d | 8 elements | 377.7 | 216.9 | 1.74× faster |
| exp | 1,024 elements | 6,019.6 | 3,456.7 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.5 | 640.5 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 8,658.5 | 4,958.1 | 1.75× faster |
| add | 3 elements | 379.7 | 216.7 | 1.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,062.5 | 13,725.0 | 1.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,049.5 | 14,277.5 | 1.75× faster |
| Arguments: take clip | 512 × 3, float64 | 2,547.9 | 1,451.7 | 1.76× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,274.5 | 726.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,618.0 | 4,905.0 | 1.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,254.5 | 713.0 | 1.76× faster |
| subtract | 3 elements | 379.9 | 215.9 | 1.76× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,298.5 | 737.5 | 1.76× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,268.0 | 719.0 | 1.76× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,018.0 | 2,276.5 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,366.0 | 10,398.5 | 1.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,275.5 | 721.0 | 1.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,284.5 | 725.5 | 1.77× faster |
| greater equal | 1,024 elements | 577.8 | 326.1 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,968.5 | 9,561.0 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,676.5 | 9,956.5 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,931.5 | 1,651.0 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,933.0 | 10,660.0 | 1.78× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,105.4 | 621.4 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,644.5 | 3,171.5 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,271.0 | 1,833.5 | 1.78× faster |
| Output reuse: clip | 512 × 3, float64 | 2,547.4 | 1,426.9 | 1.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,058.5 | 2,265.5 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,965.0 | 10,022.0 | 1.79× faster |
| integer operator.add | 1,024 elements, int64 | 778.6 | 434.3 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,429.0 | 4,698.0 | 1.79× faster |
| Output reuse: add | 512 × 3, float64 | 1,064.5 | 592.9 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,964.5 | 2,761.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,033.5 | 2,790.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,365.5 | 2,418.5 | 1.81× faster |
| empty | 1,024 elements | 218.1 | 120.8 | 1.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,296.5 | 718.0 | 1.81× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,260.5 | 697.5 | 1.81× faster |
| greater | 1,024 elements | 592.2 | 327.5 | 1.81× faster |
| empty like | 3 elements | 282.4 | 156.1 | 1.81× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,301.0 | 1,271.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,111.0 | 2,270.0 | 1.81× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,246.5 | 688.0 | 1.81× faster |
| Output reuse: stack | 512 × 3, float64 | 7,283.8 | 4,010.9 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 444.8 | 244.8 | 1.82× faster |
| fmin | 3 elements | 428.4 | 235.7 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,474.0 | 12,891.5 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.5 | 594.0 | 1.82× faster |
| column stack | 1,024 elements | 2,571.7 | 1,408.5 | 1.83× faster |
| atleast 2d | 3 elements | 463.9 | 254.0 | 1.83× faster |
| atleast 2d | 1,024 elements | 462.9 | 253.4 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,307.5 | 715.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,753.5 | 3,146.0 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,541.0 | 12,319.5 | 1.83× faster |
| Arguments: tobytes order | 512 × 3, float64 | 946.8 | 516.9 | 1.83× faster |
| bincount | 3 elements | 350.2 | 190.9 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,081.5 | 589.5 | 1.83× faster |
| size | 3 elements | 221.6 | 120.6 | 1.84× faster |
| fabs | 3 elements | 361.6 | 196.6 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,270.5 | 3,404.5 | 1.84× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.5 | 593.5 | 1.84× faster |
| size | 1,024 elements | 223.2 | 120.9 | 1.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.5 | 583.0 | 1.85× faster |
| fmax | 3 elements | 435.5 | 235.8 | 1.85× faster |
| multiply | 3 elements | 397.4 | 215.0 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,404.9 | 758.6 | 1.85× faster |
| sinh | 3 elements | 396.0 | 212.6 | 1.86× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,959.0 | 1,050.9 | 1.86× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,413.7 | 757.8 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,327.5 | 1,780.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,552.5 | 2,968.5 | 1.87× faster |
| arcsinh | 3 elements | 401.5 | 214.5 | 1.87× faster |
| Array method: max | 1,024 elements | 755.0 | 403.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,104.0 | 4,857.0 | 1.87× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 387.2 | 206.2 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,294.0 | 688.5 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 997.9 | 530.7 | 1.88× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,204.0 | 1,172.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,061.5 | 563.5 | 1.88× faster |
| var | 3 elements | 8,808.9 | 4,676.2 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,412.5 | 9,226.5 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,815.5 | 2,021.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,475.0 | 2,369.5 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,035.5 | 1,607.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.0 | 573.0 | 1.89× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,282.3 | 1,736.1 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,295.0 | 2,799.0 | 1.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,891.0 | 2,051.5 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 462.2 | 243.0 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,274.5 | 670.0 | 1.90× faster |
| Array method: all | 1,024 elements | 1,319.4 | 693.4 | 1.90× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,265.5 | 1,715.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,519.5 | 3,420.5 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 412.2 | 216.1 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,693.5 | 10,822.5 | 1.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,223.0 | 1,685.0 | 1.91× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 979.5 | 512.0 | 1.91× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,638.3 | 2,423.2 | 1.91× faster |
| integer operator.negative | 1,024 elements, int64 | 612.0 | 319.1 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,006.5 | 3,651.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,790.5 | 11,335.5 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 284.9 | 148.1 | 1.92× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,321.0 | 686.5 | 1.92× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 569.0 | 1.92× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,007.5 | 523.5 | 1.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,354.5 | 12,133.5 | 1.92× faster |
| Arguments: interp period | 512 elements | 16,667.3 | 8,650.5 | 1.93× faster |
| Array method: copy | 3 elements | 242.7 | 125.5 | 1.93× faster |
| operator.xor | 1,024 elements | 699.1 | 361.5 | 1.93× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 577.0 | 1.93× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 474.0 | 245.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,859.5 | 2,510.5 | 1.94× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.0 | 565.0 | 1.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,274.0 | 657.0 | 1.94× faster |
| bitwise xor | 1,024 elements | 714.6 | 368.4 | 1.94× faster |
| Output reuse: greater equal | 512 × 3, float64 | 832.8 | 429.0 | 1.94× faster |
| bitwise or | 1,024 elements | 710.7 | 365.4 | 1.94× faster |
| log1p | 3 elements | 379.2 | 194.9 | 1.95× faster |
| 3D vector subtraction | pre-existing rows | 406.1 | 208.4 | 1.95× faster |
| rint | 3 elements | 358.8 | 184.1 | 1.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,018.0 | 13,862.5 | 1.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,053.5 | 2,590.0 | 1.95× faster |
| Array method: flatten | 3 elements | 248.4 | 127.2 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,232.0 | 2,677.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,529.5 | 2,828.0 | 1.96× faster |
| rad2deg | 3 elements | 338.9 | 173.3 | 1.96× faster |
| 2D vector subtraction | pre-existing rows | 406.4 | 207.8 | 1.96× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 757.4 | 387.2 | 1.96× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,059.0 | 541.0 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,322.0 | 675.0 | 1.96× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 479.5 | 244.5 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 2,677.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,902.5 | 11,155.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,352.0 | 3,744.0 | 1.96× faster |
| log10 | 3 elements | 381.6 | 194.1 | 1.97× faster |
| Output reuse: divide | 8 × 3, float64 | 643.7 | 327.3 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,890.0 | 2,485.0 | 1.97× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,271.0 | 1,153.5 | 1.97× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.0 | 659.0 | 1.97× faster |
| Arguments: bincount weights | 8 elements | 533.2 | 270.6 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,175.5 | 2,624.5 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 412.5 | 208.9 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,456.5 | 10,862.5 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,619.0 | 2,335.5 | 1.98× faster |
| fmin.different | 3 elements | 388.9 | 196.6 | 1.98× faster |
| 2D vector addition | pre-existing rows | 410.0 | 207.2 | 1.98× faster |
| 3D vector addition | pre-existing rows | 411.2 | 207.8 | 1.98× faster |
| expm1 | 3 elements | 375.2 | 189.3 | 1.98× faster |
| integer add | 1,024 elements, int64 | 706.5 | 356.3 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 413.1 | 208.1 | 1.99× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,222.5 | 2,630.5 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 704.0 | 354.5 | 1.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,128.5 | 568.0 | 1.99× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,342.5 | 675.0 | 1.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.0 | 566.5 | 1.99× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 450.0 | 225.5 | 2.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,906.7 | 13,967.3 | 2.00× faster |
| Output reuse: greater | 512 × 3, float64 | 841.4 | 421.1 | 2.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 743.6 | 372.1 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 709.0 | 354.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 486.5 | 242.5 | 2.01× faster |
| sin out | 8 elements | 445.6 | 221.9 | 2.01× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,101.5 | 2,538.0 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,564.0 | 2,270.0 | 2.01× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,579.5 | 6,253.6 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,737.5 | 2,355.0 | 2.01× faster |
| prod | 1,024 elements | 2,326.6 | 1,156.0 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,592.0 | 2,778.0 | 2.01× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 459.0 | 228.0 | 2.01× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,322.5 | 2,643.5 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,523.5 | 2,245.0 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,052.0 | 2,503.5 | 2.02× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,595.0 | 2,276.0 | 2.02× faster |
| log2 | 3 elements | 375.3 | 185.8 | 2.02× faster |
| Output reuse: take | 8 × 3, float64 | 1,751.0 | 866.5 | 2.02× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.0 | 551.5 | 2.02× faster |
| logical xor | 3 elements | 387.2 | 191.5 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,623.5 | 2,284.5 | 2.02× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,541.0 | 761.0 | 2.02× faster |
| arctan2 | 3 elements | 414.9 | 204.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,365.0 | 2,644.0 | 2.03× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.5 | 558.0 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,356.5 | 2,145.0 | 2.03× faster |
| empty like | 1,024 elements | 315.6 | 155.3 | 2.03× faster |
| divide | 3 elements | 368.9 | 181.5 | 2.03× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,363.5 | 670.5 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,283.0 | 630.5 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 2,186.5 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,471.5 | 1,705.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,240.5 | 1,591.5 | 2.04× faster |
| arcsin | 3 elements | 373.3 | 183.3 | 2.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,887.5 | 1,417.5 | 2.04× faster |
| true divide | 3 elements | 369.6 | 181.4 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,425.0 | 2,171.5 | 2.04× faster |
| diff | 1,024 elements | 2,305.1 | 1,131.1 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,191.0 | 1,563.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,108.5 | 2,501.0 | 2.04× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,390.0 | 1,659.5 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,412.0 | 2,159.0 | 2.04× faster |
| arctan | 3 elements | 374.0 | 182.9 | 2.04× faster |
| cumprod | 1,024 elements | 5,235.3 | 2,559.3 | 2.05× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,340.0 | 1,632.0 | 2.05× faster |
| integer divmod | 3 elements, int64 | 932.2 | 454.7 | 2.05× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 718.5 | 350.0 | 2.05× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,088.0 | 529.5 | 2.05× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 745.8 | 362.5 | 2.06× faster |
| abs | 1,024 elements | 601.8 | 292.5 | 2.06× faster |
| log | 3 elements | 377.4 | 183.4 | 2.06× faster |
| exp | 3 elements | 373.3 | 181.3 | 2.06× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,183.0 | 573.0 | 2.06× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 469.0 | 227.0 | 2.07× faster |
| take | 1,024 elements | 2,253.2 | 1,090.4 | 2.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.5 | 542.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,829.5 | 2,816.5 | 2.07× faster |
| squared distance | 1,024 elements | 1,573.1 | 759.9 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,931.0 | 3,347.0 | 2.07× faster |
| logical or | 3 elements | 388.9 | 187.7 | 2.07× faster |
| Output reuse: multiply | 8 × 3, float64 | 654.5 | 315.7 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,223.5 | 1,554.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,115.5 | 1,984.0 | 2.07× faster |
| Output reuse: subtract | 8 × 3, float64 | 655.0 | 315.5 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,553.0 | 2,190.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,060.0 | 8,202.5 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,127.0 | 541.5 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,318.5 | 1,592.5 | 2.08× faster |
| degrees | 3 elements | 336.8 | 161.6 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,179.0 | 565.0 | 2.09× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,157.5 | 554.0 | 2.09× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,400.8 | 670.4 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,644.5 | 787.0 | 2.09× faster |
| argmax | 1,024 elements | 1,112.2 | 532.0 | 2.09× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,031.0 | 5,752.3 | 2.09× faster |
| operator.divmod | 3 elements | 969.9 | 463.3 | 2.09× faster |
| radians | 3 elements | 334.4 | 159.5 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,241.5 | 1,544.5 | 2.10× faster |
| Output reuse: add | 8 × 3, float64 | 667.8 | 317.9 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,986.0 | 8,560.0 | 2.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,774.0 | 2,269.5 | 2.10× faster |
| random.uniform | 1,024 elements | 7,853.0 | 3,733.2 | 2.10× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,323.0 | 2,053.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,454.0 | 2,588.0 | 2.11× faster |
| signbit | 3 elements | 369.0 | 174.9 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,140.5 | 539.5 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,084.0 | 1,931.5 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,664.5 | 8,827.0 | 2.11× faster |
| deg2rad | 3 elements | 337.1 | 159.3 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,614.5 | 1,707.5 | 2.12× faster |
| Array method: astype | 3 elements | 308.7 | 145.6 | 2.12× faster |
| absolute | 1,024 elements | 621.5 | 292.3 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,211.0 | 1,506.5 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,969.0 | 923.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,459.0 | 1,620.0 | 2.14× faster |
| integer remainder | 3 elements, int64 | 392.9 | 183.8 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,477.5 | 1,626.5 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.5 | 517.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,082.0 | 1,904.5 | 2.14× faster |
| integer mod | 3 elements, int64 | 394.1 | 183.7 | 2.15× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 663.5 | 309.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,622.0 | 752.5 | 2.16× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,255.0 | 580.5 | 2.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,163.5 | 538.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,183.0 | 2,858.5 | 2.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.5 | 521.5 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.0 | 578.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,330.5 | 613.5 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,394.0 | 641.5 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,327.5 | 610.5 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,148.0 | 1,447.5 | 2.17× faster |
| where(condition): 2d | 8 × 2 | 690.5 | 317.5 | 2.17× faster |
| Output reuse: less | 512 × 3, float64 | 830.8 | 382.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,833.0 | 1,302.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,833.0 | 1,761.5 | 2.18× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,158.0 | 531.0 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,001.0 | 11,457.5 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,872.0 | 2,232.0 | 2.18× faster |
| Output reuse: not equal | 512 × 3, float64 | 826.8 | 378.4 | 2.18× faster |
| Output reuse: equal | 512 × 3, float64 | 829.2 | 379.4 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,165.0 | 11,052.5 | 2.19× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,120.0 | 512.0 | 2.19× faster |
| transpose | 16 × 64 | 359.0 | 163.8 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,763.0 | 2,172.5 | 2.19× faster |
| arcsinh | 1,024 elements | 17,018.8 | 7,759.8 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,762.0 | 802.5 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.5 | 582.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,662.5 | 2,122.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,820.5 | 2,190.0 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,471.5 | 2,030.5 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,055.0 | 1,386.0 | 2.20× faster |
| Output reuse: less equal | 512 × 3, float64 | 844.5 | 382.8 | 2.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,072.0 | 1,844.0 | 2.21× faster |
| Output reuse: concatenate | 8 × 3, float64 | 841.2 | 380.7 | 2.21× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,056.2 | 477.9 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,192.0 | 539.0 | 2.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.0 | 513.0 | 2.21× faster |
| searchsorted | 1,024 elements | 13,588.3 | 6,135.3 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,044.0 | 2,276.5 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,245.0 | 1,464.5 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,870.5 | 2,196.5 | 2.22× faster |
| Output reuse: ceil | 8 × 3, float64 | 401.8 | 180.9 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,107.0 | 22,557.0 | 2.22× faster |
| Output reuse: signbit | 8 × 3, float64 | 394.8 | 177.7 | 2.22× faster |
| integer floor divide | 3 elements, int64 | 401.4 | 180.6 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,392.0 | 11,415.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,727.5 | 2,124.5 | 2.23× faster |
| Output reuse: rint | 8 × 3, float64 | 388.8 | 174.5 | 2.23× faster |
| Output reuse: floor | 8 × 3, float64 | 400.3 | 179.5 | 2.23× faster |
| arange | 3 elements | 372.6 | 166.7 | 2.24× faster |
| Output reuse: sqrt | 8 × 3, float64 | 384.9 | 172.2 | 2.24× faster |
| Output reuse: sign | 8 × 3, float64 | 418.1 | 187.0 | 2.24× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,346.0 | 602.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,573.5 | 22,609.0 | 2.24× faster |
| Array method: copy | 1,024 elements | 421.1 | 188.2 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,887.0 | 2,182.0 | 2.24× faster |
| right shift | 3 elements | 372.9 | 166.4 | 2.24× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,530.3 | 1,128.3 | 2.24× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,239.5 | 552.5 | 2.24× faster |
| Array method: flatten | 1,024 elements | 424.7 | 189.1 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,063.5 | 917.5 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,420.5 | 8,189.0 | 2.25× faster |
| isinf | 3 elements | 379.8 | 168.8 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,015.5 | 2,226.5 | 2.25× faster |
| where(condition): 1d | 512 elements | 1,469.4 | 652.1 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,613.5 | 2,046.5 | 2.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,760.5 | 7,870.0 | 2.26× faster |
| integer pow | 3 elements, int64 | 374.5 | 165.9 | 2.26× faster |
| integer power | 3 elements, int64 | 374.6 | 165.9 | 2.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,741.5 | 1,657.0 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,358.5 | 601.5 | 2.26× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,257.5 | 556.5 | 2.26× faster |
| isnan | 3 elements | 378.2 | 167.3 | 2.26× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,410.5 | 623.8 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,302.0 | 575.5 | 2.26× faster |
| right shift | 1,024 elements | 752.4 | 332.3 | 2.26× faster |
| hypot | 3 elements | 386.7 | 170.7 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,180.5 | 520.5 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,306.5 | 575.0 | 2.27× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,866.0 | 1,700.5 | 2.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,416.0 | 622.5 | 2.27× faster |
| isfinite | 3 elements | 380.9 | 167.4 | 2.28× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,264.0 | 555.5 | 2.28× faster |
| bitwise or | 3 elements | 375.5 | 165.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,213.0 | 1,410.0 | 2.28× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.0 | 566.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,907.0 | 10,927.5 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 654.5 | 287.0 | 2.28× faster |
| integer less equal | 3 elements, int64 | 379.8 | 166.5 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 668.5 | 293.0 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,257.0 | 550.5 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,312.5 | 5,391.5 | 2.28× faster |
| Array protocol: pickle | 3 int64 elements | 4,117.9 | 1,802.0 | 2.29× faster |
| bitwise xor | 3 elements | 376.2 | 164.4 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,208.5 | 1,401.5 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,147.5 | 501.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,252.5 | 546.5 | 2.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,631.4 | 2,456.6 | 2.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,186.3 | 1,389.3 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,297.0 | 565.5 | 2.29× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,234.1 | 1,408.4 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,312.5 | 1,442.5 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,185.0 | 515.5 | 2.30× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,344.5 | 584.0 | 2.30× faster |
| integer not equal | 3 elements, int64 | 380.3 | 165.1 | 2.30× faster |
| integer equal | 3 elements, int64 | 379.5 | 164.6 | 2.31× faster |
| bitwise and | 3 elements | 378.6 | 164.1 | 2.31× faster |
| copy | 3 elements | 459.9 | 199.2 | 2.31× faster |
| left shift | 3 elements | 378.1 | 163.7 | 2.31× faster |
| integer less | 3 elements, int64 | 380.2 | 164.6 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,261.5 | 546.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,311.5 | 1,433.0 | 2.31× faster |
| integer greater | 3 elements, int64 | 380.9 | 164.8 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,342.0 | 579.5 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,853.0 | 1,662.0 | 2.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,823.0 | 786.0 | 2.32× faster |
| integer greater equal | 3 elements, int64 | 381.2 | 164.3 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,030.5 | 875.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,778.0 | 3,348.5 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,661.5 | 1,576.0 | 2.32× faster |
| 3D vector component-wise division | pre-existing rows | 398.8 | 171.6 | 2.32× faster |
| floor | 3 elements | 347.8 | 149.6 | 2.32× faster |
| copysign | 1,024 elements | 1,270.5 | 546.1 | 2.33× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,181.5 | 937.6 | 2.33× faster |
| 2D vector component-wise division | pre-existing rows | 395.2 | 169.8 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,991.0 | 2,141.0 | 2.33× faster |
| Output reuse: isnan | 8 × 3, float64 | 409.3 | 175.5 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,328.5 | 568.5 | 2.34× faster |
| sqrt out | 8 elements | 383.5 | 164.1 | 2.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,880.5 | 2,087.5 | 2.34× faster |
| ceil | 3 elements | 348.4 | 148.9 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,622.3 | 11,369.9 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 660.5 | 282.0 | 2.34× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.0 | 560.5 | 2.34× faster |
| Output reuse: abs | 8 × 3, float64 | 402.9 | 171.8 | 2.35× faster |
| Output reuse: invert | 8 × 3, int64 | 390.3 | 166.4 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,955.0 | 1,683.5 | 2.35× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,616.5 | 688.0 | 2.35× faster |
| Output reuse: negative | 8 × 3, float64 | 404.6 | 171.9 | 2.35× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,317.5 | 559.5 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,944.0 | 2,098.5 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,346.0 | 2,268.0 | 2.36× faster |
| left shift | 1,024 elements | 696.6 | 295.5 | 2.36× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,191.5 | 1,353.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,778.5 | 2,025.5 | 2.36× faster |
| equal | 3 elements | 396.3 | 167.8 | 2.36× faster |
| arctan | 1,024 elements | 6,200.6 | 2,624.0 | 2.36× faster |
| less equal | 3 elements | 393.9 | 166.6 | 2.36× faster |
| less | 3 elements | 394.5 | 166.8 | 2.37× faster |
| maximum | 3 elements | 389.8 | 164.8 | 2.37× faster |
| integer multiply | 3 elements, int64 | 375.0 | 158.5 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,813.0 | 1,187.5 | 2.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,869.0 | 1,633.0 | 2.37× faster |
| not equal | 3 elements | 393.7 | 166.1 | 2.37× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,953.0 | 1,664.5 | 2.37× faster |
| minimum | 3 elements | 391.8 | 164.9 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,408.5 | 9,415.0 | 2.38× faster |
| Output reuse: isinf | 8 × 3, float64 | 407.9 | 171.3 | 2.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 737.0 | 309.5 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,232.5 | 1,356.5 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 418.5 | 175.6 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,265.0 | 1,789.5 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,371.0 | 575.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,045.0 | 3,374.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,379.0 | 578.0 | 2.39× faster |
| nonzero | 3 elements | 503.7 | 210.9 | 2.39× faster |
| integer subtract | 3 elements, int64 | 373.8 | 156.5 | 2.39× faster |
| greater | 3 elements | 394.7 | 165.0 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,409.0 | 2,257.0 | 2.40× faster |
| Output reuse: positive | 8 × 3, float64 | 402.4 | 167.9 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,554.5 | 1,483.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,201.5 | 2,166.5 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,813.5 | 1,171.5 | 2.40× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,780.5 | 741.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,392.5 | 579.5 | 2.40× faster |
| Output reuse: right shift | 8 × 3, int64 | 767.9 | 319.4 | 2.40× faster |
| Output reuse: isfinite | 8 × 3, float64 | 417.9 | 173.8 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,922.5 | 1,215.0 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,139.7 | 1,720.5 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,231.0 | 511.5 | 2.41× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,341.7 | 972.9 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,337.5 | 555.5 | 2.41× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 868.1 | 360.5 | 2.41× faster |
| transpose | 1 × 3 | 357.9 | 148.6 | 2.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,149.5 | 476.5 | 2.41× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,356.5 | 562.0 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,218.0 | 504.5 | 2.41× faster |
| greater equal | 3 elements | 394.0 | 163.0 | 2.42× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,171.5 | 484.5 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,849.5 | 9,447.0 | 2.42× faster |
| sin | 3 elements | 349.4 | 144.3 | 2.42× faster |
| arcsin | 1,024 elements | 6,221.1 | 2,568.9 | 2.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,194.0 | 492.5 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,026.0 | 9,901.0 | 2.43× faster |
| shape | 1,024 elements | 203.2 | 83.7 | 2.43× faster |
| integer pow | 1,024 elements, int64 | 2,408.8 | 991.8 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,948.5 | 1,214.0 | 2.43× faster |
| log1p | 1,024 elements | 8,343.3 | 3,435.2 | 2.43× faster |
| integer power | 1,024 elements, int64 | 2,409.3 | 991.9 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,067.0 | 9,904.5 | 2.43× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,933.0 | 2,441.6 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,048.0 | 1,664.5 | 2.43× faster |
| shape | 3 elements | 203.1 | 83.5 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,927.5 | 1,203.5 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,234.0 | 2,151.5 | 2.43× faster |
| Output reuse: fabs | 8 × 3, float64 | 415.2 | 170.5 | 2.44× faster |
| Output reuse: vecdot | 8 × 3, float64 | 922.8 | 378.8 | 2.44× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 688.0 | 282.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,909.0 | 1,602.0 | 2.44× faster |
| logical and | 3 elements | 389.8 | 159.7 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,365.0 | 559.0 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,339.5 | 547.5 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 734.5 | 300.0 | 2.45× faster |
| Output reuse: left shift | 8 × 3, int64 | 772.5 | 315.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,818.0 | 740.5 | 2.46× faster |
| integer operator.power | 1,024 elements, int64 | 2,420.5 | 984.7 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,558.5 | 1,852.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,668.0 | 1,896.0 | 2.46× faster |
| vstack | 1,024 elements | 2,290.9 | 930.2 | 2.46× faster |
| operator.floordiv | 3 elements | 429.8 | 174.5 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,177.5 | 1,696.0 | 2.46× faster |
| divmod | 3 elements | 947.2 | 384.5 | 2.46× faster |
| random.randint | 1,024 elements | 11,625.0 | 4,713.3 | 2.47× faster |
| integer operator.power | 3 elements, int64 | 397.1 | 161.0 | 2.47× faster |
| arccos | 3 elements | 346.0 | 139.9 | 2.47× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,375.5 | 556.0 | 2.47× faster |
| isscalar | 1,024 elements | 677.4 | 273.5 | 2.48× faster |
| integer add | 3 elements, int64 | 391.9 | 158.2 | 2.48× faster |
| in-place right shift | 1,024 elements | 1,314.5 | 530.5 | 2.48× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.5 | 555.0 | 2.48× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,357.5 | 546.5 | 2.48× faster |
| isscalar | 3 elements | 678.8 | 273.1 | 2.49× faster |
| log2 | 1,024 elements | 7,435.0 | 2,991.1 | 2.49× faster |
| copy | 1,024 elements | 697.7 | 280.4 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,208.5 | 485.5 | 2.49× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,556.5 | 1,830.0 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,848.5 | 741.5 | 2.49× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,326.6 | 530.7 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,508.0 | 1,799.5 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,215.5 | 485.0 | 2.51× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,392.0 | 554.5 | 2.51× faster |
| Output reuse: hypot | 8 × 3, float64 | 825.7 | 328.9 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 754.0 | 300.0 | 2.51× faster |
| cos | 3 elements | 367.2 | 146.1 | 2.51× faster |
| unravel index | 3 elements | 793.2 | 315.5 | 2.51× faster |
| operator.right shift | 1,024 elements | 813.3 | 323.1 | 2.52× faster |
| operator.left shift | 1,024 elements | 728.9 | 289.5 | 2.52× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,072.0 | 1,219.5 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,280.5 | 507.5 | 2.52× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,094.0 | 829.5 | 2.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,378.5 | 546.0 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,365.0 | 540.0 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,269.0 | 502.0 | 2.53× faster |
| array equiv | 1,024 elements | 1,787.1 | 706.4 | 2.53× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,876.4 | 739.9 | 2.54× faster |
| interp.unordered | 3 elements | 780.3 | 307.2 | 2.54× faster |
| operator.right shift | 3 elements | 405.9 | 159.8 | 2.54× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,299.5 | 1,692.5 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,321.0 | 1,699.5 | 2.54× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 717.5 | 282.0 | 2.54× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,205.8 | 866.8 | 2.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,072.0 | 8,269.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,329.0 | 1,696.5 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,344.0 | 526.0 | 2.56× faster |
| integer operator.bitwise or | 3 elements, int64 | 402.7 | 157.6 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,057.0 | 1,196.0 | 2.56× faster |
| where | 1,024 elements | 1,716.9 | 671.5 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,648.0 | 1,426.5 | 2.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,036.5 | 1,575.0 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 892.0 | 347.5 | 2.57× faster |
| integer operator.equal | 3 elements, int64 | 407.9 | 158.8 | 2.57× faster |
| interp | 3 elements | 774.5 | 301.4 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,299.0 | 505.5 | 2.57× faster |
| operator.xor | 3 elements | 407.1 | 158.4 | 2.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,156.0 | 3,170.5 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 713.0 | 277.0 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,332.5 | 1,683.0 | 2.57× faster |
| result type | 3 elements | 183.3 | 71.2 | 2.57× faster |
| integer operator.greater | 3 elements, int64 | 409.7 | 159.1 | 2.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,014.6 | 3,500.1 | 2.58× faster |
| bitwise invert | 3 elements | 338.5 | 131.4 | 2.58× faster |
| integer operator.less | 3 elements, int64 | 408.5 | 158.5 | 2.58× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 929.9 | 360.8 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,124.0 | 1,210.5 | 2.58× faster |
| reshape | 1,024 elements | 638.7 | 247.4 | 2.58× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 720.5 | 279.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,410.0 | 1,706.5 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 954.0 | 369.0 | 2.59× faster |
| bitwise not | 3 elements | 340.3 | 131.6 | 2.59× faster |
| repeat | 1,024 elements | 2,836.9 | 1,097.0 | 2.59× faster |
| invert | 3 elements | 340.1 | 131.5 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,338.5 | 1,677.0 | 2.59× faster |
| around.decimals | 3 elements | 2,279.9 | 880.7 | 2.59× faster |
| integer operator.not equal | 3 elements, int64 | 408.8 | 157.9 | 2.59× faster |
| integer operator.less equal | 3 elements, int64 | 409.5 | 158.1 | 2.59× faster |
| round.decimals | 3 elements | 2,268.3 | 875.1 | 2.59× faster |
| tan | 3 elements | 382.9 | 147.7 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,420.5 | 1,705.0 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,388.0 | 1,692.0 | 2.59× faster |
| result type | 1,024 elements | 183.4 | 70.7 | 2.59× faster |
| operator.left shift | 3 elements | 409.1 | 157.6 | 2.60× faster |
| integer operator.bitwise and | 3 elements, int64 | 409.6 | 157.7 | 2.60× faster |
| positive | 3 elements | 344.1 | 132.4 | 2.60× faster |
| integer operator.greater equal | 3 elements, int64 | 411.5 | 158.3 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,371.5 | 526.5 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,297.5 | 498.0 | 2.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,397.0 | 536.0 | 2.61× faster |
| matmul | 1,024 elements | 860.5 | 330.1 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,656.5 | 1,401.5 | 2.61× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,341.7 | 10,091.8 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 946.0 | 362.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 887.5 | 339.5 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,704.5 | 1,416.5 | 2.62× faster |
| argmin | 1,024 elements | 1,119.4 | 427.8 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,835.0 | 1,844.5 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,462.0 | 1,700.5 | 2.62× faster |
| Output reuse: take | 512 × 3, float64 | 3,776.7 | 1,439.2 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,680.0 | 1,402.0 | 2.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,952.0 | 9,506.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 941.5 | 358.0 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,431.0 | 544.0 | 2.63× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,202.5 | 6,917.0 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,286.0 | 9,590.0 | 2.64× faster |
| array equal | 1,024 elements | 1,559.9 | 590.7 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,497.0 | 2,081.5 | 2.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 915.0 | 346.0 | 2.64× faster |
| sign | 3 elements | 351.6 | 132.8 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 889.5 | 335.0 | 2.66× faster |
| Output reuse: round | 8 × 3, float64 | 946.3 | 356.2 | 2.66× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,062.5 | 776.1 | 2.66× faster |
| integer minimum | 3 elements, int64 | 382.6 | 143.9 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,347.5 | 2,011.0 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,241.5 | 466.5 | 2.66× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,548.0 | 2,083.5 | 2.66× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.0 | 535.0 | 2.66× faster |
| count nonzero | 3 elements | 268.0 | 100.6 | 2.66× faster |
| integer maximum | 3 elements, int64 | 383.2 | 143.8 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,495.0 | 2,061.5 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,421.0 | 533.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,384.5 | 519.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,347.5 | 505.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,499.0 | 1,685.5 | 2.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,294.0 | 1,608.5 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,397.5 | 523.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,106.5 | 414.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 953.0 | 356.5 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,110.5 | 1,537.5 | 2.67× faster |
| logical not | 3 elements | 351.2 | 131.3 | 2.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,113.5 | 2,654.0 | 2.68× faster |
| integer operator.multiply | 3 elements, int64 | 401.8 | 149.9 | 2.68× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 609.0 | 227.2 | 2.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,810.3 | 4,030.8 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,405.0 | 1,642.0 | 2.68× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,374.5 | 512.0 | 2.68× faster |
| column stack | 3 elements | 1,530.5 | 569.9 | 2.69× faster |
| integer abs | 3 elements, int64 | 338.7 | 126.1 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,495.5 | 1,673.5 | 2.69× faster |
| unique: return counts | 512 elements | 12,462.1 | 4,635.6 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,344.0 | 1,987.5 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,204.0 | 1,191.5 | 2.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,425.5 | 529.5 | 2.69× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,233.2 | 3,428.5 | 2.69× faster |
| frombuffer.offset | 3 elements | 482.5 | 178.9 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,753.0 | 1,390.0 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 934.5 | 346.0 | 2.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,533.0 | 567.5 | 2.70× faster |
| integer negative | 3 elements, int64 | 368.2 | 136.3 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,360.0 | 503.0 | 2.70× faster |
| integer absolute | 3 elements, int64 | 340.3 | 125.8 | 2.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,939.8 | 1,821.8 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,714.0 | 6,899.5 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,379.0 | 1,983.0 | 2.71× faster |
| integer operator.subtract | 3 elements, int64 | 401.3 | 147.7 | 2.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 894.0 | 329.0 | 2.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 933.5 | 343.5 | 2.72× faster |
| Arguments: tobytes order | 8 × 3, float64 | 405.8 | 149.3 | 2.72× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,877.0 | 4,737.6 | 2.72× faster |
| frombuffer.offset | 1,024 elements | 485.5 | 178.5 | 2.72× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,360.0 | 500.0 | 2.72× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 399.0 | 146.5 | 2.72× faster |
| integer positive | 3 elements, int64 | 362.1 | 132.9 | 2.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,846.0 | 1,410.5 | 2.73× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,084.5 | 6,997.5 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 953.5 | 349.5 | 2.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,264.0 | 2,658.0 | 2.73× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,482.5 | 542.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,709.0 | 2,082.0 | 2.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,301.0 | 474.0 | 2.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,562.0 | 6,750.0 | 2.75× faster |
| sqrt | 3 elements | 334.2 | 121.5 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,758.5 | 1,364.5 | 2.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 740.5 | 268.5 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,298.5 | 1,195.0 | 2.76× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,341.5 | 485.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,058.5 | 2.77× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,043.0 | 1,459.5 | 2.77× faster |
| arccos | 1,024 elements | 6,390.5 | 2,305.2 | 2.77× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,456.5 | 525.0 | 2.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,758.5 | 1,352.5 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,279.5 | 1,179.5 | 2.78× faster |
| integer divide | 3 elements, int64 | 814.9 | 292.9 | 2.78× faster |
| integer true divide | 3 elements, int64 | 816.6 | 292.8 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,387.5 | 496.5 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,319.0 | 470.5 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,467.0 | 1,236.5 | 2.80× faster |
| dot | 1,024 elements | 651.4 | 231.7 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,617.5 | 2,350.5 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,142.5 | 2,180.5 | 2.82× faster |
| operator.matmul | 1,024 elements | 840.1 | 298.1 | 2.82× faster |
| fliplr | 1,024 elements | 345.6 | 122.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,578.5 | 2,319.5 | 2.84× faster |
| distance | 1,024 elements | 2,288.0 | 805.6 | 2.84× faster |
| broadcast arrays | 1,024 elements | 1,055.3 | 371.5 | 2.84× faster |
| fliplr | 3 elements | 346.7 | 121.9 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,414.5 | 497.0 | 2.85× faster |
| broadcast arrays | 3 elements | 1,054.3 | 370.4 | 2.85× faster |
| where(condition): 2d | 512 × 2 | 5,512.5 | 1,933.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,310.5 | 459.5 | 2.85× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,551.1 | 3,347.7 | 2.85× faster |
| in-place mod | 3 elements | 936.0 | 328.0 | 2.85× faster |
| integer operator.add | 3 elements, int64 | 424.5 | 148.7 | 2.85× faster |
| vstack | 3 elements | 1,722.6 | 603.4 | 2.85× faster |
| nonzero | 1,024 elements | 2,965.3 | 1,038.6 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,708.0 | 1,998.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,383.5 | 483.5 | 2.86× faster |
| integer operator.invert | 3 elements, int64 | 361.4 | 126.3 | 2.86× faster |
| reshape | 3 elements | 658.2 | 229.9 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,473.5 | 1,211.0 | 2.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,425.0 | 496.5 | 2.87× faster |
| array equiv | 3 elements | 1,435.2 | 499.9 | 2.87× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,199.4 | 417.5 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,574.5 | 1,589.5 | 2.88× faster |
| negative | 3 elements | 352.5 | 122.4 | 2.88× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,535.5 | 533.0 | 2.88× faster |
| diag | 32 elements | 1,294.2 | 448.8 | 2.88× faster |
| ptp | 1,024 elements | 2,390.4 | 828.5 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,963.0 | 5,186.0 | 2.89× faster |
| Array protocol: iter | 1,024 int64 elements | 29,072.7 | 10,053.7 | 2.89× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,505.0 | 6,732.0 | 2.90× faster |
| diag | 3 elements | 1,013.6 | 349.7 | 2.90× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,713.0 | 1,626.0 | 2.90× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,998.0 | 689.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,771.0 | 2,334.5 | 2.90× faster |
| sort | 3 elements, non-monotonic | 803.9 | 277.1 | 2.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,809.0 | 2,691.5 | 2.90× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,512.6 | 520.9 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,405.5 | 484.0 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,377.0 | 474.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,722.0 | 1,966.5 | 2.91× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 785.0 | 269.5 | 2.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,996.5 | 4,458.5 | 2.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,446.0 | 1,181.5 | 2.92× faster |
| expm1 | 1,024 elements | 7,438.5 | 2,548.1 | 2.92× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,739.5 | 2,648.0 | 2.92× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,553.8 | 872.1 | 2.93× faster |
| random.rand | 3 elements | 526.0 | 179.6 | 2.93× faster |
| Array method: prod | 3 elements | 617.7 | 210.7 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,377.5 | 469.5 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,437.5 | 2,194.0 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,404.5 | 478.5 | 2.94× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,586.0 | 1,221.5 | 2.94× faster |
| absolute | 3 elements | 350.6 | 119.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,383.0 | 469.0 | 2.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,278.6 | 772.4 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,154.5 | 4,458.5 | 2.95× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,595.0 | 5,277.0 | 2.96× faster |
| around | 1,024 elements | 1,319.3 | 446.4 | 2.96× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,778.5 | 2,293.5 | 2.96× faster |
| abs | 3 elements | 351.9 | 119.0 | 2.96× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,128.0 | 4,437.4 | 2.96× faster |
| 2D vector absolute value | pre-existing rows | 345.2 | 116.6 | 2.96× faster |
| integer operator.true divide | 3 elements, int64 | 842.5 | 284.2 | 2.96× faster |
| Arguments: index range | 512 × 3, float64 | 26,899.5 | 9,060.9 | 2.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,884.0 | 1,981.0 | 2.97× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,272.1 | 2,446.9 | 2.97× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,549.5 | 521.0 | 2.97× faster |
| 3D vector absolute value | pre-existing rows | 349.8 | 117.5 | 2.98× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,673.5 | 1,233.0 | 2.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,548.0 | 1,188.0 | 2.99× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,534.0 | 513.5 | 2.99× faster |
| Output reuse: minimum | 8 × 3, float64 | 664.9 | 222.5 | 2.99× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,187.6 | 731.6 | 2.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,669.0 | 1,222.0 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 597.1 | 198.8 | 3.00× faster |
| isneginf | 1,024 elements | 1,724.5 | 573.8 | 3.01× faster |
| Output reuse: maximum | 8 × 3, float64 | 670.0 | 222.8 | 3.01× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,201.1 | 731.5 | 3.01× faster |
| integer operator.negative | 3 elements, int64 | 385.2 | 127.6 | 3.02× faster |
| flatnonzero | 1,024 elements | 3,406.5 | 1,128.4 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 361.9 | 119.8 | 3.02× faster |
| bool | scalar 1,024 | 255.5 | 84.5 | 3.02× faster |
| eye | 2 × 2 | 1,010.9 | 334.3 | 3.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,332.6 | 1,761.9 | 3.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,845.0 | 1,594.5 | 3.04× faster |
| in-place left shift | 1,024 elements | 1,218.5 | 401.0 | 3.04× faster |
| Output reuse: radians | 512 × 3, float64 | 2,417.5 | 794.4 | 3.04× faster |
| linspace: dtype=bool | 512 samples | 6,089.4 | 1,998.1 | 3.05× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,517.4 | 497.6 | 3.05× faster |
| in-place bitwise or | 1,024 elements | 1,219.0 | 399.5 | 3.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,964.5 | 1,952.0 | 3.06× faster |
| bool | scalar 3 | 255.6 | 83.6 | 3.06× faster |
| squared length | 1,024 elements | 712.1 | 232.4 | 3.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,678.0 | 7,060.5 | 3.07× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,471.1 | 478.9 | 3.07× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,741.9 | 3,171.2 | 3.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,795.5 | 7,094.0 | 3.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,855.5 | 1,577.5 | 3.08× faster |
| linspace: dtype=int64 | 512 samples | 6,877.8 | 2,231.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,344.5 | 436.0 | 3.08× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,933.0 | 626.1 | 3.09× faster |
| round | 1,024 elements | 1,230.7 | 398.6 | 3.09× faster |
| inner | 1,024 elements | 875.7 | 283.6 | 3.09× faster |
| flatnonzero | 3 elements | 916.6 | 296.4 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,592.0 | 6,974.5 | 3.10× faster |
| Arguments: unique equal nan | 512 elements | 11,258.3 | 3,632.6 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,471.5 | 6,924.5 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,346.5 | 433.5 | 3.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,859.5 | 597.4 | 3.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,771.5 | 1,211.0 | 3.11× faster |
| linspace: dtype=float64 | 512 samples | 5,462.6 | 1,752.1 | 3.12× faster |
| in-place floor divide | 3 elements | 1,016.0 | 325.5 | 3.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,587.5 | 508.0 | 3.12× faster |
| 2D vector unary plus | pre-existing rows | 383.8 | 122.7 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,795.0 | 1,532.5 | 3.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,574.0 | 503.0 | 3.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 670.6 | 213.9 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,574.0 | 501.5 | 3.14× faster |
| log10 | 1,024 elements | 9,322.0 | 2,970.0 | 3.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,545.9 | 808.7 | 3.15× faster |
| Output reuse: stack | 8 × 3, float64 | 2,302.9 | 731.2 | 3.15× faster |
| 3D vector unary plus | pre-existing rows | 385.7 | 122.3 | 3.15× faster |
| Output reuse: clip | 8 × 3, float64 | 1,849.3 | 586.1 | 3.16× faster |
| stack | 1,024 elements | 2,759.7 | 874.2 | 3.16× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 368.0 | 116.5 | 3.16× faster |
| moveaxis | 16 × 64 | 2,057.3 | 648.6 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,349.5 | 3,578.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,273.5 | 3,864.5 | 3.18× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,581.7 | 3,644.9 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,093.7 | 343.6 | 3.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,538.0 | 1,423.5 | 3.19× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 827.5 | 259.5 | 3.19× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,850.0 | 4,970.0 | 3.19× faster |
| array equal | 3 elements | 1,251.4 | 392.2 | 3.19× faster |
| Arguments: searchsorted right | 512 elements | 948.3 | 296.8 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,813.5 | 1,506.5 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,364.5 | 427.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,204.5 | 3,813.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,556.5 | 3,610.5 | 3.20× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,910.5 | 4,657.0 | 3.20× faster |
| moveaxis | 1 × 3 | 2,080.0 | 649.0 | 3.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,056.0 | 1,265.5 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,223.0 | 3,493.5 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,052.0 | 3,743.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,310.5 | 407.0 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,502.5 | 3,880.5 | 3.22× faster |
| diff | 3 elements | 1,727.0 | 535.4 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,182.0 | 1,605.5 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,602.5 | 1,425.0 | 3.23× faster |
| nanmin | 1,024 elements, finite/NaN | 2,888.1 | 893.4 | 3.23× faster |
| cumsum | 1,024 elements | 3,784.8 | 1,169.8 | 3.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,390.0 | 429.0 | 3.24× faster |
| Array protocol: contains | 1,024 int64 elements | 1,846.4 | 569.4 | 3.24× faster |
| trace | 32 × 32 | 1,002.4 | 308.8 | 3.25× faster |
| full | 1,024 elements | 967.2 | 297.8 | 3.25× faster |
| integer operator.positive | 3 elements, int64 | 403.0 | 123.8 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.0 | 1,396.5 | 3.27× faster |
| full like | 1,024 elements | 1,131.5 | 345.4 | 3.28× faster |
| Output reuse: fmin | 8 × 3, float64 | 683.4 | 208.6 | 3.28× faster |
| Output reuse: fmax | 8 × 3, float64 | 671.7 | 204.9 | 3.28× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,608.5 | 1,403.0 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,135.5 | 1,258.5 | 3.29× faster |
| radians | 1,024 elements | 1,760.1 | 535.4 | 3.29× faster |
| deg2rad | 1,024 elements | 1,761.7 | 535.2 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,558.0 | 3,510.5 | 3.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,504.4 | 456.9 | 3.29× faster |
| integer positive | 1,024 elements, int64 | 626.8 | 190.1 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,634.5 | 1,705.5 | 3.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,078.4 | 929.8 | 3.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,667.0 | 1,710.5 | 3.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,488.9 | 449.4 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,383.0 | 417.0 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,051.5 | 1,221.5 | 3.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,173.8 | 956.8 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,234.0 | 1,276.0 | 3.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.0 | 1,405.0 | 3.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 680.5 | 204.5 | 3.33× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,492.8 | 448.1 | 3.33× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,904.8 | 569.6 | 3.34× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,110.0 | 1,227.0 | 3.35× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,157.5 | 1,241.0 | 3.35× faster |
| 3D vector negation | pre-existing rows | 374.7 | 111.8 | 3.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,377.5 | 410.5 | 3.36× faster |
| 2D vector negation | pre-existing rows | 374.9 | 111.6 | 3.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,134.0 | 1,229.5 | 3.36× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,958.7 | 878.7 | 3.37× faster |
| take | 3 elements | 827.2 | 245.6 | 3.37× faster |
| Output reuse: greater equal | 8 × 3, float64 | 660.4 | 195.9 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,989.5 | 1,479.5 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,704.0 | 1,687.0 | 3.38× faster |
| integer operator.positive | 1,024 elements, int64 | 651.4 | 192.6 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,070.0 | 3,859.5 | 3.39× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 709.9 | 209.6 | 3.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,171.0 | 1,231.0 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,232.5 | 1,248.0 | 3.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,954.8 | 870.8 | 3.39× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,827.9 | 537.8 | 3.40× faster |
| ravel multi index | 3 elements | 911.4 | 268.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,842.0 | 1,423.5 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,754.0 | 1,691.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,053.0 | 3,247.0 | 3.40× faster |
| eye | 32 × 32 | 1,436.9 | 421.9 | 3.41× faster |
| Output reuse: argmin | 8 × 3, float64 | 899.5 | 264.1 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,394.0 | 1,582.5 | 3.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,681.1 | 4,013.0 | 3.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,630.0 | 1,357.0 | 3.41× faster |
| isposinf | 1,024 elements | 2,190.0 | 640.7 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,988.5 | 3,213.5 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,414.0 | 3,336.5 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,740.0 | 1,380.5 | 3.43× faster |
| all | 1,024 elements | 2,166.1 | 630.1 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,944.0 | 3,472.0 | 3.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,980.5 | 3,753.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,879.5 | 3,141.0 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,373.5 | 3,860.0 | 3.46× faster |
| Output reuse: not equal | 8 × 3, float64 | 661.0 | 190.2 | 3.48× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,662.5 | 5,657.0 | 3.48× faster |
| Output reuse: positive | 512 × 3, float64 | 1,017.1 | 292.6 | 3.48× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,036.0 | 6,047.5 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,921.5 | 3,427.0 | 3.48× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,507.4 | 720.4 | 3.48× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,894.3 | 544.0 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,936.5 | 3,140.0 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,794.0 | 3,384.0 | 3.49× faster |
| rollaxis | 16 × 64 | 615.8 | 176.6 | 3.49× faster |
| Output reuse: equal | 8 × 3, float64 | 666.7 | 190.9 | 3.49× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,764.0 | 3,366.5 | 3.49× faster |
| Output reuse: argmax | 8 × 3, float64 | 901.0 | 257.8 | 3.49× faster |
| ix  | 1,024 elements | 1,862.7 | 532.8 | 3.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 656.4 | 187.7 | 3.50× faster |
| rollaxis | 1 × 3 | 612.4 | 175.1 | 3.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 191.5 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,560.0 | 1,589.0 | 3.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,428.0 | 408.0 | 3.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,516.5 | 432.5 | 3.51× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,122.1 | 1,745.4 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,213.5 | 3,766.0 | 3.51× faster |
| in-place bitwise and | 1,024 elements | 1,187.0 | 337.5 | 3.52× faster |
| linspace: retstep=True | 512 samples | 5,021.4 | 1,427.0 | 3.52× faster |
| Array method: sum | 1,024 elements | 809.1 | 229.7 | 3.52× faster |
| intp | scalar 1,024 | 289.7 | 82.2 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,263.0 | 3,195.0 | 3.53× faster |
| Output reuse: greater | 8 × 3, float64 | 669.8 | 189.8 | 3.53× faster |
| sin out | 512 elements | 4,012.5 | 1,135.1 | 3.53× faster |
| Array method: max | 3 elements | 581.1 | 164.1 | 3.54× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,537.0 | 434.0 | 3.54× faster |
| trace | 1 × 3 | 1,023.1 | 288.6 | 3.55× faster |
| Output reuse: less | 8 × 3, float64 | 672.3 | 189.4 | 3.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,994.5 | 5,629.0 | 3.55× faster |
| nanmax | 1,024 elements, finite/NaN | 2,866.0 | 806.7 | 3.55× faster |
| int64 | scalar 3 | 290.2 | 81.5 | 3.56× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,607.5 | 7,743.5 | 3.57× faster |
| int64 | scalar 1,024 | 289.9 | 81.3 | 3.57× faster |
| cross | 1,024 × 3 | 22,912.8 | 6,416.9 | 3.57× faster |
| Output reuse: cos | 512 × 3, float64 | 10,711.5 | 2,998.3 | 3.57× faster |
| Array method: any | 3 elements | 1,169.5 | 326.7 | 3.58× faster |
| intp | scalar 3 | 289.7 | 80.9 | 3.58× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,566.5 | 6,017.0 | 3.58× faster |
| sin | 1,024 elements | 6,835.2 | 1,902.4 | 3.59× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,243.0 | 345.5 | 3.60× faster |
| Array method: min | 3 elements | 579.2 | 160.9 | 3.60× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,441.2 | 676.8 | 3.61× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,258.1 | 897.6 | 3.63× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,029.0 | 6,063.0 | 3.63× faster |
| ix  | 3 elements | 1,872.9 | 514.8 | 3.64× faster |
| in-place power | 3 elements | 506.5 | 139.0 | 3.64× faster |
| rad2deg | 1,024 elements | 1,752.0 | 480.5 | 3.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,690.5 | 1,011.0 | 3.65× faster |
| Arguments: index range | 8 × 3, float64 | 2,198.5 | 601.8 | 3.65× faster |
| cos | 1,024 elements | 7,627.7 | 2,083.3 | 3.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,770.0 | 3,483.5 | 3.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,354.5 | 369.0 | 3.67× faster |
| linspace: endpoint=False | 512 samples | 4,573.5 | 1,245.6 | 3.67× faster |
| hstack | 1,024 elements | 1,956.7 | 532.3 | 3.68× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,221.5 | 332.0 | 3.68× faster |
| degrees | 1,024 elements | 1,756.1 | 476.7 | 3.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,474.5 | 1,752.0 | 3.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,351.7 | 906.9 | 3.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,640.9 | 984.5 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,274.0 | 343.0 | 3.71× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,685.5 | 5,835.0 | 3.72× faster |
| stack | 3 elements | 1,908.4 | 511.3 | 3.73× faster |
| in-place bitwise xor | 1,024 elements | 1,229.0 | 329.0 | 3.74× faster |
| argwhere | 1,024 elements | 5,151.3 | 1,377.3 | 3.74× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,857.0 | 1,030.9 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,900.5 | 2,908.5 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,647.0 | 3,372.0 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,662.5 | 3,375.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,725.0 | 2,858.0 | 3.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,550.5 | 413.0 | 3.75× faster |
| Output reuse: sin | 512 × 3, float64 | 10,387.5 | 2,764.1 | 3.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,737.0 | 1,792.5 | 3.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,784.5 | 3,399.5 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,178.5 | 1,377.0 | 3.76× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,290.0 | 343.0 | 3.76× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,933.9 | 513.4 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,686.0 | 1,242.5 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 844.4 | 223.7 | 3.77× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,751.0 | 1,257.0 | 3.78× faster |
| Array protocol: iter | 3 int64 elements | 570.1 | 150.4 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,746.5 | 1,247.0 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,792.0 | 1,255.5 | 3.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,801.3 | 2,564.2 | 3.82× faster |
| meshgrid | two 32-element vectors | 11,355.8 | 2,963.7 | 3.83× faster |
| amin | 1,024 elements | 1,510.4 | 393.6 | 3.84× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,624.5 | 422.3 | 3.85× faster |
| expand dims | 3 elements | 1,262.2 | 325.9 | 3.87× faster |
| 2D vector addition | indexed row, tuple as left operand | 862.0 | 222.5 | 3.87× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,636.6 | 422.0 | 3.88× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 864.3 | 222.8 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,727.0 | 1,732.0 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 868.8 | 223.1 | 3.89× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 857.5 | 220.1 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 878.4 | 225.4 | 3.90× faster |
| identity | 2 × 2 | 1,393.2 | 356.7 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 861.4 | 220.3 | 3.91× faster |
| Output reuse: tan | 512 × 3, float64 | 11,193.4 | 2,859.0 | 3.92× faster |
| expand dims | 1,024 elements | 1,280.1 | 326.1 | 3.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,831.4 | 975.9 | 3.93× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 872.2 | 222.0 | 3.93× faster |
| Arguments: searchsorted right | 8 elements | 924.6 | 235.3 | 3.93× faster |
| 2D vector addition | indexed row, tuple as right operand | 867.3 | 220.7 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,137.5 | 1,050.5 | 3.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,116.0 | 1,044.5 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 886.7 | 224.9 | 3.94× faster |
| outer | 1,024 elements | 12,249.0 | 3,106.6 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,295.0 | 1,339.5 | 3.95× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 867.6 | 218.6 | 3.97× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,259.0 | 1,068.5 | 3.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,256.0 | 1,065.0 | 4.00× faster |
| 3D vector addition | indexed row, tuple as left operand | 896.3 | 223.9 | 4.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 896.4 | 223.9 | 4.00× faster |
| 3D vector addition | indexed row, tuple as right operand | 893.7 | 221.2 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 891.1 | 220.5 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 895.3 | 221.5 | 4.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,816.5 | 1,438.5 | 4.04× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,284.0 | 317.5 | 4.04× faster |
| full like | 3 elements | 875.2 | 216.3 | 4.05× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 566.5 | 4.06× faster |
| broadcast shapes | 3 elements | 1,099.1 | 268.8 | 4.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,955.0 | 1,455.5 | 4.09× faster |
| identity | 32 × 32 | 1,837.0 | 448.8 | 4.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,335.5 | 1,286.5 | 4.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,168.0 | 1,245.5 | 4.15× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,005.5 | 1,446.0 | 4.15× faster |
| tan | 1,024 elements | 8,204.4 | 1,973.9 | 4.16× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,459.5 | 1,313.0 | 4.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,207.5 | 1,249.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,381.0 | 570.5 | 4.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,349.0 | 1,281.0 | 4.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,168.7 | 279.1 | 4.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,186.5 | 1,476.5 | 4.19× faster |
| broadcast to | 3 elements | 2,031.5 | 484.3 | 4.19× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 816.0 | 194.5 | 4.20× faster |
| ones | 1,024 elements | 1,093.1 | 260.3 | 4.20× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,249.5 | 533.9 | 4.21× faster |
| broadcast shapes | 1,024 elements | 1,138.9 | 269.2 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,087.5 | 1,201.5 | 4.23× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,138.6 | 3,102.5 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,177.5 | 1,222.0 | 4.24× faster |
| clip | 1,024 elements | 2,350.4 | 554.5 | 4.24× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,476.5 | 1,291.5 | 4.24× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,361.0 | 556.5 | 4.24× faster |
| full | 3 elements | 701.8 | 165.1 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,295.0 | 539.5 | 4.25× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,951.5 | 690.7 | 4.27× faster |
| broadcast to | 1,024 elements | 2,069.7 | 484.2 | 4.27× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,201.0 | 280.5 | 4.28× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,199.6 | 280.0 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,312.5 | 537.0 | 4.31× faster |
| amax | 1,024 elements | 1,516.0 | 351.8 | 4.31× faster |
| fabs | 1,024 elements | 1,773.1 | 411.4 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,500.5 | 577.5 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,395.5 | 552.5 | 4.34× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,478.5 | 570.0 | 4.35× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,429.0 | 558.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,238.0 | 1,201.0 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,541.0 | 581.0 | 4.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,413.0 | 551.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,533.0 | 577.5 | 4.39× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,534.5 | 577.0 | 4.39× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,632.5 | 598.5 | 4.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,520.0 | 572.5 | 4.40× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,409.1 | 545.9 | 4.41× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,373.5 | 311.0 | 4.42× faster |
| positive | 1,024 elements | 842.2 | 190.6 | 4.42× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,454.1 | 1,684.5 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,377.5 | 537.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,718.5 | 613.5 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,597.5 | 586.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,301.0 | 519.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,557.5 | 576.5 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,358.0 | 531.5 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,764.5 | 1,072.5 | 4.44× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,051.7 | 5,855.5 | 4.45× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,452.5 | 550.5 | 4.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,050.0 | 1,356.5 | 4.46× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,836.9 | 411.7 | 4.46× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,624.0 | 588.0 | 4.46× faster |
| Array method: any | 1,024 elements | 1,458.6 | 326.6 | 4.47× faster |
| where | 3 elements | 752.7 | 168.5 | 4.47× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,643.0 | 590.0 | 4.48× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,108.5 | 2,701.0 | 4.48× faster |
| linalg.det | 32 × 32 | 9,693.7 | 2,161.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,335.5 | 520.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,342.5 | 521.5 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,587.5 | 576.0 | 4.49× faster |
| unique: return index | 512 elements | 14,547.7 | 3,236.6 | 4.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,840.3 | 630.3 | 4.51× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,500.5 | 1,440.5 | 4.51× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,667.5 | 590.0 | 4.52× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,717.5 | 601.0 | 4.52× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,704.0 | 598.0 | 4.52× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,836.0 | 405.9 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,452.0 | 541.5 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,468.5 | 545.0 | 4.53× faster |
| Output reuse: sum | 512 × 3, float64 | 8,819.0 | 1,945.6 | 4.53× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,596.0 | 572.0 | 4.54× faster |
| Output reuse: std | 512 × 3, float64 | 29,202.8 | 6,432.5 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,056.5 | 1,113.0 | 4.54× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,462.5 | 542.0 | 4.54× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,531.0 | 556.5 | 4.55× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,506.5 | 550.5 | 4.55× faster |
| vecdot | 3 elements | 703.8 | 154.5 | 4.56× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 982.0 | 215.5 | 4.56× faster |
| determinant | 32 × 32 | 9,606.2 | 2,104.1 | 4.57× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 689.2 | 150.9 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,320.0 | 507.5 | 4.57× faster |
| interp | 1,024 elements | 7,380.6 | 1,613.7 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,312.0 | 505.0 | 4.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,679.5 | 584.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,469.5 | 1,193.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,496.5 | 544.5 | 4.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,893.4 | 631.0 | 4.59× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,326.5 | 506.0 | 4.60× faster |
| repeat | 3 elements | 899.4 | 195.4 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,365.5 | 1,165.0 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,771.5 | 1,036.0 | 4.61× faster |
| ones like | 1,024 elements | 1,359.6 | 295.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,092.5 | 1,104.0 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,432.5 | 310.5 | 4.61× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,450.5 | 531.0 | 4.61× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,135.8 | 1,112.2 | 4.62× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,332.5 | 288.5 | 4.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,538.0 | 549.5 | 4.62× faster |
| Array protocol: repr | 1,024 int64 elements | 29,779.0 | 6,438.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,345.5 | 1,155.0 | 4.63× faster |
| Output reuse: var | 512 × 3, float64 | 28,214.6 | 6,087.9 | 4.63× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,100.3 | 6,278.9 | 4.63× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,225.0 | 480.0 | 4.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,796.5 | 602.5 | 4.64× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,652.0 | 2,072.9 | 4.66× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,127.3 | 1,100.1 | 4.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,454.7 | 740.9 | 4.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,654.5 | 569.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,456.0 | 526.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,679.5 | 573.5 | 4.67× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,033.2 | 6,209.3 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,370.0 | 1,147.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,363.0 | 1,145.5 | 4.68× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,305.0 | 492.0 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 947.0 | 202.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,802.5 | 597.5 | 4.69× faster |
| interp.unordered | 1,024 elements | 61,570.1 | 13,126.7 | 4.69× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,517.0 | 536.5 | 4.69× faster |
| 2D vector subtraction | existing row, tuple as left operand | 709.4 | 151.2 | 4.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,853.0 | 1,034.0 | 4.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 710.1 | 150.8 | 4.71× faster |
| matmul | 3 elements | 769.5 | 163.4 | 4.71× faster |
| Arguments: std correction | 512 × 3, float64 | 29,069.4 | 6,163.8 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,638.0 | 558.5 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,495.5 | 528.0 | 4.73× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 917.0 | 194.0 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,485.0 | 525.5 | 4.73× faster |
| 2D vector addition | existing row, tuple as right operand | 703.8 | 148.8 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,358.0 | 498.5 | 4.73× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,099.3 | 5,939.7 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as right operand | 702.2 | 148.3 | 4.73× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 723.7 | 152.8 | 4.74× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,521.0 | 532.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,134.5 | 1,083.5 | 4.74× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 691.4 | 145.9 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,538.0 | 535.5 | 4.74× faster |
| 2D vector addition | existing row, tuple as left operand | 716.7 | 151.2 | 4.74× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,679.0 | 565.0 | 4.74× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,559.0 | 539.5 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 708.2 | 149.3 | 4.74× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,393.5 | 504.5 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,780.5 | 585.5 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,685.5 | 564.5 | 4.76× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,421.5 | 509.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,482.0 | 521.5 | 4.76× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,735.5 | 574.5 | 4.76× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,272.0 | 477.0 | 4.76× faster |
| Arguments: var correction | 512 × 3, float64 | 27,951.3 | 5,852.9 | 4.78× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,877.9 | 392.2 | 4.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,768.5 | 6,008.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,183.0 | 1,082.0 | 4.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,832.0 | 6,017.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,475.5 | 516.0 | 4.80× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 965.4 | 201.1 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,272.5 | 473.0 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,672.5 | 556.0 | 4.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,434.0 | 506.0 | 4.81× faster |
| Array method: mean | 1,024 elements | 2,200.8 | 457.5 | 4.81× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,041.1 | 5,827.4 | 4.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,637.1 | 755.1 | 4.82× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,330.0 | 276.0 | 4.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,662.0 | 965.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,967.0 | 1,028.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,596.5 | 951.5 | 4.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,468.7 | 717.4 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,618.0 | 541.0 | 4.84× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,740.0 | 565.5 | 4.85× faster |
| 3D vector subtraction | existing row, tuple as left operand | 741.0 | 152.4 | 4.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,339.5 | 481.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,568.5 | 528.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,625.0 | 539.5 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,560.5 | 1,348.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,475.5 | 508.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,499.0 | 512.0 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,548.0 | 521.5 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,205.0 | 246.5 | 4.89× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,652.0 | 542.0 | 4.89× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,501.0 | 511.0 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,224.0 | 250.0 | 4.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,450.0 | 499.5 | 4.90× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 934.5 | 190.5 | 4.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 745.7 | 152.0 | 4.91× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,023.0 | 616.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,493.5 | 507.5 | 4.91× faster |
| 3D vector addition | existing row, tuple as left operand | 749.8 | 152.4 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,590.5 | 525.5 | 4.93× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,412.5 | 489.0 | 4.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,548.5 | 516.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,535.5 | 513.5 | 4.94× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,508.5 | 508.0 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as right operand | 738.6 | 149.5 | 4.94× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,510.5 | 508.0 | 4.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,165.0 | 1,045.0 | 4.94× faster |
| 3D vector addition | existing row, tuple as right operand | 741.0 | 149.9 | 4.94× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,413.0 | 487.5 | 4.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 743.6 | 150.2 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 728.4 | 146.8 | 4.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,010.0 | 1,208.5 | 4.97× faster |
| outer | 3 elements | 1,715.4 | 344.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,594.5 | 519.5 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,629.5 | 526.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,401.5 | 480.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,569.0 | 514.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,352.0 | 270.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,525.5 | 503.5 | 5.02× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,712.5 | 540.5 | 5.02× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,638.5 | 524.5 | 5.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,250.5 | 1,043.0 | 5.03× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,816.1 | 559.1 | 5.04× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,720.0 | 539.0 | 5.05× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,594.5 | 513.5 | 5.05× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,052.0 | 207.5 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,591.5 | 510.5 | 5.08× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,692.0 | 530.0 | 5.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,126.0 | 1,206.0 | 5.08× faster |
| array split | 1,024 elements | 5,849.4 | 1,151.3 | 5.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,736.5 | 538.0 | 5.09× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,732.0 | 535.5 | 5.10× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,225.0 | 240.0 | 5.10× faster |
| split | 1,024 elements | 6,382.9 | 1,249.1 | 5.11× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,351.5 | 460.0 | 5.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,747.8 | 536.8 | 5.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,515.0 | 491.0 | 5.12× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,319.4 | 1,819.4 | 5.12× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,325.7 | 258.7 | 5.12× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,645.0 | 515.0 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,207.0 | 235.0 | 5.14× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,933.5 | 4,848.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,662.5 | 517.5 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,588.5 | 503.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,517.0 | 489.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,358.0 | 458.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,555.0 | 495.5 | 5.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,627.7 | 703.5 | 5.16× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,223.5 | 237.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,580.0 | 499.5 | 5.17× faster |
| sinh | 1,024 elements | 13,893.0 | 2,689.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,741.0 | 530.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,721.0 | 525.5 | 5.18× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,243.5 | 240.0 | 5.18× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,275.5 | 4,685.0 | 5.18× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,754.0 | 531.5 | 5.18× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,453.5 | 473.5 | 5.18× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,606.5 | 502.5 | 5.19× faster |
| meshgrid | two 3-element vectors | 10,216.6 | 1,967.0 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,131.0 | 602.5 | 5.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,255.0 | 241.5 | 5.20× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,078.5 | 207.5 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,531.5 | 486.5 | 5.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,590.0 | 497.0 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,574.5 | 494.0 | 5.21× faster |
| linspace | 1,024 elements | 5,207.4 | 995.3 | 5.23× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,082.5 | 779.6 | 5.24× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,611.0 | 498.5 | 5.24× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,695.0 | 512.5 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,834.0 | 917.5 | 5.27× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,558.0 | 484.5 | 5.28× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,879.6 | 1,679.5 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,651.0 | 501.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,621.0 | 495.0 | 5.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,568.5 | 484.5 | 5.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,556.0 | 482.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,645.0 | 875.5 | 5.31× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,494.5 | 470.0 | 5.31× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,273.3 | 993.5 | 5.31× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,540.5 | 478.0 | 5.31× faster |
| argmax | 3 elements | 909.6 | 170.5 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 1,043.7 | 195.6 | 5.34× faster |
| arctan2 | 1,024 elements | 16,702.8 | 3,130.1 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,739.5 | 512.5 | 5.35× faster |
| split | 3 elements | 5,624.1 | 1,049.7 | 5.36× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,227.0 | 229.0 | 5.36× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,302.0 | 242.5 | 5.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,529.0 | 471.0 | 5.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,676.0 | 498.0 | 5.37× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,234.0 | 7,657.0 | 5.39× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,317.0 | 244.5 | 5.39× faster |
| array | 1,024 elements | 30,069.5 | 5,579.9 | 5.39× faster |
| integer operator.matmul | 3 elements, int64 | 764.5 | 141.6 | 5.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,740.5 | 507.5 | 5.40× faster |
| array split | 3 elements | 5,179.6 | 958.6 | 5.40× faster |
| argmin | 3 elements | 901.5 | 166.8 | 5.40× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,272.5 | 235.0 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,733.5 | 503.5 | 5.43× faster |
| searchsorted | 3 elements | 881.7 | 162.3 | 5.43× faster |
| Array method: sum | 3 elements | 568.4 | 104.3 | 5.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,145.5 | 1,120.5 | 5.48× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,601.0 | 473.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,562.5 | 464.5 | 5.52× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,755.0 | 497.7 | 5.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,695.5 | 485.0 | 5.56× faster |
| around | 3 elements | 952.2 | 170.9 | 5.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,660.0 | 475.5 | 5.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,841.0 | 7,293.5 | 5.60× faster |
| Arguments: interp period | 8 elements | 9,447.3 | 1,679.1 | 5.63× faster |
| zeros like: dtype=bool | 512 elements | 1,113.1 | 196.9 | 5.65× faster |
| zeros like: dtype=int | 8 elements | 1,050.4 | 185.1 | 5.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,101.9 | 721.4 | 5.69× faster |
| Output reuse: mean | 512 × 3, float64 | 11,130.6 | 1,956.0 | 5.69× faster |
| argsort | 3 elements, non-monotonic | 1,143.8 | 199.9 | 5.72× faster |
| zeros like: dtype=float | 8 elements | 1,045.5 | 182.7 | 5.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,195.0 | 1,081.0 | 5.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,059.6 | 3,658.4 | 5.76× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,153.1 | 882.0 | 5.84× faster |
| zeros like: dtype=float | 512 elements | 1,268.0 | 214.9 | 5.90× faster |
| Array method: all | 3 elements | 1,017.4 | 172.3 | 5.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,681.5 | 453.0 | 5.92× faster |
| operator.matmul | 3 elements | 779.0 | 131.6 | 5.92× faster |
| interp.periodic | 3 elements | 8,850.0 | 1,494.9 | 5.92× faster |
| zeros like: dtype=int | 512 elements | 1,266.4 | 213.5 | 5.93× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,977.5 | 1,669.0 | 5.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,673.0 | 446.5 | 5.99× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,162.1 | 11,215.6 | 5.99× faster |
| isclose | 1,024 elements | 16,810.0 | 2,803.2 | 6.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,234.7 | 3,036.2 | 6.01× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,452.8 | 3,897.7 | 6.02× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,460.5 | 406.0 | 6.06× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 67,847.8 | 11,159.2 | 6.08× faster |
| inner | 3 elements | 725.3 | 118.0 | 6.15× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,549.0 | 414.5 | 6.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,902.4 | 470.8 | 6.16× faster |
| tile | 1,024 elements | 2,703.3 | 438.3 | 6.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,656.3 | 1,401.5 | 6.18× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 5,887.9 | 952.6 | 6.18× faster |
| ptp | 3 elements | 1,929.1 | 309.2 | 6.24× faster |
| 2D vector cross product | pre-existing rows | 443.8 | 71.1 | 6.24× faster |
| ravel multi index | 1,024 elements | 5,682.8 | 907.8 | 6.26× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,556.5 | 408.0 | 6.27× faster |
| hstack | 3 elements | 1,222.3 | 194.1 | 6.30× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,767.4 | 5,837.6 | 6.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,388.5 | 379.0 | 6.30× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,062.0 | 2,061.9 | 6.33× faster |
| Array method: mean | 3 elements | 1,843.7 | 289.0 | 6.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,035.8 | 632.5 | 6.38× faster |
| in-place left shift | 3 elements | 932.5 | 144.5 | 6.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,764.5 | 581.0 | 6.48× faster |
| Output reuse: amin | 512 × 3, float64 | 18,890.4 | 2,910.7 | 6.49× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,464.8 | 9,470.4 | 6.49× faster |
| in-place bitwise and | 3 elements | 925.0 | 142.5 | 6.49× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,236.7 | 343.4 | 6.51× faster |
| in-place right shift | 3 elements | 931.0 | 142.0 | 6.56× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,635.2 | 248.4 | 6.58× faster |
| ones like | 3 elements | 1,062.8 | 161.4 | 6.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,811.5 | 577.0 | 6.61× faster |
| in-place bitwise or | 3 elements | 927.0 | 140.0 | 6.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,959.8 | 9,431.8 | 6.68× faster |
| std | 1,024 elements | 11,089.2 | 1,654.3 | 6.70× faster |
| in-place bitwise xor | 3 elements | 939.0 | 140.0 | 6.71× faster |
| sum | 1,024 elements | 1,594.7 | 236.8 | 6.73× faster |
| zeros like | 1,024 elements | 1,231.4 | 182.7 | 6.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,748.0 | 556.0 | 6.74× faster |
| round | 3 elements | 883.2 | 130.9 | 6.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,641.8 | 241.1 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 8,424.9 | 1,232.2 | 6.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,642.0 | 1,669.0 | 6.98× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,842.2 | 263.2 | 7.00× faster |
| indices | 2 × 2 | 2,220.1 | 313.6 | 7.08× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,223.8 | 595.6 | 7.09× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,248.6 | 175.2 | 7.13× faster |
| Output reuse: sum | 8 × 3, float64 | 1,883.4 | 262.9 | 7.16× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,267.0 | 594.9 | 7.17× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,912.7 | 2,768.7 | 7.19× faster |
| linspace: dtype=int64 | 8 samples | 5,613.4 | 780.0 | 7.20× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,880.1 | 399.4 | 7.21× faster |
| cumsum | 3 elements | 1,315.4 | 181.6 | 7.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,350.0 | 323.0 | 7.28× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,165.9 | 564.0 | 7.39× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,496.0 | 202.4 | 7.39× faster |
| ones | 3 elements | 789.1 | 106.5 | 7.41× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,476.0 | 332.5 | 7.45× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,016.5 | 3,617.5 | 7.47× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,470.5 | 330.5 | 7.48× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,816.7 | 241.6 | 7.52× faster |
| isneginf | 3 elements | 1,256.2 | 166.2 | 7.56× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,014.5 | 4,220.2 | 7.59× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,607.3 | 211.7 | 7.59× faster |
| prod | 3 elements | 1,285.8 | 168.3 | 7.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,632.5 | 342.0 | 7.70× faster |
| 3D vector dot product | pre-existing rows | 540.2 | 69.6 | 7.76× faster |
| Arguments: unique options | 512 elements | 32,287.2 | 4,148.4 | 7.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,525.4 | 581.4 | 7.78× faster |
| random.uniform | 3 elements | 1,658.1 | 212.8 | 7.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,021.0 | 387.0 | 7.81× faster |
| Output reuse: prod | 8 × 3, float64 | 1,884.3 | 241.0 | 7.82× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,432.0 | 310.5 | 7.83× faster |
| Output reuse: amin | 8 × 3, float64 | 2,111.3 | 269.5 | 7.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,973.5 | 2,548.1 | 7.84× faster |
| clip | 3 elements | 1,732.9 | 220.9 | 7.84× faster |
| dot | 3 elements | 546.8 | 69.5 | 7.87× faster |
| diagflat | 32 elements | 4,172.4 | 528.3 | 7.90× faster |
| Output reuse: amax | 8 × 3, float64 | 2,111.5 | 263.3 | 8.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,545.0 | 1,937.0 | 8.03× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,704.0 | 336.0 | 8.05× faster |
| Output reuse: all | 8 × 3, float64 | 1,932.8 | 240.0 | 8.05× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,390.0 | 296.5 | 8.06× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,436.5 | 302.0 | 8.07× faster |
| nansum | 1,024 elements, finite/NaN | 7,110.6 | 878.8 | 8.09× faster |
| Output reuse: amax | 512 × 3, float64 | 18,907.7 | 2,321.1 | 8.15× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,552.0 | 312.0 | 8.18× faster |
| any | 3 elements | 1,761.9 | 214.1 | 8.23× faster |
| mean | 1,024 elements | 2,539.3 | 308.4 | 8.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,486.5 | 301.0 | 8.26× faster |
| 2D vector dot product | pre-existing rows | 560.3 | 67.8 | 8.26× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,418.0 | 292.0 | 8.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,589.5 | 311.0 | 8.33× faster |
| zeros like | 3 elements | 934.1 | 111.3 | 8.39× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,614.3 | 1,023.3 | 8.42× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,204.2 | 2,377.1 | 8.50× faster |
| diagflat | 3 elements | 3,678.3 | 432.6 | 8.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,559.0 | 300.0 | 8.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,300.5 | 1,791.5 | 8.54× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,489.4 | 173.9 | 8.56× faster |
| Output reuse: any | 8 × 3, float64 | 1,980.4 | 231.0 | 8.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,272.0 | 1,777.5 | 8.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,253.0 | 1,773.0 | 8.60× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,795.2 | 553.7 | 8.66× faster |
| squared length | 3 elements | 580.0 | 66.4 | 8.73× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,525.5 | 286.5 | 8.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,382.5 | 1,743.5 | 8.82× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,461.0 | 278.5 | 8.84× faster |
| determinant | 3 × 3 | 2,326.9 | 263.2 | 8.84× faster |
| unique: return index | 8 elements | 4,878.0 | 551.2 | 8.85× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,809.8 | 542.7 | 8.86× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,283.6 | 2,278.5 | 8.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,973.5 | 2,207.4 | 9.05× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,596.6 | 176.0 | 9.07× faster |
| linalg.det | 3 × 3 | 2,391.4 | 263.6 | 9.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,405.5 | 1,694.5 | 9.09× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,800.8 | 196.4 | 9.17× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,181.6 | 2,197.2 | 9.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,771.0 | 515.3 | 9.26× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,695.0 | 182.9 | 9.27× faster |
| isposinf | 3 elements | 1,600.6 | 170.4 | 9.39× faster |
| 2D vector squared length | pre-existing rows | 605.6 | 64.1 | 9.45× faster |
| 3D vector squared length | pre-existing rows | 600.8 | 63.5 | 9.46× faster |
| linspace: dtype=float64 | 8 samples | 4,801.0 | 505.6 | 9.50× faster |
| cumprod | 3 elements | 1,293.8 | 135.6 | 9.54× faster |
| any | 1,024 elements | 2,050.5 | 214.0 | 9.58× faster |
| linspace: dtype=bool | 8 samples | 5,212.7 | 538.1 | 9.69× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,701.0 | 3,030.5 | 9.80× faster |
| Output reuse: prod | 512 × 3, float64 | 8,667.7 | 869.3 | 9.97× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,073.5 | 904.9 | 10.03× faster |
| linspace: endpoint=False | 8 samples | 3,861.7 | 375.6 | 10.28× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,875.5 | 181.6 | 10.33× faster |
| mean | 3 elements | 2,114.1 | 204.7 | 10.33× faster |
| allclose | 1,024 elements | 18,905.0 | 1,815.2 | 10.41× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,052.6 | 192.0 | 10.69× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,936.6 | 273.8 | 10.73× faster |
| amin | 3 elements | 1,303.8 | 119.5 | 10.91× faster |
| linspace: retstep=True | 8 samples | 4,453.0 | 404.9 | 11.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,975.6 | 267.5 | 11.12× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,931.8 | 346.4 | 11.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,151.0 | 1,065.0 | 11.41× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,919.0 | 343.4 | 11.41× faster |
| amax | 3 elements | 1,301.3 | 113.4 | 11.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,802.0 | 1,026.0 | 11.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,916.6 | 252.4 | 11.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,039.5 | 1,036.0 | 11.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,296.0 | 1,056.5 | 11.64× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,769.0 | 2,291.5 | 11.68× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,863.5 | 2,469.0 | 11.69× faster |
| sum | 3 elements | 1,323.7 | 113.1 | 11.70× faster |
| tile | 3 elements | 2,264.5 | 188.1 | 12.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,967.6 | 1,310.1 | 12.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,057.0 | 1,058.0 | 12.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,206.0 | 1,067.5 | 12.37× faster |
| nansum | 3 elements, finite/NaN | 3,701.4 | 294.5 | 12.57× faster |
| roll | 1,024 elements | 6,092.2 | 483.7 | 12.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,922.5 | 1,024.0 | 12.62× faster |
| random.seed | seed value | 1,377.4 | 106.7 | 12.91× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,550.5 | 4,656.8 | 13.00× faster |
| argwhere | 3 elements | 1,887.1 | 145.0 | 13.01× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,684.2 | 4,648.1 | 13.06× faster |
| linalg.norm | 3 elements | 1,084.6 | 81.7 | 13.28× faster |
| 3D vector length (norm) | pre-existing rows | 1,087.4 | 81.6 | 13.33× faster |
| 2D vector length (norm) | pre-existing rows | 1,080.5 | 81.0 | 13.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,043.0 | 977.0 | 13.35× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,572.9 | 4,610.8 | 13.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,041.5 | 4,699.7 | 13.41× faster |
| unique: axis=0, return counts | 512 × 2 | 197,006.1 | 14,563.7 | 13.53× faster |
| Output reuse: any | 512 × 3, float64 | 7,584.9 | 560.4 | 13.53× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,459.9 | 4,673.3 | 13.58× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,969.5 | 217.4 | 13.66× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,695.4 | 4,651.0 | 13.69× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,994.3 | 4,625.7 | 13.83× faster |
| all | 3 elements | 1,788.5 | 127.5 | 14.03× faster |
| Output reuse: mean | 8 × 3, float64 | 3,786.2 | 267.1 | 14.18× faster |
| distance | 3 elements | 1,580.6 | 111.3 | 14.20× faster |
| unique: axis=0, return index | 512 × 2 | 205,522.3 | 14,449.8 | 14.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,885.0 | 342.0 | 14.28× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 274,148.5 | 18,981.1 | 14.44× faster |
| 3D vector distance | pre-existing rows | 1,600.7 | 110.5 | 14.49× faster |
| unravel index | 1,024 elements | 15,408.6 | 1,054.4 | 14.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,475.5 | 780.5 | 14.70× faster |
| squared distance | 3 elements | 1,046.9 | 70.9 | 14.77× faster |
| 2D vector distance | pre-existing rows | 1,614.7 | 109.3 | 14.77× faster |
| normalize | 3 elements | 1,823.8 | 121.1 | 15.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,596.0 | 305.0 | 15.07× faster |
| 3D vector squared distance | pre-existing rows | 1,065.1 | 70.6 | 15.09× faster |
| random.randint | 3 elements | 4,119.1 | 272.2 | 15.13× faster |
| 2D vector squared distance | pre-existing rows | 1,064.8 | 70.0 | 15.21× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,711.2 | 14,943.2 | 15.31× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,784.5 | 763.0 | 15.44× faster |
| roll | 3 elements | 5,624.3 | 362.0 | 15.54× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,583.5 | 165.5 | 15.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,470.5 | 725.5 | 15.81× faster |
| 3D vector normalization | pre-existing rows | 1,885.5 | 118.4 | 15.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,555.0 | 715.0 | 16.16× faster |
| linspace | 3 elements | 4,052.2 | 249.8 | 16.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,405.1 | 4,583.5 | 16.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 774.5 | 16.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,371.5 | 755.0 | 16.39× faster |
| 2D vector normalization | pre-existing rows | 1,881.8 | 113.8 | 16.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,378.5 | 730.5 | 16.95× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,115.9 | 3,573.0 | 17.10× faster |
| Output reuse: var | 8 × 3, float64 | 9,608.0 | 555.1 | 17.31× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,302.8 | 189.3 | 17.45× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,308.0 | 3,510.3 | 17.47× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,705.7 | 837.3 | 17.56× faster |
| Output reuse: std | 8 × 3, float64 | 10,249.1 | 578.6 | 17.71× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,852.5 | 3,464.9 | 17.85× faster |
| nanmin | 3 elements, finite/NaN | 2,526.3 | 140.8 | 17.94× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,023.5 | 3,440.7 | 18.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,381.5 | 686.5 | 18.04× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,725.6 | 261.8 | 18.05× faster |
| unique: return counts | 8 elements | 9,088.8 | 488.4 | 18.61× faster |
| nanmax | 3 elements, finite/NaN | 2,539.0 | 134.3 | 18.91× faster |
| Arguments: unique equal nan | 8 elements | 8,758.6 | 453.1 | 19.33× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,708.6 | 2,873.3 | 20.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,302.5 | 529.5 | 21.35× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,108.8 | 473.4 | 21.35× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,936.0 | 504.5 | 21.68× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,592.1 | 484.9 | 21.84× faster |
| Arguments: var correction | 8 × 3, float64 | 9,765.6 | 438.4 | 22.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,803.0 | 482.5 | 22.39× faster |
| Array protocol: contains | 3 int64 elements | 1,494.1 | 66.6 | 22.43× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,476.7 | 809.2 | 22.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,306.0 | 494.5 | 22.86× faster |
| Arguments: std correction | 8 × 3, float64 | 10,303.9 | 449.3 | 22.93× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,387.5 | 445.5 | 23.32× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,925.4 | 415.9 | 23.86× faster |
| Arguments: unique options | 8 elements | 18,345.9 | 746.4 | 24.58× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,742.5 | 512.5 | 24.86× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,564.0 | 498.5 | 25.20× faster |
| isclose | 3 elements | 13,331.8 | 501.8 | 26.57× faster |
| unique | 3 elements | 7,685.0 | 277.2 | 27.72× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,871.2 | 2,005.9 | 28.85× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,033.0 | 485.0 | 28.93× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,862.2 | 1,983.8 | 29.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,367.0 | 485.5 | 29.59× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,263.9 | 1,925.7 | 30.78× faster |
| std | 3 elements | 9,513.9 | 292.2 | 32.56× faster |
| allclose | 3 elements | 15,174.3 | 354.3 | 42.83× faster |
| unique: axis=0, return index | 8 × 2 | 33,346.1 | 669.4 | 49.81× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,815.5 | 850.6 | 50.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,888.8 | 871.9 | 59.51× faster |
| unique: axis=0, return counts | 8 × 2 | 39,756.7 | 664.8 | 59.80× faster |
| 3D vector cross product | pre-existing rows | 14,843.6 | 123.2 | 120.48× faster |
| cross | 3 elements | 15,002.7 | 123.2 | 121.78× faster |
| Array protocol: repr | 3 int64 elements | 19,556.2 | 100.8 | 194.01× faster |
| coplanar | 4 points | 20,124.0 | 67.4 | 298.58× faster |
| coplanar | 1,024 points | 1,096,962.8 | 2,331.9 | 470.42× faster |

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

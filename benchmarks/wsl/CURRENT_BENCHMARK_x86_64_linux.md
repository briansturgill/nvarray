# nvarray full benchmark (x86_64, linux)

**2026-12-15 17:09 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1940/1997**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.98× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,155.2 | 19,905.2 | 1.51× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 15,615.2 | 22,505.3 | 1.44× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,670.1 | 16,680.2 | 1.43× slower |
| right shift **NumPy wins** | 1,024 elements | 805.9 | 1,131.5 | 1.40× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 3,150.0 | 1.31× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,201.0 | 19,301.0 | 1.27× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,800.0 | 20,850.5 | 1.24× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 716.7 | 885.3 | 1.24× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,600.0 | 19,100.5 | 1.22× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 711.2 | 869.3 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,250.5 | 18,500.0 | 1.21× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,600.5 | 18,700.0 | 1.20× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 732.5 | 871.9 | 1.19× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 739.4 | 879.0 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,850.0 | 21,200.0 | 1.19× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,298.1 | 7,458.6 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,500.0 | 20,400.0 | 1.17× slower |
| vecdot **NumPy wins** | 1,024 elements | 833.0 | 968.5 | 1.16× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 776.2 | 901.7 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,100.0 | 18,600.0 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,150.5 | 18,650.5 | 1.15× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 22,700.0 | 26,101.0 | 1.15× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 769.5 | 879.7 | 1.14× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 22,500.0 | 25,700.0 | 1.14× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 785.7 | 889.7 | 1.13× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 782.5 | 885.9 | 1.13× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 149,619.5 | 169,153.7 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 23,400.0 | 26,400.0 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,200.0 | 18,200.0 | 1.12× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 570.0 | 640.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,600.0 | 18,601.0 | 1.12× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 565.0 | 630.0 | 1.12× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 905.2 | 1,003.3 | 1.11× slower |
| Array method: tolist **NumPy wins** | 1,024 elements | 26,255.4 | 29,100.4 | 1.11× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 560.0 | 620.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,100.0 | 19,900.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 24,000.0 | 26,300.0 | 1.10× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 590.0 | 645.0 | 1.09× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 590.0 | 640.1 | 1.08× slower |
| Output reuse: arcsin **NumPy wins** | 8 × 3, float64 | 610.0 | 660.0 | 1.08× slower |
| Output reuse: log1p **NumPy wins** | 8 × 3, float64 | 610.0 | 650.0 | 1.07× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,230.2 | 18,355.2 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 123.0 | 129.5 | 1.05× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 2,000.0 | 1.05× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,600.1 | 1,680.0 | 1.05× slower |
| Output reuse: degrees **NumPy wins** | 8 × 3, float64 | 480.0 | 500.0 | 1.04× slower |
| bincount **NumPy wins** | 1,024 elements | 1,329.0 | 1,382.0 | 1.04× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 22,010.3 | 22,760.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 123.0 | 127.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 123.5 | 127.5 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 23,300.0 | 24,000.0 | 1.03× slower |
| isfinite **NumPy wins** | 1,024 elements | 740.0 | 761.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 124.0 | 127.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 78.2 | 79.8 | 1.02× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,480.0 | 2,520.0 | 1.02× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 307.7 | 308.1 | 1.00× slower |
| Output reuse: minimum | 512 × 3, float64 | 1,470.0 | 1,470.0 | same speed |
| divide | 1,024 elements | 1,002.0 | 999.8 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 80.4 | 80.2 | 1.00× faster |
| integer equal | 1,024 elements, int64 | 651.8 | 647.9 | 1.01× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,526.3 | 2,497.3 | 1.01× faster |
| integer not equal | 1,024 elements, int64 | 689.5 | 679.8 | 1.01× faster |
| Output reuse: log10 | 8 × 3, float64 | 650.0 | 640.0 | 1.02× faster |
| Array method: tolist | 3 elements | 217.6 | 212.4 | 1.02× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 4,000.0 | 1.03× faster |
| Output reuse: isinf | 512 × 3, float64 | 790.0 | 770.0 | 1.03× faster |
| left shift | 1,024 elements | 781.8 | 759.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 21,870.3 | 21,000.3 | 1.04× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 113,585.0 | 105,507.4 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 124,901.2 | 115,863.5 | 1.08× faster |
| pow | 1,024 elements | 14,415.2 | 13,310.2 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 195.0 | 180.0 | 1.08× faster |
| power | 1,024 elements | 14,381.2 | 13,267.2 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 175.0 | 1.09× faster |
| Output reuse: sinh | 8 × 3, float64 | 720.0 | 660.0 | 1.09× faster |
| operator.left shift | 1,024 elements | 872.1 | 794.0 | 1.10× faster |
| divmod | 1,024 elements | 9,554.3 | 8,652.3 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 319.5 | 289.0 | 1.11× faster |
| integer operator.equal | 1,024 elements, int64 | 727.8 | 657.6 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 200.0 | 180.0 | 1.11× faster |
| random.uniform | 1,024 elements | 8,280.6 | 7,440.1 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 90,790.7 | 81,074.1 | 1.12× faster |
| Output reuse: less | 512 × 3, float64 | 930.0 | 830.0 | 1.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 3,200.5 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: signbit | 512 × 3, float64 | 710.0 | 630.0 | 1.13× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,545.0 | 1,370.0 | 1.13× faster |
| logical not | 1,024 elements | 1,172.0 | 1,037.6 | 1.13× faster |
| Output reuse: floor divide | 8 × 3, float64 | 860.0 | 760.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 447.4 | 395.1 | 1.13× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,203.3 | 17,829.2 | 1.13× faster |
| Array method: transpose | 1,024 elements | 295.0 | 259.0 | 1.14× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 880.0 | 770.0 | 1.14× faster |
| Output reuse: square | 8 × 3, float64 | 470.0 | 410.0 | 1.15× faster |
| integer operator.not equal | 1,024 elements, int64 | 761.4 | 662.7 | 1.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,500.0 | 12,600.0 | 1.15× faster |
| Array method: transpose | 3 elements | 289.0 | 251.0 | 1.15× faster |
| Array method: tobytes | 3 elements | 172.5 | 149.8 | 1.15× faster |
| Arguments: bincount weights | 512 elements | 1,120.1 | 970.0 | 1.15× faster |
| Output reuse: less equal | 512 × 3, float64 | 960.0 | 830.0 | 1.16× faster |
| Output reuse: greater equal | 512 × 3, float64 | 960.0 | 830.0 | 1.16× faster |
| true divide | 1,024 elements | 1,106.6 | 954.1 | 1.16× faster |
| Output reuse: greater | 512 × 3, float64 | 970.1 | 835.1 | 1.16× faster |
| Output reuse: equal | 512 × 3, float64 | 965.1 | 830.1 | 1.16× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 490.0 | 1.16× faster |
| trunc | 3 elements | 447.5 | 383.0 | 1.17× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.0 | 830.0 | 1.17× faster |
| power | 3 elements | 459.4 | 391.2 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 259.5 | 219.0 | 1.18× faster |
| pow | 3 elements | 464.1 | 391.0 | 1.19× faster |
| Output reuse: cos | 8 × 3, float64 | 570.0 | 480.0 | 1.19× faster |
| zeros | 3 elements | 209.4 | 175.5 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 15,050.5 | 12,600.0 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| Output reuse: trunc | 8 × 3, float64 | 480.0 | 400.0 | 1.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,805.0 | 4,000.1 | 1.20× faster |
| square | 3 elements | 428.5 | 355.0 | 1.21× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,905.8 | 17,297.7 | 1.21× faster |
| Output reuse: isnan | 512 × 3, float64 | 750.1 | 620.0 | 1.21× faster |
| fmin | 1,024 elements | 921.5 | 760.5 | 1.21× faster |
| remainder | 1,024 elements | 7,633.1 | 6,298.5 | 1.21× faster |
| mod | 1,024 elements | 7,640.9 | 6,295.5 | 1.21× faster |
| fmax | 1,024 elements | 916.5 | 752.0 | 1.22× faster |
| mod | 3 elements | 439.3 | 359.6 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| remainder | 3 elements | 439.0 | 355.2 | 1.24× faster |
| maximum | 1,024 elements | 741.5 | 598.2 | 1.24× faster |
| floor divide | 1,024 elements | 8,761.5 | 7,065.1 | 1.24× faster |
| Output reuse: arccos | 8 × 3, float64 | 610.0 | 490.0 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: trunc | 512 × 3, float64 | 950.0 | 760.0 | 1.25× faster |
| Output reuse: sin | 8 × 3, float64 | 600.1 | 480.0 | 1.25× faster |
| integer minimum | 1,024 elements, int64 | 863.1 | 681.7 | 1.27× faster |
| interp | 1,024 elements | 6,884.6 | 5,416.6 | 1.27× faster |
| not equal | 1,024 elements | 603.8 | 474.8 | 1.27× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,045.1 | 4,740.1 | 1.28× faster |
| Output reuse: remainder | 8 × 3, float64 | 880.0 | 690.0 | 1.28× faster |
| integer maximum | 1,024 elements, int64 | 931.7 | 727.8 | 1.28× faster |
| round.decimals | 1,024 elements | 4,823.6 | 3,757.6 | 1.28× faster |
| isinf | 1,024 elements | 752.5 | 585.5 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: tan | 8 × 3, float64 | 630.0 | 490.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 220.0 | 170.0 | 1.29× faster |
| equal | 1,024 elements | 624.3 | 481.9 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,400.0 | 1,070.0 | 1.31× faster |
| Output reuse: sign | 512 × 3, float64 | 1,690.0 | 1,290.0 | 1.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,200.0 | 3,200.0 | 1.31× faster |
| fmin.different | 1,024 elements | 863.0 | 657.5 | 1.31× faster |
| Array method: reshape | 1,024 elements | 281.0 | 213.6 | 1.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,040.0 | 790.0 | 1.32× faster |
| Output reuse: power | 8 × 3, float64 | 1,040.0 | 790.0 | 1.32× faster |
| trunc | 1,024 elements | 714.0 | 541.0 | 1.32× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,935.9 | 2,216.9 | 1.32× faster |
| Output reuse: logical not | 8 × 3, float64 | 480.0 | 360.0 | 1.33× faster |
| isnan | 1,024 elements | 690.5 | 515.5 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,800.0 | 1,340.0 | 1.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,535.0 | 1,130.0 | 1.36× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,860.0 | 2,825.1 | 1.37× faster |
| logical xor | 1,024 elements | 1,597.9 | 1,167.9 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 27,750.5 | 20,250.5 | 1.37× faster |
| less | 1,024 elements | 694.6 | 506.6 | 1.37× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,490.2 | 9,105.1 | 1.37× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,615.1 | 9,180.2 | 1.37× faster |
| Output reuse: vecdot | 512 × 3, float64 | 5,250.1 | 3,820.1 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,555.1 | 1,130.0 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,530.0 | 1,110.1 | 1.38× faster |
| flip | 1,024 elements | 535.5 | 388.0 | 1.38× faster |
| Output reuse: square | 512 × 3, float64 | 900.0 | 650.0 | 1.38× faster |
| Array method: reshape | 3 elements | 277.8 | 200.4 | 1.39× faster |
| zeros | 1,024 elements | 334.4 | 241.2 | 1.39× faster |
| less equal | 1,024 elements | 762.9 | 547.2 | 1.39× faster |
| floor divide | 3 elements | 453.8 | 324.3 | 1.40× faster |
| squeeze | 1 × 3 | 353.0 | 251.0 | 1.41× faster |
| greater equal | 1,024 elements | 657.0 | 467.1 | 1.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 2,700.0 | 1.41× faster |
| nvarray | 3 elements | 204.9 | 145.3 | 1.41× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 630.0 | 445.0 | 1.42× faster |
| fromiter | 1,024 elements | 21,777.3 | 15,380.2 | 1.42× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,070.0 | 750.1 | 1.43× faster |
| sqrt | 1,024 elements | 1,138.6 | 795.7 | 1.43× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,235.1 | 8,520.1 | 1.44× faster |
| Array method: ravel | 3 elements | 203.2 | 141.5 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 10,850.2 | 7,550.1 | 1.44× faster |
| Array method: ravel | 1,024 elements | 202.4 | 140.8 | 1.44× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,360.1 | 1,640.1 | 1.44× faster |
| Output reuse: radians | 8 × 3, float64 | 490.0 | 340.0 | 1.44× faster |
| flip | 3 elements | 532.0 | 368.5 | 1.44× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| greater | 1,024 elements | 671.7 | 462.6 | 1.45× faster |
| empty | 3 elements | 207.5 | 142.5 | 1.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,300.5 | 5,000.0 | 1.46× faster |
| float64 | scalar 1,024 | 195.0 | 132.5 | 1.47× faster |
| float64 | scalar 3 | 195.5 | 132.5 | 1.48× faster |
| copysign | 3 elements | 416.5 | 282.0 | 1.48× faster |
| subtract | 1,024 elements | 934.8 | 631.2 | 1.48× faster |
| signbit | 1,024 elements | 672.0 | 450.0 | 1.49× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,675.0 | 1,120.0 | 1.50× faster |
| take | 1,024 elements | 2,259.0 | 1,508.5 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| integer operator.multiply | 1,024 elements, int64 | 955.9 | 633.9 | 1.51× faster |
| square | 1,024 elements | 777.0 | 510.5 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.5 | 6,500.0 | 1.52× faster |
| multiply | 1,024 elements | 833.8 | 546.9 | 1.52× faster |
| Output reuse: ceil | 512 × 3, float64 | 900.0 | 590.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,200.0 | 4,700.0 | 1.53× faster |
| ceil | 1,024 elements | 679.2 | 442.3 | 1.54× faster |
| logical and | 1,024 elements | 2,151.9 | 1,399.2 | 1.54× faster |
| Array method: astype | 1,024 elements | 870.1 | 565.3 | 1.54× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,680.0 | 1,090.0 | 1.54× faster |
| Output reuse: rint | 512 × 3, float64 | 910.0 | 590.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Array method: prod | 1,024 elements | 1,884.0 | 1,217.0 | 1.55× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,460.0 | 940.0 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,700.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 2,700.0 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,350.5 | 14,200.0 | 1.57× faster |
| integer multiply | 1,024 elements, int64 | 830.4 | 527.4 | 1.57× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,150.0 | 730.0 | 1.58× faster |
| iterable | 1,024 elements | 182.0 | 115.5 | 1.58× faster |
| random.seed | seed value | 1,708.5 | 1,080.0 | 1.58× faster |
| hypot | 1,024 elements | 9,831.2 | 6,214.5 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 444.9 | 280.3 | 1.59× faster |
| sqrt out | 512 elements | 860.0 | 540.0 | 1.59× faster |
| Array method: copy | 3 elements | 295.7 | 185.3 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,750.0 | 3,600.0 | 1.60× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 60,940.8 | 38,105.5 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,850.1 | 1,780.0 | 1.60× faster |
| fmax | 3 elements | 460.0 | 287.0 | 1.60× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,010.0 | 630.0 | 1.60× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 430.0 | 1.60× faster |
| Arguments: empty like shape | 512 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| column stack | 1,024 elements | 3,521.1 | 2,191.5 | 1.61× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,765.1 | 2,965.0 | 1.61× faster |
| Output reuse: isfinite | 512 × 3, float64 | 820.0 | 510.0 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,550.0 | 960.0 | 1.61× faster |
| Output reuse: floor | 512 × 3, float64 | 925.0 | 570.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,550.5 | 6,500.0 | 1.62× faster |
| empty | 1,024 elements | 264.0 | 162.3 | 1.63× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,140.0 | 700.0 | 1.63× faster |
| minimum | 1,024 elements | 773.2 | 474.5 | 1.63× faster |
| add | 1,024 elements | 864.0 | 530.1 | 1.63× faster |
| Arguments: take clip | 512 × 3, float64 | 3,020.0 | 1,850.1 | 1.63× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| multiply | 3 elements | 422.8 | 258.5 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| add | 3 elements | 436.7 | 264.2 | 1.65× faster |
| atleast 1d | 1,024 elements | 417.5 | 252.5 | 1.65× faster |
| Output reuse: add | 512 × 3, float64 | 1,160.0 | 700.0 | 1.66× faster |
| unique | 1,024 elements | 13,497.2 | 8,144.7 | 1.66× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 410.1 | 1.66× faster |
| Output reuse: invert | 512 × 3, int64 | 930.0 | 560.0 | 1.66× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 980.0 | 590.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,800.5 | 5,900.0 | 1.66× faster |
| exp | 3 elements | 434.5 | 261.5 | 1.66× faster |
| floor | 1,024 elements | 704.7 | 424.0 | 1.66× faster |
| Arguments: transpose axes | 8 × 3, float64 | 690.0 | 415.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: add | 8 × 3, float64 | 700.0 | 420.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.5 | 900.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 710.0 | 425.0 | 1.67× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,145.1 | 685.0 | 1.67× faster |
| Array method: flatten | 3 elements | 343.2 | 205.3 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,200.0 | 6,100.0 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 920.1 | 550.0 | 1.67× faster |
| true divide | 3 elements | 451.8 | 269.7 | 1.68× faster |
| array | 3 elements | 384.7 | 229.5 | 1.68× faster |
| Output reuse: sign | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 1,100.0 | 1.68× faster |
| iterable | 3 elements | 194.5 | 115.5 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,550.0 | 2,700.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 27,250.5 | 16,150.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,400.0 | 2,600.0 | 1.69× faster |
| Arguments: bincount weights | 8 elements | 610.0 | 360.0 | 1.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,410.0 | 830.0 | 1.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,410.0 | 830.0 | 1.70× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| integer subtract | 1,024 elements, int64 | 742.5 | 436.5 | 1.70× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,430.1 | 840.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,700.0 | 1.70× faster |
| where(condition): 1d | 8 elements | 460.0 | 270.0 | 1.70× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,265.8 | 37,695.5 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 890.0 | 520.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 900.0 | 1.72× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 900.0 | 1.72× faster |
| Array protocol: unpickle | 1,024 int64 elements | 6,185.1 | 3,591.0 | 1.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,100.0 | 1.73× faster |
| frombuffer | 1,024 elements | 351.5 | 203.5 | 1.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,600.0 | 1.73× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 750.0 | 1.73× faster |
| subtract | 3 elements | 444.5 | 255.5 | 1.74× faster |
| Output reuse: isinf | 8 × 3, float64 | 470.1 | 270.0 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 810.2 | 464.9 | 1.74× faster |
| divide | 3 elements | 428.0 | 245.4 | 1.74× faster |
| sign | 1,024 elements | 1,435.3 | 821.3 | 1.75× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,465.0 | 1,410.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,900.0 | 2,800.0 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 455.0 | 260.0 | 1.75× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 570.0 | 325.0 | 1.75× faster |
| concatenate | 1,024 elements | 1,487.5 | 848.0 | 1.75× faster |
| Array method: max | 1,024 elements | 896.3 | 510.0 | 1.76× faster |
| Output reuse: abs | 512 × 3, float64 | 880.0 | 500.1 | 1.76× faster |
| atleast 2d | 3 elements | 715.5 | 406.5 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,950.0 | 1.76× faster |
| Output reuse: stack | 512 × 3, float64 | 8,655.1 | 4,910.1 | 1.76× faster |
| var | 3 elements | 11,293.6 | 6,404.6 | 1.76× faster |
| fabs | 3 elements | 444.5 | 252.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,200.0 | 3,500.5 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,200.0 | 3,500.5 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| around.decimals | 1,024 elements | 4,682.6 | 2,639.0 | 1.77× faster |
| frombuffer.writable | 1,024 elements | 303.5 | 171.0 | 1.77× faster |
| Array method: min | 1,024 elements | 917.5 | 516.9 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 450.0 | 1.78× faster |
| Output reuse: isfinite | 8 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| rad2deg | 3 elements | 410.3 | 229.8 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 8,000.0 | 1.79× faster |
| Output reuse: round | 512 × 3, float64 | 2,255.0 | 1,260.1 | 1.79× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,805.9 | 38,410.5 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,500.5 | 2,500.0 | 1.80× faster |
| rint | 1,024 elements | 746.5 | 414.5 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,150.0 | 2,300.0 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,500.0 | 3,600.0 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Output reuse: isnan | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,320.0 | 730.0 | 1.81× faster |
| Output reuse: log2 | 512 × 3, float64 | 8,060.1 | 4,445.1 | 1.81× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,180.2 | 6,710.1 | 1.82× faster |
| linalg.norm | 1,024 elements | 1,637.8 | 901.7 | 1.82× faster |
| empty like | 3 elements | 384.5 | 211.5 | 1.82× faster |
| bincount | 3 elements | 417.0 | 229.0 | 1.82× faster |
| nvarray | 1,024 elements | 353.5 | 194.1 | 1.82× faster |
| expm1 | 1,024 elements | 5,077.6 | 2,778.5 | 1.83× faster |
| radians | 3 elements | 415.5 | 227.3 | 1.83× faster |
| fmin | 3 elements | 533.5 | 291.5 | 1.83× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,393.5 | 761.1 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,400.0 | 2,400.5 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 300.0 | 1.83× faster |
| integer add | 1,024 elements, int64 | 754.2 | 410.7 | 1.84× faster |
| deg2rad | 3 elements | 428.8 | 233.3 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| log1p | 3 elements | 438.0 | 237.5 | 1.84× faster |
| degrees | 3 elements | 513.0 | 277.9 | 1.85× faster |
| Output reuse: positive | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| Output reuse: floor | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,000.0 | 1.85× faster |
| bitwise and | 1,024 elements | 738.9 | 399.1 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 5,000.0 | 2,700.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 630.0 | 340.0 | 1.85× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| log2 | 1,024 elements | 5,744.6 | 3,090.5 | 1.86× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 790.0 | 425.0 | 1.86× faster |
| arctan | 3 elements | 383.0 | 206.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,700.5 | 12,200.5 | 1.86× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 783.0 | 420.8 | 1.86× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,061.0 | 37,650.5 | 1.86× faster |
| expm1 | 3 elements | 428.0 | 230.0 | 1.86× faster |
| bitwise or | 1,024 elements | 738.1 | 396.5 | 1.86× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 33,195.4 | 17,830.2 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,300.0 | 10,901.0 | 1.86× faster |
| bitwise xor | 1,024 elements | 730.7 | 391.9 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 750.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 28,050.0 | 15,000.0 | 1.87× faster |
| integer power | 1,024 elements, int64 | 2,120.6 | 1,132.7 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,500.0 | 5,600.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 24,600.0 | 13,100.0 | 1.88× faster |
| log | 3 elements | 431.5 | 229.5 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 850.0 | 1.88× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 791.4 | 420.2 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,900.0 | 2,600.0 | 1.88× faster |
| sin out | 8 elements | 490.0 | 260.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 490.0 | 260.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| integer operator.absolute | 1,024 elements, int64 | 781.2 | 412.5 | 1.89× faster |
| integer operator.power | 1,024 elements, int64 | 2,076.3 | 1,095.8 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 27,300.5 | 14,400.0 | 1.90× faster |
| arange | 1,024 elements | 752.0 | 396.5 | 1.90× faster |
| where(condition): 2d | 512 × 2 | 5,330.1 | 2,810.1 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| frombuffer.writable | 3 elements | 328.0 | 172.5 | 1.90× faster |
| arcsinh | 3 elements | 452.0 | 237.5 | 1.90× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 800.0 | 420.0 | 1.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,470.0 | 770.0 | 1.91× faster |
| integer pow | 1,024 elements, int64 | 2,043.8 | 1,069.1 | 1.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,300.0 | 1.91× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,435.0 | 750.0 | 1.91× faster |
| logical xor | 3 elements | 419.6 | 218.7 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 5,100.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 27,100.0 | 14,101.0 | 1.92× faster |
| arcsin | 3 elements | 423.0 | 220.0 | 1.92× faster |
| Output reuse: fabs | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| 3D vector subtraction | pre-existing rows | 452.4 | 235.1 | 1.92× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.1 | 410.0 | 1.93× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,180.0 | 1,650.0 | 1.93× faster |
| var | 1,024 elements | 13,607.7 | 7,057.6 | 1.93× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 27,250.5 | 14,101.0 | 1.93× faster |
| matmul | 1,024 elements | 907.5 | 469.5 | 1.93× faster |
| 2D vector subtraction | pre-existing rows | 445.8 | 230.6 | 1.93× faster |
| fromiter | 3 elements | 785.0 | 406.0 | 1.93× faster |
| log10 | 3 elements | 471.0 | 243.5 | 1.93× faster |
| integer negative | 1,024 elements, int64 | 626.7 | 323.9 | 1.93× faster |
| Output reuse: log | 512 × 3, float64 | 7,690.1 | 3,970.1 | 1.94× faster |
| sinh | 3 elements | 465.5 | 240.0 | 1.94× faster |
| interp.periodic | 1,024 elements | 38,060.0 | 19,621.3 | 1.94× faster |
| normalize | 1,024 elements | 3,307.6 | 1,704.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,900.5 | 5,100.0 | 1.94× faster |
| signbit | 3 elements | 440.0 | 226.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.5 | 1,900.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,350.5 | 10,950.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 2,000.0 | 1.95× faster |
| integer absolute | 1,024 elements, int64 | 745.5 | 382.2 | 1.95× faster |
| Array protocol: unpickle | 3 int64 elements | 5,599.8 | 2,870.1 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,350.0 | 5,300.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,300.0 | 1.96× faster |
| Output reuse: abs | 8 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| integer abs | 1,024 elements, int64 | 746.4 | 380.6 | 1.96× faster |
| ndim | 3 elements | 277.5 | 141.5 | 1.96× faster |
| log | 1,024 elements | 5,501.6 | 2,788.0 | 1.97× faster |
| where(condition): 2d | 8 × 2 | 750.0 | 380.0 | 1.97× faster |
| log1p | 1,024 elements | 7,206.6 | 3,649.0 | 1.97× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,550.1 | 3,315.0 | 1.98× faster |
| ndim | 1,024 elements | 277.0 | 140.0 | 1.98× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,350.5 | 2,700.0 | 1.98× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,205.1 | 6,155.0 | 1.98× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 14,800.0 | 7,450.5 | 1.99× faster |
| isfinite | 3 elements | 456.5 | 229.5 | 1.99× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,083.0 | 4,062.9 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 24,400.0 | 12,250.5 | 1.99× faster |
| Array method: astype | 3 elements | 389.4 | 195.5 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 29,600.0 | 14,800.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,380.0 | 690.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| arctan2 | 3 elements | 464.1 | 232.0 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 607.5 | 303.5 | 2.00× faster |
| isnan | 3 elements | 457.0 | 228.0 | 2.00× faster |
| diagonal | 1 × 3 | 870.0 | 433.5 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 25,900.5 | 12,901.0 | 2.01× faster |
| ceil | 3 elements | 423.3 | 210.5 | 2.01× faster |
| isscalar | 3 elements | 843.5 | 419.0 | 2.01× faster |
| log2 | 3 elements | 462.5 | 229.0 | 2.02× faster |
| integer not equal | 3 elements, int64 | 424.1 | 209.5 | 2.02× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,560.1 | 770.0 | 2.03× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 31,895.4 | 15,740.3 | 2.03× faster |
| rint | 3 elements | 485.5 | 239.5 | 2.03× faster |
| bitwise not | 1,024 elements | 634.2 | 312.4 | 2.03× faster |
| isscalar | 1,024 elements | 867.0 | 427.0 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 348.5 | 171.0 | 2.04× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,570.0 | 1,260.0 | 2.04× faster |
| not equal | 3 elements | 433.4 | 212.4 | 2.04× faster |
| where(condition): 1d | 512 elements | 1,500.0 | 735.0 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,450.0 | 710.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 23,700.5 | 11,601.0 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 6,800.0 | 2.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 32,190.5 | 15,745.2 | 2.04× faster |
| sqrt out | 8 elements | 450.1 | 220.0 | 2.05× faster |
| bitwise invert | 1,024 elements | 629.3 | 307.4 | 2.05× faster |
| integer operator.negative | 1,024 elements, int64 | 709.4 | 346.4 | 2.05× faster |
| logical or | 1,024 elements | 1,845.4 | 900.7 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 2,000.0 | 2.05× faster |
| dot | 1,024 elements | 731.1 | 356.5 | 2.05× faster |
| concatenate | 3 elements | 1,228.5 | 598.5 | 2.05× faster |
| logical or | 3 elements | 493.6 | 239.9 | 2.06× faster |
| Arguments: take clip | 8 × 3, float64 | 1,410.0 | 685.0 | 2.06× faster |
| abs | 1,024 elements | 666.8 | 323.4 | 2.06× faster |
| repeat | 1,024 elements | 2,831.0 | 1,373.0 | 2.06× faster |
| operator.xor | 1,024 elements | 862.7 | 417.9 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 2,300.0 | 2.07× faster |
| fmin.different | 3 elements | 421.5 | 204.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 22,850.5 | 11,050.5 | 2.07× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,700.5 | 9,500.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,700.0 | 2.07× faster |
| 3D vector component-wise multiplication | pre-existing rows | 490.9 | 236.6 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,950.5 | 7,201.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,400.0 | 2,600.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,600.0 | 2.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 33,090.4 | 15,920.2 | 2.08× faster |
| Output reuse: right shift | 8 × 3, int64 | 780.0 | 375.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,200.0 | 4,900.0 | 2.08× faster |
| Output reuse: take | 8 × 3, float64 | 2,000.0 | 960.0 | 2.08× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,100.0 | 8,200.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 2,300.0 | 2.09× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,460.1 | 5,010.1 | 2.09× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,700.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,650.0 | 2,700.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,301.0 | 5,400.0 | 2.09× faster |
| integer divide | 1,024 elements, int64 | 2,632.3 | 1,257.7 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,900.0 | 5,200.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,920.0 | 1,390.0 | 2.10× faster |
| integer operator.true divide | 1,024 elements, int64 | 3,149.1 | 1,498.6 | 2.10× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 47,100.0 | 22,401.0 | 2.10× faster |
| diagonal | 32 × 32 | 894.0 | 424.5 | 2.11× faster |
| 3D vector addition | pre-existing rows | 486.9 | 231.0 | 2.11× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,770.1 | 2,260.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 23,250.5 | 11,000.0 | 2.11× faster |
| empty like | 1,024 elements | 432.5 | 204.5 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,501.0 | 7,800.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.5 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,350.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| integer true divide | 1,024 elements, int64 | 2,682.3 | 1,259.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,250.5 | 2.13× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 47,801.0 | 22,400.5 | 2.13× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,850.0 | 9,300.0 | 2.13× faster |
| invert | 1,024 elements | 646.1 | 302.5 | 2.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 855.0 | 400.0 | 2.14× faster |
| isinf | 3 elements | 486.5 | 227.5 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,500.0 | 2,100.5 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| 2D vector component-wise multiplication | pre-existing rows | 493.6 | 229.8 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,700.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| sin | 3 elements | 424.6 | 197.3 | 2.15× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,920.1 | 2,750.1 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.5 | 650.0 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 30,400.0 | 14,100.5 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 2,050.0 | 950.0 | 2.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,150.0 | 4,700.0 | 2.16× faster |
| size | 3 elements | 336.0 | 155.5 | 2.16× faster |
| logical and | 3 elements | 519.8 | 240.4 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,950.0 | 2,750.5 | 2.16× faster |
| operator.divmod | 3 elements | 1,037.4 | 479.5 | 2.16× faster |
| integer greater | 3 elements, int64 | 420.3 | 194.2 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,950.5 | 900.0 | 2.17× faster |
| 2D vector addition | pre-existing rows | 491.4 | 226.7 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 443.1 | 203.8 | 2.17× faster |
| integer pow | 3 elements, int64 | 432.6 | 198.8 | 2.18× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,705.1 | 4,000.1 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,400.0 | 3,400.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D vector component-wise division | pre-existing rows | 440.0 | 201.6 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| Output reuse: minimum | 8 × 3, float64 | 700.0 | 320.0 | 2.19× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.0 | 320.0 | 2.19× faster |
| Array method: flatten | 1,024 elements | 662.4 | 302.5 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,700.0 | 2,600.0 | 2.19× faster |
| Output reuse: argmax | 512 × 3, float64 | 7,385.1 | 3,365.1 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| in-place mod | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place power | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| size | 1,024 elements | 339.0 | 154.0 | 2.20× faster |
| arcsin | 1,024 elements | 6,469.6 | 2,935.5 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,950.5 | 2.20× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,500.0 | 680.1 | 2.21× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,900.1 | 4,035.1 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,500.0 | 3,400.0 | 2.21× faster |
| floor | 3 elements | 457.6 | 206.7 | 2.21× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 2,800.0 | 2.21× faster |
| Output reuse: left shift | 8 × 3, int64 | 775.0 | 350.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,600.0 | 10,200.0 | 2.22× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,310.1 | 4,200.1 | 2.22× faster |
| integer less equal | 3 elements, int64 | 421.4 | 190.1 | 2.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 320.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,850.5 | 11,200.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 450.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 450.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 900.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,901.0 | 13,450.5 | 2.22× faster |
| equal | 3 elements | 444.2 | 199.6 | 2.23× faster |
| integer remainder | 3 elements, int64 | 438.9 | 197.2 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 23,600.0 | 10,600.5 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,850.5 | 13,400.0 | 2.23× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,915.0 | 1,305.0 | 2.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| squared distance | 1,024 elements | 1,945.1 | 869.4 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 940.0 | 420.0 | 2.24× faster |
| Arguments: tobytes order | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| Output reuse: invert | 8 × 3, int64 | 470.0 | 210.0 | 2.24× faster |
| Array method: copy | 1,024 elements | 547.7 | 244.6 | 2.24× faster |
| integer power | 3 elements, int64 | 432.8 | 193.2 | 2.24× faster |
| hypot | 3 elements | 444.0 | 198.1 | 2.24× faster |
| right shift | 3 elements | 420.8 | 187.5 | 2.24× faster |
| arccos | 3 elements | 412.1 | 183.4 | 2.25× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,550.1 | 2,470.0 | 2.25× faster |
| maximum | 3 elements | 437.9 | 194.8 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 800.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| Array protocol: pickle | 3 int64 elements | 7,624.0 | 3,384.7 | 2.25× faster |
| less | 3 elements | 469.5 | 208.4 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 25,700.0 | 11,400.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 25,251.0 | 11,200.0 | 2.25× faster |
| integer mod | 3 elements, int64 | 441.4 | 195.4 | 2.26× faster |
| bitwise and | 3 elements | 429.9 | 190.2 | 2.26× faster |
| less equal | 3 elements | 478.5 | 211.6 | 2.26× faster |
| integer less | 3 elements, int64 | 425.6 | 188.1 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 750.0 | 2.27× faster |
| integer multiply | 3 elements, int64 | 421.8 | 185.7 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| minimum | 3 elements | 448.9 | 197.5 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.5 | 2,200.0 | 2.27× faster |
| integer equal | 3 elements, int64 | 425.4 | 187.0 | 2.27× faster |
| bitwise xor | 3 elements | 443.0 | 194.7 | 2.28× faster |
| integer divmod | 3 elements, int64 | 1,015.7 | 446.1 | 2.28× faster |
| greater | 3 elements | 445.1 | 195.3 | 2.28× faster |
| tan | 3 elements | 428.5 | 188.0 | 2.28× faster |
| integer subtract | 3 elements, int64 | 414.2 | 181.7 | 2.28× faster |
| negative | 1,024 elements | 692.2 | 303.6 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,500.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,250.5 | 2,300.0 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| copy | 3 elements | 579.5 | 253.5 | 2.29× faster |
| arctan | 1,024 elements | 6,435.6 | 2,812.5 | 2.29× faster |
| bitwise or | 3 elements | 429.2 | 187.5 | 2.29× faster |
| squared length | 1,024 elements | 805.9 | 351.7 | 2.29× faster |
| integer greater equal | 3 elements, int64 | 428.3 | 186.8 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 27,750.5 | 12,101.0 | 2.29× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,900.0 | 7,800.0 | 2.29× faster |
| integer floor divide | 3 elements, int64 | 443.5 | 193.0 | 2.30× faster |
| integer operator.add | 1,024 elements, int64 | 901.1 | 391.9 | 2.30× faster |
| Output reuse: vecdot | 8 × 3, float64 | 990.0 | 430.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 32,700.5 | 14,200.0 | 2.30× faster |
| greater equal | 3 elements | 442.9 | 192.1 | 2.31× faster |
| operator.matmul | 1,024 elements | 896.5 | 388.5 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 650.0 | 2.31× faster |
| random.randint | 1,024 elements | 14,181.7 | 6,143.1 | 2.31× faster |
| cos | 3 elements | 456.1 | 197.2 | 2.31× faster |
| logical not | 3 elements | 416.9 | 180.0 | 2.32× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,710.1 | 1,170.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,200.5 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,500.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,500.0 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 706.4 | 303.3 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 2,700.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| integer add | 3 elements, int64 | 412.8 | 176.8 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 31,301.0 | 13,400.0 | 2.34× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 7,700.0 | 2.34× faster |
| left shift | 3 elements | 460.6 | 196.4 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,400.0 | 2,300.0 | 2.35× faster |
| inner | 1,024 elements | 896.5 | 381.5 | 2.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 28,500.0 | 12,100.5 | 2.36× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 700.0 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| arange | 3 elements | 499.0 | 211.2 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 31,751.0 | 13,400.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,500.0 | 4,000.0 | 2.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 7,200.0 | 2.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 3,200.0 | 2.38× faster |
| Output reuse: fmin | 8 × 3, float64 | 760.0 | 320.0 | 2.38× faster |
| arcsinh | 1,024 elements | 17,983.7 | 7,570.6 | 2.38× faster |
| array split | 1,024 elements | 9,233.1 | 3,883.1 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.5 | 2,200.0 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: clip | 512 × 3, float64 | 3,930.1 | 1,645.0 | 2.39× faster |
| sign | 3 elements | 432.7 | 181.1 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 27,501.0 | 11,500.0 | 2.39× faster |
| Output reuse: equal | 8 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,100.5 | 10,900.0 | 2.39× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,400.5 | 11,000.0 | 2.40× faster |
| integer minimum | 3 elements, int64 | 428.0 | 177.8 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 28,701.0 | 11,900.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,900.5 | 2.42× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.5 | 7,300.0 | 2.42× faster |
| absolute | 1,024 elements | 714.0 | 294.1 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| in-place right shift | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 27,600.0 | 11,350.0 | 2.43× faster |
| integer maximum | 3 elements, int64 | 432.8 | 177.8 | 2.43× faster |
| transpose | 1 × 3 | 501.5 | 206.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| bitwise not | 3 elements | 402.8 | 165.3 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,950.5 | 800.0 | 2.44× faster |
| atleast 2d | 1,024 elements | 992.5 | 407.0 | 2.44× faster |
| in-place mod | 1,024 elements | 8,300.0 | 3,400.0 | 2.44× faster |
| integer positive | 3 elements, int64 | 405.8 | 166.2 | 2.44× faster |
| copysign | 1,024 elements | 1,284.5 | 525.5 | 2.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,900.0 | 6,900.0 | 2.45× faster |
| Output reuse: cos | 512 × 3, float64 | 8,960.2 | 3,655.0 | 2.45× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,650.2 | 3,930.1 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,650.5 | 2,300.0 | 2.46× faster |
| positive | 3 elements | 412.2 | 167.5 | 2.46× faster |
| invert | 3 elements | 417.0 | 169.3 | 2.46× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 690.0 | 280.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| bitwise invert | 3 elements | 407.8 | 165.3 | 2.47× faster |
| integer operator.less | 3 elements, int64 | 464.3 | 188.0 | 2.47× faster |
| result type | 3 elements | 269.5 | 109.1 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| integer operator.remainder | 3 elements, int64 | 508.6 | 205.8 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,250.5 | 4,550.5 | 2.47× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.0 | 275.0 | 2.47× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,830.0 | 740.0 | 2.47× faster |
| arccos | 1,024 elements | 6,677.1 | 2,699.8 | 2.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.5 | 2,200.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,500.0 | 2.48× faster |
| integer operator.positive | 3 elements, int64 | 459.5 | 185.2 | 2.48× faster |
| cumprod | 1,024 elements | 5,527.3 | 2,227.5 | 2.48× faster |
| Output reuse: less | 8 × 3, float64 | 670.0 | 270.0 | 2.48× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 270.0 | 2.48× faster |
| integer operator.less equal | 3 elements, int64 | 465.5 | 187.5 | 2.48× faster |
| integer operator.bitwise or | 3 elements, int64 | 464.8 | 187.2 | 2.48× faster |
| integer abs | 3 elements, int64 | 407.8 | 164.2 | 2.48× faster |
| frombuffer | 3 elements | 451.0 | 181.5 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 31,650.5 | 12,701.0 | 2.49× faster |
| integer operator.greater equal | 3 elements, int64 | 469.7 | 188.4 | 2.49× faster |
| integer operator.not equal | 3 elements, int64 | 474.5 | 190.3 | 2.49× faster |
| Array method: all | 1,024 elements | 1,759.6 | 704.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,000.0 | 3,200.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| Output reuse: greater | 8 × 3, float64 | 675.0 | 270.0 | 2.50× faster |
| operator.right shift | 3 elements | 457.4 | 182.9 | 2.50× faster |
| integer operator.power | 3 elements, int64 | 478.5 | 191.1 | 2.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,800.0 | 6,700.0 | 2.51× faster |
| result type | 1,024 elements | 273.1 | 108.8 | 2.51× faster |
| 2D vector unary plus | pre-existing rows | 402.4 | 160.2 | 2.51× faster |
| integer absolute | 3 elements, int64 | 410.4 | 163.3 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,300.0 | 3,300.0 | 2.52× faster |
| column stack | 3 elements | 2,364.5 | 940.0 | 2.52× faster |
| integer operator.greater | 3 elements, int64 | 478.8 | 190.3 | 2.52× faster |
| integer operator.invert | 3 elements, int64 | 465.0 | 184.8 | 2.52× faster |
| sqrt | 3 elements | 406.9 | 161.6 | 2.52× faster |
| integer negative | 3 elements, int64 | 429.5 | 170.2 | 2.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.5 | 2,100.0 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.5 | 2,000.0 | 2.53× faster |
| integer operator.bitwise and | 3 elements, int64 | 464.7 | 183.9 | 2.53× faster |
| vstack | 1,024 elements | 3,784.1 | 1,496.0 | 2.53× faster |
| prod | 1,024 elements | 3,206.5 | 1,267.5 | 2.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,500.0 | 2.53× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 280.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,050.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.5 | 2,600.0 | 2.54× faster |
| argmax | 1,024 elements | 1,638.0 | 645.0 | 2.54× faster |
| divmod | 3 elements | 1,025.9 | 403.6 | 2.54× faster |
| shape | 3 elements | 300.0 | 118.0 | 2.54× faster |
| shape | 1,024 elements | 302.0 | 118.5 | 2.55× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,600.0 | 2.55× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,740.4 | 11,630.1 | 2.56× faster |
| integer operator.equal | 3 elements, int64 | 480.9 | 188.0 | 2.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,100.0 | 3,550.0 | 2.56× faster |
| bool | scalar 3 | 308.0 | 120.0 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 415.5 | 161.7 | 2.57× faster |
| atleast 1d | 3 elements | 654.0 | 254.5 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,800.0 | 700.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 350.0 | 2.57× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 280.0 | 2.57× faster |
| exp | 1,024 elements | 5,589.6 | 2,172.5 | 2.57× faster |
| nanmin | 1,024 elements, finite/NaN | 3,527.0 | 1,368.5 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.5 | 1,800.0 | 2.58× faster |
| integer operator.subtract | 3 elements, int64 | 472.9 | 183.0 | 2.58× faster |
| split | 1,024 elements | 10,385.6 | 4,016.6 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,350.0 | 4,000.0 | 2.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,550.5 | 2.59× faster |
| integer remainder | 1,024 elements, int64 | 7,829.0 | 3,023.4 | 2.59× faster |
| sin out | 512 elements | 3,450.1 | 1,330.0 | 2.59× faster |
| integer operator.multiply | 3 elements, int64 | 477.0 | 183.6 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| operator.left shift | 3 elements | 518.6 | 199.3 | 2.60× faster |
| absolute | 3 elements | 419.3 | 161.1 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 517.5 | 198.8 | 2.60× faster |
| random.rand | 3 elements | 738.0 | 283.5 | 2.60× faster |
| abs | 3 elements | 417.7 | 160.4 | 2.60× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 280.0 | 2.61× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,765.0 | 1,060.0 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| Output reuse: greater equal | 8 × 3, float64 | 720.0 | 275.0 | 2.62× faster |
| Arguments: interp period | 512 elements | 18,375.2 | 7,015.1 | 2.62× faster |
| integer mod | 1,024 elements, int64 | 7,850.1 | 2,996.5 | 2.62× faster |
| Output reuse: exp | 512 × 3, float64 | 7,755.1 | 2,960.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,750.5 | 2.63× faster |
| round.decimals | 3 elements | 3,146.5 | 1,197.0 | 2.63× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,105.0 | 420.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 660.0 | 250.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,830.0 | 1,070.0 | 2.64× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,550.0 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: take | 512 × 3, float64 | 4,725.0 | 1,785.0 | 2.65× faster |
| integer operator.negative | 3 elements, int64 | 463.1 | 174.7 | 2.65× faster |
| integer operator.remainder | 1,024 elements, int64 | 9,001.5 | 3,395.5 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,000.0 | 4,900.0 | 2.65× faster |
| nanmax | 1,024 elements, finite/NaN | 3,675.5 | 1,381.0 | 2.66× faster |
| cos | 1,024 elements | 7,294.2 | 2,740.5 | 2.66× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| negative | 3 elements | 427.3 | 160.1 | 2.67× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 5,200.5 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,900.5 | 2,200.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,350.0 | 4,600.0 | 2.68× faster |
| array split | 3 elements | 8,231.6 | 3,065.0 | 2.69× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,875.1 | 1,070.0 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| sin | 1,024 elements | 6,650.1 | 2,472.4 | 2.69× faster |
| around.decimals | 3 elements | 3,384.5 | 1,257.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,100.0 | 3,000.0 | 2.70× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 850.5 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,200.0 | 3,400.0 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,045.1 | 4,450.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,550.5 | 2.71× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 16,800.0 | 6,200.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,400.0 | 2.71× faster |
| unravel index | 3 elements | 886.5 | 325.5 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,450.5 | 2,000.0 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 23,800.5 | 8,700.5 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,650.5 | 1,700.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.5 | 1,900.0 | 2.74× faster |
| transpose | 16 × 64 | 497.0 | 181.5 | 2.74× faster |
| operator.floordiv | 3 elements | 603.8 | 220.4 | 2.74× faster |
| Array method: prod | 3 elements | 775.0 | 282.5 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 30,801.0 | 11,200.0 | 2.75× faster |
| integer true divide | 3 elements, int64 | 892.0 | 322.9 | 2.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.5 | 1,700.0 | 2.77× faster |
| integer divmod | 1,024 elements, int64 | 9,481.6 | 3,422.1 | 2.77× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,550.5 | 2,000.0 | 2.78× faster |
| integer operator.add | 3 elements, int64 | 534.6 | 192.5 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 22,500.0 | 8,100.0 | 2.78× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,450.0 | 1,600.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,101.0 | 10,100.0 | 2.78× faster |
| copy | 1,024 elements | 905.5 | 325.0 | 2.79× faster |
| isneginf | 1,024 elements | 2,239.0 | 802.5 | 2.79× faster |
| 3D vector negation | pre-existing rows | 467.6 | 167.4 | 2.79× faster |
| bool | scalar 1,024 | 321.5 | 115.0 | 2.80× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,370.0 | 490.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,750.0 | 2.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| operator.divmod | 1,024 elements | 9,623.9 | 3,424.8 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,750.5 | 6,300.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,300.0 | 3,300.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| Output reuse: round | 8 × 3, float64 | 1,425.1 | 505.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 31,900.0 | 11,300.0 | 2.82× faster |
| where | 1,024 elements | 1,949.3 | 690.5 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 30,000.0 | 10,600.0 | 2.83× faster |
| Array method: max | 3 elements | 653.1 | 230.7 | 2.83× faster |
| reshape | 1,024 elements | 968.5 | 342.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,100.5 | 7,800.0 | 2.83× faster |
| diag | 3 elements | 1,263.5 | 444.5 | 2.84× faster |
| log10 | 1,024 elements | 8,828.1 | 3,103.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,410.0 | 845.1 | 2.85× faster |
| split | 3 elements | 9,136.1 | 3,201.0 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| array equal | 1,024 elements | 2,322.0 | 810.5 | 2.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.5 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| array equiv | 1,024 elements | 2,803.5 | 976.0 | 2.87× faster |
| 3D vector absolute value | pre-existing rows | 464.8 | 161.8 | 2.87× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,701.0 | 7,900.0 | 2.87× faster |
| integer divide | 3 elements, int64 | 894.4 | 311.1 | 2.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,000.1 | 1,390.0 | 2.88× faster |
| Output reuse: sin | 512 × 3, float64 | 9,415.1 | 3,270.1 | 2.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| integer operator.true divide | 3 elements, int64 | 1,100.2 | 381.9 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 487.0 | 168.5 | 2.89× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,160.0 | 745.1 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,375.1 | 1,160.0 | 2.91× faster |
| operator.floordiv | 1,024 elements | 9,127.1 | 3,136.9 | 2.91× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| nonzero | 3 elements | 759.0 | 259.5 | 2.92× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,130.0 | 1,410.0 | 2.93× faster |
| count nonzero | 3 elements | 395.0 | 134.5 | 2.94× faster |
| Array method: min | 3 elements | 669.1 | 227.5 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,500.0 | 7,300.0 | 2.95× faster |
| integer floor divide | 1,024 elements, int64 | 7,919.2 | 2,688.6 | 2.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.5 | 2,100.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 33,950.5 | 11,400.0 | 2.98× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,175.1 | 730.1 | 2.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,295.1 | 770.0 | 2.98× faster |
| operator.xor | 3 elements | 602.9 | 202.2 | 2.98× faster |
| reshape | 3 elements | 934.0 | 312.5 | 2.99× faster |
| integer operator.positive | 1,024 elements, int64 | 792.3 | 264.8 | 2.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,470.1 | 490.0 | 3.00× faster |
| intp | scalar 1,024 | 353.0 | 117.5 | 3.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 26,500.5 | 8,800.0 | 3.01× faster |
| interp.unordered | 3 elements | 976.0 | 323.5 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,500.0 | 10,100.0 | 3.02× faster |
| int64 | scalar 3 | 347.5 | 115.0 | 3.02× faster |
| intp | scalar 3 | 357.0 | 118.0 | 3.03× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,935.0 | 970.0 | 3.03× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,030.1 | 670.0 | 3.03× faster |
| vstack | 3 elements | 2,724.0 | 899.0 | 3.03× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,320.3 | 5,715.1 | 3.03× faster |
| nonzero | 1,024 elements | 3,365.5 | 1,110.0 | 3.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 1,500.0 | 3.03× faster |
| interp | 3 elements | 972.5 | 320.5 | 3.03× faster |
| 2D vector negation | pre-existing rows | 467.4 | 153.6 | 3.04× faster |
| 2D vector absolute value | pre-existing rows | 485.2 | 159.1 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 32,550.5 | 10,650.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 650.0 | 3.08× faster |
| ptp | 1,024 elements | 3,266.5 | 1,061.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 2,500.0 | 3.08× faster |
| Array method: sum | 1,024 elements | 1,144.9 | 371.6 | 3.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 2,300.5 | 3.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.5 | 2,300.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| fliplr | 1,024 elements | 452.0 | 145.0 | 3.12× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,650.0 | 1,170.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,250.0 | 3.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| degrees | 1,024 elements | 2,011.3 | 643.4 | 3.13× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,201.0 | 8,700.0 | 3.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,150.0 | 3.13× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,350.0 | 1,700.0 | 3.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,300.0 | 3.15× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,150.5 | 8,900.0 | 3.16× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 300.0 | 3.17× faster |
| Output reuse: stack | 8 × 3, float64 | 3,010.0 | 950.0 | 3.17× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,070.1 | 1,600.0 | 3.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,070.0 | 650.0 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 1,850.0 | 3.19× faster |
| sort | 3 elements, non-monotonic | 1,000.0 | 313.0 | 3.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| Output reuse: positive | 512 × 3, float64 | 1,120.0 | 350.0 | 3.20× faster |
| integer positive | 1,024 elements, int64 | 749.3 | 233.4 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,500.0 | 1,400.0 | 3.21× faster |
| diag | 32 elements | 1,729.0 | 537.5 | 3.22× faster |
| Arguments: index range | 512 × 3, float64 | 28,295.4 | 8,770.1 | 3.23× faster |
| rad2deg | 1,024 elements | 1,887.4 | 584.2 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,100.5 | 6,500.0 | 3.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| in-place floor divide | 3 elements | 1,300.0 | 400.0 | 3.25× faster |
| searchsorted | 1,024 elements | 13,914.2 | 4,276.6 | 3.25× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 782.8 | 240.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.5 | 1,700.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| flatnonzero | 1,024 elements | 3,922.6 | 1,198.5 | 3.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,900.0 | 1,800.0 | 3.28× faster |
| int64 | scalar 1,024 | 384.0 | 117.0 | 3.28× faster |
| Array protocol: reversed | 1,024 int64 elements | 36,044.0 | 10,974.1 | 3.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 795.5 | 241.8 | 3.29× faster |
| distance | 1,024 elements | 3,035.9 | 921.4 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,650.5 | 1,700.0 | 3.32× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| Array protocol: iter | 3 int64 elements | 766.0 | 228.4 | 3.35× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,980.0 | 590.0 | 3.36× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,420.2 | 5,190.0 | 3.36× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,800.0 | 535.0 | 3.36× faster |
| fliplr | 3 elements | 486.5 | 144.5 | 3.37× faster |
| Output reuse: tan | 512 × 3, float64 | 11,820.2 | 3,510.0 | 3.37× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,315.1 | 390.0 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,350.0 | 400.0 | 3.38× faster |
| Array protocol: iter | 1,024 int64 elements | 36,214.5 | 10,720.1 | 3.38× faster |
| array equiv | 3 elements | 2,139.5 | 633.0 | 3.38× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,400.0 | 710.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.5 | 1,800.0 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: sum | 512 × 3, float64 | 9,490.2 | 2,780.1 | 3.41× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,050.0 | 600.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Array method: any | 3 elements | 1,317.5 | 383.0 | 3.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| trace | 32 × 32 | 1,370.5 | 396.5 | 3.46× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,350.0 | 390.0 | 3.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| eye | 2 × 2 | 1,621.0 | 466.5 | 3.47× faster |
| count nonzero | 1,024 elements | 904.5 | 260.0 | 3.48× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| in-place power | 3 elements | 700.0 | 200.0 | 3.50× faster |
| 2D vector addition | existing row, tuple as right operand | 769.0 | 219.5 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,840.0 | 520.1 | 3.54× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,880.0 | 530.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,450.5 | 2,100.0 | 3.55× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,790.0 | 1,065.0 | 3.56× faster |
| outer | 1,024 elements | 12,547.7 | 3,522.6 | 3.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| isposinf | 1,024 elements | 2,777.5 | 774.0 | 3.59× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,625.1 | 1,010.0 | 3.59× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 775.8 | 216.1 | 3.59× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| stack | 1,024 elements | 3,489.0 | 965.7 | 3.61× faster |
| Output reuse: clip | 8 × 3, float64 | 2,710.0 | 750.0 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,300.0 | 3,950.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 16,700.0 | 4,600.0 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 17,500.0 | 4,800.0 | 3.65× faster |
| Output reuse: radians | 512 × 3, float64 | 2,370.1 | 650.0 | 3.65× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,640.1 | 995.1 | 3.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.5 | 1,200.0 | 3.67× faster |
| matmul | 3 elements | 778.0 | 212.0 | 3.67× faster |
| tan | 1,024 elements | 8,749.7 | 2,383.5 | 3.67× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,500.0 | 680.0 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 17,301.0 | 4,700.0 | 3.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,565.1 | 1,240.0 | 3.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,650.5 | 3,700.0 | 3.69× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,100.0 | 3,800.0 | 3.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,860.1 | 1,040.1 | 3.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 8,170.1 | 2,195.0 | 3.72× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,150.5 | 3,800.0 | 3.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,400.5 | 4,400.0 | 3.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 735.5 | 197.1 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 15,300.0 | 4,100.0 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,690.1 | 1,250.0 | 3.75× faster |
| variable-count repeat | 512 elements, float64, contiguous | 16,350.0 | 4,350.0 | 3.76× faster |
| argmin | 1,024 elements | 1,711.0 | 455.0 | 3.76× faster |
| array equal | 3 elements | 1,685.5 | 447.5 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,150.5 | 1,100.0 | 3.77× faster |
| moveaxis | 16 × 64 | 3,458.5 | 913.5 | 3.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 17,050.5 | 4,500.0 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as right operand | 780.9 | 205.5 | 3.80× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| frombuffer.offset | 3 elements | 692.5 | 182.0 | 3.80× faster |
| ravel multi index | 3 elements | 1,078.0 | 283.0 | 3.81× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| positive | 1,024 elements | 905.8 | 236.7 | 3.83× faster |
| trace | 1 × 3 | 1,463.5 | 382.0 | 3.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,150.0 | 300.0 | 3.83× faster |
| flatnonzero | 3 elements | 1,392.0 | 363.0 | 3.83× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 31,450.5 | 8,200.0 | 3.84× faster |
| broadcast arrays | 1,024 elements | 1,603.5 | 418.0 | 3.84× faster |
| Arguments: diff order axis | 512 × 3, float64 | 11,145.1 | 2,900.1 | 3.84× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| ix  | 1,024 elements | 2,979.7 | 773.2 | 3.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,700.5 | 700.0 | 3.86× faster |
| full | 1,024 elements | 1,276.0 | 330.5 | 3.86× faster |
| diff | 1,024 elements | 3,725.6 | 963.5 | 3.87× faster |
| stack | 3 elements | 2,497.5 | 645.6 | 3.87× faster |
| moveaxis | 1 × 3 | 3,605.1 | 931.5 | 3.87× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,400.0 | 360.0 | 3.89× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,955.1 | 2,815.0 | 3.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 32,700.0 | 8,400.0 | 3.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 16,000.5 | 4,100.0 | 3.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 756.3 | 193.6 | 3.91× faster |
| broadcast arrays | 3 elements | 1,643.5 | 419.0 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,850.5 | 2,000.0 | 3.93× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,850.0 | 980.0 | 3.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 16,501.0 | 4,200.0 | 3.93× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,150.0 | 800.0 | 3.94× faster |
| Array method: sum | 3 elements | 643.7 | 163.4 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,550.5 | 4,200.0 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 857.8 | 217.3 | 3.95× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,028.8 | 260.3 | 3.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,350.0 | 1,100.0 | 3.95× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,550.1 | 1,150.1 | 3.96× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 17,450.5 | 4,400.0 | 3.97× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,430.0 | 360.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 15,500.0 | 3,900.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 15,500.0 | 3,900.0 | 3.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 16,100.0 | 4,050.0 | 3.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,700.0 | 4,200.0 | 3.98× faster |
| 3D vector subtraction | existing row, tuple as right operand | 802.9 | 201.7 | 3.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.5 | 400.0 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 786.0 | 196.4 | 4.00× faster |
| ix  | 3 elements | 2,978.2 | 743.2 | 4.01× faster |
| cumsum | 1,024 elements | 5,140.6 | 1,281.0 | 4.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,050.5 | 3,500.0 | 4.01× faster |
| sinh | 1,024 elements | 11,648.2 | 2,893.0 | 4.03× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,450.0 | 360.0 | 4.03× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,110.0 | 1,020.0 | 4.03× faster |
| 3D vector addition | existing row, tuple as right operand | 803.9 | 199.3 | 4.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 782.4 | 193.8 | 4.04× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,820.2 | 2,680.0 | 4.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 19,000.0 | 4,700.0 | 4.04× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,025.9 | 253.0 | 4.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,800.0 | 3,150.0 | 4.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,251.0 | 3,500.0 | 4.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,500.0 | 1,350.0 | 4.07× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,600.0 | 2,100.0 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,850.0 | 4,350.0 | 4.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 811.7 | 197.5 | 4.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 19,850.5 | 4,800.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| diff | 3 elements | 2,591.0 | 625.0 | 4.15× faster |
| 3D vector subtraction | existing row, tuple as left operand | 894.8 | 215.1 | 4.16× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,040.0 | 250.0 | 4.16× faster |
| frombuffer.offset | 1,024 elements | 760.5 | 181.5 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 15,150.0 | 3,600.0 | 4.21× faster |
| broadcast shapes | 3 elements | 1,491.0 | 354.0 | 4.21× faster |
| identity | 2 × 2 | 2,333.5 | 554.0 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,700.5 | 4,200.0 | 4.21× faster |
| Arguments: index range | 8 × 3, float64 | 3,080.1 | 730.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,800.0 | 4.22× faster |
| interp.unordered | 1,024 elements | 54,562.7 | 12,907.2 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,400.0 | 3,400.0 | 4.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,850.0 | 4,200.0 | 4.25× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,200.0 | 3,800.0 | 4.26× faster |
| full like | 3 elements | 1,172.5 | 274.5 | 4.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,094.8 | 256.2 | 4.27× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,060.8 | 248.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,097.7 | 255.7 | 4.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,060.0 | 945.1 | 4.30× faster |
| vecdot | 3 elements | 711.5 | 165.5 | 4.30× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,092.4 | 253.9 | 4.30× faster |
| amin | 1,024 elements | 2,153.6 | 499.7 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,450.0 | 800.0 | 4.31× faster |
| Arguments: searchsorted right | 512 elements | 1,380.0 | 320.0 | 4.31× faster |
| rollaxis | 1 × 3 | 895.0 | 207.5 | 4.31× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,200.0 | 510.0 | 4.31× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 15,100.0 | 3,500.0 | 4.31× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,071.7 | 247.8 | 4.32× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,046.6 | 241.8 | 4.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 19,050.0 | 4,400.0 | 4.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| full like | 1,024 elements | 1,784.0 | 410.5 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 1,400.0 | 4.36× faster |
| broadcast shapes | 1,024 elements | 1,506.5 | 345.5 | 4.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,800.0 | 1,100.0 | 4.36× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,140.0 | 490.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,097.6 | 249.5 | 4.40× faster |
| Output reuse: cumsum | 512 × 3, float64 | 10,330.2 | 2,335.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,100.0 | 700.0 | 4.43× faster |
| integer operator.matmul | 3 elements, int64 | 917.2 | 206.8 | 4.44× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,620.1 | 590.0 | 4.44× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,111.0 | 249.7 | 4.45× faster |
| rollaxis | 16 × 64 | 905.5 | 203.5 | 4.45× faster |
| arctan2 | 1,024 elements | 15,627.2 | 3,500.6 | 4.46× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,640.0 | 590.0 | 4.47× faster |
| amax | 1,024 elements | 2,248.7 | 502.0 | 4.48× faster |
| 2D vector subtraction | existing row, tuple as left operand | 858.8 | 191.7 | 4.48× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,220.2 | 272.3 | 4.48× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,625.4 | 6,820.0 | 4.49× faster |
| expand dims | 1,024 elements | 2,067.5 | 459.5 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,900.1 | 2,200.0 | 4.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,430.1 | 540.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.5 | 800.0 | 4.50× faster |
| 2D vector addition | existing row, tuple as left operand | 865.0 | 191.8 | 4.51× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,700.0 | 4.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,450.5 | 1,200.0 | 4.54× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,680.1 | 810.0 | 4.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| Array method: mean | 1,024 elements | 3,344.0 | 734.5 | 4.55× faster |
| take | 3 elements | 1,118.5 | 245.5 | 4.56× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,151.2 | 252.3 | 4.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.5 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.5 | 700.0 | 4.57× faster |
| where | 3 elements | 950.7 | 207.2 | 4.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,900.5 | 3,450.5 | 4.61× faster |
| 3D vector addition | existing row, tuple as left operand | 893.0 | 193.7 | 4.61× faster |
| eye | 32 × 32 | 2,589.5 | 561.5 | 4.61× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,750.4 | 6,875.1 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,700.5 | 800.0 | 4.63× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,870.1 | 620.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,250.5 | 700.0 | 4.64× faster |
| unique: return index | 512 elements | 14,870.2 | 3,190.1 | 4.66× faster |
| Arguments: std correction | 512 × 3, float64 | 31,475.4 | 6,750.1 | 4.66× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,260.5 | 270.1 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.5 | 300.0 | 4.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 20,550.0 | 4,400.0 | 4.67× faster |
| Arguments: std ddof | 512 × 3, float64 | 32,160.4 | 6,885.1 | 4.67× faster |
| Arguments: var ddof | 512 × 3, float64 | 31,025.4 | 6,600.1 | 4.70× faster |
| deg2rad | 1,024 elements | 2,185.7 | 464.9 | 4.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.5 | 700.0 | 4.71× faster |
| ones | 1,024 elements | 1,351.1 | 286.0 | 4.72× faster |
| Output reuse: var | 512 × 3, float64 | 34,180.5 | 7,235.0 | 4.72× faster |
| zeros like: dtype=float | 8 elements | 1,230.0 | 260.0 | 4.73× faster |
| fabs | 1,024 elements | 1,969.0 | 415.0 | 4.74× faster |
| Arguments: var correction | 512 × 3, float64 | 30,940.5 | 6,510.1 | 4.75× faster |
| hstack | 1,024 elements | 2,643.2 | 555.0 | 4.76× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,200.5 | 5,500.0 | 4.76× faster |
| Output reuse: std | 512 × 3, float64 | 35,395.5 | 7,430.1 | 4.76× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.5 | 650.0 | 4.77× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,685.1 | 1,400.1 | 4.77× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| Arguments: searchsorted right | 8 elements | 1,340.1 | 280.0 | 4.79× faster |
| Array method: any | 1,024 elements | 1,882.0 | 393.0 | 4.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,320.1 | 900.0 | 4.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,200.0 | 4.83× faster |
| full | 3 elements | 1,054.5 | 218.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 650.5 | 4.84× faster |
| array | 1,024 elements | 28,470.9 | 5,875.8 | 4.85× faster |
| zeros like: dtype=bool | 8 elements | 1,260.0 | 260.0 | 4.85× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,880.0 | 800.0 | 4.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,690.0 | 760.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.5 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.5 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.5 | 700.0 | 4.86× faster |
| 2D vector cross product | pre-existing rows | 537.8 | 110.6 | 4.86× faster |
| around | 1,024 elements | 2,002.0 | 410.5 | 4.88× faster |
| repeat | 3 elements | 1,135.5 | 232.5 | 4.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,273.7 | 260.4 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,520.1 | 920.0 | 4.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| expand dims | 3 elements | 2,021.5 | 411.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 650.5 | 4.92× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,690.0 | 750.0 | 4.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,890.0 | 790.0 | 4.92× faster |
| unique: return counts | 512 elements | 15,500.2 | 3,145.1 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,450.5 | 700.0 | 4.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,450.5 | 700.0 | 4.93× faster |
| radians | 1,024 elements | 1,863.2 | 377.1 | 4.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,277.0 | 257.9 | 4.95× faster |
| zeros like: dtype=bool | 512 elements | 1,390.0 | 280.0 | 4.96× faster |
| inner | 3 elements | 739.0 | 148.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 56,501.0 | 11,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.5 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.5 | 300.0 | 5.00× faster |
| all | 1,024 elements | 3,870.9 | 773.1 | 5.01× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,300.0 | 1,450.5 | 5.03× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,510.0 | 300.0 | 5.03× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,730.1 | 740.1 | 5.04× faster |
| Arguments: unique equal nan | 512 elements | 14,145.2 | 2,790.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,550.5 | 700.0 | 5.07× faster |
| cross | 1,024 × 3 | 33,007.4 | 6,504.1 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,150.0 | 1,400.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 1,350.0 | 5.11× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 700.5 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.5 | 700.0 | 5.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,380.1 | 850.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.5 | 5.16× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.5 | 1,400.0 | 5.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| broadcast to | 3 elements | 2,990.0 | 574.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,650.0 | 700.0 | 5.21× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,101.0 | 5,000.0 | 5.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 650.5 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 650.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.5 | 1,300.0 | 5.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,050.0 | 5.24× faster |
| round | 1,024 elements | 2,103.9 | 401.0 | 5.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,350.5 | 5.26× faster |
| broadcast to | 1,024 elements | 3,036.0 | 576.5 | 5.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,900.0 | 1,500.0 | 5.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,480.0 | 660.0 | 5.27× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,700.0 | 4,300.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,700.0 | 700.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,950.5 | 1,500.0 | 5.30× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 15,165.2 | 2,860.1 | 5.30× faster |
| ones like | 1,024 elements | 2,547.0 | 480.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,950.0 | 1,300.0 | 5.35× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,235.1 | 605.0 | 5.35× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,820.0 | 340.0 | 5.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,050.5 | 1,500.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,450.0 | 1,200.0 | 5.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.5 | 1,200.0 | 5.42× faster |
| operator.matmul | 3 elements | 796.5 | 147.0 | 5.42× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,255.1 | 1,520.0 | 5.43× faster |
| identity | 32 × 32 | 3,737.5 | 687.5 | 5.44× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,850.1 | 340.0 | 5.44× faster |
| zeros like: dtype=float | 512 elements | 1,590.0 | 290.0 | 5.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 10,535.1 | 1,915.0 | 5.50× faster |
| indices | 32 × 32 | 4,016.6 | 729.0 | 5.51× faster |
| outer | 3 elements | 2,186.0 | 396.5 | 5.51× faster |
| determinant | 32 × 32 | 11,214.7 | 2,031.6 | 5.52× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| zeros like: dtype=int | 8 elements | 1,335.1 | 240.0 | 5.56× faster |
| meshgrid | two 32-element vectors | 17,549.2 | 3,141.0 | 5.59× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,095.0 | 910.0 | 5.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,435.3 | 255.8 | 5.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,540.1 | 1,700.0 | 5.61× faster |
| linalg.det | 32 × 32 | 11,951.2 | 2,111.1 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,400.0 | 600.0 | 5.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,925.2 | 1,570.0 | 5.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,560.0 | 800.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,540.0 | 440.0 | 5.77× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,910.1 | 1,370.0 | 5.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 33,100.4 | 5,700.0 | 5.81× faster |
| Output reuse: ptp | 512 × 3, float64 | 40,620.6 | 6,990.1 | 5.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| dot | 3 elements | 625.2 | 106.3 | 5.88× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,560.0 | 600.0 | 5.93× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 62,370.9 | 10,510.2 | 5.93× faster |
| Array method: all | 3 elements | 1,388.0 | 233.7 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,250.0 | 1,050.0 | 5.95× faster |
| 2D vector dot product | pre-existing rows | 635.8 | 106.6 | 5.96× faster |
| linspace: dtype=int64 | 512 samples | 8,540.1 | 1,430.1 | 5.97× faster |
| 3D vector dot product | pre-existing rows | 630.8 | 105.4 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,200.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| ravel multi index | 1,024 elements | 4,835.1 | 805.5 | 6.00× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,555.9 | 11,415.2 | 6.01× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,560.1 | 590.0 | 6.03× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,636.0 | 11,370.1 | 6.04× faster |
| random.uniform | 3 elements | 2,028.5 | 334.5 | 6.06× faster |
| zeros like: dtype=int | 512 elements | 1,520.0 | 250.0 | 6.08× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 21,900.0 | 3,600.0 | 6.08× faster |
| Output reuse: amin | 512 × 3, float64 | 20,230.2 | 3,305.0 | 6.12× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,860.0 | 300.0 | 6.20× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,920.1 | 1,270.0 | 6.24× faster |
| argwhere | 1,024 elements | 6,538.6 | 1,046.7 | 6.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 600.0 | 6.33× faster |
| ptp | 3 elements | 2,604.0 | 409.0 | 6.37× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,870.0 | 600.0 | 6.45× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,910.1 | 1,070.0 | 6.46× faster |
| Array method: mean | 3 elements | 2,759.5 | 420.0 | 6.57× faster |
| Output reuse: prod | 8 × 3, float64 | 2,370.0 | 360.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: sum | 8 × 3, float64 | 2,480.0 | 375.1 | 6.61× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 65,220.9 | 9,860.1 | 6.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 900.0 | 6.67× faster |
| Output reuse: nansum | 512 × 3, float64 | 16,950.2 | 2,540.1 | 6.67× faster |
| ones | 3 elements | 972.4 | 145.4 | 6.69× faster |
| Array protocol: contains | 1,024 int64 elements | 2,674.7 | 399.5 | 6.70× faster |
| clip | 1,024 elements | 3,668.3 | 547.0 | 6.71× faster |
| argmax | 3 elements | 1,331.5 | 198.5 | 6.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,700.0 | 700.0 | 6.71× faster |
| linspace: dtype=float64 | 512 samples | 6,855.1 | 1,020.0 | 6.72× faster |
| meshgrid | two 3-element vectors | 15,790.2 | 2,349.0 | 6.72× faster |
| linspace: dtype=bool | 512 samples | 7,540.1 | 1,120.0 | 6.73× faster |
| searchsorted | 3 elements | 1,146.5 | 170.0 | 6.74× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,265.1 | 780.0 | 6.75× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,490.0 | 220.0 | 6.77× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,955.1 | 1,025.0 | 6.79× faster |
| ones like | 3 elements | 1,493.0 | 220.0 | 6.79× faster |
| hstack | 3 elements | 1,696.3 | 249.9 | 6.79× faster |
| sum | 1,024 elements | 2,214.2 | 326.1 | 6.79× faster |
| Output reuse: amax | 8 × 3, float64 | 2,590.1 | 380.0 | 6.82× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,255.1 | 770.0 | 6.82× faster |
| squared length | 3 elements | 733.2 | 107.1 | 6.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.0 | 950.0 | 6.89× faster |
| 2D vector squared length | pre-existing rows | 722.7 | 104.7 | 6.90× faster |
| 3D vector squared length | pre-existing rows | 728.7 | 105.0 | 6.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,900.0 | 1,700.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,900.0 | 700.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| Output reuse: amin | 8 × 3, float64 | 2,660.0 | 380.0 | 7.00× faster |
| Arguments: interp period | 8 elements | 11,250.1 | 1,600.0 | 7.03× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,120.1 | 440.0 | 7.09× faster |
| argsort | 3 elements, non-monotonic | 1,708.5 | 240.0 | 7.12× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,500.1 | 350.0 | 7.14× faster |
| around | 3 elements | 1,489.0 | 208.0 | 7.16× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| argmin | 3 elements | 1,463.5 | 202.5 | 7.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| isneginf | 3 elements | 1,651.5 | 226.0 | 7.31× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,135.1 | 700.0 | 7.34× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,730.1 | 1,040.0 | 7.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,380.2 | 1,530.0 | 7.44× faster |
| zeros like | 3 elements | 1,209.8 | 162.4 | 7.45× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,780.4 | 3,710.1 | 7.49× faster |
| Output reuse: all | 8 × 3, float64 | 2,610.1 | 345.0 | 7.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| Output reuse: any | 8 × 3, float64 | 2,690.0 | 350.0 | 7.69× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,010.0 | 260.0 | 7.73× faster |
| Output reuse: nanmin | 512 × 3, float64 | 22,580.3 | 2,920.0 | 7.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,100.0 | 400.0 | 7.75× faster |
| linspace: endpoint=False | 512 samples | 5,675.0 | 730.0 | 7.77× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 450.0 | 7.78× faster |
| Output reuse: mean | 512 × 3, float64 | 24,035.3 | 3,090.0 | 7.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 500.0 | 7.80× faster |
| zeros like | 1,024 elements | 1,732.4 | 220.4 | 7.86× faster |
| any | 1,024 elements | 4,450.1 | 563.0 | 7.90× faster |
| diagflat | 32 elements | 4,970.1 | 626.5 | 7.93× faster |
| interp.periodic | 3 elements | 11,125.7 | 1,401.5 | 7.94× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,120.1 | 770.0 | 7.95× faster |
| diagflat | 3 elements | 4,315.6 | 540.5 | 7.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,800.0 | 600.0 | 8.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: nanmax | 512 × 3, float64 | 22,665.3 | 2,830.0 | 8.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,500.0 | 1,800.0 | 8.06× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,395.1 | 660.0 | 8.17× faster |
| round | 3 elements | 1,443.8 | 176.0 | 8.20× faster |
| Output reuse: all | 512 × 3, float64 | 8,400.1 | 1,020.0 | 8.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.5 | 400.0 | 8.25× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,825.1 | 220.0 | 8.30× faster |
| linspace: dtype=int64 | 8 samples | 6,980.1 | 840.0 | 8.31× faster |
| indices | 2 × 2 | 2,801.5 | 335.5 | 8.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,200.0 | 1,700.0 | 8.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,200.5 | 1,700.0 | 8.35× faster |
| Output reuse: amax | 512 × 3, float64 | 25,080.3 | 2,980.0 | 8.42× faster |
| linspace: retstep=True | 512 samples | 6,330.1 | 750.0 | 8.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| isposinf | 3 elements | 1,924.5 | 225.0 | 8.55× faster |
| Array protocol: repr | 1,024 int64 elements | 52,250.7 | 6,097.0 | 8.57× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,800.1 | 440.0 | 8.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.5 | 400.0 | 8.75× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,175.0 | 705.0 | 8.76× faster |
| linspace | 1,024 elements | 7,381.4 | 840.0 | 8.79× faster |
| cumsum | 3 elements | 2,203.0 | 250.0 | 8.81× faster |
| isclose | 1,024 elements | 21,738.3 | 2,424.5 | 8.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| unique: return index | 8 elements | 5,770.1 | 640.0 | 9.02× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,080.0 | 230.0 | 9.04× faster |
| Arguments: unique options | 512 elements | 35,515.4 | 3,900.0 | 9.11× faster |
| std | 1,024 elements | 13,593.7 | 1,487.0 | 9.14× faster |
| mean | 1,024 elements | 4,278.1 | 463.5 | 9.23× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,100.1 | 650.0 | 9.38× faster |
| any | 3 elements | 2,667.0 | 282.5 | 9.44× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,785.1 | 400.0 | 9.46× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 10,675.2 | 1,115.0 | 9.57× faster |
| tile | 1,024 elements | 4,495.6 | 466.5 | 9.64× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,550.4 | 3,680.0 | 9.66× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,600.0 | 1,500.0 | 9.73× faster |
| nansum | 1,024 elements, finite/NaN | 9,572.6 | 955.5 | 10.02× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,050.0 | 2,600.0 | 10.02× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,915.1 | 390.0 | 10.04× faster |
| amin | 3 elements | 1,846.0 | 181.4 | 10.18× faster |
| prod | 3 elements | 2,321.0 | 228.0 | 10.18× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,650.1 | 260.1 | 10.19× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,000.8 | 5,675.0 | 10.22× faster |
| amax | 3 elements | 2,010.9 | 196.3 | 10.24× faster |
| clip | 3 elements | 2,748.3 | 266.7 | 10.30× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,400.1 | 620.0 | 10.32× faster |
| linspace: dtype=float64 | 8 samples | 6,100.1 | 590.0 | 10.34× faster |
| sum | 3 elements | 1,758.4 | 169.4 | 10.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,990.8 | 5,660.1 | 10.42× faster |
| linspace: retstep=True | 8 samples | 5,525.1 | 530.0 | 10.42× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,150.5 | 2,700.0 | 10.43× faster |
| squared distance | 3 elements | 1,215.5 | 116.0 | 10.48× faster |
| 3D vector squared distance | pre-existing rows | 1,204.9 | 114.7 | 10.50× faster |
| linspace: dtype=bool | 8 samples | 6,460.1 | 610.0 | 10.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,155.9 | 6,115.1 | 10.65× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 67,335.9 | 6,315.1 | 10.66× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,815.8 | 5,830.1 | 10.77× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,100.9 | 5,850.1 | 10.79× faster |
| 2D vector squared distance | pre-existing rows | 1,215.8 | 112.6 | 10.80× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,605.0 | 240.0 | 10.85× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,720.0 | 250.0 | 10.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,620.8 | 5,835.1 | 10.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,200.0 | 1,300.0 | 10.92× faster |
| Output reuse: prod | 512 × 3, float64 | 15,315.2 | 1,400.0 | 10.94× faster |
| determinant | 3 × 3 | 3,507.8 | 319.9 | 10.97× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,055.9 | 5,790.1 | 11.06× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,230.1 | 200.0 | 11.15× faster |
| linalg.det | 3 × 3 | 3,739.0 | 333.7 | 11.20× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,250.0 | 290.0 | 11.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,601.0 | 1,300.0 | 11.23× faster |
| linspace: endpoint=False | 8 samples | 5,110.1 | 450.0 | 11.36× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,950.0 | 250.0 | 11.80× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 26,775.4 | 2,260.0 | 11.85× faster |
| allclose | 1,024 elements | 24,512.8 | 2,065.5 | 11.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 27,470.3 | 2,290.0 | 12.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,755.3 | 2,230.0 | 12.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,800.1 | 400.0 | 12.00× faster |
| cumprod | 3 elements | 2,193.9 | 181.2 | 12.11× faster |
| 2D vector distance | pre-existing rows | 2,130.0 | 174.6 | 12.20× faster |
| all | 3 elements | 2,429.4 | 198.1 | 12.26× faster |
| distance | 3 elements | 2,145.5 | 172.9 | 12.41× faster |
| 3D vector distance | pre-existing rows | 2,144.0 | 172.4 | 12.44× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,745.0 | 380.0 | 12.49× faster |
| linalg.norm | 3 elements | 1,517.6 | 121.0 | 12.54× faster |
| 3D vector length (norm) | pre-existing rows | 1,531.8 | 120.8 | 12.68× faster |
| 2D vector length (norm) | pre-existing rows | 1,502.3 | 118.1 | 12.72× faster |
| mean | 3 elements | 3,901.1 | 294.5 | 13.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 17,250.0 | 1,300.0 | 13.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 31,900.5 | 2,400.0 | 13.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 17,400.5 | 1,300.5 | 13.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 17,600.0 | 1,300.0 | 13.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 17,601.0 | 1,300.0 | 13.54× faster |
| nansum | 3 elements, finite/NaN | 5,726.6 | 415.5 | 13.78× faster |
| unravel index | 1,024 elements | 14,466.7 | 1,042.0 | 13.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| Output reuse: mean | 8 × 3, float64 | 5,350.0 | 380.0 | 14.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 18,800.5 | 1,300.0 | 14.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 18,400.5 | 1,250.0 | 14.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 19,150.5 | 1,300.0 | 14.73× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,455.1 | 300.0 | 14.85× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,440.0 | 230.0 | 14.96× faster |
| Output reuse: var | 8 × 3, float64 | 11,855.1 | 780.0 | 15.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 22,005.3 | 1,430.0 | 15.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| normalize | 3 elements | 2,389.8 | 152.3 | 15.69× faster |
| argwhere | 3 elements | 2,978.0 | 186.3 | 15.98× faster |
| roll | 1,024 elements | 11,677.2 | 725.5 | 16.10× faster |
| 2D vector normalization | pre-existing rows | 2,446.4 | 150.0 | 16.31× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 349,419.6 | 21,315.3 | 16.39× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,960.0 | 240.0 | 16.50× faster |
| 3D vector normalization | pre-existing rows | 2,527.4 | 153.0 | 16.52× faster |
| Output reuse: std | 8 × 3, float64 | 12,440.2 | 740.0 | 16.81× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,390.1 | 380.0 | 16.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,400.0 | 900.0 | 17.11× faster |
| tile | 3 elements | 3,905.0 | 226.5 | 17.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,700.5 | 900.0 | 17.45× faster |
| nanmin | 3 elements, finite/NaN | 3,228.5 | 180.5 | 17.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 16,150.5 | 900.0 | 17.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,200.0 | 900.0 | 18.00× faster |
| linspace | 3 elements | 5,787.2 | 321.1 | 18.02× faster |
| nanmax | 3 elements, finite/NaN | 3,273.0 | 180.0 | 18.18× faster |
| Output reuse: any | 512 × 3, float64 | 12,945.2 | 710.0 | 18.23× faster |
| roll | 3 elements | 10,714.1 | 578.5 | 18.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,850.5 | 900.0 | 18.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,150.0 | 900.0 | 19.06× faster |
| Array protocol: contains | 3 int64 elements | 2,128.5 | 108.3 | 19.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,750.5 | 900.0 | 19.72× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 18,100.0 | 900.0 | 20.11× faster |
| unique: axis=0, return counts | 512 × 2 | 237,083.2 | 11,625.2 | 20.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,350.0 | 700.0 | 20.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 16,400.0 | 800.0 | 20.50× faster |
| Arguments: unique equal nan | 8 elements | 11,490.2 | 540.0 | 21.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,900.0 | 700.0 | 21.29× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,315.1 | 570.0 | 21.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 15,200.5 | 700.0 | 21.71× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,760.8 | 2,775.1 | 21.89× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,200.3 | 920.0 | 21.96× faster |
| unique: axis=0, return index | 512 × 2 | 250,318.4 | 11,350.1 | 22.05× faster |
| random.randint | 3 elements | 7,048.1 | 317.5 | 22.20× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,670.2 | 570.0 | 22.23× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,405.8 | 2,710.0 | 22.66× faster |
| Arguments: var correction | 8 × 3, float64 | 12,155.1 | 535.0 | 22.72× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,330.9 | 2,695.1 | 22.76× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 274,568.6 | 11,935.1 | 23.01× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,055.2 | 520.0 | 23.18× faster |
| unique: return counts | 8 elements | 11,865.2 | 510.0 | 23.27× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,800.8 | 2,590.1 | 23.86× faster |
| Arguments: std correction | 8 × 3, float64 | 12,920.2 | 530.0 | 24.38× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,745.8 | 2,335.0 | 24.73× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,850.0 | 600.0 | 24.75× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,465.1 | 495.1 | 25.18× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,955.3 | 830.0 | 26.45× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,900.0 | 600.0 | 26.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,950.5 | 600.0 | 26.58× faster |
| unique | 3 elements | 9,800.0 | 364.4 | 26.89× faster |
| Arguments: unique options | 8 elements | 23,375.3 | 840.0 | 27.83× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,420.8 | 1,930.0 | 28.72× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 53,535.8 | 1,860.0 | 28.78× faster |
| isclose | 3 elements | 17,382.7 | 577.5 | 30.10× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,150.5 | 500.0 | 30.30× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,720.8 | 1,870.0 | 30.87× faster |
| std | 3 elements | 11,168.6 | 342.0 | 32.66× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 56,300.8 | 980.0 | 57.45× faster |
| allclose | 3 elements | 19,960.3 | 345.5 | 57.77× faster |
| unique: axis=0, return index | 8 × 2 | 44,995.6 | 720.0 | 62.49× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 63,650.8 | 930.0 | 68.44× faster |
| unique: axis=0, return counts | 8 × 2 | 51,700.7 | 720.1 | 71.80× faster |
| 3D vector cross product | pre-existing rows | 21,993.3 | 161.0 | 136.60× faster |
| cross | 3 elements | 23,402.3 | 164.8 | 142.00× faster |
| Array protocol: repr | 3 int64 elements | 45,176.5 | 212.7 | 212.40× faster |
| coplanar | 4 points | 29,456.4 | 76.0 | 387.58× faster |
| coplanar | 1,024 points | 1,364,233.1 | 1,640.0 | 831.85× faster |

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

# nvarray full benchmark (x86_64, linux)

**2026-12-15 18:57 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1943/1997**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **4.83× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 10,945.1 | 18,180.3 | 1.66× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,785.2 | 21,240.3 | 1.44× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 737.6 | 950.3 | 1.29× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 713.3 | 904.5 | 1.27× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 712.9 | 892.5 | 1.25× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 580.0 | 720.0 | 1.24× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,900.5 | 20,801.0 | 1.23× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 719.5 | 881.3 | 1.22× slower |
| right shift **NumPy wins** | 1,024 elements | 841.0 | 1,016.5 | 1.21× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 590.0 | 710.0 | 1.20× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 788.2 | 948.2 | 1.20× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,900.5 | 20,250.5 | 1.20× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,000.0 | 20,300.0 | 1.19× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 2,850.0 | 1.19× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 764.9 | 907.9 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,900.5 | 21,000.0 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,801.0 | 20,850.5 | 1.17× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 859.3 | 1,005.7 | 1.17× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 20,560.3 | 24,015.3 | 1.17× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 765.0 | 887.0 | 1.16× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 770.3 | 890.6 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,000.0 | 20,800.0 | 1.16× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,324.6 | 7,307.1 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,401.0 | 19,900.0 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,000.0 | 18,100.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 25,200.0 | 28,401.0 | 1.13× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 560.0 | 630.0 | 1.12× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,300.0 | 28,200.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,000.0 | 19,800.0 | 1.10× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 565.0 | 620.0 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,050.0 | 19,800.5 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 26,000.0 | 28,500.5 | 1.10× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,700.0 | 1,860.0 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 26,150.5 | 28,600.0 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,300.0 | 17,800.0 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,000.0 | 19,600.0 | 1.09× slower |
| Output reuse: arcsin **NumPy wins** | 8 × 3, float64 | 580.0 | 630.0 | 1.09× slower |
| vecdot **NumPy wins** | 1,024 elements | 856.0 | 926.5 | 1.08× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 2,050.0 | 1.08× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 713.9 | 769.9 | 1.08× slower |
| Output reuse: left shift **NumPy wins** | 8 × 3, int64 | 810.0 | 870.0 | 1.07× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 560.0 | 600.0 | 1.07× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 770.0 | 820.0 | 1.06× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 19,545.2 | 20,435.3 | 1.05× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 739.7 | 773.2 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 120.0 | 125.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 117.5 | 121.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 120.5 | 124.5 | 1.03× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,455.0 | 1,500.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 117.5 | 121.0 | 1.03× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,010.2 | 17,440.2 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 23,600.0 | 23,700.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 82.5 | 82.6 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 82.4 | 82.4 | same speed |
| Output reuse: log1p | 8 × 3, float64 | 640.0 | 630.0 | 1.02× faster |
| Output reuse: degrees | 8 × 3, float64 | 470.0 | 460.0 | 1.02× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,440.0 | 1,405.0 | 1.02× faster |
| Output reuse: log10 | 8 × 3, float64 | 640.0 | 620.0 | 1.03× faster |
| isfinite | 1,024 elements | 703.5 | 679.5 | 1.04× faster |
| Array method: tolist | 1,024 elements | 25,077.3 | 24,024.3 | 1.04× faster |
| Output reuse: sinh | 8 × 3, float64 | 670.1 | 640.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 110,973.5 | 105,924.4 | 1.05× faster |
| Output reuse: square | 512 × 3, float64 | 860.1 | 820.0 | 1.05× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,480.1 | 1,405.0 | 1.05× faster |
| integer operator.equal | 1,024 elements, int64 | 711.2 | 674.8 | 1.05× faster |
| fmax | 1,024 elements | 886.0 | 838.5 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,175.3 | 20,980.3 | 1.06× faster |
| fmin.different | 1,024 elements | 765.0 | 722.5 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 134,467.3 | 126,025.2 | 1.07× faster |
| left shift | 1,024 elements | 780.1 | 728.9 | 1.07× faster |
| Output reuse: square | 8 × 3, float64 | 450.0 | 420.0 | 1.07× faster |
| power | 1,024 elements | 14,437.2 | 13,405.2 | 1.08× faster |
| logical not | 1,024 elements | 1,160.5 | 1,076.1 | 1.08× faster |
| fmin | 1,024 elements | 876.5 | 810.5 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 266.2 | 245.7 | 1.08× faster |
| pow | 1,024 elements | 14,497.7 | 13,360.2 | 1.09× faster |
| remainder | 3 elements | 413.8 | 379.2 | 1.09× faster |
| Array method: transpose | 3 elements | 310.0 | 283.0 | 1.10× faster |
| random.uniform | 1,024 elements | 8,021.1 | 7,306.6 | 1.10× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,705.1 | 2,460.0 | 1.10× faster |
| power | 3 elements | 458.4 | 416.0 | 1.10× faster |
| integer operator.not equal | 1,024 elements, int64 | 748.3 | 674.5 | 1.11× faster |
| Array method: tolist | 3 elements | 235.3 | 211.8 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 200.0 | 180.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 200.0 | 180.0 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 318.0 | 286.0 | 1.11× faster |
| operator.left shift | 1,024 elements | 806.9 | 723.9 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Output reuse: isnan | 512 × 3, float64 | 760.1 | 680.0 | 1.12× faster |
| mod | 3 elements | 416.7 | 370.8 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| bincount | 1,024 elements | 1,320.0 | 1,173.0 | 1.13× faster |
| Array method: tobytes | 3 elements | 154.8 | 137.5 | 1.13× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,290.1 | 5,580.1 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 108,592.4 | 96,219.8 | 1.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 3,100.0 | 1.13× faster |
| integer multiply | 1,024 elements, int64 | 802.1 | 707.2 | 1.13× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 615.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,480.0 | 2,175.6 | 1.14× faster |
| floor divide | 3 elements | 420.2 | 367.9 | 1.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,800.0 | 1.14× faster |
| divmod | 1,024 elements | 9,325.1 | 8,154.7 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 455.3 | 396.9 | 1.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,000.0 | 12,150.5 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 87,419.7 | 75,866.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 309.5 | 267.0 | 1.16× faster |
| pow | 3 elements | 476.7 | 410.4 | 1.16× faster |
| Output reuse: trunc | 8 × 3, float64 | 460.0 | 395.0 | 1.16× faster |
| Output reuse: cos | 8 × 3, float64 | 550.0 | 470.0 | 1.17× faster |
| Output reuse: sign | 512 × 3, float64 | 1,650.0 | 1,410.0 | 1.17× faster |
| Output reuse: floor divide | 8 × 3, float64 | 880.0 | 750.0 | 1.17× faster |
| Arguments: asarray copy | 512 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| Output reuse: trunc | 512 × 3, float64 | 930.1 | 790.0 | 1.18× faster |
| interp | 1,024 elements | 6,477.6 | 5,484.1 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,920.1 | 2,464.6 | 1.18× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 890.0 | 750.1 | 1.19× faster |
| remainder | 1,024 elements | 7,715.2 | 6,477.2 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 14,700.0 | 12,300.5 | 1.20× faster |
| Output reuse: signbit | 512 × 3, float64 | 720.0 | 600.0 | 1.20× faster |
| Output reuse: arccos | 8 × 3, float64 | 590.0 | 490.0 | 1.20× faster |
| Output reuse: power | 8 × 3, float64 | 1,050.0 | 870.0 | 1.21× faster |
| Output reuse: tan | 8 × 3, float64 | 640.0 | 530.0 | 1.21× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,750.5 | 3,100.0 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,780.0 | 1,470.1 | 1.21× faster |
| Array method: reshape | 1,024 elements | 259.9 | 214.1 | 1.21× faster |
| trunc | 3 elements | 459.5 | 378.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| not equal | 1,024 elements | 622.9 | 507.9 | 1.23× faster |
| Output reuse: logical not | 8 × 3, float64 | 480.0 | 390.0 | 1.23× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,540.0 | 1,250.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| floor divide | 1,024 elements | 8,615.0 | 6,965.0 | 1.24× faster |
| Output reuse: sin | 8 × 3, float64 | 570.0 | 460.1 | 1.24× faster |
| Output reuse: remainder | 8 × 3, float64 | 855.0 | 690.0 | 1.24× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 230.0 | 185.5 | 1.24× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 860.0 | 1.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,840.0 | 3,880.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| mod | 1,024 elements | 8,032.9 | 6,423.5 | 1.25× faster |
| equal | 1,024 elements | 606.6 | 484.2 | 1.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,830.0 | 3,850.1 | 1.25× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,045.0 | 830.0 | 1.26× faster |
| Output reuse: less | 512 × 3, float64 | 1,050.1 | 830.0 | 1.27× faster |
| add | 3 elements | 439.3 | 343.7 | 1.28× faster |
| integer maximum | 1,024 elements, int64 | 724.0 | 565.8 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.5 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| integer minimum | 1,024 elements, int64 | 721.4 | 559.8 | 1.29× faster |
| Output reuse: greater | 512 × 3, float64 | 1,070.0 | 830.0 | 1.29× faster |
| zeros | 1,024 elements | 310.1 | 240.5 | 1.29× faster |
| isinf | 1,024 elements | 691.5 | 535.5 | 1.29× faster |
| less equal | 1,024 elements | 627.2 | 485.6 | 1.29× faster |
| empty | 3 elements | 204.0 | 157.1 | 1.30× faster |
| Output reuse: equal | 512 × 3, float64 | 1,080.0 | 830.0 | 1.30× faster |
| invert | 1,024 elements | 656.1 | 503.5 | 1.30× faster |
| multiply | 1,024 elements | 742.8 | 569.5 | 1.30× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 600.0 | 460.0 | 1.30× faster |
| integer absolute | 1,024 elements, int64 | 682.2 | 521.5 | 1.31× faster |
| Output reuse: rint | 512 × 3, float64 | 845.0 | 640.1 | 1.32× faster |
| less | 1,024 elements | 621.2 | 470.5 | 1.32× faster |
| greater equal | 1,024 elements | 615.5 | 465.5 | 1.32× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,100.0 | 830.0 | 1.33× faster |
| greater | 1,024 elements | 634.1 | 477.5 | 1.33× faster |
| Output reuse: floor | 512 × 3, float64 | 850.0 | 640.0 | 1.33× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,090.0 | 820.0 | 1.33× faster |
| true divide | 1,024 elements | 1,037.1 | 777.4 | 1.33× faster |
| trunc | 1,024 elements | 754.0 | 564.5 | 1.34× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,450.2 | 9,300.1 | 1.34× faster |
| Array method: ravel | 1,024 elements | 187.5 | 139.7 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,540.2 | 9,320.2 | 1.35× faster |
| square | 3 elements | 448.5 | 331.0 | 1.35× faster |
| divide | 1,024 elements | 943.5 | 696.1 | 1.36× faster |
| sqrt | 1,024 elements | 1,274.4 | 937.5 | 1.36× faster |
| logical xor | 1,024 elements | 1,600.5 | 1,171.9 | 1.37× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,225.1 | 8,950.2 | 1.37× faster |
| zeros | 3 elements | 204.0 | 149.2 | 1.37× faster |
| Array method: ravel | 3 elements | 187.8 | 137.2 | 1.37× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,010.1 | 735.0 | 1.37× faster |
| empty | 1,024 elements | 244.7 | 177.8 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,080.0 | 780.0 | 1.38× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 440.0 | 1.39× faster |
| where(condition): 1d | 8 elements | 430.0 | 310.0 | 1.39× faster |
| fromiter | 1,024 elements | 20,937.3 | 15,092.2 | 1.39× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 76,111.0 | 54,725.8 | 1.39× faster |
| nvarray | 3 elements | 206.5 | 147.6 | 1.40× faster |
| logical and | 1,024 elements | 1,706.4 | 1,218.6 | 1.40× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,530.1 | 2,520.1 | 1.40× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,350.0 | 1,670.0 | 1.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 2,700.0 | 1.41× faster |
| Array method: reshape | 3 elements | 260.9 | 185.3 | 1.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,800.0 | 4,800.5 | 1.42× faster |
| Output reuse: radians | 8 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 785.1 | 550.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: empty like shape | 8 × 3, float64 | 500.0 | 350.0 | 1.43× faster |
| Output reuse: isfinite | 512 × 3, float64 | 800.0 | 560.0 | 1.43× faster |
| isnan | 1,024 elements | 615.0 | 429.0 | 1.43× faster |
| squeeze | 1 × 3 | 360.0 | 251.0 | 1.43× faster |
| concatenate | 1,024 elements | 1,099.0 | 764.5 | 1.44× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 780.0 | 540.0 | 1.44× faster |
| float64 | scalar 1,024 | 201.0 | 139.0 | 1.45× faster |
| Arguments: fromiter count | 512 Python integers | 10,860.1 | 7,510.1 | 1.45× faster |
| flip | 3 elements | 553.5 | 382.5 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,650.0 | 3,200.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,100.0 | 1.45× faster |
| multiply | 3 elements | 399.6 | 274.6 | 1.46× faster |
| integer abs | 1,024 elements, int64 | 693.4 | 476.2 | 1.46× faster |
| subtract | 3 elements | 400.6 | 273.7 | 1.46× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,710.0 | 1,850.1 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 3,000.0 | 1.47× faster |
| concatenate | 3 elements | 677.0 | 458.5 | 1.48× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 770.0 | 520.0 | 1.48× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,350.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 930.0 | 620.0 | 1.50× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 69,655.9 | 46,405.6 | 1.50× faster |
| true divide | 3 elements | 396.6 | 263.7 | 1.50× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,670.0 | 1,110.0 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,400.0 | 930.0 | 1.51× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,720.1 | 1,140.0 | 1.51× faster |
| sign | 1,024 elements | 1,247.6 | 825.8 | 1.51× faster |
| Arguments: astype dtype | 8 × 3, float64 | 440.1 | 290.0 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,265.0 | 830.0 | 1.52× faster |
| add | 1,024 elements | 957.9 | 628.4 | 1.52× faster |
| random.seed | seed value | 1,644.5 | 1,078.5 | 1.52× faster |
| Array method: flatten | 3 elements | 289.0 | 189.5 | 1.53× faster |
| Output reuse: concatenate | 8 × 3, float64 | 900.0 | 590.0 | 1.53× faster |
| integer operator.multiply | 1,024 elements, int64 | 931.5 | 610.5 | 1.53× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,780.0 | 1,820.0 | 1.53× faster |
| Arguments: take clip | 512 × 3, float64 | 2,790.0 | 1,825.0 | 1.53× faster |
| flip | 1,024 elements | 588.0 | 383.5 | 1.53× faster |
| subtract | 1,024 elements | 817.4 | 533.1 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 2,800.0 | 1.54× faster |
| Array method: prod | 1,024 elements | 1,932.5 | 1,256.0 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,850.5 | 1,200.0 | 1.54× faster |
| maximum | 1,024 elements | 721.5 | 467.4 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,160.0 | 750.0 | 1.55× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| degrees | 3 elements | 371.5 | 239.4 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 1,165.0 | 750.0 | 1.55× faster |
| Array method: astype | 1,024 elements | 870.7 | 559.7 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,050.5 | 2,600.0 | 1.56× faster |
| hypot | 1,024 elements | 9,562.9 | 6,124.2 | 1.56× faster |
| Output reuse: ceil | 512 × 3, float64 | 1,015.0 | 650.0 | 1.56× faster |
| Output reuse: negative | 512 × 3, float64 | 890.1 | 570.0 | 1.56× faster |
| Array method: copy | 3 elements | 285.5 | 182.7 | 1.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,350.0 | 4,700.0 | 1.56× faster |
| float64 | scalar 3 | 213.0 | 136.0 | 1.57× faster |
| unique | 1,024 elements | 15,460.2 | 9,865.5 | 1.57× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,650.0 | 2,960.1 | 1.57× faster |
| divide | 3 elements | 394.8 | 251.3 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,540.0 | 980.0 | 1.57× faster |
| signbit | 1,024 elements | 636.5 | 404.0 | 1.58× faster |
| minimum | 1,024 elements | 727.1 | 461.1 | 1.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 3,350.5 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| deg2rad | 3 elements | 377.5 | 238.2 | 1.58× faster |
| Output reuse: invert | 512 × 3, int64 | 840.0 | 530.0 | 1.58× faster |
| floor | 1,024 elements | 681.2 | 428.8 | 1.59× faster |
| array | 3 elements | 355.7 | 223.7 | 1.59× faster |
| Output reuse: divide | 512 × 3, float64 | 1,940.1 | 1,220.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 2,700.0 | 1.59× faster |
| 3D vector subtraction | pre-existing rows | 436.1 | 273.8 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,300.5 | 2,700.0 | 1.59× faster |
| Output reuse: divide | 8 × 3, float64 | 685.0 | 430.0 | 1.59× faster |
| integer operator.absolute | 1,024 elements, int64 | 742.4 | 465.6 | 1.59× faster |
| Arguments: bincount weights | 8 elements | 590.0 | 370.0 | 1.59× faster |
| iterable | 3 elements | 189.5 | 118.5 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,200.0 | 750.0 | 1.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,360.0 | 850.0 | 1.60× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,010.0 | 630.0 | 1.60× faster |
| Arguments: transpose axes | 512 × 3, float64 | 690.0 | 430.0 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 900.0 | 560.0 | 1.61× faster |
| Output reuse: isfinite | 8 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| iterable | 1,024 elements | 186.5 | 116.0 | 1.61× faster |
| sqrt out | 512 elements | 1,030.0 | 640.0 | 1.61× faster |
| 2D vector subtraction | pre-existing rows | 434.3 | 269.6 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 1,800.0 | 1.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,370.0 | 850.1 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.5 | 900.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,600.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,300.0 | 1.62× faster |
| Arguments: empty like shape | 512 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 363.0 | 224.0 | 1.62× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 425.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,220.0 | 750.0 | 1.63× faster |
| Arguments: transpose axes | 8 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,450.0 | 890.0 | 1.63× faster |
| arctan2 | 3 elements | 482.3 | 295.6 | 1.63× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,280.1 | 2,620.0 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| Output reuse: abs | 512 × 3, float64 | 950.0 | 580.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,000.0 | 6,100.0 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,845.1 | 1,730.0 | 1.64× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,400.1 | 3,282.6 | 1.65× faster |
| where(condition): 1d | 512 elements | 1,470.0 | 890.0 | 1.65× faster |
| ceil | 1,024 elements | 689.7 | 417.4 | 1.65× faster |
| absolute | 1,024 elements | 696.1 | 421.2 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,600.0 | 1.65× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 580.0 | 350.0 | 1.66× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,300.0 | 3,800.0 | 1.66× faster |
| take | 1,024 elements | 2,443.5 | 1,473.0 | 1.66× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,745.0 | 2,860.1 | 1.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,350.0 | 1.66× faster |
| integer subtract | 1,024 elements, int64 | 697.0 | 419.9 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,346.0 | 41,550.5 | 1.67× faster |
| atleast 1d | 3 elements | 383.0 | 229.0 | 1.67× faster |
| rad2deg | 3 elements | 382.4 | 228.3 | 1.67× faster |
| log1p | 1,024 elements | 6,866.1 | 4,099.1 | 1.68× faster |
| abs | 1,024 elements | 698.6 | 415.7 | 1.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,935.1 | 1,150.1 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 6,000.0 | 1.68× faster |
| frombuffer.writable | 1,024 elements | 301.5 | 179.0 | 1.68× faster |
| radians | 3 elements | 376.7 | 223.5 | 1.69× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| integer add | 1,024 elements, int64 | 703.6 | 416.4 | 1.69× faster |
| Output reuse: add | 8 × 3, float64 | 710.0 | 420.0 | 1.69× faster |
| Output reuse: multiply | 8 × 3, float64 | 710.0 | 420.0 | 1.69× faster |
| square | 1,024 elements | 808.5 | 477.5 | 1.69× faster |
| frombuffer.writable | 3 elements | 304.0 | 179.5 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,900.0 | 2,300.0 | 1.70× faster |
| Array method: max | 1,024 elements | 856.1 | 504.2 | 1.70× faster |
| Output reuse: log2 | 512 × 3, float64 | 8,070.1 | 4,750.0 | 1.70× faster |
| 3D vector component-wise multiplication | pre-existing rows | 433.4 | 255.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 3,000.0 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 796.8 | 468.2 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,300.0 | 3,700.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,700.0 | 1.70× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 2,050.0 | 1.71× faster |
| 2D vector addition | pre-existing rows | 441.8 | 258.7 | 1.71× faster |
| bitwise and | 1,024 elements | 722.4 | 423.0 | 1.71× faster |
| not equal | 3 elements | 413.7 | 240.3 | 1.72× faster |
| Array method: min | 1,024 elements | 881.5 | 511.9 | 1.72× faster |
| logical xor | 3 elements | 402.0 | 233.2 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,000.5 | 5,800.0 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 816.6 | 473.5 | 1.72× faster |
| Output reuse: rint | 8 × 3, float64 | 440.0 | 255.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,200.0 | 5,900.0 | 1.73× faster |
| 2D vector component-wise multiplication | pre-existing rows | 440.3 | 254.4 | 1.73× faster |
| Output reuse: sign | 8 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,201.0 | 12,800.0 | 1.73× faster |
| Output reuse: vecdot | 8 × 3, float64 | 920.0 | 530.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| logical or | 3 elements | 403.8 | 231.7 | 1.74× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 394.5 | 226.2 | 1.74× faster |
| Output reuse: round | 512 × 3, float64 | 2,130.0 | 1,220.0 | 1.75× faster |
| fmax | 3 elements | 500.5 | 286.5 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 32,750.5 | 18,690.3 | 1.75× faster |
| 2D vector component-wise division | pre-existing rows | 432.7 | 246.7 | 1.75× faster |
| 3D vector addition | pre-existing rows | 438.7 | 250.0 | 1.75× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 450.0 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 794.9 | 452.2 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: invert | 8 × 3, int64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,310.0 | 740.0 | 1.77× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 76,326.0 | 42,980.5 | 1.78× faster |
| sin | 3 elements | 386.8 | 217.8 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,900.0 | 12,300.0 | 1.78× faster |
| equal | 3 elements | 408.2 | 229.0 | 1.78× faster |
| rint | 1,024 elements | 774.5 | 434.0 | 1.78× faster |
| integer less equal | 3 elements, int64 | 371.4 | 208.1 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 3D vector component-wise division | pre-existing rows | 426.8 | 239.0 | 1.79× faster |
| nvarray | 1,024 elements | 369.5 | 206.9 | 1.79× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 590.0 | 330.0 | 1.79× faster |
| log2 | 1,024 elements | 5,696.6 | 3,181.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,750.0 | 12,700.0 | 1.79× faster |
| integer power | 3 elements, int64 | 434.6 | 242.1 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.5 | 2,200.0 | 1.80× faster |
| copysign | 3 elements | 465.5 | 259.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 2,500.0 | 1.80× faster |
| Output reuse: abs | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,500.0 | 12,450.0 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Output reuse: fabs | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| sin out | 8 elements | 570.0 | 315.0 | 1.81× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,050.0 | 1.81× faster |
| var | 1,024 elements | 13,561.2 | 7,473.6 | 1.81× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,145.2 | 6,690.1 | 1.82× faster |
| Array method: astype | 3 elements | 377.1 | 207.7 | 1.82× faster |
| bincount | 3 elements | 420.5 | 231.5 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,200.0 | 1.82× faster |
| in-place power | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,100.5 | 12,700.0 | 1.82× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 7,800.0 | 1.82× faster |
| round.decimals | 1,024 elements | 4,818.6 | 2,642.0 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 7,950.0 | 1.82× faster |
| bitwise or | 1,024 elements | 740.9 | 406.0 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,500.0 | 3,550.5 | 1.83× faster |
| Output reuse: log | 512 × 3, float64 | 7,680.1 | 4,190.1 | 1.83× faster |
| var | 3 elements | 11,446.2 | 6,243.6 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,800.0 | 1.83× faster |
| Output reuse: ceil | 8 × 3, float64 | 495.0 | 270.0 | 1.83× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,360.0 | 740.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,150.0 | 2,800.0 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,600.0 | 2,500.0 | 1.84× faster |
| integer not equal | 3 elements, int64 | 461.0 | 250.2 | 1.84× faster |
| integer mod | 3 elements, int64 | 397.8 | 215.8 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,800.5 | 2,600.0 | 1.85× faster |
| integer negative | 1,024 elements, int64 | 620.9 | 336.2 | 1.85× faster |
| repeat | 1,024 elements | 2,901.5 | 1,570.5 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,300.0 | 9,900.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,700.0 | 1.85× faster |
| around.decimals | 1,024 elements | 4,783.1 | 2,578.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| arange | 3 elements | 470.8 | 252.9 | 1.86× faster |
| fabs | 3 elements | 443.5 | 238.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| Array protocol: unpickle | 3 int64 elements | 5,058.2 | 2,701.4 | 1.87× faster |
| bitwise xor | 1,024 elements | 739.0 | 394.3 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 750.0 | 400.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,450.0 | 10,900.0 | 1.88× faster |
| atleast 2d | 1,024 elements | 644.5 | 343.5 | 1.88× faster |
| empty like | 3 elements | 367.0 | 195.5 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,700.0 | 2,500.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| atleast 2d | 3 elements | 643.0 | 341.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,000.0 | 10,601.0 | 1.89× faster |
| fmin | 3 elements | 506.0 | 268.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,250.0 | 12,800.0 | 1.89× faster |
| right shift | 3 elements | 393.9 | 206.4 | 1.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 31,320.4 | 16,385.2 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,800.0 | 11,900.0 | 1.92× faster |
| integer less | 3 elements, int64 | 407.4 | 212.5 | 1.92× faster |
| bitwise and | 3 elements | 429.3 | 223.9 | 1.92× faster |
| linalg.norm | 1,024 elements | 2,089.9 | 1,089.9 | 1.92× faster |
| matmul | 1,024 elements | 993.8 | 518.2 | 1.92× faster |
| floor | 3 elements | 397.9 | 207.4 | 1.92× faster |
| integer equal | 3 elements, int64 | 491.0 | 255.8 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,600.0 | 1.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,200.0 | 2,700.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,100.5 | 12,500.0 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,250.0 | 2,200.0 | 1.93× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,490.2 | 5,430.0 | 1.93× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,455.1 | 4,890.1 | 1.93× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,210.0 | 2,690.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,600.0 | 1.94× faster |
| rint | 3 elements | 430.5 | 222.0 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,200.0 | 9,900.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,700.0 | 5,000.0 | 1.94× faster |
| normalize | 1,024 elements | 3,314.7 | 1,708.6 | 1.94× faster |
| Arguments: take clip | 8 × 3, float64 | 1,360.0 | 700.0 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| arccos | 3 elements | 389.3 | 200.1 | 1.95× faster |
| bitwise or | 3 elements | 398.7 | 204.7 | 1.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 32,040.4 | 16,410.2 | 1.95× faster |
| integer greater | 3 elements, int64 | 403.5 | 206.4 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.5 | 2,300.0 | 1.96× faster |
| fromiter | 3 elements | 778.0 | 397.5 | 1.96× faster |
| frombuffer | 1,024 elements | 345.5 | 176.5 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,400.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,400.0 | 1.96× faster |
| maximum | 3 elements | 413.3 | 210.9 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,500.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 2,500.0 | 1.96× faster |
| Output reuse: isnan | 8 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| frombuffer | 3 elements | 345.0 | 176.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| sqrt out | 8 elements | 510.0 | 260.0 | 1.96× faster |
| hypot | 3 elements | 416.3 | 212.0 | 1.96× faster |
| integer remainder | 3 elements, int64 | 463.0 | 235.7 | 1.96× faster |
| integer floor divide | 3 elements, int64 | 453.4 | 230.8 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 583.5 | 296.5 | 1.97× faster |
| integer multiply | 3 elements, int64 | 391.8 | 198.9 | 1.97× faster |
| greater | 3 elements | 423.0 | 214.7 | 1.97× faster |
| integer add | 3 elements, int64 | 395.9 | 200.9 | 1.97× faster |
| cos | 3 elements | 390.6 | 198.0 | 1.97× faster |
| where(condition): 2d | 8 × 2 | 750.0 | 380.0 | 1.97× faster |
| Output reuse: stack | 512 × 3, float64 | 8,190.1 | 4,140.1 | 1.98× faster |
| logical and | 3 elements | 425.3 | 214.8 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,400.0 | 10,800.0 | 1.98× faster |
| ndim | 1,024 elements | 284.5 | 143.5 | 1.98× faster |
| arcsinh | 3 elements | 475.0 | 239.5 | 1.98× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,350.0 | 680.0 | 1.99× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 32,655.4 | 16,435.2 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,101.0 | 9,600.0 | 1.99× faster |
| integer subtract | 3 elements, int64 | 403.1 | 202.4 | 1.99× faster |
| ndim | 3 elements | 285.0 | 143.0 | 1.99× faster |
| integer operator.add | 1,024 elements, int64 | 831.8 | 417.1 | 1.99× faster |
| sinh | 3 elements | 479.0 | 240.0 | 2.00× faster |
| integer greater equal | 3 elements, int64 | 414.6 | 207.6 | 2.00× faster |
| expm1 | 1,024 elements | 5,590.1 | 2,797.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 850.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| integer absolute | 3 elements, int64 | 363.0 | 181.5 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,600.5 | 4,800.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.5 | 950.0 | 2.00× faster |
| integer operator.power | 3 elements, int64 | 464.4 | 232.1 | 2.00× faster |
| log1p | 3 elements | 453.0 | 225.0 | 2.01× faster |
| minimum | 3 elements | 410.5 | 203.6 | 2.02× faster |
| integer operator.power | 1,024 elements, int64 | 2,242.2 | 1,110.8 | 2.02× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,165.2 | 6,025.1 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,300.0 | 5,100.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,401.0 | 10,100.0 | 2.02× faster |
| sign | 3 elements | 390.3 | 193.2 | 2.02× faster |
| log | 1,024 elements | 5,458.6 | 2,702.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,250.0 | 2,100.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,250.5 | 2,100.0 | 2.02× faster |
| isscalar | 3 elements | 826.0 | 408.0 | 2.02× faster |
| bitwise xor | 3 elements | 409.5 | 202.1 | 2.03× faster |
| integer abs | 3 elements, int64 | 364.2 | 179.5 | 2.03× faster |
| logical or | 1,024 elements | 1,591.9 | 783.8 | 2.03× faster |
| ceil | 3 elements | 417.1 | 205.2 | 2.03× faster |
| integer positive | 3 elements, int64 | 372.3 | 183.0 | 2.03× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,212.9 | 4,035.9 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| left shift | 3 elements | 417.1 | 204.5 | 2.04× faster |
| isscalar | 1,024 elements | 831.5 | 407.5 | 2.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 14,700.0 | 7,200.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,350.5 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,450.1 | 710.0 | 2.04× faster |
| where(condition): 2d | 512 × 2 | 5,270.1 | 2,580.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| invert | 3 elements | 377.5 | 184.3 | 2.05× faster |
| squeeze | 1 × 16 × 64 | 360.5 | 176.0 | 2.05× faster |
| log | 3 elements | 459.0 | 224.0 | 2.05× faster |
| arctan | 3 elements | 429.5 | 209.5 | 2.05× faster |
| bitwise invert | 3 elements | 379.3 | 184.8 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 900.0 | 2.06× faster |
| bitwise not | 3 elements | 378.5 | 184.0 | 2.06× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,600.5 | 6,600.0 | 2.06× faster |
| exp | 3 elements | 437.0 | 212.0 | 2.06× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 800.0 | 2.06× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.5 | 3,000.0 | 2.07× faster |
| operator.xor | 1,024 elements | 799.6 | 386.8 | 2.07× faster |
| tan | 3 elements | 421.0 | 203.4 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,300.5 | 9,800.0 | 2.07× faster |
| empty like | 1,024 elements | 388.5 | 187.5 | 2.07× faster |
| integer mod | 1,024 elements, int64 | 7,986.9 | 3,854.0 | 2.07× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,780.0 | 1,340.0 | 2.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 16,600.0 | 8,000.0 | 2.08× faster |
| in-place mod | 1,024 elements | 8,300.0 | 4,000.0 | 2.08× faster |
| integer operator.negative | 1,024 elements, int64 | 703.4 | 338.9 | 2.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,825.1 | 4,250.1 | 2.08× faster |
| copy | 3 elements | 521.5 | 251.0 | 2.08× faster |
| greater equal | 3 elements | 427.6 | 205.0 | 2.09× faster |
| integer minimum | 3 elements, int64 | 403.5 | 193.4 | 2.09× faster |
| arcsin | 3 elements | 479.0 | 229.0 | 2.09× faster |
| size | 3 elements | 327.5 | 156.5 | 2.09× faster |
| dot | 1,024 elements | 748.6 | 357.6 | 2.09× faster |
| log10 | 3 elements | 478.5 | 228.5 | 2.09× faster |
| size | 1,024 elements | 328.0 | 156.5 | 2.10× faster |
| arange | 1,024 elements | 753.7 | 359.6 | 2.10× faster |
| Output reuse: hypot | 8 × 3, float64 | 860.0 | 410.0 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,500.0 | 12,150.0 | 2.10× faster |
| integer operator.invert | 1,024 elements, int64 | 681.9 | 324.8 | 2.10× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 3,000.0 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,640.0 | 780.0 | 2.10× faster |
| integer maximum | 3 elements, int64 | 406.9 | 193.5 | 2.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,700.0 | 2.11× faster |
| expm1 | 3 elements | 456.5 | 216.5 | 2.11× faster |
| bitwise invert | 1,024 elements | 641.6 | 304.0 | 2.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,100.0 | 11,401.0 | 2.11× faster |
| diagonal | 1 × 3 | 902.0 | 426.5 | 2.11× faster |
| less equal | 3 elements | 441.0 | 208.5 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 850.0 | 2.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 330.0 | 2.12× faster |
| integer negative | 3 elements, int64 | 387.5 | 182.5 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 800.0 | 2.12× faster |
| diagonal | 32 × 32 | 929.0 | 436.5 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| integer divmod | 3 elements, int64 | 1,130.9 | 530.4 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,500.5 | 2.13× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,410.2 | 4,410.0 | 2.13× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,605.0 | 1,220.0 | 2.14× faster |
| 2D vector unary plus | pre-existing rows | 395.7 | 185.2 | 2.14× faster |
| Array method: flatten | 1,024 elements | 505.2 | 236.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,500.5 | 4,900.0 | 2.14× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,300.0 | 9,000.5 | 2.14× faster |
| operator.divmod | 3 elements | 993.8 | 463.3 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.0 | 4,800.0 | 2.15× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,352.8 | 630.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| isinf | 3 elements | 439.5 | 204.0 | 2.15× faster |
| arccos | 1,024 elements | 6,804.3 | 3,156.4 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,550.5 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.5 | 2,550.5 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D vector absolute value | pre-existing rows | 380.3 | 176.2 | 2.16× faster |
| less | 3 elements | 409.6 | 189.7 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 940.0 | 435.0 | 2.16× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,650.1 | 2,610.0 | 2.16× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,750.1 | 1,270.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.5 | 2,400.0 | 2.17× faster |
| 3D vector absolute value | pre-existing rows | 379.5 | 175.0 | 2.17× faster |
| Array method: copy | 1,024 elements | 511.0 | 235.6 | 2.17× faster |
| negative | 1,024 elements | 696.3 | 320.7 | 2.17× faster |
| log2 | 3 elements | 466.0 | 214.5 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,300.0 | 2.17× faster |
| fmin.different | 3 elements | 447.0 | 205.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,450.0 | 9,400.0 | 2.18× faster |
| 3D vector unary plus | pre-existing rows | 401.4 | 184.5 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,250.5 | 2.18× faster |
| sqrt | 3 elements | 385.0 | 176.5 | 2.18× faster |
| column stack | 1,024 elements | 3,125.0 | 1,432.5 | 2.18× faster |
| integer true divide | 1,024 elements, int64 | 2,782.2 | 1,274.3 | 2.18× faster |
| Output reuse: clip | 512 × 3, float64 | 3,615.0 | 1,655.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,050.5 | 4,600.0 | 2.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 47,850.5 | 21,900.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,900.5 | 9,100.0 | 2.19× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.5 | 800.0 | 2.19× faster |
| integer operator.greater | 3 elements, int64 | 463.5 | 211.6 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 7,300.0 | 2.19× faster |
| integer power | 1,024 elements, int64 | 2,328.7 | 1,061.8 | 2.19× faster |
| bitwise not | 1,024 elements | 662.2 | 301.9 | 2.19× faster |
| integer divide | 1,024 elements, int64 | 2,493.7 | 1,134.8 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,500.0 | 11,600.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,400.0 | 8,800.0 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,700.0 | 12,100.0 | 2.21× faster |
| random.randint | 1,024 elements | 13,727.2 | 6,215.6 | 2.21× faster |
| isnan | 3 elements | 413.0 | 187.0 | 2.21× faster |
| absolute | 3 elements | 387.7 | 175.5 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 46,450.5 | 21,000.0 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,000.0 | 11,300.5 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,870.1 | 2,200.0 | 2.21× faster |
| signbit | 3 elements | 438.5 | 198.0 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,550.5 | 700.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,600.0 | 9,300.0 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,300.0 | 2.22× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 320.0 | 2.22× faster |
| interp.periodic | 1,024 elements | 38,222.5 | 17,210.2 | 2.22× faster |
| nonzero | 1,024 elements | 3,194.5 | 1,438.0 | 2.22× faster |
| abs | 3 elements | 389.7 | 175.4 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 450.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.5 | 1,800.0 | 2.22× faster |
| arcsin | 1,024 elements | 6,501.6 | 2,925.0 | 2.22× faster |
| logical not | 3 elements | 373.4 | 167.9 | 2.22× faster |
| squared length | 1,024 elements | 791.5 | 355.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,300.0 | 10,000.0 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 850.5 | 2.23× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,520.0 | 2,470.0 | 2.23× faster |
| operator.right shift | 3 elements | 444.5 | 198.7 | 2.24× faster |
| arctan | 1,024 elements | 6,494.6 | 2,901.5 | 2.24× faster |
| integer operator.remainder | 1,024 elements, int64 | 10,920.6 | 4,875.8 | 2.24× faster |
| integer operator.greater equal | 3 elements, int64 | 459.0 | 204.9 | 2.24× faster |
| integer operator.not equal | 3 elements, int64 | 464.6 | 206.5 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,200.5 | 11,200.0 | 2.25× faster |
| integer operator.equal | 3 elements, int64 | 460.5 | 204.6 | 2.25× faster |
| integer operator.bitwise and | 3 elements, int64 | 496.1 | 219.8 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,100.5 | 12,000.0 | 2.26× faster |
| squared distance | 1,024 elements | 1,869.0 | 827.4 | 2.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,300.0 | 2.26× faster |
| integer operator.less | 3 elements, int64 | 474.7 | 209.9 | 2.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,300.0 | 1,900.0 | 2.26× faster |
| Array protocol: pickle | 3 int64 elements | 7,647.0 | 3,376.0 | 2.27× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 750.5 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 750.5 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,610.0 | 710.0 | 2.27× faster |
| isfinite | 3 elements | 461.5 | 203.5 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,050.5 | 10,600.0 | 2.27× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,650.2 | 4,250.0 | 2.27× faster |
| Output reuse: cos | 512 × 3, float64 | 8,970.1 | 3,950.0 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,000.0 | 2,200.0 | 2.27× faster |
| integer operator.bitwise or | 3 elements, int64 | 471.1 | 206.8 | 2.28× faster |
| Output reuse: exp | 512 × 3, float64 | 7,590.1 | 3,330.1 | 2.28× faster |
| positive | 3 elements | 374.6 | 164.0 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| 2D vector negation | pre-existing rows | 427.9 | 186.7 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,800.0 | 3,400.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| operator.left shift | 3 elements | 454.1 | 197.9 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 482.2 | 209.7 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,400.5 | 9,300.0 | 2.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,600.0 | 3,300.5 | 2.30× faster |
| operator.xor | 3 elements | 460.0 | 199.6 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,700.0 | 5,500.0 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,200.0 | 9,600.5 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,400.0 | 3,200.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,300.0 | 10,500.0 | 2.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 13,900.0 | 6,000.0 | 2.32× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,762.8 | 1,191.5 | 2.32× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 720.0 | 310.0 | 2.32× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,790.0 | 770.0 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,201.0 | 10,400.0 | 2.33× faster |
| 3D vector negation | pre-existing rows | 428.1 | 183.8 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,600.5 | 9,700.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 700.0 | 300.0 | 2.33× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,410.0 | 1,460.0 | 2.34× faster |
| operator.floordiv | 3 elements | 456.0 | 195.2 | 2.34× faster |
| Output reuse: fmax | 8 × 3, float64 | 750.0 | 320.0 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,700.5 | 10,100.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,300.0 | 2.35× faster |
| Arguments: tobytes order | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,400.0 | 7,400.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,550.0 | 11,700.5 | 2.35× faster |
| integer operator.positive | 3 elements, int64 | 422.4 | 179.3 | 2.36× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,720.0 | 730.0 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 700.0 | 2.36× faster |
| integer operator.negative | 3 elements, int64 | 424.2 | 179.9 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,250.5 | 1,800.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,500.0 | 2.37× faster |
| integer operator.absolute | 3 elements, int64 | 418.4 | 176.6 | 2.37× faster |
| operator.matmul | 1,024 elements | 909.5 | 383.0 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,350.0 | 7,300.0 | 2.38× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,800.0 | 5,800.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,600.0 | 2.38× faster |
| integer operator.subtract | 3 elements, int64 | 507.4 | 212.6 | 2.39× faster |
| integer operator.invert | 3 elements, int64 | 426.2 | 178.5 | 2.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.5 | 1,800.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| Output reuse: round | 8 × 3, float64 | 1,390.0 | 580.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| array split | 1,024 elements | 9,234.6 | 3,837.6 | 2.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,200.0 | 3,400.0 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,401.0 | 9,700.0 | 2.41× faster |
| Output reuse: take | 512 × 3, float64 | 4,255.0 | 1,760.0 | 2.42× faster |
| arcsinh | 1,024 elements | 18,490.2 | 7,642.6 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,340.0 | 960.0 | 2.44× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,800.0 | 7,300.0 | 2.44× faster |
| random.rand | 3 elements | 704.0 | 288.5 | 2.44× faster |
| integer remainder | 1,024 elements, int64 | 10,313.1 | 4,225.6 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| Array method: all | 1,024 elements | 1,764.2 | 721.2 | 2.45× faster |
| integer operator.less equal | 3 elements, int64 | 472.1 | 192.7 | 2.45× faster |
| integer pow | 1,024 elements, int64 | 2,760.0 | 1,126.2 | 2.45× faster |
| integer operator.multiply | 3 elements, int64 | 497.6 | 202.7 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.5 | 2,300.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,150.5 | 2,500.0 | 2.46× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,510.0 | 1,020.1 | 2.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 650.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.5 | 1,950.0 | 2.46× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 280.0 | 2.46× faster |
| Output reuse: less | 8 × 3, float64 | 690.0 | 280.0 | 2.46× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,500.5 | 7,100.0 | 2.46× faster |
| divmod | 3 elements | 988.1 | 400.8 | 2.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,500.5 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| inner | 1,024 elements | 999.5 | 404.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,450.0 | 2,200.0 | 2.48× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,450.5 | 2,200.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,280.0 | 920.0 | 2.48× faster |
| exp | 1,024 elements | 5,570.1 | 2,246.5 | 2.48× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 270.0 | 2.48× faster |
| integer true divide | 3 elements, int64 | 1,126.0 | 452.3 | 2.49× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,740.1 | 1,100.0 | 2.49× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 900.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,001.0 | 2,000.0 | 2.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,800.0 | 6,700.0 | 2.51× faster |
| copysign | 1,024 elements | 1,372.5 | 545.5 | 2.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,500.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,550.5 | 2,200.0 | 2.52× faster |
| bool | scalar 1,024 | 296.5 | 117.5 | 2.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,050.5 | 2,000.0 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 750.0 | 2.53× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,230.0 | 880.0 | 2.53× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 280.0 | 2.54× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 280.0 | 2.54× faster |
| shape | 1,024 elements | 302.0 | 119.0 | 2.54× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,501.0 | 6,500.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,200.0 | 2.55× faster |
| Output reuse: sin | 512 × 3, float64 | 9,455.1 | 3,710.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,200.0 | 3,200.0 | 2.56× faster |
| column stack | 3 elements | 1,928.5 | 752.5 | 2.56× faster |
| shape | 3 elements | 302.5 | 118.0 | 2.56× faster |
| reshape | 1,024 elements | 883.0 | 344.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| cumprod | 1,024 elements | 5,724.7 | 2,221.7 | 2.58× faster |
| sin out | 512 elements | 4,060.0 | 1,570.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.0 | 3,750.5 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,900.0 | 3,050.0 | 2.59× faster |
| split | 1,024 elements | 10,406.6 | 4,012.6 | 2.59× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,350.2 | 4,760.1 | 2.59× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 285.0 | 2.60× faster |
| integer operator.add | 3 elements, int64 | 527.4 | 202.9 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| negative | 3 elements | 423.6 | 162.7 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 3,800.0 | 2.61× faster |
| flatnonzero | 1,024 elements | 3,958.6 | 1,517.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,750.0 | 2,200.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| operator.divmod | 1,024 elements | 9,492.8 | 3,612.6 | 2.63× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 270.0 | 2.63× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,480.1 | 1,700.1 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 7,200.0 | 2.64× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,810.0 | 1,440.0 | 2.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,700.0 | 9,300.0 | 2.66× faster |
| bool | scalar 3 | 305.5 | 115.0 | 2.66× faster |
| result type | 3 elements | 296.0 | 111.4 | 2.66× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,050.5 | 3,400.0 | 2.66× faster |
| Arguments: interp period | 512 elements | 18,115.2 | 6,795.1 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| where | 1,024 elements | 2,019.9 | 756.4 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,500.5 | 7,300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,350.0 | 2,000.0 | 2.68× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 750.0 | 280.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,360.0 | 880.0 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,700.0 | 1,750.5 | 2.68× faster |
| Array method: prod | 3 elements | 783.0 | 291.5 | 2.69× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,100.5 | 7,100.0 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,501.0 | 7,600.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,000.5 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,100.0 | 3,000.5 | 2.70× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,080.1 | 400.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,450.5 | 9,050.5 | 2.70× faster |
| nonzero | 3 elements | 720.5 | 266.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| copy | 1,024 elements | 868.0 | 319.5 | 2.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| vstack | 1,024 elements | 3,055.0 | 1,123.0 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,550.0 | 1,300.0 | 2.73× faster |
| argmax | 1,024 elements | 1,595.5 | 584.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,700.5 | 9,400.5 | 2.73× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,875.1 | 1,050.0 | 2.74× faster |
| nanmax | 1,024 elements, finite/NaN | 3,708.5 | 1,349.0 | 2.75× faster |
| integer pow | 3 elements, int64 | 645.5 | 234.8 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| nanmin | 1,024 elements, finite/NaN | 3,716.0 | 1,349.0 | 2.75× faster |
| array split | 3 elements | 8,338.6 | 3,027.0 | 2.75× faster |
| integer divmod | 1,024 elements, int64 | 12,752.2 | 4,622.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,390.0 | 865.1 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| Array method: min | 3 elements | 626.0 | 226.4 | 2.77× faster |
| operator.floordiv | 1,024 elements | 7,818.7 | 2,824.4 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| integer divide | 3 elements, int64 | 910.0 | 328.5 | 2.77× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,400.0 | 7,000.0 | 2.77× faster |
| log10 | 1,024 elements | 8,628.1 | 3,107.5 | 2.78× faster |
| prod | 1,024 elements | 3,061.5 | 1,102.5 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| around.decimals | 3 elements | 3,116.0 | 1,120.0 | 2.78× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| reshape | 3 elements | 884.5 | 317.5 | 2.79× faster |
| integer floor divide | 1,024 elements, int64 | 8,978.4 | 3,221.4 | 2.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 492.0 | 176.5 | 2.79× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,070.1 | 1,100.0 | 2.79× faster |
| cos | 1,024 elements | 6,898.5 | 2,464.3 | 2.80× faster |
| transpose | 1 × 3 | 517.5 | 184.5 | 2.80× faster |
| result type | 1,024 elements | 299.2 | 106.5 | 2.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| transpose | 16 × 64 | 515.0 | 183.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,700.0 | 3,800.0 | 2.82× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,465.1 | 1,230.1 | 2.82× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,850.5 | 7,400.0 | 2.82× faster |
| array equal | 1,024 elements | 2,277.0 | 804.5 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| Output reuse: stack | 8 × 3, float64 | 2,950.1 | 1,040.1 | 2.84× faster |
| Array method: max | 3 elements | 631.7 | 222.3 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,300.0 | 8,900.0 | 2.84× faster |
| Output reuse: positive | 512 × 3, float64 | 1,110.1 | 390.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.5 | 2,000.0 | 2.85× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,370.1 | 480.0 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 350.0 | 2.86× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,295.3 | 6,040.0 | 2.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,500.0 | 2.87× faster |
| sin | 1,024 elements | 6,862.3 | 2,390.5 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,500.0 | 3,300.0 | 2.88× faster |
| Array method: sum | 1,024 elements | 903.8 | 313.9 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,500.5 | 9,201.0 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,350.0 | 2.89× faster |
| round.decimals | 3 elements | 3,141.0 | 1,087.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,350.0 | 2.89× faster |
| Output reuse: clip | 8 × 3, float64 | 2,520.1 | 870.0 | 2.90× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,420.0 | 490.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,950.0 | 1,700.0 | 2.91× faster |
| sort | 3 elements, non-monotonic | 995.5 | 341.5 | 2.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| integer operator.true divide | 3 elements, int64 | 1,044.8 | 357.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,100.5 | 9,600.0 | 2.93× faster |
| array equiv | 1,024 elements | 2,634.0 | 899.5 | 2.93× faster |
| unravel index | 3 elements | 971.0 | 331.5 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,500.0 | 2.93× faster |
| split | 3 elements | 9,269.6 | 3,152.5 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.5 | 1,700.0 | 2.94× faster |
| vstack | 3 elements | 2,284.5 | 776.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,200.0 | 3,800.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,250.0 | 2.96× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 23,200.0 | 7,800.0 | 2.97× faster |
| degrees | 1,024 elements | 1,816.8 | 609.0 | 2.98× faster |
| count nonzero | 3 elements | 399.5 | 133.5 | 2.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,300.5 | 9,100.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,201.0 | 2,050.0 | 3.02× faster |
| int64 | scalar 1,024 | 355.5 | 117.5 | 3.03× faster |
| integer positive | 1,024 elements, int64 | 685.3 | 226.4 | 3.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,450.0 | 3.03× faster |
| eye | 2 × 2 | 1,279.5 | 421.5 | 3.04× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,980.0 | 980.0 | 3.04× faster |
| diag | 3 elements | 1,301.5 | 427.5 | 3.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.0 | 1,900.0 | 3.05× faster |
| diag | 32 elements | 1,653.0 | 540.5 | 3.06× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 39,075.5 | 12,760.2 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| rad2deg | 1,024 elements | 1,861.9 | 605.7 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,850.5 | 1,900.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,450.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,400.0 | 3.11× faster |
| isneginf | 1,024 elements | 2,087.0 | 671.5 | 3.11× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,500.1 | 800.0 | 3.13× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 700.0 | 3.14× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 700.0 | 3.14× faster |
| distance | 1,024 elements | 2,956.0 | 939.9 | 3.15× faster |
| Output reuse: tan | 512 × 3, float64 | 11,880.1 | 3,775.0 | 3.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 723.5 | 229.4 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,010.0 | 320.0 | 3.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,800.0 | 8,800.0 | 3.16× faster |
| Arguments: index range | 512 × 3, float64 | 28,585.4 | 9,000.1 | 3.18× faster |
| fabs | 1,024 elements | 1,824.5 | 574.0 | 3.18× faster |
| interp.unordered | 3 elements | 908.0 | 285.5 | 3.18× faster |
| integer operator.positive | 1,024 elements, int64 | 723.9 | 227.6 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,100.0 | 660.0 | 3.18× faster |
| interp | 3 elements | 959.5 | 301.5 | 3.18× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,350.0 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,350.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| fliplr | 1,024 elements | 459.0 | 143.0 | 3.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| intp | scalar 1,024 | 371.5 | 114.5 | 3.24× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,935.1 | 1,520.0 | 3.25× faster |
| int64 | scalar 3 | 391.5 | 120.5 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,790.0 | 550.0 | 3.25× faster |
| fliplr | 3 elements | 457.5 | 140.5 | 3.26× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,550.5 | 6,300.0 | 3.26× faster |
| Output reuse: radians | 512 × 3, float64 | 2,320.1 | 710.1 | 3.27× faster |
| intp | scalar 3 | 376.0 | 115.0 | 3.27× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 20,950.0 | 6,400.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,315.1 | 400.0 | 3.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,650.0 | 1,100.0 | 3.32× faster |
| Array method: any | 3 elements | 1,475.5 | 444.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,300.0 | 390.0 | 3.33× faster |
| ptp | 1,024 elements | 3,043.0 | 909.0 | 3.35× faster |
| array equiv | 3 elements | 2,001.5 | 597.5 | 3.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 1,900.0 | 3.37× faster |
| eye | 32 × 32 | 1,747.0 | 517.5 | 3.38× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,465.1 | 3,080.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,300.0 | 4,200.0 | 3.40× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,301.0 | 4,200.0 | 3.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,805.1 | 530.0 | 3.41× faster |
| Array protocol: iter | 3 int64 elements | 784.1 | 229.6 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| tan | 1,024 elements | 9,701.4 | 2,834.6 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,510.1 | 1,310.0 | 3.44× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,550.1 | 1,030.0 | 3.45× faster |
| array equal | 3 elements | 1,706.5 | 494.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,400.0 | 1,270.0 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,150.0 | 3.48× faster |
| stack | 1,024 elements | 3,479.0 | 999.2 | 3.48× faster |
| count nonzero | 1,024 elements | 908.0 | 260.5 | 3.49× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,300.0 | 4,100.0 | 3.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,050.5 | 300.0 | 3.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,700.0 | 3,900.0 | 3.51× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,500.0 | 4,100.0 | 3.54× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,675.1 | 2,170.0 | 3.54× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,750.1 | 1,060.1 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,800.0 | 3,900.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,880.0 | 530.0 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,150.5 | 3,700.0 | 3.55× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 450.0 | 3.56× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.5 | 450.0 | 3.56× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,700.0 | 3,850.5 | 3.56× faster |
| argmin | 1,024 elements | 1,619.0 | 454.5 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,410.0 | 395.0 | 3.57× faster |
| Array protocol: reversed | 1,024 int64 elements | 36,929.5 | 10,334.1 | 3.57× faster |
| searchsorted | 1,024 elements | 13,990.2 | 3,908.0 | 3.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.5 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| isposinf | 1,024 elements | 2,671.5 | 739.5 | 3.61× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,550.0 | 980.1 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,851.0 | 4,100.0 | 3.62× faster |
| in-place bitwise and | 1,024 elements | 1,450.0 | 400.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.5 | 1,600.0 | 3.63× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,470.0 | 680.0 | 3.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 971.2 | 266.9 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,500.0 | 3,700.0 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,600.5 | 4,000.5 | 3.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,000.0 | 3.65× faster |
| outer | 1,024 elements | 12,679.2 | 3,471.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,350.0 | 3,650.0 | 3.66× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,050.0 | 2,200.0 | 3.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 300.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,300.0 | 3,350.5 | 3.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,520.1 | 1,230.1 | 3.67× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,360.0 | 370.0 | 3.68× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,870.0 | 1,050.0 | 3.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 978.9 | 265.5 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,700.5 | 3,700.0 | 3.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 993.1 | 267.9 | 3.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,350.5 | 3,600.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,350.5 | 3,600.0 | 3.71× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,380.0 | 1,180.0 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 999.0 | 269.0 | 3.71× faster |
| positive | 1,024 elements | 914.2 | 245.9 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,200.0 | 2,200.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,700.0 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 998.4 | 267.6 | 3.73× faster |
| ix  | 1,024 elements | 3,253.2 | 869.5 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,016.9 | 271.5 | 3.75× faster |
| matmul | 3 elements | 871.7 | 232.5 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 791.9 | 210.9 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,900.0 | 3,700.0 | 3.76× faster |
| diff | 1,024 elements | 3,540.5 | 941.5 | 3.76× faster |
| trace | 32 × 32 | 1,511.0 | 401.5 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 3,400.0 | 3.76× faster |
| frombuffer.offset | 3 elements | 713.5 | 189.5 | 3.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 991.7 | 263.3 | 3.77× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,300.5 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,950.5 | 3,700.0 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 993.0 | 263.0 | 3.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,600.0 | 3,600.5 | 3.78× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 450.0 | 3.78× faster |
| Array protocol: iter | 1,024 int64 elements | 37,847.0 | 10,013.6 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,500.5 | 4,100.0 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,022.8 | 270.3 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,500.0 | 3,300.0 | 3.79× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,012.2 | 267.2 | 3.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 782.9 | 206.4 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,900.0 | 3,400.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,400.5 | 4,050.5 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 3,600.0 | 3.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,950.0 | 1,300.0 | 3.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,022.5 | 268.1 | 3.81× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| trace | 1 × 3 | 1,466.0 | 383.0 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,014.6 | 265.0 | 3.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,150.0 | 300.0 | 3.83× faster |
| moveaxis | 16 × 64 | 3,427.5 | 894.0 | 3.83× faster |
| where | 3 elements | 953.8 | 248.5 | 3.84× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,021.8 | 265.3 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,042.3 | 270.2 | 3.86× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,240.1 | 580.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,450.0 | 4,000.0 | 3.86× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,430.0 | 370.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,650.0 | 1,200.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| Array method: sum | 3 elements | 617.9 | 159.4 | 3.88× faster |
| Arguments: searchsorted right | 512 elements | 1,360.0 | 350.0 | 3.89× faster |
| flatnonzero | 3 elements | 1,434.5 | 369.0 | 3.89× faster |
| 3D vector subtraction | existing row, tuple as left operand | 830.7 | 213.4 | 3.89× faster |
| frombuffer.offset | 1,024 elements | 712.5 | 183.0 | 3.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 815.3 | 208.8 | 3.90× faster |
| 2D vector subtraction | existing row, tuple as right operand | 781.1 | 199.0 | 3.93× faster |
| ravel multi index | 3 elements | 1,060.0 | 270.0 | 3.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,950.5 | 3,800.0 | 3.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,600.0 | 3,200.0 | 3.94× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.5 | 800.0 | 3.94× faster |
| identity | 2 × 2 | 1,898.5 | 482.0 | 3.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 820.6 | 208.0 | 3.95× faster |
| 2D vector subtraction | existing row, tuple as left operand | 809.0 | 204.6 | 3.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,350.5 | 1,100.0 | 3.96× faster |
| rollaxis | 16 × 64 | 836.5 | 211.5 | 3.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 805.5 | 203.2 | 3.96× faster |
| broadcast arrays | 3 elements | 1,634.0 | 411.5 | 3.97× faster |
| cumsum | 1,024 elements | 4,629.6 | 1,163.0 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,750.0 | 3,200.0 | 3.98× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 800.5 | 200.5 | 3.99× faster |
| broadcast arrays | 1,024 elements | 1,649.0 | 412.5 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,640.1 | 1,160.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.5 | 300.0 | 4.00× faster |
| stack | 3 elements | 2,585.1 | 645.0 | 4.01× faster |
| Output reuse: cumprod | 512 × 3, float64 | 10,160.1 | 2,535.0 | 4.01× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,026.4 | 255.6 | 4.02× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,065.0 | 264.8 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,750.5 | 3,900.0 | 4.04× faster |
| moveaxis | 1 × 3 | 3,510.5 | 869.0 | 4.04× faster |
| rollaxis | 1 × 3 | 853.0 | 211.0 | 4.04× faster |
| full | 1,024 elements | 1,139.0 | 281.0 | 4.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,610.1 | 890.0 | 4.06× faster |
| 3D vector addition | existing row, tuple as right operand | 834.6 | 205.7 | 4.06× faster |
| all | 1,024 elements | 2,994.6 | 737.3 | 4.06× faster |
| broadcast shapes | 3 elements | 1,432.0 | 352.5 | 4.06× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,250.0 | 800.0 | 4.06× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 825.7 | 203.2 | 4.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 835.3 | 205.3 | 4.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 18,240.2 | 4,480.1 | 4.07× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.5 | 1,400.0 | 4.07× faster |
| sinh | 1,024 elements | 11,631.7 | 2,855.5 | 4.07× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 831.5 | 204.1 | 4.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,800.5 | 7,800.0 | 4.08× faster |
| full like | 1,024 elements | 1,389.5 | 340.5 | 4.08× faster |
| ix  | 3 elements | 3,181.7 | 779.6 | 4.08× faster |
| 2D vector addition | existing row, tuple as left operand | 820.3 | 200.3 | 4.10× faster |
| 2D vector addition | existing row, tuple as right operand | 800.1 | 195.1 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 3,650.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,401.0 | 1,800.0 | 4.11× faster |
| 3D vector addition | existing row, tuple as left operand | 845.4 | 205.1 | 4.12× faster |
| determinant | 32 × 32 | 10,420.1 | 2,527.2 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,300.0 | 800.0 | 4.12× faster |
| integer operator.matmul | 3 elements, int64 | 808.7 | 195.6 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.5 | 3,600.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,570.0 | 620.0 | 4.15× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 30,701.0 | 7,400.0 | 4.15× faster |
| identity | 32 × 32 | 2,451.0 | 589.5 | 4.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,880.1 | 2,370.0 | 4.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.5 | 1,150.0 | 4.17× faster |
| linalg.det | 32 × 32 | 10,519.7 | 2,514.8 | 4.18× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.0 | 1,300.0 | 4.19× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,950.0 | 700.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| interp.unordered | 1,024 elements | 56,181.3 | 13,247.2 | 4.24× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,570.1 | 605.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,080.0 | 960.0 | 4.25× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| broadcast shapes | 1,024 elements | 1,502.5 | 353.5 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 750.5 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,000.0 | 3,500.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.5 | 700.0 | 4.29× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,520.1 | 1,520.0 | 4.29× faster |
| Arguments: searchsorted right | 8 elements | 1,330.0 | 310.0 | 4.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,830.0 | 890.0 | 4.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,050.0 | 1,400.0 | 4.32× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| full like | 3 elements | 980.5 | 226.0 | 4.34× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,765.2 | 2,250.0 | 4.34× faster |
| full | 3 elements | 744.0 | 171.0 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 280.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.5 | 700.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,050.5 | 700.0 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| unique: return counts | 512 elements | 14,800.2 | 3,385.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| amax | 1,024 elements | 1,962.6 | 448.3 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,825.1 | 2,460.1 | 4.40× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.5 | 750.0 | 4.40× faster |
| amin | 1,024 elements | 1,970.7 | 447.3 | 4.41× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,101.0 | 700.0 | 4.43× faster |
| Array method: any | 1,024 elements | 1,786.0 | 403.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,550.5 | 800.0 | 4.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,330.0 | 975.0 | 4.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| vecdot | 3 elements | 729.0 | 163.5 | 4.46× faster |
| diff | 3 elements | 2,724.0 | 606.5 | 4.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,610.0 | 580.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.5 | 1,200.0 | 4.50× faster |
| arctan2 | 1,024 elements | 17,032.7 | 3,769.1 | 4.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,525.0 | 780.0 | 4.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,300.0 | 950.0 | 4.53× faster |
| zeros like: dtype=bool | 8 elements | 1,270.1 | 280.0 | 4.54× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| hstack | 1,024 elements | 2,703.3 | 593.4 | 4.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.5 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| ones | 1,024 elements | 1,299.4 | 283.1 | 4.59× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,205.1 | 480.1 | 4.59× faster |
| Arguments: index range | 8 × 3, float64 | 3,225.1 | 700.0 | 4.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,150.0 | 4.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,075.0 | 450.0 | 4.61× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| expand dims | 1,024 elements | 2,075.0 | 449.5 | 4.62× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,980.1 | 2,375.1 | 4.62× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,250.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| zeros like: dtype=bool | 512 elements | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| deg2rad | 1,024 elements | 1,838.5 | 392.8 | 4.68× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,230.1 | 690.0 | 4.68× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,850.1 | 820.1 | 4.69× faster |
| 2D vector cross product | pre-existing rows | 530.4 | 112.9 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.5 | 700.0 | 4.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,650.1 | 770.0 | 4.74× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,750.1 | 580.0 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,750.0 | 1,000.0 | 4.75× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,520.1 | 740.0 | 4.76× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| radians | 1,024 elements | 1,858.6 | 389.7 | 4.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.5 | 1,300.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,950.0 | 1,450.0 | 4.79× faster |
| around | 1,024 elements | 2,010.0 | 418.5 | 4.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,280.1 | 890.0 | 4.81× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,660.2 | 3,040.1 | 4.82× faster |
| take | 3 elements | 1,306.5 | 270.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,740.0 | 360.0 | 4.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,800.5 | 1,200.0 | 4.83× faster |
| Arguments: unique equal nan | 512 elements | 13,655.2 | 2,820.0 | 4.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,400.0 | 700.0 | 4.86× faster |
| round | 1,024 elements | 1,901.1 | 390.9 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,500.0 | 4.87× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,045.1 | 830.0 | 4.87× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,901.0 | 5,300.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.5 | 1,400.0 | 4.89× faster |
| cross | 1,024 × 3 | 29,820.4 | 6,083.7 | 4.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 1,500.0 | 4.93× faster |
| repeat | 3 elements | 1,154.5 | 234.0 | 4.93× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,455.1 | 700.0 | 4.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,245.0 | 860.0 | 4.94× faster |
| ravel multi index | 1,024 elements | 4,989.6 | 1,006.0 | 4.96× faster |
| unique: return index | 512 elements | 14,865.2 | 2,990.0 | 4.97× faster |
| Output reuse: sum | 512 × 3, float64 | 10,415.1 | 2,090.0 | 4.98× faster |
| broadcast to | 1,024 elements | 3,063.0 | 613.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,400.0 | 280.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.5 | 300.0 | 5.00× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,405.1 | 1,870.0 | 5.03× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,250.0 | 5.04× faster |
| indices | 32 × 32 | 4,078.1 | 806.5 | 5.06× faster |
| 3D vector dot product | pre-existing rows | 647.1 | 127.6 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D vector dot product | pre-existing rows | 637.1 | 125.6 | 5.07× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,860.4 | 6,080.1 | 5.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,501.0 | 5,200.0 | 5.10× faster |
| zeros like: dtype=int | 512 elements | 1,580.0 | 310.0 | 5.10× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,540.0 | 300.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| Arguments: std correction | 512 × 3, float64 | 30,525.5 | 5,930.1 | 5.15× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,915.4 | 6,200.1 | 5.15× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,320.0 | 450.0 | 5.16× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,515.1 | 1,650.0 | 5.16× faster |
| zeros like: dtype=float | 512 elements | 1,600.1 | 310.0 | 5.16× faster |
| expand dims | 3 elements | 2,160.0 | 416.5 | 5.19× faster |
| zeros like: dtype=int | 8 elements | 1,350.0 | 260.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,250.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| inner | 3 elements | 815.0 | 155.5 | 5.24× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,350.5 | 1,400.0 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,150.5 | 600.0 | 5.25× faster |
| broadcast to | 3 elements | 2,990.5 | 567.0 | 5.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,850.0 | 1,100.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| Output reuse: std | 512 × 3, float64 | 35,565.5 | 6,665.1 | 5.34× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,870.1 | 350.0 | 5.34× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,905.1 | 730.1 | 5.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,550.0 | 1,400.0 | 5.39× faster |
| array | 1,024 elements | 28,315.9 | 5,244.3 | 5.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| Array method: all | 3 elements | 1,284.5 | 234.1 | 5.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| meshgrid | two 32-element vectors | 17,337.7 | 3,134.5 | 5.53× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,225.4 | 5,450.1 | 5.55× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,601.0 | 4,250.5 | 5.55× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,620.1 | 1,550.0 | 5.56× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,895.1 | 880.0 | 5.56× faster |
| linspace: dtype=int64 | 512 samples | 8,410.1 | 1,510.0 | 5.57× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,755.9 | 12,155.2 | 5.57× faster |
| Output reuse: nanmax | 512 × 3, float64 | 22,585.3 | 4,030.0 | 5.60× faster |
| Arguments: var correction | 512 × 3, float64 | 29,770.4 | 5,290.0 | 5.63× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,445.1 | 1,495.0 | 5.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,275.4 | 5,535.1 | 5.65× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,855.4 | 5,280.1 | 5.65× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,505.1 | 610.0 | 5.75× faster |
| operator.matmul | 3 elements | 848.0 | 147.0 | 5.77× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,156.0 | 13,165.2 | 5.78× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,885.2 | 1,360.0 | 5.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,000.0 | 5.80× faster |
| ones | 3 elements | 951.4 | 163.9 | 5.80× faster |
| Array method: mean | 1,024 elements | 3,386.5 | 582.0 | 5.82× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,755.0 | 300.0 | 5.85× faster |
| Output reuse: sum | 8 × 3, float64 | 2,400.0 | 410.0 | 5.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,155.1 | 880.0 | 5.86× faster |
| clip | 1,024 elements | 3,153.9 | 537.9 | 5.86× faster |
| ones like | 1,024 elements | 1,767.0 | 299.0 | 5.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,950.0 | 1,000.0 | 5.95× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,745.1 | 1,130.0 | 5.97× faster |
| dot | 3 elements | 649.4 | 108.3 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,000.0 | 500.0 | 6.00× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 67,630.9 | 11,250.1 | 6.01× faster |
| Output reuse: prod | 8 × 3, float64 | 2,240.1 | 370.0 | 6.05× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 69,155.9 | 11,380.1 | 6.08× faster |
| random.uniform | 3 elements | 2,082.5 | 340.5 | 6.12× faster |
| Output reuse: nanmin | 512 × 3, float64 | 22,420.3 | 3,655.1 | 6.13× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,000.0 | 3,700.0 | 6.22× faster |
| outer | 3 elements | 2,298.5 | 366.0 | 6.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| Output reuse: var | 512 × 3, float64 | 38,155.6 | 5,970.0 | 6.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,760.0 | 275.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.5 | 500.0 | 6.40× faster |
| Output reuse: ptp | 512 × 3, float64 | 40,135.6 | 6,240.1 | 6.43× faster |
| sum | 1,024 elements | 2,091.2 | 323.4 | 6.47× faster |
| Output reuse: any | 8 × 3, float64 | 2,460.0 | 380.0 | 6.47× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,260.0 | 810.0 | 6.49× faster |
| Output reuse: all | 8 × 3, float64 | 2,430.1 | 370.0 | 6.57× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,635.1 | 1,010.0 | 6.57× faster |
| Output reuse: prod | 512 × 3, float64 | 10,120.2 | 1,540.0 | 6.57× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,895.1 | 440.0 | 6.58× faster |
| Arguments: interp period | 8 elements | 10,865.1 | 1,650.0 | 6.58× faster |
| meshgrid | two 3-element vectors | 15,877.2 | 2,410.0 | 6.59× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 3D vector squared length | pre-existing rows | 686.3 | 103.8 | 6.61× faster |
| Array protocol: contains | 1,024 int64 elements | 2,395.0 | 362.1 | 6.61× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,400.0 | 360.0 | 6.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,700.0 | 700.0 | 6.71× faster |
| argmax | 3 elements | 1,334.5 | 198.5 | 6.72× faster |
| argmin | 3 elements | 1,392.0 | 205.5 | 6.77× faster |
| squared length | 3 elements | 703.1 | 103.7 | 6.78× faster |
| ptp | 3 elements | 2,367.5 | 347.5 | 6.81× faster |
| Output reuse: amin | 8 × 3, float64 | 2,625.0 | 385.0 | 6.82× faster |
| zeros like | 3 elements | 1,140.6 | 166.6 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,800.0 | 700.0 | 6.86× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,460.1 | 1,230.0 | 6.88× faster |
| Output reuse: mean | 512 × 3, float64 | 14,170.2 | 2,060.0 | 6.88× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,421.3 | 2,968.5 | 6.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,608.3 | 2,849.5 | 6.88× faster |
| linspace: dtype=float64 | 512 samples | 6,945.1 | 1,005.0 | 6.91× faster |
| linspace: dtype=bool | 512 samples | 7,535.1 | 1,090.0 | 6.91× faster |
| 2D vector squared length | pre-existing rows | 705.0 | 100.7 | 7.00× faster |
| around | 3 elements | 1,465.5 | 208.0 | 7.05× faster |
| ones like | 3 elements | 1,379.0 | 194.5 | 7.09× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,180.1 | 730.0 | 7.10× faster |
| Output reuse: amax | 8 × 3, float64 | 2,700.1 | 380.0 | 7.11× faster |
| argwhere | 1,024 elements | 6,311.5 | 886.2 | 7.12× faster |
| round | 3 elements | 1,350.0 | 188.4 | 7.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,500.0 | 1,600.0 | 7.19× faster |
| Output reuse: amin | 512 × 3, float64 | 21,135.3 | 2,940.0 | 7.19× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,310.1 | 735.0 | 7.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,960.0 | 270.0 | 7.26× faster |
| Output reuse: nansum | 512 × 3, float64 | 15,850.2 | 2,180.0 | 7.27× faster |
| Array method: mean | 3 elements | 2,881.5 | 396.0 | 7.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 500.0 | 7.40× faster |
| zeros like | 1,024 elements | 1,539.7 | 206.3 | 7.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,005.1 | 800.0 | 7.51× faster |
| hstack | 3 elements | 1,855.6 | 245.9 | 7.55× faster |
| searchsorted | 3 elements | 1,268.0 | 168.0 | 7.55× faster |
| linspace: endpoint=False | 512 samples | 5,595.1 | 730.0 | 7.66× faster |
| std | 1,024 elements | 14,336.7 | 1,850.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| isneginf | 3 elements | 1,527.5 | 196.5 | 7.77× faster |
| argsort | 3 elements, non-monotonic | 1,671.5 | 214.0 | 7.81× faster |
| linspace: dtype=int64 | 8 samples | 6,980.1 | 890.0 | 7.84× faster |
| prod | 3 elements | 1,652.0 | 209.5 | 7.89× faster |
| interp.periodic | 3 elements | 11,195.7 | 1,402.0 | 7.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 1,800.0 | 8.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,855.1 | 730.0 | 8.02× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,805.3 | 3,435.1 | 8.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,401.0 | 1,900.0 | 8.11× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 10,005.1 | 1,230.0 | 8.13× faster |
| diagflat | 32 elements | 5,016.1 | 615.0 | 8.16× faster |
| indices | 2 × 2 | 2,733.0 | 334.0 | 8.18× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,770.1 | 460.0 | 8.20× faster |
| linspace: retstep=True | 512 samples | 6,420.1 | 780.0 | 8.23× faster |
| Output reuse: amax | 512 × 3, float64 | 21,100.3 | 2,560.0 | 8.24× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| isclose | 1,024 elements | 21,962.8 | 2,619.5 | 8.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,400.0 | 1,700.0 | 8.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,450.0 | 1,800.0 | 8.58× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,520.0 | 290.0 | 8.69× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,000.1 | 230.0 | 8.70× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,970.1 | 795.0 | 8.77× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,210.2 | 1,275.0 | 8.79× faster |
| cumsum | 3 elements | 1,996.5 | 227.0 | 8.80× faster |
| linspace | 1,024 elements | 7,806.9 | 878.6 | 8.89× faster |
| isposinf | 3 elements | 1,853.0 | 207.5 | 8.93× faster |
| diagflat | 3 elements | 4,508.1 | 503.5 | 8.95× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,815.1 | 755.1 | 9.03× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,715.1 | 410.0 | 9.06× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,730.0 | 410.0 | 9.10× faster |
| Arguments: unique options | 512 elements | 35,770.5 | 3,900.1 | 9.17× faster |
| clip | 3 elements | 2,452.8 | 267.1 | 9.18× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,270.4 | 3,790.0 | 9.31× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,050.0 | 3,000.0 | 9.35× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,460.0 | 260.0 | 9.46× faster |
| unique: return index | 8 elements | 5,760.0 | 590.0 | 9.76× faster |
| 3D vector squared distance | pre-existing rows | 1,230.8 | 125.2 | 9.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,550.0 | 3,000.0 | 9.85× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,400.0 | 240.0 | 10.00× faster |
| 2D vector squared distance | pre-existing rows | 1,240.3 | 123.3 | 10.06× faster |
| tile | 1,024 elements | 4,711.6 | 466.5 | 10.10× faster |
| amax | 3 elements | 1,665.8 | 164.5 | 10.13× faster |
| amin | 3 elements | 1,679.4 | 164.6 | 10.20× faster |
| cumprod | 3 elements | 1,897.5 | 184.9 | 10.26× faster |
| linspace: dtype=float64 | 8 samples | 6,260.1 | 610.0 | 10.26× faster |
| mean | 1,024 elements | 3,787.1 | 369.0 | 10.26× faster |
| squared distance | 3 elements | 1,198.6 | 116.7 | 10.27× faster |
| 2D vector distance | pre-existing rows | 2,227.4 | 216.8 | 10.27× faster |
| linalg.det | 3 × 3 | 3,110.0 | 301.1 | 10.33× faster |
| any | 3 elements | 2,497.0 | 240.0 | 10.40× faster |
| determinant | 3 × 3 | 3,121.0 | 298.7 | 10.45× faster |
| Array protocol: repr | 1,024 int64 elements | 46,257.2 | 4,405.9 | 10.50× faster |
| 3D vector distance | pre-existing rows | 2,224.3 | 210.0 | 10.59× faster |
| sum | 3 elements | 1,767.9 | 166.5 | 10.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,165.8 | 6,040.1 | 10.62× faster |
| nansum | 1,024 elements, finite/NaN | 8,461.1 | 790.5 | 10.70× faster |
| linspace: dtype=bool | 8 samples | 6,800.1 | 630.0 | 10.79× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 64,330.9 | 5,940.1 | 10.83× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,830.0 | 260.0 | 10.88× faster |
| linspace: endpoint=False | 8 samples | 5,245.1 | 475.0 | 11.04× faster |
| 2D vector length (norm) | pre-existing rows | 1,578.7 | 142.8 | 11.06× faster |
| linspace: retstep=True | 8 samples | 5,640.0 | 510.0 | 11.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,500.0 | 1,400.0 | 11.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,800.0 | 1,400.0 | 11.29× faster |
| Output reuse: all | 512 × 3, float64 | 9,970.1 | 865.0 | 11.53× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,200.0 | 190.0 | 11.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 70,510.9 | 6,080.1 | 11.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 26,470.3 | 2,280.1 | 11.61× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,080.9 | 5,490.1 | 11.67× faster |
| allclose | 1,024 elements | 24,818.3 | 2,125.0 | 11.68× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,550.8 | 5,160.1 | 11.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 68,195.9 | 5,790.1 | 11.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,330.8 | 5,310.1 | 11.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,935.3 | 2,250.1 | 11.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,400.0 | 1,200.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,400.0 | 1,200.0 | 12.00× faster |
| distance | 3 elements | 2,184.1 | 181.2 | 12.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,501.0 | 1,200.0 | 12.08× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,780.1 | 395.0 | 12.10× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,010.1 | 330.0 | 12.15× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,690.1 | 385.0 | 12.18× faster |
| 3D vector length (norm) | pre-existing rows | 1,642.8 | 134.8 | 12.19× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,635.9 | 5,380.1 | 12.20× faster |
| any | 1,024 elements | 2,927.0 | 239.0 | 12.25× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,400.0 | 2,400.0 | 12.25× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 27,995.4 | 2,275.1 | 12.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,850.0 | 1,200.0 | 12.37× faster |
| linalg.norm | 3 elements | 1,764.6 | 140.6 | 12.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 500.0 | 12.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 500.0 | 12.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,250.5 | 1,200.0 | 12.71× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,600.1 | 280.0 | 12.86× faster |
| Output reuse: mean | 8 × 3, float64 | 5,295.1 | 410.0 | 12.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,700.0 | 1,200.0 | 13.08× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,800.5 | 2,100.0 | 13.24× faster |
| Output reuse: any | 512 × 3, float64 | 9,325.2 | 700.0 | 13.32× faster |
| unravel index | 1,024 elements | 14,747.2 | 1,100.0 | 13.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 1,100.0 | 13.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,350.5 | 1,100.0 | 13.95× faster |
| Output reuse: var | 8 × 3, float64 | 11,150.2 | 790.0 | 14.11× faster |
| normalize | 3 elements | 2,400.5 | 169.3 | 14.18× faster |
| mean | 3 elements | 3,451.0 | 240.5 | 14.35× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,140.1 | 425.0 | 14.45× faster |
| 2D vector normalization | pre-existing rows | 2,691.4 | 183.3 | 14.68× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 61,525.8 | 4,175.0 | 14.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,525.3 | 1,460.0 | 14.74× faster |
| 3D vector normalization | pre-existing rows | 2,746.8 | 184.8 | 14.86× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,445.0 | 230.0 | 14.98× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,870.0 | 255.0 | 15.18× faster |
| nansum | 3 elements, finite/NaN | 4,982.6 | 326.0 | 15.28× faster |
| Output reuse: std | 8 × 3, float64 | 12,205.1 | 795.0 | 15.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.5 | 900.0 | 15.56× faster |
| all | 3 elements | 2,625.5 | 165.7 | 15.84× faster |
| argwhere | 3 elements | 3,094.8 | 187.6 | 16.50× faster |
| roll | 1,024 elements | 10,135.6 | 609.5 | 16.63× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 350,309.7 | 20,740.2 | 16.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,601.0 | 800.0 | 17.00× faster |
| tile | 3 elements | 3,953.6 | 231.5 | 17.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,400.0 | 900.0 | 17.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,450.5 | 900.0 | 17.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,800.0 | 800.0 | 17.25× faster |
| random.randint | 3 elements | 6,557.6 | 367.0 | 17.87× faster |
| nanmax | 3 elements, finite/NaN | 3,306.5 | 183.0 | 18.07× faster |
| linspace | 3 elements | 6,992.1 | 383.4 | 18.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.5 | 800.0 | 18.38× faster |
| nanmin | 3 elements, finite/NaN | 3,216.0 | 173.0 | 18.59× faster |
| Array protocol: contains | 3 int64 elements | 1,898.3 | 102.0 | 18.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,050.0 | 800.0 | 18.81× faster |
| roll | 3 elements | 9,236.6 | 482.0 | 19.16× faster |
| unique: axis=0, return counts | 512 × 2 | 244,438.3 | 12,750.2 | 19.17× faster |
| Arguments: unique equal nan | 8 elements | 11,110.2 | 560.0 | 19.84× faster |
| unique: return counts | 8 elements | 11,450.2 | 570.0 | 20.09× faster |
| unique: axis=0, return index | 512 × 2 | 254,428.4 | 12,605.1 | 20.18× faster |
| Arguments: var correction | 8 × 3, float64 | 11,495.2 | 560.0 | 20.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,350.0 | 650.0 | 20.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,501.0 | 600.0 | 20.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,601.0 | 600.0 | 21.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,810.1 | 560.0 | 21.09× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 280,333.7 | 13,255.2 | 21.15× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,315.1 | 525.0 | 21.55× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,340.2 | 570.0 | 21.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,400.0 | 600.0 | 22.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,585.8 | 2,745.1 | 22.43× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,490.8 | 2,780.0 | 22.48× faster |
| mean function: out | 512 × 4 × 3, float64 | 68,670.9 | 3,040.0 | 22.59× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 67,980.9 | 3,000.0 | 22.66× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,935.2 | 520.0 | 22.95× faster |
| unique | 3 elements | 8,900.0 | 381.4 | 23.34× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,570.2 | 880.1 | 23.37× faster |
| Arguments: std correction | 8 × 3, float64 | 12,030.1 | 500.0 | 24.06× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,500.5 | 600.0 | 24.17× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,520.8 | 2,465.1 | 24.96× faster |
| Arguments: unique options | 8 elements | 22,760.3 | 870.1 | 26.16× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,300.3 | 850.0 | 26.24× faster |
| sum method: out | 512 × 4 × 3, float64 | 63,070.8 | 2,310.0 | 27.30× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,401.0 | 600.0 | 27.34× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,850.0 | 600.0 | 28.08× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,950.5 | 500.0 | 29.90× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 64,850.9 | 2,150.0 | 30.16× faster |
| isclose | 3 elements | 18,295.7 | 551.5 | 33.17× faster |
| std | 3 elements | 12,032.2 | 344.5 | 34.93× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 56,835.7 | 1,000.0 | 56.84× faster |
| allclose | 3 elements | 20,462.8 | 352.0 | 58.13× faster |
| unique: axis=0, return index | 8 × 2 | 45,145.6 | 730.0 | 61.84× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 63,510.8 | 975.0 | 65.14× faster |
| unique: axis=0, return counts | 8 × 2 | 52,680.7 | 750.0 | 70.24× faster |
| 3D vector cross product | pre-existing rows | 21,777.8 | 213.8 | 101.86× faster |
| cross | 3 elements | 21,520.3 | 169.0 | 127.34× faster |
| Array protocol: repr | 3 int64 elements | 32,822.4 | 171.8 | 191.05× faster |
| coplanar | 4 points | 29,477.4 | 74.5 | 395.67× faster |
| coplanar | 1,024 points | 1,490,556.3 | 1,603.5 | 929.56× faster |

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

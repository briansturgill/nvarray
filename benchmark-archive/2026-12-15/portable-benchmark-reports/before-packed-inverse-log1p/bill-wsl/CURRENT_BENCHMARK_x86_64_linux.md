# nvarray full benchmark (x86_64, linux)

**2026-12-15 13:05 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1920/1997**
Median nvarray vs NumPy: **2.62× faster** · Average nvarray vs NumPy: **4.94× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 1,000.0 | 4,640.0 | 4.64× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 1,020.0 | 4,215.1 | 4.13× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 1,010.0 | 3,695.0 | 3.66× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 1,020.0 | 2,960.0 | 2.90× slower |
| trunc **NumPy wins** | 1,024 elements | 705.5 | 1,746.5 | 2.48× slower |
| ceil **NumPy wins** | 1,024 elements | 647.7 | 1,582.4 | 2.44× slower |
| floor **NumPy wins** | 1,024 elements | 650.6 | 1,579.5 | 2.43× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,685.3 | 31,840.4 | 2.17× slower |
| rint **NumPy wins** | 1,024 elements | 756.0 | 1,565.0 | 2.07× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 1,255.0 | 2,395.1 | 1.91× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,740.1 | 3,180.0 | 1.83× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 2,260.1 | 3,375.0 | 1.49× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 9,775.1 | 13,895.2 | 1.42× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,845.2 | 18,150.3 | 1.41× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 14,610.2 | 20,580.3 | 1.41× slower |
| log1p **NumPy wins** | 1,024 elements | 6,683.6 | 9,318.6 | 1.39× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 10,285.2 | 13,525.2 | 1.32× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 11,610.2 | 15,010.2 | 1.29× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 696.6 | 862.3 | 1.24× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,000.0 | 21,000.0 | 1.24× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 702.3 | 859.6 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.5 | 17,900.0 | 1.22× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,300.5 | 19,801.0 | 1.21× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,094.7 | 7,355.2 | 1.21× slower |
| log **NumPy wins** | 1,024 elements | 5,208.6 | 6,280.6 | 1.21× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 703.4 | 847.1 | 1.20× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 17,700.0 | 1.20× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 712.0 | 855.5 | 1.20× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,230.1 | 9,820.2 | 1.19× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 2,500.0 | 1.19× slower |
| right shift **NumPy wins** | 1,024 elements | 838.1 | 996.6 | 1.19× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 833.5 | 978.7 | 1.17× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 738.8 | 864.6 | 1.17× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 730.2 | 841.2 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,101.0 | 19,700.0 | 1.15× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 750.4 | 860.6 | 1.15× slower |
| log2 **NumPy wins** | 1,024 elements | 5,514.1 | 6,317.6 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,101.0 | 17,300.0 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,200.0 | 19,700.0 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,200.0 | 17,300.0 | 1.14× slower |
| arctan **NumPy wins** | 1,024 elements | 6,450.6 | 7,300.1 | 1.13× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 800.0 | 900.0 | 1.12× slower |
| vecdot **NumPy wins** | 1,024 elements | 850.0 | 948.5 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,550.5 | 17,301.0 | 1.11× slower |
| Output reuse: log1p **NumPy wins** | 8 × 3, float64 | 550.0 | 610.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,700.0 | 17,400.0 | 1.11× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 774.6 | 856.9 | 1.11× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 10,605.1 | 11,700.1 | 1.10× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,100.5 | 1.10× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 8,660.2 | 9,495.1 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,600.0 | 17,001.0 | 1.09× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,631.6 | 7,227.1 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,601.0 | 17,000.0 | 1.09× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 24,430.3 | 26,250.4 | 1.07× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 850.0 | 900.0 | 1.06× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 23,645.4 | 25,025.4 | 1.06× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,410.3 | 17,300.2 | 1.05× slower |
| Output reuse: square **NumPy wins** | 8 × 3, float64 | 430.0 | 450.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 117.5 | 122.0 | 1.04× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,449.1 | 5,656.1 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 120.0 | 124.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 120.5 | 124.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.5 | 124.5 | 1.03× slower |
| pow **NumPy wins** | 1,024 elements | 13,905.2 | 14,364.2 | 1.03× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,850.5 | 1.03× slower |
| Output reuse: arcsin **NumPy wins** | 8 × 3, float64 | 540.0 | 555.0 | 1.03× slower |
| exp **NumPy wins** | 1,024 elements | 5,367.6 | 5,506.1 | 1.03× slower |
| Output reuse: degrees **NumPy wins** | 8 × 3, float64 | 440.0 | 450.0 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 540.0 | 550.0 | 1.02× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 875.0 | 890.0 | 1.02× slower |
| divide **NumPy wins** | 1,024 elements | 917.4 | 933.1 | 1.02× slower |
| true divide **NumPy wins** | 1,024 elements | 917.2 | 932.5 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 14,045.2 | 14,240.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 77.0 | 78.0 | 1.01× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 19,170.3 | 19,180.3 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| Output reuse: log | 8 × 3, float64 | 540.0 | 540.0 | same speed |
| Output reuse: logical xor | 512 × 3, float64 | 2,590.1 | 2,580.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 77.5 | 77.0 | 1.01× faster |
| Output reuse: floor divide | 8 × 3, float64 | 820.0 | 810.0 | 1.01× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,520.1 | 4,450.0 | 1.02× faster |
| Output reuse: log2 | 8 × 3, float64 | 530.0 | 520.0 | 1.02× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 510.0 | 1.02× faster |
| integer equal | 1,024 elements, int64 | 660.8 | 642.3 | 1.03× faster |
| Output reuse: expm1 | 8 × 3, float64 | 525.0 | 510.0 | 1.03× faster |
| Array method: tolist | 1,024 elements | 24,527.3 | 23,680.3 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,590.1 | 9,175.1 | 1.05× faster |
| Array method: tolist | 3 elements | 202.6 | 192.7 | 1.05× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 950.0 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 133,928.8 | 126,752.7 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 180.0 | 170.0 | 1.06× faster |
| fmin.different | 1,024 elements | 775.5 | 731.5 | 1.06× faster |
| Output reuse: add | 512 × 3, float64 | 1,310.1 | 1,235.0 | 1.06× faster |
| integer not equal | 1,024 elements, int64 | 675.2 | 636.4 | 1.06× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.5 | 800.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 112,389.5 | 105,293.4 | 1.07× faster |
| integer operator.equal | 1,024 elements, int64 | 680.3 | 635.6 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 259.2 | 242.0 | 1.07× faster |
| Output reuse: log10 | 8 × 3, float64 | 590.0 | 550.0 | 1.07× faster |
| operator.left shift | 1,024 elements | 754.5 | 701.6 | 1.08× faster |
| left shift | 1,024 elements | 754.9 | 700.9 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 8,415.1 | 7,740.1 | 1.09× faster |
| Array method: transpose | 3 elements | 314.0 | 283.5 | 1.11× faster |
| random.uniform | 1,024 elements | 8,167.8 | 7,373.7 | 1.11× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,000.0 | 2,700.0 | 1.11× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 405.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 110,368.9 | 98,979.1 | 1.12× faster |
| integer operator.not equal | 1,024 elements, int64 | 713.1 | 637.0 | 1.12× faster |
| logical not | 1,024 elements | 1,073.7 | 958.6 | 1.12× faster |
| isfinite | 1,024 elements | 730.0 | 650.5 | 1.12× faster |
| fmax | 1,024 elements | 871.0 | 774.5 | 1.12× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,880.1 | 5,220.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 322.5 | 286.0 | 1.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,050.0 | 2,700.0 | 1.13× faster |
| power | 3 elements | 420.1 | 371.6 | 1.13× faster |
| Array method: tobytes | 3 elements | 151.7 | 133.9 | 1.13× faster |
| Output reuse: isnan | 512 × 3, float64 | 830.0 | 730.0 | 1.14× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,700.0 | 1,495.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 431.4 | 378.6 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,474.7 | 2,170.9 | 1.14× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,710.0 | 1,490.0 | 1.15× faster |
| pow | 3 elements | 424.8 | 368.3 | 1.15× faster |
| interp | 1,024 elements | 6,289.1 | 5,431.6 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 87,748.4 | 75,377.5 | 1.16× faster |
| fmin | 1,024 elements | 878.5 | 753.5 | 1.17× faster |
| arctan2 | 1,024 elements | 16,189.2 | 13,777.2 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| mod | 1,024 elements | 7,435.0 | 6,235.8 | 1.19× faster |
| Array method: transpose | 1,024 elements | 318.5 | 267.0 | 1.19× faster |
| remainder | 1,024 elements | 7,421.1 | 6,209.4 | 1.20× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,040.1 | 870.0 | 1.20× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 3,000.0 | 1.20× faster |
| bincount | 1,024 elements | 1,313.5 | 1,094.5 | 1.20× faster |
| divmod | 1,024 elements | 9,451.5 | 7,863.6 | 1.20× faster |
| Output reuse: power | 8 × 3, float64 | 1,000.0 | 830.0 | 1.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,875.1 | 4,030.1 | 1.21× faster |
| Output reuse: equal | 512 × 3, float64 | 1,050.0 | 865.0 | 1.21× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,060.0 | 870.0 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 231.0 | 189.5 | 1.22× faster |
| Output reuse: square | 512 × 3, float64 | 1,000.0 | 820.0 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,550.0 | 3,720.0 | 1.22× faster |
| round | 1,024 elements | 1,792.5 | 1,461.8 | 1.23× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,070.0 | 870.0 | 1.23× faster |
| Output reuse: less | 512 × 3, float64 | 1,070.1 | 870.0 | 1.23× faster |
| around.decimals | 1,024 elements | 4,671.1 | 3,786.5 | 1.23× faster |
| Arguments: bincount weights | 512 elements | 1,050.0 | 850.0 | 1.24× faster |
| remainder | 3 elements | 405.0 | 327.7 | 1.24× faster |
| mod | 3 elements | 406.1 | 328.4 | 1.24× faster |
| Output reuse: remainder | 8 × 3, float64 | 830.0 | 670.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 254.0 | 204.7 | 1.24× faster |
| Output reuse: greater | 512 × 3, float64 | 1,080.0 | 870.0 | 1.24× faster |
| round.decimals | 1,024 elements | 4,646.6 | 3,740.1 | 1.24× faster |
| Output reuse: sinh | 8 × 3, float64 | 690.0 | 550.0 | 1.25× faster |
| floor divide | 1,024 elements | 8,274.1 | 6,561.9 | 1.26× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,630.0 | 1,290.0 | 1.26× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| around | 1,024 elements | 1,948.5 | 1,522.5 | 1.28× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 950.0 | 740.0 | 1.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,354.3 | 15,067.2 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,808.4 | 2,178.4 | 1.29× faster |
| log10 | 1,024 elements | 8,361.1 | 6,473.1 | 1.29× faster |
| trunc | 3 elements | 425.5 | 327.5 | 1.30× faster |
| square | 3 elements | 427.5 | 329.0 | 1.30× faster |
| floor divide | 3 elements | 403.9 | 310.8 | 1.30× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 430.0 | 1.30× faster |
| isinf | 1,024 elements | 685.0 | 520.5 | 1.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 950.0 | 720.0 | 1.32× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 310.0 | 1.32× faster |
| not equal | 1,024 elements | 589.7 | 445.2 | 1.32× faster |
| logical and | 1,024 elements | 1,558.0 | 1,176.2 | 1.32× faster |
| unique | 1,024 elements | 11,871.7 | 8,912.9 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: ravel | 3 elements | 182.4 | 136.3 | 1.34× faster |
| Array method: ravel | 1,024 elements | 181.9 | 135.8 | 1.34× faster |
| add | 1,024 elements | 696.0 | 519.2 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 2,040.0 | 1,520.1 | 1.34× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 320.0 | 1.34× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 2,600.0 | 1.35× faster |
| Output reuse: sign | 512 × 3, float64 | 1,930.1 | 1,430.1 | 1.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,260.2 | 9,790.1 | 1.35× faster |
| signbit | 1,024 elements | 622.5 | 457.0 | 1.36× faster |
| isnan | 1,024 elements | 583.5 | 427.5 | 1.36× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,370.1 | 9,785.1 | 1.37× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 300.0 | 1.37× faster |
| Output reuse: signbit | 512 × 3, float64 | 820.0 | 600.0 | 1.37× faster |
| greater | 1,024 elements | 611.3 | 446.7 | 1.37× faster |
| equal | 1,024 elements | 610.7 | 445.8 | 1.37× faster |
| integer minimum | 1,024 elements, int64 | 749.1 | 544.8 | 1.38× faster |
| less | 1,024 elements | 612.3 | 444.2 | 1.38× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,485.2 | 9,760.2 | 1.38× faster |
| sqrt | 1,024 elements | 1,089.5 | 788.5 | 1.38× faster |
| logical xor | 1,024 elements | 1,559.4 | 1,125.9 | 1.39× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,915.8 | 14,369.7 | 1.39× faster |
| zeros | 1,024 elements | 295.7 | 213.2 | 1.39× faster |
| Arguments: array copy | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 755.4 | 543.1 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,050.5 | 10,100.0 | 1.39× faster |
| fromiter | 1,024 elements | 20,934.7 | 14,998.0 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| Output reuse: invert | 512 × 3, int64 | 840.0 | 600.0 | 1.40× faster |
| less equal | 1,024 elements | 623.2 | 442.7 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 1,100.0 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 2,200.0 | 1.41× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 390.0 | 1.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,350.5 | 4,500.0 | 1.41× faster |
| greater equal | 1,024 elements | 626.8 | 443.7 | 1.41× faster |
| Array method: reshape | 3 elements | 254.2 | 179.8 | 1.41× faster |
| nvarray | 3 elements | 199.6 | 140.4 | 1.42× faster |
| Arguments: asarray copy | 8 × 3, float64 | 250.0 | 175.0 | 1.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,200.0 | 1,540.0 | 1.43× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,060.0 | 740.0 | 1.43× faster |
| Arguments: fromiter count | 512 Python integers | 10,365.2 | 7,235.1 | 1.43× faster |
| Output reuse: divide | 512 × 3, float64 | 1,750.1 | 1,220.0 | 1.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 14,301.0 | 9,950.5 | 1.44× faster |
| empty | 1,024 elements | 221.1 | 153.8 | 1.44× faster |
| sqrt out | 512 elements | 820.0 | 570.0 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,350.5 | 4,400.0 | 1.44× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.0 | 270.0 | 1.44× faster |
| flip | 3 elements | 532.5 | 368.0 | 1.45× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 400.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 3,100.0 | 1.45× faster |
| atleast 1d | 1,024 elements | 345.5 | 238.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| atleast 1d | 3 elements | 345.5 | 236.5 | 1.46× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 790.0 | 540.1 | 1.46× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,040.0 | 710.0 | 1.46× faster |
| squeeze | 1 × 3 | 361.5 | 246.5 | 1.47× faster |
| zeros | 3 elements | 199.6 | 136.0 | 1.47× faster |
| float64 | scalar 1,024 | 196.0 | 133.0 | 1.47× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,250.5 | 11,701.0 | 1.47× faster |
| float64 | scalar 3 | 196.5 | 133.0 | 1.48× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,510.0 | 1,020.0 | 1.48× faster |
| empty | 3 elements | 195.6 | 132.1 | 1.48× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 9,100.5 | 1.48× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,400.0 | 11,700.0 | 1.49× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,280.0 | 860.0 | 1.49× faster |
| Array method: astype | 1,024 elements | 899.8 | 601.6 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 3,000.0 | 1.50× faster |
| multiply | 1,024 elements | 779.2 | 518.4 | 1.50× faster |
| Output reuse: isfinite | 512 × 3, float64 | 910.0 | 600.0 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,170.0 | 2,740.0 | 1.52× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,050.0 | 1.52× faster |
| Output reuse: divide | 8 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,515.0 | 2,960.0 | 1.53× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 850.0 | 1.53× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,600.0 | 12,150.5 | 1.53× faster |
| Output reuse: hypot | 512 × 3, float64 | 13,840.2 | 9,020.1 | 1.53× faster |
| sign | 1,024 elements | 1,191.2 | 776.1 | 1.53× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,420.0 | 920.0 | 1.54× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,615.0 | 1,690.0 | 1.55× faster |
| iterable | 3 elements | 179.0 | 115.5 | 1.55× faster |
| flip | 1,024 elements | 572.0 | 369.0 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,800.5 | 2,450.5 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,450.0 | 1.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 18,800.0 | 12,100.0 | 1.55× faster |
| iterable | 1,024 elements | 179.5 | 115.5 | 1.55× faster |
| subtract | 1,024 elements | 787.2 | 506.1 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 13,900.0 | 8,900.0 | 1.56× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,285.0 | 820.0 | 1.57× faster |
| maximum | 1,024 elements | 719.3 | 458.2 | 1.57× faster |
| nvarray | 1,024 elements | 303.0 | 192.9 | 1.57× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,430.0 | 910.0 | 1.57× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,620.0 | 1,030.0 | 1.57× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,340.1 | 850.0 | 1.58× faster |
| Arguments: bincount weights | 8 elements | 585.0 | 370.0 | 1.58× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,900.0 | 13,850.5 | 1.58× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 58,150.7 | 36,660.5 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,650.0 | 2,300.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| concatenate | 3 elements | 654.5 | 410.5 | 1.59× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| sqrt out | 8 elements | 400.0 | 250.0 | 1.60× faster |
| Output reuse: ceil | 8 × 3, float64 | 440.0 | 275.0 | 1.60× faster |
| minimum | 1,024 elements | 727.6 | 452.9 | 1.61× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 821.3 | 510.5 | 1.61× faster |
| Array method: copy | 3 elements | 267.1 | 166.0 | 1.61× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,700.0 | 14,101.0 | 1.61× faster |
| integer operator.multiply | 1,024 elements, int64 | 812.9 | 504.7 | 1.61× faster |
| Arguments: take clip | 512 × 3, float64 | 2,805.0 | 1,740.0 | 1.61× faster |
| square | 1,024 elements | 741.0 | 459.5 | 1.61× faster |
| random.seed | seed value | 1,658.6 | 1,028.0 | 1.61× faster |
| Array method: prod | 1,024 elements | 1,889.0 | 1,169.5 | 1.62× faster |
| sinh | 1,024 elements | 11,442.7 | 7,064.6 | 1.62× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,220.1 | 1,370.0 | 1.62× faster |
| atleast 2d | 1,024 elements | 637.0 | 392.5 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: cos | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| Output reuse: multiply | 8 × 3, float64 | 650.0 | 400.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.5 | 800.0 | 1.63× faster |
| frombuffer.writable | 3 elements | 282.5 | 173.5 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,900.0 | 1.63× faster |
| Array method: flatten | 3 elements | 278.1 | 170.2 | 1.63× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,801.0 | 13,300.0 | 1.64× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| degrees | 3 elements | 349.4 | 212.9 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| atleast 2d | 3 elements | 615.5 | 374.5 | 1.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,250.0 | 760.0 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 850.5 | 1.65× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 400.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,600.0 | 1.65× faster |
| where(condition): 1d | 8 elements | 430.0 | 260.0 | 1.65× faster |
| Arguments: fromiter count | 8 Python integers | 860.0 | 520.0 | 1.65× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| frombuffer.writable | 1,024 elements | 287.0 | 173.5 | 1.65× faster |
| Array method: max | 1,024 elements | 824.3 | 496.5 | 1.66× faster |
| rad2deg | 3 elements | 354.0 | 213.2 | 1.66× faster |
| hypot | 1,024 elements | 9,600.6 | 5,771.6 | 1.66× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| concatenate | 1,024 elements | 1,104.0 | 661.0 | 1.67× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 60,610.8 | 36,245.5 | 1.67× faster |
| radians | 3 elements | 351.3 | 209.8 | 1.67× faster |
| Array method: min | 1,024 elements | 833.4 | 497.6 | 1.67× faster |
| deg2rad | 3 elements | 350.7 | 209.2 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,700.0 | 2,800.0 | 1.68× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 250.1 | 1.68× faster |
| logical xor | 3 elements | 384.8 | 228.7 | 1.68× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| Arguments: astype copy | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| subtract | 3 elements | 383.9 | 227.1 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,600.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,300.0 | 1.70× faster |
| take | 1,024 elements | 2,420.0 | 1,426.5 | 1.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,501.0 | 13,250.5 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: isinf | 8 × 3, float64 | 425.0 | 250.0 | 1.70× faster |
| Output reuse: positive | 8 × 3, float64 | 425.1 | 250.0 | 1.70× faster |
| where(condition): 1d | 512 elements | 1,400.0 | 820.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,100.0 | 2,400.0 | 1.71× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,650.0 | 1,550.0 | 1.71× faster |
| integer negative | 1,024 elements, int64 | 575.2 | 335.9 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.5 | 700.0 | 1.71× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 910.0 | 530.0 | 1.72× faster |
| multiply | 3 elements | 386.7 | 225.1 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 2,500.0 | 1.72× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,290.0 | 750.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,200.0 | 3,600.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,310.0 | 760.0 | 1.72× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 400.0 | 1.72× faster |
| Output reuse: isfinite | 8 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.0 | 5,600.0 | 1.73× faster |
| var | 1,024 elements | 13,083.2 | 7,543.6 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,286.8 | 3,042.5 | 1.74× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,780.4 | 17,690.2 | 1.74× faster |
| Output reuse: sin | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,950.0 | 5,700.0 | 1.75× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 384.0 | 219.8 | 1.75× faster |
| add | 3 elements | 393.2 | 224.9 | 1.75× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 65,060.9 | 37,190.5 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,400.5 | 1.75× faster |
| Output reuse: stack | 512 × 3, float64 | 8,435.1 | 4,820.1 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,580.2 | 6,610.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,500.0 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 880.1 | 500.0 | 1.76× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,700.0 | 5,500.0 | 1.76× faster |
| Arguments: transpose axes | 8 × 3, float64 | 635.0 | 360.0 | 1.76× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 65,700.9 | 37,245.5 | 1.76× faster |
| logical or | 3 elements | 403.6 | 227.9 | 1.77× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,025.1 | 2,830.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,350.5 | 2,450.0 | 1.78× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 20,800.0 | 11,700.0 | 1.78× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| copysign | 3 elements | 454.5 | 255.5 | 1.78× faster |
| integer abs | 1,024 elements, int64 | 655.4 | 367.4 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| Arguments: transpose axes | 512 × 3, float64 | 680.0 | 380.0 | 1.79× faster |
| var | 3 elements | 11,082.6 | 6,186.1 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: negative | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| integer absolute | 1,024 elements, int64 | 669.2 | 370.1 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,340.0 | 740.0 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.5 | 800.0 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 3,250.5 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,300.0 | 11,700.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.0 | 5,600.0 | 1.82× faster |
| true divide | 3 elements | 376.6 | 206.6 | 1.82× faster |
| 2D vector subtraction | pre-existing rows | 413.1 | 226.6 | 1.82× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| integer operator.subtract | 1,024 elements, int64 | 700.9 | 381.9 | 1.84× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 749.1 | 407.8 | 1.84× faster |
| 2D vector addition | pre-existing rows | 417.4 | 227.1 | 1.84× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,030.0 | 560.0 | 1.84× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 920.0 | 500.0 | 1.84× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 380.0 | 1.84× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,605.2 | 6,290.1 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,701.0 | 12,300.0 | 1.85× faster |
| integer operator.absolute | 1,024 elements, int64 | 677.0 | 366.8 | 1.85× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 752.5 | 407.4 | 1.85× faster |
| empty like | 3 elements | 370.5 | 200.5 | 1.85× faster |
| sinh | 3 elements | 461.5 | 249.5 | 1.85× faster |
| Output reuse: hypot | 8 × 3, float64 | 815.0 | 440.0 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| isscalar | 1,024 elements | 803.5 | 432.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,000.0 | 2,150.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,600.0 | 11,600.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,000.0 | 12,300.0 | 1.87× faster |
| fabs | 3 elements | 425.5 | 227.5 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,050.5 | 12,300.0 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| sin out | 8 elements | 450.0 | 240.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Array protocol: unpickle | 3 int64 elements | 4,720.0 | 2,508.7 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,600.0 | 1.88× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,200.0 | 7,000.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,350.5 | 2,300.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,050.5 | 12,150.5 | 1.90× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,330.1 | 700.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 590.0 | 310.0 | 1.90× faster |
| frombuffer | 3 elements | 346.5 | 182.0 | 1.90× faster |
| log2 | 3 elements | 428.5 | 225.0 | 1.90× faster |
| linalg.norm | 1,024 elements | 1,659.6 | 871.4 | 1.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,300.5 | 11,700.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,301.0 | 3,300.0 | 1.91× faster |
| Output reuse: clip | 512 × 3, float64 | 3,560.0 | 1,860.0 | 1.91× faster |
| fmin | 3 elements | 497.0 | 259.5 | 1.92× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,800.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,400.0 | 4,900.0 | 1.92× faster |
| log1p | 3 elements | 447.0 | 233.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,600.0 | 1.92× faster |
| repeat | 1,024 elements | 2,853.5 | 1,483.0 | 1.92× faster |
| 3D vector subtraction | pre-existing rows | 412.8 | 214.5 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 2,650.0 | 1.92× faster |
| integer power | 3 elements, int64 | 432.7 | 224.6 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 570.0 | 295.0 | 1.93× faster |
| normalize | 1,024 elements | 3,184.8 | 1,647.3 | 1.93× faster |
| bitwise or | 1,024 elements | 725.0 | 374.9 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,450.0 | 2,300.0 | 1.93× faster |
| log | 3 elements | 477.0 | 246.0 | 1.94× faster |
| rint | 3 elements | 436.5 | 225.0 | 1.94× faster |
| expm1 | 3 elements | 423.0 | 218.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| copy | 3 elements | 521.0 | 268.0 | 1.94× faster |
| arctan | 3 elements | 417.5 | 214.0 | 1.95× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,820.1 | 2,980.1 | 1.95× faster |
| fromiter | 3 elements | 777.0 | 397.5 | 1.95× faster |
| integer operator.add | 1,024 elements, int64 | 771.4 | 394.6 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 13,700.0 | 7,000.0 | 1.96× faster |
| bitwise and | 1,024 elements | 717.0 | 366.3 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,600.0 | 4,900.0 | 1.96× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,000.0 | 510.0 | 1.96× faster |
| greater | 3 elements | 392.3 | 199.9 | 1.96× faster |
| frombuffer | 1,024 elements | 342.5 | 174.5 | 1.96× faster |
| ndim | 1,024 elements | 270.5 | 137.5 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,100.0 | 10,200.0 | 1.97× faster |
| Array method: astype | 3 elements | 390.4 | 198.0 | 1.97× faster |
| arcsin | 3 elements | 435.0 | 220.5 | 1.97× faster |
| matmul | 1,024 elements | 963.9 | 488.3 | 1.97× faster |
| exp | 3 elements | 424.5 | 215.0 | 1.97× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,620.1 | 820.0 | 1.98× faster |
| logical and | 3 elements | 392.8 | 198.7 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,900.0 | 9,050.5 | 1.98× faster |
| divide | 3 elements | 395.8 | 200.0 | 1.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 30,390.4 | 15,340.2 | 1.98× faster |
| bitwise xor | 1,024 elements | 791.3 | 399.0 | 1.98× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 30,435.4 | 15,335.2 | 1.98× faster |
| ndim | 3 elements | 271.0 | 136.5 | 1.99× faster |
| not equal | 3 elements | 396.1 | 199.5 | 1.99× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 7,000.0 | 1.99× faster |
| less | 3 elements | 395.1 | 198.7 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,100.0 | 10,100.0 | 1.99× faster |
| integer subtract | 1,024 elements, int64 | 733.4 | 368.2 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,300.0 | 2,150.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,200.0 | 9,600.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 350.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 340.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 520.0 | 260.0 | 2.00× faster |
| operator.xor | 1,024 elements | 731.4 | 364.2 | 2.01× faster |
| equal | 3 elements | 397.8 | 197.6 | 2.01× faster |
| bitwise invert | 1,024 elements | 617.4 | 306.5 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,750.5 | 9,800.0 | 2.02× faster |
| bitwise not | 1,024 elements | 618.2 | 306.6 | 2.02× faster |
| arccos | 3 elements | 354.2 | 175.4 | 2.02× faster |
| arctan2 | 3 elements | 442.3 | 219.0 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,450.5 | 2,200.0 | 2.02× faster |
| integer pow | 3 elements, int64 | 403.5 | 199.3 | 2.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 592.5 | 292.5 | 2.03× faster |
| diagonal | 1 × 3 | 864.5 | 426.5 | 2.03× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,488.9 | 3,692.3 | 2.03× faster |
| integer operator.negative | 1,024 elements, int64 | 642.8 | 316.9 | 2.03× faster |
| size | 3 elements | 318.5 | 157.0 | 2.03× faster |
| tan | 3 elements | 363.4 | 179.0 | 2.03× faster |
| cos | 3 elements | 385.7 | 189.9 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,500.0 | 9,600.0 | 2.03× faster |
| Output reuse: take | 8 × 3, float64 | 2,255.0 | 1,110.0 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,500.0 | 2.03× faster |
| 2D vector component-wise division | pre-existing rows | 406.7 | 199.9 | 2.03× faster |
| negative | 1,024 elements | 589.0 | 289.5 | 2.03× faster |
| size | 1,024 elements | 318.0 | 156.0 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,100.0 | 2,500.0 | 2.04× faster |
| logical or | 1,024 elements | 1,567.9 | 768.4 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 14,300.5 | 7,000.0 | 2.04× faster |
| integer add | 1,024 elements, int64 | 754.0 | 368.7 | 2.05× faster |
| diagonal | 32 × 32 | 905.0 | 442.5 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,700.0 | 1,320.1 | 2.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D vector component-wise multiplication | pre-existing rows | 454.7 | 221.8 | 2.05× faster |
| Array method: copy | 1,024 elements | 476.3 | 232.2 | 2.05× faster |
| in-place mod | 1,024 elements | 8,000.0 | 3,900.0 | 2.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,650.1 | 4,700.1 | 2.05× faster |
| Arguments: empty like shape | 512 × 3, float64 | 575.0 | 280.0 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,350.0 | 9,400.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,800.5 | 11,550.5 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,650.0 | 800.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| bincount | 3 elements | 480.0 | 232.5 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,800.0 | 11,500.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.5 | 2,100.0 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,850.5 | 11,000.0 | 2.08× faster |
| Arguments: take clip | 8 × 3, float64 | 1,330.0 | 640.0 | 2.08× faster |
| fmax | 3 elements | 539.5 | 259.5 | 2.08× faster |
| where(condition): 2d | 512 × 2 | 4,990.1 | 2,400.1 | 2.08× faster |
| integer remainder | 1,024 elements, int64 | 8,311.0 | 3,993.8 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,200.0 | 4,900.0 | 2.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,600.0 | 4,600.0 | 2.09× faster |
| dot | 1,024 elements | 713.9 | 342.0 | 2.09× faster |
| sin | 3 elements | 367.4 | 176.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| Output reuse: fmin | 8 × 3, float64 | 670.0 | 320.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,850.0 | 9,000.0 | 2.09× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,300.0 | 620.0 | 2.10× faster |
| isscalar | 3 elements | 841.0 | 400.5 | 2.10× faster |
| arange | 3 elements | 441.9 | 210.3 | 2.10× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,540.0 | 2,160.0 | 2.10× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,365.1 | 1,600.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,900.5 | 2.10× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.0 | 4,700.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,810.0 | 1,330.0 | 2.11× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,480.0 | 700.0 | 2.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,500.0 | 7,800.0 | 2.12× faster |
| arcsinh | 3 elements | 467.0 | 220.5 | 2.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 890.0 | 420.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 2,500.0 | 2.12× faster |
| integer mod | 1,024 elements, int64 | 7,564.1 | 3,567.6 | 2.12× faster |
| operator.divmod | 3 elements | 996.9 | 469.3 | 2.12× faster |
| 3D vector addition | pre-existing rows | 456.5 | 214.8 | 2.13× faster |
| bitwise and | 3 elements | 404.5 | 190.3 | 2.13× faster |
| hypot | 3 elements | 399.0 | 187.4 | 2.13× faster |
| ceil | 3 elements | 386.0 | 181.0 | 2.13× faster |
| 3D vector component-wise multiplication | pre-existing rows | 458.6 | 215.0 | 2.13× faster |
| minimum | 3 elements | 400.5 | 187.6 | 2.13× faster |
| bitwise or | 3 elements | 378.7 | 177.3 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.5 | 2,200.0 | 2.14× faster |
| integer power | 1,024 elements, int64 | 1,943.9 | 908.8 | 2.14× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,070.1 | 2,370.1 | 2.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,150.0 | 2.14× faster |
| Array method: flatten | 1,024 elements | 489.7 | 228.8 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,500.0 | 4,900.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| log10 | 3 elements | 472.5 | 220.0 | 2.15× faster |
| maximum | 3 elements | 396.7 | 184.7 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 26,650.5 | 12,400.5 | 2.15× faster |
| right shift | 3 elements | 387.0 | 180.0 | 2.15× faster |
| Arguments: tobytes order | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,308.8 | 608.6 | 2.15× faster |
| left shift | 3 elements | 388.1 | 180.4 | 2.15× faster |
| greater equal | 3 elements | 425.2 | 197.4 | 2.15× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.5 | 650.0 | 2.15× faster |
| 3D vector component-wise division | pre-existing rows | 406.1 | 188.4 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,900.0 | 2.16× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,770.0 | 820.0 | 2.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.5 | 2,200.0 | 2.16× faster |
| integer multiply | 3 elements, int64 | 383.5 | 177.3 | 2.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,450.0 | 2.16× faster |
| squared distance | 1,024 elements | 1,650.0 | 761.6 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| floor | 3 elements | 382.0 | 176.3 | 2.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 910.1 | 420.0 | 2.17× faster |
| integer pow | 1,024 elements, int64 | 1,988.5 | 915.8 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,800.0 | 10,950.0 | 2.17× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 870.0 | 400.0 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,500.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,200.0 | 2.18× faster |
| integer add | 3 elements, int64 | 383.8 | 175.7 | 2.18× faster |
| integer divmod | 3 elements, int64 | 938.2 | 428.9 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,100.0 | 2.19× faster |
| integer subtract | 3 elements, int64 | 385.4 | 175.9 | 2.19× faster |
| fmin.different | 3 elements | 434.0 | 198.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,700.5 | 2,600.0 | 2.19× faster |
| less equal | 3 elements | 418.9 | 191.0 | 2.19× faster |
| signbit | 3 elements | 432.5 | 197.0 | 2.20× faster |
| integer true divide | 1,024 elements, int64 | 2,411.2 | 1,098.2 | 2.20× faster |
| isnan | 3 elements | 415.0 | 189.0 | 2.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,600.0 | 8,900.0 | 2.20× faster |
| integer operator.invert | 1,024 elements, int64 | 627.6 | 284.7 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,850.0 | 9,000.0 | 2.21× faster |
| 2D vector absolute value | pre-existing rows | 357.1 | 161.9 | 2.21× faster |
| isinf | 3 elements | 442.5 | 200.5 | 2.21× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,000.0 | 7,701.0 | 2.21× faster |
| integer divide | 1,024 elements, int64 | 2,417.8 | 1,095.2 | 2.21× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,400.0 | 2.21× faster |
| isfinite | 3 elements | 476.0 | 215.5 | 2.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| integer mod | 3 elements, int64 | 421.2 | 190.5 | 2.21× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,494.6 | 1,127.4 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 424.2 | 191.7 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,200.0 | 2.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 710.0 | 320.0 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| integer greater | 3 elements, int64 | 404.9 | 182.0 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 405.6 | 182.2 | 2.23× faster |
| positive | 3 elements | 354.4 | 159.2 | 2.23× faster |
| bitwise not | 3 elements | 355.4 | 159.4 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,901.0 | 11,601.0 | 2.23× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,720.0 | 770.1 | 2.23× faster |
| arange | 1,024 elements | 735.7 | 329.3 | 2.23× faster |
| logical not | 3 elements | 358.4 | 160.3 | 2.24× faster |
| random.randint | 1,024 elements | 13,965.0 | 6,238.2 | 2.24× faster |
| Output reuse: greater | 8 × 3, float64 | 650.0 | 290.0 | 2.24× faster |
| integer equal | 3 elements, int64 | 405.5 | 180.7 | 2.24× faster |
| sign | 3 elements | 367.7 | 163.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: greater equal | 8 × 3, float64 | 675.1 | 300.0 | 2.25× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,454.3 | 3,756.8 | 2.25× faster |
| integer less | 3 elements, int64 | 404.4 | 179.7 | 2.25× faster |
| bitwise invert | 3 elements | 357.6 | 158.7 | 2.25× faster |
| integer abs | 3 elements, int64 | 357.0 | 158.4 | 2.25× faster |
| integer negative | 3 elements, int64 | 364.1 | 161.5 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,750.0 | 2,100.0 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,750.0 | 2,100.0 | 2.26× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 305.0 | 2.26× faster |
| Array protocol: pickle | 3 int64 elements | 6,822.3 | 3,015.1 | 2.26× faster |
| invert | 1,024 elements | 628.0 | 277.5 | 2.26× faster |
| Array method: all | 1,024 elements | 1,547.3 | 683.4 | 2.26× faster |
| invert | 3 elements | 356.8 | 157.5 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| interp.periodic | 1,024 elements | 37,836.0 | 16,677.2 | 2.27× faster |
| integer positive | 3 elements, int64 | 364.4 | 160.5 | 2.27× faster |
| bitwise xor | 3 elements | 425.0 | 187.1 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,100.0 | 8,400.0 | 2.27× faster |
| integer operator.power | 1,024 elements, int64 | 2,039.1 | 895.6 | 2.28× faster |
| integer absolute | 3 elements, int64 | 357.1 | 156.6 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,101.0 | 11,000.5 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,050.5 | 10,100.0 | 2.28× faster |
| integer less equal | 3 elements, int64 | 409.2 | 179.2 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,500.5 | 11,600.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,750.5 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| nonzero | 1,024 elements | 3,096.0 | 1,353.5 | 2.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 6,900.0 | 2.29× faster |
| integer maximum | 3 elements, int64 | 391.8 | 170.6 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 2,350.0 | 2.30× faster |
| sqrt | 3 elements | 347.2 | 151.0 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,000.0 | 10,000.0 | 2.30× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 7,000.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,350.5 | 4,500.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,100.0 | 8,300.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 650.5 | 2.31× faster |
| copy | 1,024 elements | 835.0 | 362.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 650.0 | 2.31× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,320.0 | 1,005.0 | 2.31× faster |
| Output reuse: copysign | 8 × 3, float64 | 670.0 | 290.1 | 2.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,900.0 | 2.32× faster |
| squeeze | 1 × 16 × 64 | 396.5 | 171.0 | 2.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 16,200.0 | 6,950.0 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,100.0 | 9,900.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,550.5 | 9,200.5 | 2.34× faster |
| Output reuse: abs | 512 × 3, float64 | 1,360.0 | 580.1 | 2.34× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,450.0 | 2.34× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| integer remainder | 3 elements, int64 | 434.5 | 185.3 | 2.34× faster |
| Output reuse: cos | 512 × 3, float64 | 9,900.2 | 4,220.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,000.0 | 9,800.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,300.0 | 2.35× faster |
| abs | 1,024 elements | 640.9 | 272.5 | 2.35× faster |
| array split | 1,024 elements | 9,193.1 | 3,908.6 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D vector unary plus | pre-existing rows | 387.2 | 164.2 | 2.36× faster |
| squared length | 1,024 elements | 794.3 | 336.7 | 2.36× faster |
| column stack | 1,024 elements | 3,104.5 | 1,314.0 | 2.36× faster |
| Output reuse: tan | 512 × 3, float64 | 12,465.2 | 5,275.1 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,200.0 | 2.36× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,530.0 | 1,070.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,800.5 | 10,900.0 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,600.0 | 9,500.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,300.0 | 3,900.5 | 2.38× faster |
| absolute | 1,024 elements | 649.5 | 272.0 | 2.39× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.0 | 3,000.0 | 2.40× faster |
| Output reuse: equal | 8 × 3, float64 | 660.0 | 275.0 | 2.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,101.0 | 9,200.0 | 2.40× faster |
| integer minimum | 3 elements, int64 | 411.0 | 170.8 | 2.41× faster |
| operator.matmul | 1,024 elements | 874.0 | 363.0 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,300.0 | 5,100.0 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| integer operator.power | 3 elements, int64 | 448.0 | 185.7 | 2.41× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 16,650.0 | 6,900.0 | 2.41× faster |
| integer not equal | 3 elements, int64 | 435.1 | 180.3 | 2.41× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,250.0 | 3,000.0 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,450.5 | 600.0 | 2.42× faster |
| transpose | 16 × 64 | 515.0 | 212.5 | 2.42× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,450.0 | 1,010.1 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,700.0 | 700.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,100.0 | 2,100.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,001.0 | 7,000.0 | 2.43× faster |
| sin out | 512 elements | 3,360.1 | 1,380.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,500.0 | 3,900.0 | 2.44× faster |
| divmod | 3 elements | 935.6 | 384.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,800.0 | 3,200.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| result type | 1,024 elements | 258.6 | 105.9 | 2.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 7,000.0 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 660.0 | 270.0 | 2.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 660.1 | 270.0 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 490.3 | 200.3 | 2.45× faster |
| cumprod | 1,024 elements | 5,403.2 | 2,205.9 | 2.45× faster |
| result type | 3 elements | 257.4 | 105.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,550.0 | 2.45× faster |
| Output reuse: sin | 512 × 3, float64 | 10,400.2 | 4,240.1 | 2.45× faster |
| Output reuse: take | 512 × 3, float64 | 4,205.1 | 1,710.0 | 2.46× faster |
| inner | 1,024 elements | 971.0 | 394.5 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,300.0 | 2.46× faster |
| 3D vector absolute value | pre-existing rows | 359.3 | 145.9 | 2.46× faster |
| abs | 3 elements | 370.1 | 150.2 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,450.0 | 1,400.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| integer operator.greater | 3 elements, int64 | 444.6 | 179.6 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,201.0 | 2,100.0 | 2.48× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 270.1 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,351.0 | 9,400.5 | 2.48× faster |
| arcsinh | 1,024 elements | 18,034.8 | 7,259.6 | 2.48× faster |
| integer operator.equal | 3 elements, int64 | 443.8 | 178.5 | 2.49× faster |
| integer operator.invert | 3 elements, int64 | 406.9 | 163.1 | 2.49× faster |
| absolute | 3 elements | 373.5 | 149.6 | 2.50× faster |
| integer operator.bitwise or | 3 elements, int64 | 445.0 | 178.2 | 2.50× faster |
| operator.right shift | 3 elements | 441.2 | 176.6 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 2,100.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| integer operator.less | 3 elements, int64 | 446.8 | 178.5 | 2.50× faster |
| where | 1,024 elements | 1,709.6 | 682.8 | 2.50× faster |
| integer operator.bitwise and | 3 elements, int64 | 446.2 | 178.1 | 2.51× faster |
| operator.floordiv | 3 elements | 457.6 | 182.2 | 2.51× faster |
| split | 1,024 elements | 10,141.1 | 4,029.1 | 2.52× faster |
| integer operator.not equal | 3 elements, int64 | 450.5 | 178.8 | 2.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,050.0 | 2,400.0 | 2.52× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 44,575.6 | 17,645.2 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| integer operator.greater equal | 3 elements, int64 | 449.5 | 177.7 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| operator.left shift | 3 elements | 442.6 | 174.2 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.5 | 2,400.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,900.0 | 3,100.0 | 2.55× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,020.0 | 400.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,150.0 | 2.56× faster |
| operator.divmod | 1,024 elements | 9,134.9 | 3,564.9 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 770.0 | 300.0 | 2.57× faster |
| Output reuse: round | 8 × 3, float64 | 1,490.0 | 580.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,900.0 | 2.58× faster |
| bool | scalar 3 | 290.5 | 112.5 | 2.58× faster |
| integer divmod | 1,024 elements, int64 | 9,207.7 | 3,565.2 | 2.58× faster |
| shape | 1,024 elements | 293.5 | 113.5 | 2.59× faster |
| negative | 3 elements | 386.7 | 149.4 | 2.59× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 441.5 | 169.2 | 2.61× faster |
| 3D vector unary plus | pre-existing rows | 386.2 | 148.0 | 2.61× faster |
| integer operator.add | 3 elements, int64 | 444.4 | 170.3 | 2.61× faster |
| copysign | 1,024 elements | 1,315.5 | 503.5 | 2.61× faster |
| integer operator.multiply | 3 elements, int64 | 447.8 | 171.3 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.5 | 2,100.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,100.0 | 9,200.0 | 2.62× faster |
| operator.xor | 3 elements | 461.9 | 175.6 | 2.63× faster |
| integer operator.negative | 3 elements, int64 | 412.7 | 156.7 | 2.63× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 31,660.5 | 11,990.2 | 2.64× faster |
| Array method: prod | 3 elements | 803.0 | 304.0 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 405.9 | 153.5 | 2.64× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,370.1 | 895.0 | 2.65× faster |
| flatnonzero | 1,024 elements | 3,862.1 | 1,455.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,701.0 | 9,300.0 | 2.66× faster |
| integer operator.less equal | 3 elements, int64 | 472.8 | 178.0 | 2.66× faster |
| array split | 3 elements | 8,354.1 | 3,140.0 | 2.66× faster |
| random.rand | 3 elements | 702.5 | 264.0 | 2.66× faster |
| prod | 1,024 elements | 2,890.5 | 1,086.0 | 2.66× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,250.0 | 1,220.0 | 2.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| unravel index | 3 elements | 865.0 | 324.0 | 2.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,390.0 | 520.1 | 2.67× faster |
| integer operator.positive | 3 elements, int64 | 415.4 | 155.3 | 2.67× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,980.1 | 740.0 | 2.68× faster |
| column stack | 3 elements | 1,901.0 | 710.0 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,050.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,700.0 | 1,750.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,800.0 | 2,900.0 | 2.69× faster |
| Array method: sum | 1,024 elements | 873.9 | 324.8 | 2.69× faster |
| nanmin | 1,024 elements, finite/NaN | 3,637.5 | 1,350.5 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,535.1 | 1,310.1 | 2.70× faster |
| Arguments: interp period | 512 elements | 17,210.3 | 6,370.1 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,550.0 | 8,700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,500.0 | 7,200.0 | 2.71× faster |
| reshape | 1,024 elements | 887.0 | 327.5 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,800.0 | 7,300.0 | 2.71× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,120.1 | 1,150.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 760.0 | 280.0 | 2.71× faster |
| nonzero | 3 elements | 695.0 | 256.0 | 2.71× faster |
| shape | 3 elements | 315.5 | 116.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,900.0 | 2,900.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,550.5 | 3,850.5 | 2.74× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,350.0 | 2.74× faster |
| 3D vector negation | pre-existing rows | 389.2 | 142.0 | 2.74× faster |
| transpose | 1 × 3 | 525.0 | 191.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,450.0 | 3,800.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,800.0 | 3,200.0 | 2.75× faster |
| around.decimals | 3 elements | 3,087.0 | 1,122.5 | 2.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,720.0 | 1,350.0 | 2.76× faster |
| cos | 1,024 elements | 6,863.9 | 2,486.8 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,250.5 | 6,600.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| operator.floordiv | 1,024 elements | 7,723.2 | 2,788.6 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.5 | 1,300.0 | 2.77× faster |
| integer floor divide | 1,024 elements, int64 | 7,712.7 | 2,781.0 | 2.77× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,970.0 | 710.0 | 2.77× faster |
| sort | 3 elements, non-monotonic | 984.0 | 354.5 | 2.78× faster |
| nanmax | 1,024 elements, finite/NaN | 3,674.1 | 1,323.0 | 2.78× faster |
| sin | 1,024 elements | 6,299.5 | 2,267.9 | 2.78× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,725.1 | 980.0 | 2.78× faster |
| bool | scalar 1,024 | 322.0 | 115.5 | 2.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,050.5 | 8,600.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.5 | 1,500.0 | 2.80× faster |
| 2D vector negation | pre-existing rows | 438.8 | 156.4 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,500.0 | 1,600.0 | 2.81× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,815.0 | 645.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,350.0 | 1,900.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,700.5 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.5 | 2,400.0 | 2.83× faster |
| Array method: max | 3 elements | 611.0 | 215.6 | 2.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,150.5 | 9,200.0 | 2.84× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| Array method: min | 3 elements | 618.5 | 217.2 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| argmax | 1,024 elements | 1,646.5 | 577.0 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,050.5 | 8,700.0 | 2.88× faster |
| array | 3 elements | 729.4 | 252.4 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,900.0 | 9,300.0 | 2.89× faster |
| Output reuse: negative | 512 × 3, float64 | 1,710.0 | 590.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,700.0 | 3,000.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 3,105.0 | 1,070.1 | 2.90× faster |
| tan | 1,024 elements | 8,236.5 | 2,832.0 | 2.91× faster |
| array equiv | 1,024 elements | 2,714.5 | 932.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 1,950.5 | 2.92× faster |
| diag | 3 elements | 1,252.5 | 428.5 | 2.92× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,300.5 | 6,600.0 | 2.92× faster |
| count nonzero | 3 elements | 389.0 | 133.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| integer true divide | 3 elements, int64 | 892.8 | 303.9 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,300.5 | 8,600.0 | 2.94× faster |
| split | 3 elements | 9,220.1 | 3,117.5 | 2.96× faster |
| integer divide | 3 elements, int64 | 896.4 | 302.0 | 2.97× faster |
| integer positive | 1,024 elements, int64 | 658.2 | 221.7 | 2.97× faster |
| round.decimals | 3 elements | 3,067.5 | 1,033.0 | 2.97× faster |
| isneginf | 1,024 elements | 2,060.5 | 689.0 | 2.99× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 700.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,500.5 | 500.0 | 3.00× faster |
| vstack | 1,024 elements | 2,983.5 | 993.0 | 3.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 673.1 | 223.8 | 3.01× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,205.2 | 5,380.1 | 3.01× faster |
| int64 | scalar 1,024 | 345.5 | 114.5 | 3.02× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 459.0 | 152.0 | 3.02× faster |
| empty like | 1,024 elements | 585.0 | 193.5 | 3.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,750.0 | 1,900.0 | 3.03× faster |
| arccos | 1,024 elements | 6,447.6 | 2,124.4 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,250.0 | 1,400.0 | 3.04× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.5 | 2,200.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,600.0 | 3.06× faster |
| vstack | 3 elements | 2,287.0 | 745.5 | 3.07× faster |
| Output reuse: clip | 8 × 3, float64 | 2,670.0 | 870.0 | 3.07× faster |
| intp | scalar 1,024 | 370.0 | 120.5 | 3.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| ptp | 1,024 elements | 2,832.5 | 921.0 | 3.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| integer operator.positive | 1,024 elements, int64 | 662.0 | 214.2 | 3.09× faster |
| array equal | 1,024 elements | 2,163.5 | 700.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 450.0 | 3.11× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,900.1 | 610.0 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,200.0 | 700.0 | 3.14× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 700.0 | 3.14× faster |
| degrees | 1,024 elements | 1,710.1 | 544.1 | 3.14× faster |
| reshape | 3 elements | 929.0 | 295.0 | 3.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| interp | 3 elements | 915.5 | 290.0 | 3.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| interp.unordered | 3 elements | 1,055.5 | 332.5 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| integer operator.true divide | 3 elements, int64 | 929.5 | 292.1 | 3.18× faster |
| rad2deg | 1,024 elements | 1,719.9 | 540.3 | 3.18× faster |
| eye | 2 × 2 | 1,258.5 | 393.5 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,250.0 | 390.0 | 3.21× faster |
| int64 | scalar 3 | 367.0 | 114.5 | 3.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 1,800.0 | 3.22× faster |
| array equiv | 3 elements | 1,971.5 | 611.5 | 3.22× faster |
| Arguments: index range | 512 × 3, float64 | 27,245.4 | 8,450.1 | 3.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,810.0 | 870.1 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,400.0 | 1,670.0 | 3.23× faster |
| fliplr | 1,024 elements | 459.5 | 142.0 | 3.24× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| diag | 32 elements | 1,763.0 | 542.0 | 3.25× faster |
| stack | 1,024 elements | 3,217.8 | 987.6 | 3.26× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,201.0 | 6,800.0 | 3.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,300.0 | 8,000.0 | 3.29× faster |
| fliplr | 3 elements | 472.0 | 143.5 | 3.29× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,250.0 | 380.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,600.0 | 1,700.0 | 3.29× faster |
| distance | 1,024 elements | 2,818.9 | 855.0 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,525.1 | 2,280.0 | 3.30× faster |
| eye | 32 × 32 | 1,689.5 | 511.0 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,300.0 | 3.31× faster |
| intp | scalar 3 | 380.5 | 115.0 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.5 | 1,600.5 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| trace | 32 × 32 | 1,402.5 | 421.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,000.5 | 8,400.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| Array protocol: iter | 3 int64 elements | 721.1 | 214.6 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,760.1 | 2,900.1 | 3.37× faster |
| trace | 1 × 3 | 1,387.5 | 412.0 | 3.37× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 22,601.0 | 6,700.0 | 3.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,900.2 | 2,910.0 | 3.40× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,050.0 | 600.0 | 3.42× faster |
| Output reuse: std | 512 × 3, float64 | 32,870.5 | 9,620.2 | 3.42× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,273.0 | 10,309.5 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,680.0 | 490.0 | 3.43× faster |
| Array protocol: iter | 1,024 int64 elements | 34,966.5 | 10,144.9 | 3.45× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,155.0 | 625.0 | 3.45× faster |
| count nonzero | 1,024 elements | 904.0 | 260.5 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| Array method: any | 3 elements | 1,467.0 | 422.0 | 3.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,490.0 | 1,000.0 | 3.49× faster |
| isposinf | 1,024 elements | 2,564.5 | 733.5 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.5 | 1,100.0 | 3.50× faster |
| frombuffer.offset | 3 elements | 670.5 | 191.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,000.0 | 3,700.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 3,700.0 | 3.51× faster |
| Output reuse: stack | 8 × 3, float64 | 3,690.1 | 1,050.1 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,701.0 | 3,600.0 | 3.53× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,150.5 | 4,000.0 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| matmul | 3 elements | 792.5 | 223.8 | 3.54× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,350.0 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,900.0 | 3,900.0 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,500.0 | 700.0 | 3.57× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,601.0 | 3,800.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.5 | 950.0 | 3.58× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,000.5 | 3,900.0 | 3.59× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.5 | 500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.0 | 3,900.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,350.0 | 1,200.0 | 3.62× faster |
| broadcast arrays | 3 elements | 1,488.0 | 410.0 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,801.0 | 3,800.0 | 3.63× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 300.0 | 3.63× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,180.1 | 1,150.0 | 3.63× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,200.0 | 3,900.0 | 3.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,400.0 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 21,245.3 | 5,800.1 | 3.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,030.0 | 1,100.0 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,200.0 | 3,600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.5 | 1,200.0 | 3.67× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,790.1 | 760.0 | 3.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,010.0 | 1,090.1 | 3.68× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,500.0 | 950.0 | 3.68× faster |
| searchsorted | 1,024 elements | 14,159.2 | 3,840.6 | 3.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,300.0 | 3.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,400.1 | 1,190.0 | 3.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,740.0 | 470.0 | 3.70× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,495.1 | 940.0 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 3,750.0 | 3.73× faster |
| Output reuse: radians | 512 × 3, float64 | 2,730.0 | 730.0 | 3.74× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.5 | 1,200.0 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.5 | 3,400.0 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 916.5 | 243.3 | 3.77× faster |
| frombuffer.offset | 1,024 elements | 728.5 | 192.5 | 3.78× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 30,700.0 | 8,100.0 | 3.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,900.0 | 3,400.0 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,900.0 | 3,400.0 | 3.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.5 | 2,000.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.5 | 1,000.0 | 3.80× faster |
| ravel multi index | 3 elements | 1,008.0 | 265.0 | 3.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 2,100.0 | 3.81× faster |
| array equal | 3 elements | 1,671.0 | 438.5 | 3.81× faster |
| broadcast arrays | 1,024 elements | 1,554.0 | 406.0 | 3.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 600.0 | 3.83× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 719.6 | 187.1 | 3.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,350.0 | 350.0 | 3.86× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,890.0 | 490.0 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 900.2 | 232.9 | 3.87× faster |
| positive | 1,024 elements | 838.0 | 215.5 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,010.0 | 1,030.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.5 | 950.0 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 896.7 | 230.2 | 3.90× faster |
| 2D vector addition | existing row, tuple as left operand | 731.0 | 187.6 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 904.8 | 232.2 | 3.90× faster |
| argmin | 1,024 elements | 1,693.5 | 434.5 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,200.0 | 8,000.0 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 899.4 | 230.5 | 3.90× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,640.1 | 420.0 | 3.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,700.0 | 1,200.0 | 3.92× faster |
| Array method: sum | 3 elements | 601.1 | 153.4 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 3,800.0 | 3.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,100.5 | 1,300.0 | 3.92× faster |
| 2D vector subtraction | existing row, tuple as left operand | 750.5 | 191.1 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,400.0 | 3,150.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,400.5 | 3,150.0 | 3.94× faster |
| stack | 3 elements | 2,409.9 | 610.8 | 3.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 741.0 | 187.8 | 3.95× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 723.9 | 183.1 | 3.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 919.8 | 232.5 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 932.4 | 235.2 | 3.96× faster |
| Arguments: searchsorted right | 512 elements | 1,230.0 | 310.0 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,500.0 | 3,400.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,550.5 | 3,150.5 | 3.98× faster |
| diff | 1,024 elements | 3,359.0 | 843.0 | 3.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,550.0 | 3,400.0 | 3.99× faster |
| 2D vector subtraction | existing row, tuple as right operand | 747.0 | 187.0 | 3.99× faster |
| 2D vector addition | indexed row, tuple as right operand | 921.7 | 230.7 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 3,200.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,600.0 | 3,400.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,200.0 | 3,800.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,200.5 | 3,800.0 | 4.00× faster |
| 2D vector addition | existing row, tuple as right operand | 739.6 | 184.7 | 4.00× faster |
| rollaxis | 1 × 3 | 848.5 | 211.5 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 936.9 | 232.8 | 4.02× faster |
| ix  | 1,024 elements | 3,024.6 | 751.4 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 948.3 | 235.5 | 4.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 923.5 | 228.4 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 943.4 | 232.8 | 4.05× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,300.0 | 320.1 | 4.06× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,300.0 | 320.0 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 952.9 | 234.5 | 4.06× faster |
| outer | 1,024 elements | 12,547.7 | 3,087.5 | 4.06× faster |
| full | 1,024 elements | 1,152.5 | 283.5 | 4.07× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 943.7 | 231.9 | 4.07× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| full like | 1,024 elements | 1,274.0 | 312.5 | 4.08× faster |
| broadcast shapes | 1,024 elements | 1,405.0 | 344.0 | 4.08× faster |
| 3D vector addition | indexed row, tuple as right operand | 947.3 | 231.8 | 4.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,100.0 | 3,200.0 | 4.09× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,310.0 | 320.0 | 4.09× faster |
| where | 3 elements | 825.7 | 201.5 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 759.5 | 185.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| rollaxis | 16 × 64 | 865.5 | 210.5 | 4.11× faster |
| determinant | 32 × 32 | 10,219.1 | 2,485.4 | 4.11× faster |
| 3D vector addition | indexed row, tuple as left operand | 957.9 | 232.8 | 4.11× faster |
| linalg.det | 32 × 32 | 10,203.6 | 2,471.9 | 4.13× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,301.0 | 3,700.0 | 4.14× faster |
| flatnonzero | 3 elements | 1,464.5 | 354.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: positive | 512 × 3, float64 | 1,660.0 | 400.1 | 4.15× faster |
| linspace: dtype=int64 | 512 samples | 7,955.1 | 1,910.0 | 4.16× faster |
| integer operator.matmul | 3 elements, int64 | 791.7 | 189.9 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,440.0 | 1,060.0 | 4.19× faster |
| cumsum | 1,024 elements | 4,468.6 | 1,063.0 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,300.5 | 3,400.0 | 4.21× faster |
| vecdot | 3 elements | 711.0 | 168.5 | 4.22× faster |
| interp.unordered | 1,024 elements | 54,404.7 | 12,869.2 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.5 | 1,300.0 | 4.23× faster |
| moveaxis | 1 × 3 | 3,625.1 | 856.0 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,300.0 | 2,900.0 | 4.24× faster |
| ix  | 3 elements | 3,089.3 | 727.8 | 4.24× faster |
| Output reuse: var | 512 × 3, float64 | 31,830.4 | 7,490.1 | 4.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| Array method: any | 1,024 elements | 1,675.0 | 394.0 | 4.25× faster |
| broadcast shapes | 3 elements | 1,469.0 | 345.5 | 4.25× faster |
| diff | 3 elements | 2,508.5 | 589.5 | 4.26× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,960.0 | 460.0 | 4.26× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,035.1 | 2,350.0 | 4.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,400.5 | 2,900.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,915.4 | 6,970.1 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| Output reuse: sum | 512 × 3, float64 | 10,120.2 | 2,355.0 | 4.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,430.0 | 1,030.0 | 4.30× faster |
| Output reuse: ptp | 512 × 3, float64 | 38,060.6 | 8,825.1 | 4.31× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 753.7 | 174.4 | 4.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,300.0 | 3,300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| in-place bitwise or | 1,024 elements | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: stack dtype | 8 × 3, float64 | 4,165.1 | 960.0 | 4.34× faster |
| amax | 1,024 elements | 1,913.9 | 440.1 | 4.35× faster |
| 3D vector subtraction | existing row, tuple as left operand | 776.9 | 177.7 | 4.37× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,315.2 | 2,130.0 | 4.37× faster |
| all | 1,024 elements | 2,708.6 | 619.0 | 4.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,500.0 | 3,300.0 | 4.39× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,560.0 | 810.0 | 4.40× faster |
| 3D vector addition | existing row, tuple as right operand | 761.3 | 172.8 | 4.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 766.4 | 173.9 | 4.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 3D vector addition | existing row, tuple as left operand | 777.5 | 176.0 | 4.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,750.5 | 1,300.0 | 4.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.5 | 700.0 | 4.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,650.0 | 3,300.0 | 4.44× faster |
| amin | 1,024 elements | 1,927.7 | 433.5 | 4.45× faster |
| full | 3 elements | 783.0 | 176.0 | 4.45× faster |
| ones | 1,024 elements | 1,241.3 | 278.7 | 4.45× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 765.4 | 171.8 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 771.9 | 172.8 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as right operand | 776.1 | 173.5 | 4.47× faster |
| identity | 2 × 2 | 1,916.5 | 427.5 | 4.48× faster |
| hstack | 1,024 elements | 2,355.3 | 525.1 | 4.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| moveaxis | 16 × 64 | 3,724.6 | 826.0 | 4.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,450.0 | 3,400.0 | 4.54× faster |
| unique: return counts | 512 elements | 14,250.1 | 3,135.0 | 4.55× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,550.0 | 560.0 | 4.55× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,740.0 | 600.0 | 4.57× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,690.1 | 370.0 | 4.57× faster |
| Output reuse: nanmax | 512 × 3, float64 | 21,320.3 | 4,665.1 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,795.1 | 610.0 | 4.58× faster |
| radians | 1,024 elements | 1,730.5 | 377.6 | 4.58× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,880.0 | 410.0 | 4.59× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,275.1 | 2,240.0 | 4.59× faster |
| Arguments: searchsorted right | 8 elements | 1,240.0 | 270.0 | 4.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,960.1 | 860.0 | 4.60× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,720.0 | 590.0 | 4.61× faster |
| Arguments: index range | 8 × 3, float64 | 2,860.1 | 620.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,785.1 | 820.0 | 4.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,530.0 | 760.0 | 4.64× faster |
| fabs | 1,024 elements | 1,823.0 | 391.5 | 4.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| zeros like: dtype=bool | 8 elements | 1,170.0 | 250.0 | 4.68× faster |
| take | 3 elements | 1,322.5 | 282.5 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D vector cross product | pre-existing rows | 488.4 | 103.9 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,155.1 | 880.0 | 4.72× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,901.0 | 5,250.5 | 4.74× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.5 | 600.0 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.5 | 600.0 | 4.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 650.0 | 4.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,350.5 | 700.0 | 4.79× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,785.0 | 790.0 | 4.79× faster |
| identity | 32 × 32 | 2,464.0 | 513.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: unique equal nan | 512 elements | 12,990.1 | 2,680.1 | 4.85× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,600.0 | 740.0 | 4.86× faster |
| indices | 32 × 32 | 3,842.1 | 789.5 | 4.87× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,315.0 | 680.1 | 4.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| deg2rad | 1,024 elements | 1,724.6 | 350.8 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,200.0 | 650.0 | 4.92× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,295.4 | 5,745.0 | 4.93× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,960.1 | 800.0 | 4.95× faster |
| Arguments: std correction | 512 × 3, float64 | 29,305.5 | 5,920.1 | 4.95× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,120.0 | 630.0 | 4.95× faster |
| cross | 1,024 × 3 | 28,703.4 | 5,787.4 | 4.96× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,715.4 | 5,990.1 | 4.96× faster |
| full like | 3 elements | 1,010.0 | 202.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.5 | 200.0 | 5.00× faster |
| expand dims | 1,024 elements | 2,075.5 | 413.5 | 5.02× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,050.5 | 5.05× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 4,040.1 | 800.0 | 5.05× faster |
| repeat | 3 elements | 1,120.0 | 221.5 | 5.06× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,780.4 | 5,885.1 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,730.0 | 340.0 | 5.09× faster |
| expand dims | 3 elements | 2,111.5 | 413.5 | 5.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,965.2 | 2,730.0 | 5.12× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,650.5 | 1,300.0 | 5.12× faster |
| zeros like: dtype=int | 8 elements | 1,180.0 | 230.0 | 5.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,260.0 | 830.0 | 5.13× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,135.1 | 1,390.0 | 5.13× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,901.0 | 4,850.5 | 5.13× faster |
| broadcast to | 3 elements | 2,905.5 | 564.5 | 5.15× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 1,000.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,701.0 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| unique: return index | 512 elements | 14,005.2 | 2,710.0 | 5.17× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,700.1 | 1,680.0 | 5.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,870.1 | 1,320.0 | 5.20× faster |
| Array method: all | 3 elements | 1,173.7 | 224.6 | 5.23× faster |
| zeros like: dtype=float | 8 elements | 1,150.0 | 220.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.5 | 1,300.0 | 5.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,150.5 | 600.0 | 5.25× faster |
| Arguments: var correction | 512 × 3, float64 | 29,030.4 | 5,520.1 | 5.26× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| inner | 3 elements | 794.0 | 150.5 | 5.28× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,170.1 | 410.0 | 5.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,150.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,650.4 | 5,395.1 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.5 | 600.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| broadcast to | 1,024 elements | 3,074.5 | 572.5 | 5.37× faster |
| zeros like: dtype=bool | 512 elements | 1,290.0 | 240.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,750.5 | 1,250.5 | 5.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.5 | 600.0 | 5.42× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,765.2 | 1,430.0 | 5.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,130.1 | 760.0 | 5.43× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,155.1 | 1,500.0 | 5.44× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,640.0 | 300.0 | 5.47× faster |
| array | 1,024 elements | 29,247.4 | 5,335.4 | 5.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,601.0 | 1,200.0 | 5.50× faster |
| Output reuse: prod | 8 × 3, float64 | 2,150.1 | 390.0 | 5.51× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,100.0 | 4,000.0 | 5.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| outer | 3 elements | 2,014.5 | 359.5 | 5.60× faster |
| operator.matmul | 3 elements | 808.0 | 143.5 | 5.63× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,570.0 | 810.0 | 5.64× faster |
| ones like | 1,024 elements | 1,714.5 | 303.5 | 5.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,650.5 | 1,000.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 2,720.0 | 480.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,050.0 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,001.0 | 1,050.0 | 5.72× faster |
| meshgrid | two 32-element vectors | 18,138.3 | 3,162.0 | 5.74× faster |
| 3D vector dot product | pre-existing rows | 584.1 | 101.8 | 5.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,450.0 | 600.0 | 5.75× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,260.1 | 565.1 | 5.77× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,300.1 | 570.0 | 5.79× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 54,810.7 | 9,410.2 | 5.82× faster |
| clip | 1,024 elements | 2,987.2 | 512.4 | 5.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,250.0 | 900.0 | 5.83× faster |
| 2D vector dot product | pre-existing rows | 585.1 | 100.3 | 5.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,250.5 | 900.0 | 5.83× faster |
| zeros like: dtype=float | 512 elements | 1,460.0 | 250.0 | 5.84× faster |
| zeros like: dtype=int | 512 elements | 1,460.1 | 250.0 | 5.84× faster |
| Array method: mean | 1,024 elements | 3,291.5 | 563.5 | 5.84× faster |
| dot | 3 elements | 617.7 | 105.6 | 5.85× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,310.0 | 560.0 | 5.91× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,235.1 | 1,220.0 | 5.93× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 64,630.8 | 10,840.1 | 5.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 200.0 | 6.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 45,650.0 | 7,600.0 | 6.01× faster |
| Output reuse: mean | 512 × 3, float64 | 14,020.2 | 2,330.1 | 6.02× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,880.1 | 810.0 | 6.02× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,310.1 | 380.0 | 6.08× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 65,350.8 | 10,725.2 | 6.09× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,370.0 | 1,045.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| Output reuse: sum | 8 × 3, float64 | 2,320.0 | 380.0 | 6.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| ravel multi index | 1,024 elements | 4,987.6 | 815.5 | 6.12× faster |
| Output reuse: prod | 512 × 3, float64 | 9,850.1 | 1,610.0 | 6.12× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 45,700.0 | 7,401.0 | 6.17× faster |
| ones | 3 elements | 906.5 | 146.4 | 6.19× faster |
| sum | 1,024 elements | 2,050.1 | 330.1 | 6.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,400.0 | 700.0 | 6.29× faster |
| meshgrid | two 3-element vectors | 15,487.2 | 2,458.5 | 6.30× faster |
| Output reuse: amax | 8 × 3, float64 | 2,395.0 | 380.0 | 6.30× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 21,500.0 | 3,400.0 | 6.32× faster |
| Array protocol: contains | 1,024 int64 elements | 2,172.2 | 341.5 | 6.36× faster |
| ptp | 3 elements | 2,204.0 | 346.0 | 6.37× faster |
| Output reuse: amin | 8 × 3, float64 | 2,440.1 | 380.0 | 6.42× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 58,715.8 | 9,115.2 | 6.44× faster |
| argsort | 3 elements, non-monotonic | 1,602.0 | 248.5 | 6.45× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,685.0 | 260.0 | 6.48× faster |
| 2D vector squared length | pre-existing rows | 636.3 | 98.1 | 6.49× faster |
| random.uniform | 3 elements | 2,101.1 | 321.0 | 6.55× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 700.0 | 6.57× faster |
| ones like | 3 elements | 1,324.0 | 200.5 | 6.60× faster |
| squared length | 3 elements | 675.1 | 101.8 | 6.63× faster |
| Output reuse: any | 8 × 3, float64 | 2,260.1 | 340.0 | 6.65× faster |
| Output reuse: amax | 512 × 3, float64 | 19,895.3 | 2,980.0 | 6.68× faster |
| Output reuse: all | 8 × 3, float64 | 2,270.0 | 340.0 | 6.68× faster |
| linspace: dtype=bool | 512 samples | 7,150.1 | 1,060.0 | 6.75× faster |
| 3D vector squared length | pre-existing rows | 661.0 | 97.7 | 6.77× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,250.1 | 920.0 | 6.79× faster |
| argmax | 3 elements | 1,342.5 | 197.0 | 6.81× faster |
| Output reuse: nansum | 512 × 3, float64 | 16,235.2 | 2,365.0 | 6.86× faster |
| around | 3 elements | 1,428.5 | 206.5 | 6.92× faster |
| Arguments: interp period | 8 elements | 10,730.2 | 1,545.1 | 6.94× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 400.0 | 7.00× faster |
| hstack | 3 elements | 1,589.7 | 227.1 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.5 | 400.0 | 7.00× faster |
| Array method: mean | 3 elements | 2,731.5 | 388.0 | 7.04× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,900.1 | 690.0 | 7.10× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,990.1 | 980.0 | 7.13× faster |
| searchsorted | 3 elements | 1,193.5 | 166.0 | 7.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 500.0 | 7.20× faster |
| argwhere | 1,024 elements | 6,106.0 | 847.9 | 7.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| argmin | 3 elements | 1,465.0 | 201.0 | 7.29× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,770.0 | 380.0 | 7.29× faster |
| isneginf | 3 elements | 1,408.5 | 193.0 | 7.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 400.0 | 7.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.5 | 400.0 | 7.38× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,060.1 | 685.0 | 7.39× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,220.0 | 300.0 | 7.40× faster |
| Output reuse: amin | 512 × 3, float64 | 20,950.2 | 2,820.0 | 7.43× faster |
| zeros like | 1,024 elements | 1,456.7 | 195.9 | 7.44× faster |
| interp.periodic | 3 elements | 10,897.1 | 1,458.5 | 7.47× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,580.0 | 740.0 | 7.54× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 10,035.1 | 1,330.0 | 7.55× faster |
| zeros like | 3 elements | 1,095.1 | 144.5 | 7.58× faster |
| diagflat | 32 elements | 4,887.1 | 642.5 | 7.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,450.5 | 1,500.0 | 7.63× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,995.1 | 650.0 | 7.68× faster |
| linspace: endpoint=False | 512 samples | 5,180.1 | 670.1 | 7.73× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.5 | 400.0 | 7.88× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,055.1 | 260.0 | 7.90× faster |
| round | 3 elements | 1,256.9 | 158.6 | 7.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| Array protocol: repr | 1,024 int64 elements | 43,495.6 | 5,434.1 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,700.0 | 1,700.0 | 8.06× faster |
| std | 1,024 elements | 13,753.7 | 1,697.5 | 8.10× faster |
| diagflat | 3 elements | 4,465.6 | 539.5 | 8.28× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,915.3 | 3,250.0 | 8.28× faster |
| indices | 2 × 2 | 2,794.5 | 337.0 | 8.29× faster |
| prod | 3 elements | 1,673.0 | 201.5 | 8.30× faster |
| linspace: retstep=True | 512 samples | 5,985.1 | 720.0 | 8.31× faster |
| linspace: dtype=int64 | 8 samples | 6,670.1 | 800.0 | 8.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,400.0 | 1,600.0 | 8.38× faster |
| cumsum | 3 elements | 1,851.0 | 219.5 | 8.43× faster |
| linspace | 1,024 elements | 6,476.0 | 767.8 | 8.43× faster |
| Arguments: unique options | 512 elements | 33,060.5 | 3,910.1 | 8.46× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,450.0 | 400.0 | 8.62× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,810.1 | 670.0 | 8.67× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,665.1 | 420.0 | 8.73× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,230.1 | 255.0 | 8.75× faster |
| isclose | 1,024 elements | 22,240.8 | 2,541.5 | 8.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,430.0 | 390.0 | 8.79× faster |
| isposinf | 3 elements | 1,728.0 | 194.5 | 8.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,400.0 | 1,500.0 | 8.93× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,650.1 | 630.0 | 8.97× faster |
| unique: return index | 8 elements | 5,540.1 | 610.0 | 9.08× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,765.2 | 1,180.0 | 9.12× faster |
| tile | 1,024 elements | 4,406.6 | 478.5 | 9.21× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,960.4 | 3,565.0 | 9.25× faster |
| Output reuse: all | 512 × 3, float64 | 9,200.1 | 990.0 | 9.29× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,450.5 | 2,800.0 | 9.45× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,590.1 | 270.0 | 9.59× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,670.1 | 590.0 | 9.61× faster |
| mean | 1,024 elements | 3,737.6 | 387.5 | 9.65× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,725.1 | 280.1 | 9.73× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,350.0 | 240.0 | 9.79× faster |
| cumprod | 3 elements | 1,753.6 | 176.8 | 9.92× faster |
| squared distance | 3 elements | 1,117.8 | 112.3 | 9.95× faster |
| clip | 3 elements | 2,419.9 | 241.9 | 10.00× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,200.5 | 2,800.0 | 10.07× faster |
| 3D vector squared distance | pre-existing rows | 1,098.2 | 108.5 | 10.12× faster |
| determinant | 3 × 3 | 3,006.7 | 293.9 | 10.23× faster |
| 2D vector squared distance | pre-existing rows | 1,088.5 | 106.1 | 10.26× faster |
| nansum | 1,024 elements, finite/NaN | 8,226.1 | 800.0 | 10.28× faster |
| linspace: retstep=True | 8 samples | 5,260.1 | 510.0 | 10.31× faster |
| amax | 3 elements | 1,632.2 | 157.4 | 10.37× faster |
| linalg.det | 3 × 3 | 3,052.5 | 292.7 | 10.43× faster |
| Output reuse: any | 512 × 3, float64 | 8,500.1 | 810.0 | 10.49× faster |
| amin | 3 elements | 1,649.1 | 156.0 | 10.57× faster |
| sum | 3 elements | 1,699.3 | 160.5 | 10.59× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,970.0 | 280.0 | 10.61× faster |
| linspace: dtype=float64 | 8 samples | 6,365.1 | 600.0 | 10.61× faster |
| any | 3 elements | 2,551.5 | 239.5 | 10.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,850.5 | 1,300.0 | 10.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,901.0 | 1,300.0 | 10.69× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,830.7 | 5,085.1 | 10.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,850.5 | 1,250.0 | 11.08× faster |
| linspace: dtype=bool | 8 samples | 6,490.1 | 585.0 | 11.09× faster |
| linspace: endpoint=False | 8 samples | 4,890.1 | 440.0 | 11.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,635.7 | 4,990.1 | 11.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,401.0 | 1,200.0 | 11.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 1,200.0 | 11.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 13,800.0 | 1,200.0 | 11.50× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 65,385.9 | 5,680.0 | 11.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,000.0 | 1,300.0 | 11.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,000.5 | 1,300.0 | 11.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,050.0 | 1,200.0 | 11.71× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,530.0 | 300.0 | 11.77× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 25,465.3 | 2,160.0 | 11.79× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,070.0 | 430.0 | 11.79× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,080.0 | 430.0 | 11.81× faster |
| allclose | 1,024 elements | 25,264.4 | 2,129.0 | 11.87× faster |
| any | 1,024 elements | 2,784.5 | 234.5 | 11.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,055.7 | 5,055.1 | 11.88× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,985.8 | 5,040.1 | 11.90× faster |
| 3D vector distance | pre-existing rows | 1,992.4 | 167.2 | 11.92× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,045.8 | 5,010.0 | 11.99× faster |
| distance | 3 elements | 2,055.1 | 170.8 | 12.03× faster |
| linspace: dtype=float64 | 512 samples | 12,350.1 | 1,020.0 | 12.11× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,570.8 | 4,945.1 | 12.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 29,395.4 | 2,395.0 | 12.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,885.8 | 5,000.0 | 12.38× faster |
| unravel index | 1,024 elements | 14,537.7 | 1,170.5 | 12.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 1,200.0 | 12.50× faster |
| 2D vector distance | pre-existing rows | 2,017.7 | 161.4 | 12.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,200.0 | 1,200.0 | 12.67× faster |
| linalg.norm | 3 elements | 1,508.9 | 118.1 | 12.78× faster |
| 2D vector length (norm) | pre-existing rows | 1,444.4 | 112.3 | 12.86× faster |
| 3D vector length (norm) | pre-existing rows | 1,475.0 | 113.8 | 12.96× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,680.1 | 280.0 | 13.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 3,730.1 | 280.0 | 13.32× faster |
| Output reuse: mean | 8 × 3, float64 | 4,840.1 | 360.1 | 13.44× faster |
| mean | 3 elements | 3,218.0 | 239.0 | 13.46× faster |
| all | 3 elements | 2,239.8 | 161.7 | 13.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 20,495.3 | 1,440.0 | 14.23× faster |
| nansum | 3 elements, finite/NaN | 4,833.1 | 328.5 | 14.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D vector normalization | pre-existing rows | 2,292.2 | 154.3 | 14.86× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,770.1 | 380.0 | 15.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| Output reuse: var | 8 × 3, float64 | 11,230.2 | 730.0 | 15.38× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,235.1 | 210.0 | 15.41× faster |
| normalize | 3 elements | 2,268.2 | 144.9 | 15.65× faster |
| linspace | 3 elements | 5,092.9 | 323.2 | 15.76× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,310.1 | 270.0 | 15.96× faster |
| argwhere | 3 elements | 2,892.8 | 179.2 | 16.14× faster |
| 3D vector normalization | pre-existing rows | 2,302.8 | 142.3 | 16.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,200.5 | 800.0 | 16.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,450.5 | 800.0 | 16.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,500.5 | 800.0 | 16.88× faster |
| roll | 1,024 elements | 10,137.6 | 594.5 | 17.05× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 61,575.8 | 3,600.1 | 17.10× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 338,034.8 | 19,760.3 | 17.11× faster |
| tile | 3 elements | 3,817.6 | 223.0 | 17.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,200.5 | 750.0 | 17.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,200.5 | 800.0 | 17.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,300.0 | 800.0 | 17.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,400.0 | 800.0 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,400.5 | 800.0 | 18.00× faster |
| nanmax | 3 elements, finite/NaN | 3,319.5 | 182.5 | 18.19× faster |
| Array protocol: contains | 3 int64 elements | 1,755.4 | 96.3 | 18.23× faster |
| nanmin | 3 elements, finite/NaN | 3,219.5 | 173.5 | 18.56× faster |
| roll | 3 elements | 9,100.6 | 475.5 | 19.14× faster |
| unique: axis=0, return counts | 512 × 2 | 229,958.0 | 11,565.2 | 19.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,100.0 | 600.0 | 20.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,100.0 | 600.0 | 20.17× faster |
| unique: axis=0, return index | 512 × 2 | 241,288.1 | 11,600.1 | 20.80× faster |
| random.randint | 3 elements | 6,560.7 | 313.0 | 20.96× faster |
| linspace: array endpoints, axis=1 | 8 samples | 18,940.2 | 900.0 | 21.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,650.0 | 600.0 | 21.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.5 | 600.0 | 21.17× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,915.2 | 510.0 | 21.40× faster |
| unique: return counts | 8 elements | 10,855.2 | 500.0 | 21.71× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,585.2 | 525.0 | 22.07× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 266,853.4 | 12,030.1 | 22.18× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 57,810.8 | 2,585.1 | 22.36× faster |
| mean function: out | 512 × 4 × 3, float64 | 57,965.8 | 2,560.0 | 22.64× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,150.8 | 2,560.0 | 22.72× faster |
| Arguments: var correction | 8 × 3, float64 | 11,015.2 | 480.0 | 22.95× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,255.8 | 2,510.1 | 23.61× faster |
| Arguments: std correction | 8 × 3, float64 | 11,670.1 | 480.0 | 24.31× faster |
| sum function: out | 512 × 4 × 3, float64 | 54,720.8 | 2,210.0 | 24.76× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,000.5 | 600.0 | 26.67× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,010.3 | 780.0 | 26.94× faster |
| Arguments: std dtype | 8 × 3, float64 | 13,165.2 | 480.0 | 27.43× faster |
| Arguments: unique options | 8 elements | 21,495.3 | 780.0 | 27.56× faster |
| sum method: out | 512 × 4 × 3, float64 | 52,275.7 | 1,860.0 | 28.11× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,400.0 | 500.5 | 28.77× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 52,675.7 | 1,830.0 | 28.78× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,650.0 | 500.0 | 29.30× faster |
| Output reuse: std | 8 × 3, float64 | 22,600.3 | 770.0 | 29.35× faster |
| Arguments: var dtype | 8 × 3, float64 | 13,520.2 | 450.0 | 30.04× faster |
| isclose | 3 elements | 17,339.2 | 568.0 | 30.53× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 54,590.7 | 1,740.0 | 31.37× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,100.0 | 500.0 | 32.20× faster |
| Arguments: index memoryview | 8 × 3, float64 | 6,490.1 | 190.0 | 34.16× faster |
| std | 3 elements | 11,641.2 | 321.5 | 36.21× faster |
| Arguments: unique equal nan | 8 elements | 19,015.3 | 490.0 | 38.81× faster |
| unique | 3 elements | 15,000.0 | 343.6 | 43.66× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 54,705.8 | 930.0 | 58.82× faster |
| allclose | 3 elements | 20,033.3 | 340.5 | 58.83× faster |
| unique: axis=0, return index | 8 × 2 | 43,850.6 | 670.0 | 65.45× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 62,495.8 | 870.0 | 71.83× faster |
| unique: axis=0, return counts | 8 × 2 | 50,280.6 | 690.0 | 72.87× faster |
| 3D vector cross product | pre-existing rows | 20,084.3 | 148.7 | 135.07× faster |
| cross | 3 elements | 20,710.8 | 152.7 | 135.63× faster |
| Array protocol: repr | 3 int64 elements | 30,677.4 | 157.4 | 194.90× faster |
| coplanar | 4 points | 28,894.5 | 74.0 | 390.47× faster |
| coplanar | 1,024 points | 1,324,510.5 | 1,514.5 | 874.55× faster |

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

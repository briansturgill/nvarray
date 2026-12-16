# nvarray full benchmark (x86_64, linux)

**2026-12-15 19:24 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1946/1997**
Median nvarray vs NumPy: **2.65× faster** · Average nvarray vs NumPy: **4.93× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,120.1 | 19,470.2 | 1.48× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,700.2 | 20,290.2 | 1.48× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,360.1 | 16,460.2 | 1.45× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,100.0 | 20,400.5 | 1.35× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 799.8 | 1,077.8 | 1.35× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,200.0 | 2,850.0 | 1.30× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,400.0 | 19,900.0 | 1.29× slower |
| right shift **NumPy wins** | 1,024 elements | 892.0 | 1,150.3 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,900.0 | 22,850.0 | 1.28× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 716.7 | 901.4 | 1.26× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 911.9 | 1,145.8 | 1.26× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 717.7 | 882.3 | 1.23× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 727.6 | 884.9 | 1.22× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 731.3 | 885.4 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,700.0 | 20,201.0 | 1.21× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,800.0 | 20,300.0 | 1.21× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,530.1 | 7,630.1 | 1.17× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 81.8 | 94.9 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,450.5 | 20,200.0 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,401.0 | 19,900.0 | 1.14× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 25,100.0 | 28,700.0 | 1.14× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 82.9 | 94.6 | 1.14× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,201.0 | 28,600.0 | 1.13× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 885.8 | 1,003.2 | 1.13× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 530.0 | 600.0 | 1.13× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 785.7 | 877.9 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,600.0 | 17,400.0 | 1.12× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 26,001.0 | 29,000.0 | 1.12× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 26,000.0 | 28,800.5 | 1.11× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 793.0 | 878.2 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,950.5 | 19,700.5 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,000.0 | 19,750.5 | 1.10× slower |
| asarray **NumPy wins** | 3 elements | 120.0 | 131.5 | 1.10× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 530.0 | 580.0 | 1.09× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,805.2 | 18,315.3 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,000.0 | 19,600.0 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,100.0 | 19,700.5 | 1.09× slower |
| isfinite **NumPy wins** | 1,024 elements | 706.0 | 762.5 | 1.08× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,550.0 | 1,660.0 | 1.07× slower |
| Output reuse: log1p **NumPy wins** | 8 × 3, float64 | 570.0 | 610.0 | 1.07× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 560.1 | 590.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 119.5 | 125.0 | 1.05× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 570.0 | 590.0 | 1.04× slower |
| bincount **NumPy wins** | 1,024 elements | 1,467.5 | 1,518.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.0 | 124.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 117.0 | 120.5 | 1.03× slower |
| vecdot **NumPy wins** | 1,024 elements | 919.0 | 944.5 | 1.03× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 2,050.0 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 23,150.5 | 23,700.0 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 580.0 | 590.0 | 1.02× slower |
| Output reuse: logical xor | 512 × 3, float64 | 2,370.0 | 2,370.0 | same speed |
| integer equal | 1,024 elements, int64 | 669.9 | 669.3 | 1.00× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 143,530.4 | 139,722.3 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,901.0 | 1.03× faster |
| operator.left shift | 1,024 elements | 783.7 | 758.5 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 21,980.3 | 21,260.3 | 1.03× faster |
| integer not equal | 1,024 elements, int64 | 686.0 | 662.7 | 1.04× faster |
| Array method: tolist | 3 elements | 212.8 | 204.4 | 1.04× faster |
| Array method: tolist | 1,024 elements | 25,708.3 | 24,668.3 | 1.04× faster |
| Output reuse: degrees | 8 × 3, float64 | 460.1 | 440.0 | 1.05× faster |
| Output reuse: log10 | 8 × 3, float64 | 630.0 | 600.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 270.6 | 257.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 116,046.0 | 110,013.0 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| fmax | 1,024 elements | 840.0 | 793.0 | 1.06× faster |
| left shift | 1,024 elements | 791.8 | 746.0 | 1.06× faster |
| pow | 1,024 elements | 16,306.2 | 15,362.2 | 1.06× faster |
| fmin.different | 1,024 elements | 767.5 | 722.5 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 21,885.3 | 20,470.3 | 1.07× faster |
| Output reuse: arcsin | 8 × 3, float64 | 610.0 | 570.0 | 1.07× faster |
| power | 1,024 elements | 14,503.2 | 13,500.2 | 1.07× faster |
| Array method: transpose | 3 elements | 308.0 | 286.0 | 1.08× faster |
| fmin | 1,024 elements | 867.0 | 803.5 | 1.08× faster |
| Array method: tolist.rows | 3 × 3 float64 | 326.0 | 298.0 | 1.09× faster |
| pow | 3 elements | 476.0 | 433.9 | 1.10× faster |
| random.uniform | 1,024 elements | 8,463.1 | 7,705.6 | 1.10× faster |
| integer operator.equal | 1,024 elements, int64 | 800.7 | 728.5 | 1.10× faster |
| logical not | 1,024 elements | 1,136.7 | 1,030.9 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 820.0 | 740.0 | 1.11× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 15,000.0 | 13,500.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 111,123.0 | 99,894.3 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Output reuse: sinh | 8 × 3, float64 | 680.0 | 605.0 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| power | 3 elements | 432.4 | 384.0 | 1.13× faster |
| integer operator.not equal | 1,024 elements, int64 | 743.0 | 653.5 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 88,874.2 | 77,982.0 | 1.14× faster |
| Array method: tobytes | 3 elements | 159.8 | 139.8 | 1.14× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,470.0 | 1,280.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,503.9 | 2,170.8 | 1.15× faster |
| Array method: transpose | 1,024 elements | 311.0 | 268.0 | 1.16× faster |
| mod | 3 elements | 454.8 | 390.0 | 1.17× faster |
| divmod | 1,024 elements | 10,138.6 | 8,690.5 | 1.17× faster |
| Output reuse: not equal | 512 × 3, float64 | 910.0 | 780.0 | 1.17× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 940.0 | 1.17× faster |
| Output reuse: less | 512 × 3, float64 | 940.0 | 800.0 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 850.0 | 1.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,800.0 | 1.18× faster |
| integer minimum | 1,024 elements, int64 | 807.4 | 684.6 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 478.8 | 404.3 | 1.18× faster |
| Output reuse: less equal | 512 × 3, float64 | 950.0 | 800.0 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 950.5 | 800.0 | 1.19× faster |
| Output reuse: sin | 8 × 3, float64 | 555.0 | 465.0 | 1.19× faster |
| Array method: copy | 3 elements | 393.6 | 327.7 | 1.20× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,550.0 | 1,290.1 | 1.20× faster |
| remainder | 1,024 elements | 7,864.8 | 6,531.8 | 1.20× faster |
| square | 3 elements | 427.0 | 354.5 | 1.20× faster |
| interp | 1,024 elements | 6,895.1 | 5,700.1 | 1.21× faster |
| Output reuse: floor divide | 8 × 3, float64 | 860.0 | 710.0 | 1.21× faster |
| integer maximum | 1,024 elements, int64 | 834.9 | 683.6 | 1.22× faster |
| Output reuse: square | 8 × 3, float64 | 440.0 | 360.0 | 1.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,720.1 | 3,860.0 | 1.22× faster |
| remainder | 3 elements | 422.8 | 345.6 | 1.22× faster |
| Output reuse: equal | 512 × 3, float64 | 930.0 | 760.0 | 1.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 960.0 | 780.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Output reuse: cos | 8 × 3, float64 | 570.0 | 460.0 | 1.24× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,340.1 | 1,080.0 | 1.24× faster |
| maximum | 1,024 elements | 746.7 | 601.7 | 1.24× faster |
| Array method: reshape | 1,024 elements | 267.3 | 214.7 | 1.24× faster |
| Output reuse: isnan | 512 × 3, float64 | 760.0 | 610.0 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,650.5 | 9,350.5 | 1.25× faster |
| floor divide | 1,024 elements | 8,792.5 | 7,056.3 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,800.0 | 1.25× faster |
| logical and | 1,024 elements | 1,647.6 | 1,316.6 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 840.0 | 670.0 | 1.25× faster |
| Output reuse: greater | 512 × 3, float64 | 980.0 | 780.0 | 1.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,350.0 | 1.26× faster |
| Array method: astype | 1,024 elements | 912.5 | 724.6 | 1.26× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 3,000.0 | 1.27× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 450.0 | 1.27× faster |
| isinf | 1,024 elements | 712.0 | 559.0 | 1.27× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 248.0 | 193.5 | 1.28× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,060.0 | 4,720.1 | 1.28× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,560.1 | 3,550.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: trunc | 512 × 3, float64 | 940.0 | 730.0 | 1.29× faster |
| Output reuse: trunc | 8 × 3, float64 | 480.0 | 370.0 | 1.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 3,000.0 | 1.30× faster |
| Output reuse: signbit | 512 × 3, float64 | 715.0 | 550.0 | 1.30× faster |
| Output reuse: arccos | 8 × 3, float64 | 600.0 | 460.0 | 1.30× faster |
| floor divide | 3 elements | 431.0 | 329.3 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,780.0 | 1,350.0 | 1.32× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,190.1 | 3,175.0 | 1.32× faster |
| trunc | 3 elements | 453.5 | 343.5 | 1.32× faster |
| Output reuse: logical not | 8 × 3, float64 | 450.0 | 340.0 | 1.32× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,530.0 | 1,155.0 | 1.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,010.1 | 760.0 | 1.33× faster |
| mod | 1,024 elements | 8,687.8 | 6,532.0 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,934.0 | 2,203.4 | 1.33× faster |
| not equal | 1,024 elements | 681.8 | 510.5 | 1.34× faster |
| zeros | 1,024 elements | 307.4 | 230.1 | 1.34× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,070.0 | 800.0 | 1.34× faster |
| take | 1,024 elements | 3,693.5 | 2,759.5 | 1.34× faster |
| Output reuse: sign | 512 × 3, float64 | 1,700.0 | 1,270.0 | 1.34× faster |
| trunc | 1,024 elements | 768.5 | 573.0 | 1.34× faster |
| Array method: ravel | 1,024 elements | 189.4 | 141.2 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,415.1 | 9,200.1 | 1.35× faster |
| Array method: ravel | 3 elements | 189.2 | 140.2 | 1.35× faster |
| less | 1,024 elements | 638.7 | 473.1 | 1.35× faster |
| subtract | 1,024 elements | 718.7 | 532.3 | 1.35× faster |
| less equal | 1,024 elements | 657.9 | 486.8 | 1.35× faster |
| logical xor | 1,024 elements | 1,788.5 | 1,319.4 | 1.36× faster |
| Output reuse: tan | 8 × 3, float64 | 610.0 | 450.0 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,400.0 | 1.36× faster |
| multiply | 1,024 elements | 896.0 | 655.2 | 1.37× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,700.0 | 1.37× faster |
| Output reuse: remainder | 8 × 3, float64 | 850.0 | 620.0 | 1.37× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,335.2 | 8,980.1 | 1.37× faster |
| greater | 1,024 elements | 643.4 | 465.5 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,525.1 | 1,100.0 | 1.39× faster |
| Output reuse: square | 512 × 3, float64 | 890.0 | 640.0 | 1.39× faster |
| equal | 1,024 elements | 675.8 | 485.6 | 1.39× faster |
| flip | 1,024 elements | 550.5 | 395.5 | 1.39× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,560.0 | 1,120.0 | 1.39× faster |
| squeeze | 1 × 3 | 360.5 | 258.5 | 1.39× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,345.1 | 1,680.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| flip | 3 elements | 603.5 | 429.5 | 1.41× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| greater equal | 1,024 elements | 665.8 | 472.1 | 1.41× faster |
| isnan | 1,024 elements | 665.0 | 471.5 | 1.41× faster |
| true divide | 1,024 elements | 961.4 | 680.7 | 1.41× faster |
| fromiter | 1,024 elements | 21,803.8 | 15,399.2 | 1.42× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| Array method: reshape | 3 elements | 265.4 | 186.9 | 1.42× faster |
| nvarray | 3 elements | 208.6 | 146.9 | 1.42× faster |
| zeros | 3 elements | 202.9 | 142.4 | 1.42× faster |
| divide | 1,024 elements | 976.2 | 684.4 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| empty | 1,024 elements | 227.7 | 158.9 | 1.43× faster |
| sqrt | 1,024 elements | 1,147.7 | 799.8 | 1.43× faster |
| integer absolute | 1,024 elements, int64 | 678.4 | 472.1 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,900.5 | 4,800.0 | 1.44× faster |
| integer abs | 1,024 elements, int64 | 687.3 | 475.4 | 1.45× faster |
| empty | 3 elements | 201.3 | 138.9 | 1.45× faster |
| rint | 1,024 elements | 830.0 | 572.5 | 1.45× faster |
| Arguments: fromiter count | 512 Python integers | 10,765.1 | 7,405.1 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: power | 8 × 3, float64 | 1,035.0 | 710.0 | 1.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| sign | 1,024 elements | 1,223.8 | 835.8 | 1.46× faster |
| multiply | 3 elements | 411.2 | 280.8 | 1.46× faster |
| unique | 1,024 elements | 12,337.2 | 8,421.4 | 1.46× faster |
| float64 | scalar 3 | 195.5 | 133.0 | 1.47× faster |
| float64 | scalar 1,024 | 195.0 | 132.5 | 1.47× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 950.0 | 1.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,680.1 | 1,140.0 | 1.47× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,150.0 | 1.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,100.0 | 4,800.0 | 1.48× faster |
| Arguments: astype dtype | 8 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,750.5 | 3,200.0 | 1.48× faster |
| integer multiply | 1,024 elements, int64 | 804.3 | 541.3 | 1.49× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,100.0 | 740.0 | 1.49× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,645.1 | 3,110.0 | 1.49× faster |
| concatenate | 3 elements | 699.5 | 468.0 | 1.49× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,615.1 | 1,080.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,800.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,800.0 | 1.50× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 615.0 | 410.0 | 1.50× faster |
| Output reuse: rint | 512 × 3, float64 | 890.0 | 590.0 | 1.51× faster |
| random.seed | seed value | 1,599.5 | 1,054.5 | 1.52× faster |
| integer operator.absolute | 1,024 elements, int64 | 712.7 | 469.1 | 1.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,250.5 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,735.0 | 2,450.0 | 1.52× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 930.0 | 610.0 | 1.52× faster |
| Output reuse: radians | 8 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| inner | 1,024 elements | 1,391.5 | 907.5 | 1.53× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,490.1 | 970.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,700.0 | 6,950.5 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,625.1 | 2,990.0 | 1.55× faster |
| concatenate | 1,024 elements | 1,135.5 | 734.0 | 1.55× faster |
| Output reuse: log | 512 × 3, float64 | 7,040.1 | 4,550.1 | 1.55× faster |
| Arguments: take clip | 512 × 3, float64 | 2,840.1 | 1,835.0 | 1.55× faster |
| fmax | 3 elements | 455.5 | 294.0 | 1.55× faster |
| Output reuse: floor | 512 × 3, float64 | 930.0 | 600.0 | 1.55× faster |
| Output reuse: ceil | 512 × 3, float64 | 930.0 | 600.0 | 1.55× faster |
| Array method: prod | 1,024 elements | 1,917.5 | 1,233.5 | 1.55× faster |
| add | 1,024 elements | 842.9 | 542.1 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| iterable | 3 elements | 184.5 | 118.5 | 1.56× faster |
| square | 1,024 elements | 789.5 | 507.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,850.0 | 3,100.0 | 1.56× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,190.0 | 760.0 | 1.57× faster |
| var | 3 elements | 13,027.7 | 8,303.6 | 1.57× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,210.2 | 7,780.1 | 1.57× faster |
| integer operator.multiply | 1,024 elements, int64 | 820.5 | 522.6 | 1.57× faster |
| hypot | 1,024 elements | 9,773.7 | 6,221.6 | 1.57× faster |
| atleast 1d | 3 elements | 352.5 | 224.0 | 1.57× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,450.0 | 920.0 | 1.58× faster |
| signbit | 1,024 elements | 666.0 | 422.5 | 1.58× faster |
| iterable | 1,024 elements | 187.0 | 118.5 | 1.58× faster |
| atleast 1d | 1,024 elements | 353.0 | 223.5 | 1.58× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,760.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| Array method: min | 1,024 elements | 863.4 | 546.1 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,650.5 | 2,300.0 | 1.59× faster |
| array | 3 elements | 363.9 | 229.2 | 1.59× faster |
| Array method: max | 1,024 elements | 947.8 | 595.4 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,300.0 | 2,700.0 | 1.59× faster |
| Output reuse: isfinite | 512 × 3, float64 | 800.0 | 500.0 | 1.60× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,640.2 | 7,270.0 | 1.60× faster |
| rad2deg | 3 elements | 373.7 | 233.3 | 1.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,220.0 | 760.0 | 1.61× faster |
| degrees | 3 elements | 376.9 | 234.0 | 1.61× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 900.0 | 1.61× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 900.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| floor | 1,024 elements | 695.2 | 427.6 | 1.63× faster |
| sqrt out | 512 elements | 880.0 | 540.1 | 1.63× faster |
| Output reuse: negative | 8 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| Output reuse: invert | 512 × 3, int64 | 800.0 | 490.0 | 1.63× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,225.0 | 750.0 | 1.63× faster |
| radians | 3 elements | 374.1 | 228.6 | 1.64× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 8,300.0 | 1.64× faster |
| minimum | 1,024 elements | 819.1 | 499.7 | 1.64× faster |
| where(condition): 1d | 8 elements | 460.1 | 280.0 | 1.64× faster |
| ceil | 1,024 elements | 677.0 | 411.7 | 1.64× faster |
| deg2rad | 3 elements | 378.4 | 229.2 | 1.65× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,575.8 | 37,825.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,300.0 | 3,800.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| sin out | 8 elements | 450.0 | 270.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| bitwise or | 1,024 elements | 727.7 | 435.3 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 7,100.0 | 1.68× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,190.0 | 710.0 | 1.68× faster |
| abs | 1,024 elements | 876.8 | 522.8 | 1.68× faster |
| subtract | 3 elements | 399.8 | 238.3 | 1.68× faster |
| Output reuse: positive | 8 × 3, float64 | 430.0 | 255.0 | 1.69× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,350.0 | 800.0 | 1.69× faster |
| Arguments: bincount weights | 8 elements | 610.0 | 360.0 | 1.69× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| fabs | 3 elements | 419.5 | 246.5 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 5,128.3 | 3,012.6 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,300.0 | 3,700.0 | 1.70× faster |
| Arguments: fromiter count | 8 Python integers | 920.0 | 540.0 | 1.70× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,605.9 | 37,875.5 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,100.0 | 2,400.0 | 1.71× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,130.0 | 660.0 | 1.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,415.0 | 1,410.0 | 1.71× faster |
| var | 1,024 elements | 16,360.7 | 9,545.6 | 1.71× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 540.0 | 315.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 900.0 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.5 | 900.0 | 1.72× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,120.1 | 650.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 2,900.0 | 1.72× faster |
| frombuffer.writable | 3 elements | 318.5 | 184.5 | 1.73× faster |
| bitwise xor | 1,024 elements | 755.0 | 437.3 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,500.0 | 2,600.0 | 1.73× faster |
| Output reuse: add | 512 × 3, float64 | 1,160.0 | 670.0 | 1.73× faster |
| Arguments: transpose axes | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| absolute | 1,024 elements | 764.3 | 440.5 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 321.0 | 185.0 | 1.74× faster |
| add | 3 elements | 410.5 | 236.5 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,000.0 | 6,900.0 | 1.74× faster |
| nvarray | 1,024 elements | 348.1 | 199.9 | 1.74× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,450.5 | 3,700.0 | 1.74× faster |
| Array method: flatten | 3 elements | 315.5 | 180.8 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 960.0 | 550.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| fmin | 3 elements | 461.0 | 263.0 | 1.75× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 398.6 | 227.4 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,850.0 | 1.75× faster |
| around.decimals | 1,024 elements | 5,076.6 | 2,881.5 | 1.76× faster |
| Arguments: transpose axes | 8 × 3, float64 | 670.0 | 380.0 | 1.76× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 850.0 | 1.76× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,500.0 | 12,700.0 | 1.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,250.5 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: log2 | 512 × 3, float64 | 7,710.1 | 4,330.1 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,800.0 | 1.79× faster |
| where(condition): 2d | 512 × 2 | 5,145.1 | 2,880.0 | 1.79× faster |
| right shift | 3 elements | 404.5 | 225.8 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,400.0 | 1.79× faster |
| atleast 2d | 1,024 elements | 637.0 | 355.0 | 1.79× faster |
| rint | 3 elements | 437.0 | 243.5 | 1.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,240.0 | 690.1 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,150.0 | 2,300.0 | 1.80× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 850.0 | 470.0 | 1.81× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 850.0 | 470.0 | 1.81× faster |
| logical xor | 3 elements | 460.8 | 254.3 | 1.81× faster |
| integer add | 1,024 elements, int64 | 731.2 | 403.3 | 1.81× faster |
| bitwise and | 1,024 elements | 730.6 | 402.9 | 1.81× faster |
| round.decimals | 1,024 elements | 5,155.1 | 2,842.0 | 1.81× faster |
| true divide | 3 elements | 392.5 | 216.3 | 1.81× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 380.0 | 1.82× faster |
| Output reuse: multiply | 8 × 3, float64 | 690.0 | 380.0 | 1.82× faster |
| sinh | 3 elements | 429.0 | 235.5 | 1.82× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,884.9 | 3,229.2 | 1.82× faster |
| divide | 3 elements | 394.0 | 215.5 | 1.83× faster |
| log2 | 1,024 elements | 5,820.6 | 3,182.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,800.0 | 1.83× faster |
| bincount | 3 elements | 475.0 | 259.0 | 1.83× faster |
| 3D vector subtraction | pre-existing rows | 433.2 | 235.8 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,850.0 | 1.84× faster |
| operator.xor | 1,024 elements | 747.1 | 406.1 | 1.84× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 845.9 | 459.8 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| arange | 1,024 elements | 750.4 | 407.4 | 1.84× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 7,700.0 | 1.84× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,971.0 | 37,830.5 | 1.85× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 8,000.5 | 1.85× faster |
| sqrt out | 8 elements | 435.0 | 235.0 | 1.85× faster |
| Output reuse: sqrt | 8 × 3, float64 | 435.0 | 235.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,235.9 | 37,815.5 | 1.86× faster |
| repeat | 1,024 elements | 2,856.5 | 1,537.5 | 1.86× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,930.4 | 17,165.3 | 1.86× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,080.0 | 580.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,200.0 | 1.86× faster |
| integer subtract | 1,024 elements, int64 | 731.3 | 392.2 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,700.0 | 12,700.0 | 1.87× faster |
| integer power | 1,024 elements, int64 | 2,059.2 | 1,103.4 | 1.87× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| empty like | 3 elements | 366.0 | 196.0 | 1.87× faster |
| negative | 1,024 elements | 620.2 | 332.0 | 1.87× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 850.0 | 455.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,300.0 | 1.87× faster |
| arctan | 3 elements | 395.5 | 211.5 | 1.87× faster |
| isscalar | 3 elements | 846.5 | 452.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 3,100.0 | 1.87× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 580.0 | 310.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,500.0 | 13,600.0 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 400.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| logical or | 3 elements | 424.6 | 226.2 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,101.0 | 12,300.0 | 1.88× faster |
| Output reuse: round | 512 × 3, float64 | 2,030.1 | 1,080.0 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 438.0 | 233.0 | 1.88× faster |
| Output reuse: stack | 512 × 3, float64 | 7,760.1 | 4,125.1 | 1.88× faster |
| arctan2 | 3 elements | 440.3 | 234.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,900.0 | 12,700.0 | 1.88× faster |
| arcsinh | 3 elements | 438.0 | 232.5 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 980.0 | 520.0 | 1.88× faster |
| 3D vector addition | pre-existing rows | 435.2 | 230.9 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,720.7 | 912.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| copysign | 3 elements | 484.0 | 256.0 | 1.89× faster |
| integer negative | 1,024 elements, int64 | 639.6 | 337.8 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,120.0 | 1,640.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,850.5 | 12,000.0 | 1.90× faster |
| diagonal | 32 × 32 | 908.5 | 477.0 | 1.90× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,100.0 | 1.90× faster |
| operator.divmod | 3 elements | 1,006.6 | 528.0 | 1.91× faster |
| 2D vector addition | pre-existing rows | 434.2 | 227.6 | 1.91× faster |
| fromiter | 3 elements | 793.5 | 415.5 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,100.0 | 10,000.0 | 1.91× faster |
| Array method: astype | 3 elements | 396.4 | 207.4 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,400.0 | 2,300.0 | 1.91× faster |
| Output reuse: signbit | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,050.5 | 11,000.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,000.0 | 12,000.0 | 1.92× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| Output reuse: isnan | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| Output reuse: isfinite | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 435.6 | 227.2 | 1.92× faster |
| Output reuse: add | 8 × 3, float64 | 710.0 | 370.0 | 1.92× faster |
| log | 1,024 elements | 5,558.1 | 2,884.5 | 1.93× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 867.6 | 449.4 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,601.0 | 11,700.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,900.5 | 10,800.0 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 2,140.9 | 1,102.2 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,050.5 | 2,600.0 | 1.94× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,050.0 | 540.0 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 2,479.3 | 1,274.5 | 1.95× faster |
| isscalar | 1,024 elements | 830.0 | 426.5 | 1.95× faster |
| normalize | 1,024 elements | 3,523.5 | 1,807.1 | 1.95× faster |
| integer operator.negative | 1,024 elements, int64 | 648.8 | 332.7 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 2,150.9 | 1,102.9 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,500.0 | 10,500.0 | 1.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,100.0 | 2,100.0 | 1.95× faster |
| integer true divide | 1,024 elements, int64 | 2,465.9 | 1,262.8 | 1.95× faster |
| 2D vector subtraction | pre-existing rows | 451.5 | 231.2 | 1.95× faster |
| atleast 2d | 3 elements | 639.5 | 327.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,150.5 | 5,700.0 | 1.96× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 30,880.4 | 15,780.2 | 1.96× faster |
| integer operator.subtract | 1,024 elements, int64 | 772.4 | 394.7 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,400.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,400.0 | 1.96× faster |
| Output reuse: fabs | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 2,500.0 | 1.96× faster |
| log1p | 3 elements | 461.0 | 235.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,401.0 | 5,300.0 | 1.96× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,508.0 | 4,330.9 | 1.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,200.0 | 9,750.5 | 1.97× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,513.5 | 1,276.1 | 1.97× faster |
| matmul | 1,024 elements | 922.3 | 467.8 | 1.97× faster |
| log1p | 1,024 elements | 7,224.1 | 3,663.6 | 1.97× faster |
| where(condition): 2d | 8 × 2 | 730.0 | 370.0 | 1.97× faster |
| frombuffer | 3 elements | 361.5 | 183.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,450.5 | 6,300.0 | 1.98× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,740.0 | 1,385.0 | 1.98× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,425.0 | 720.0 | 1.98× faster |
| integer add | 3 elements, int64 | 393.6 | 198.6 | 1.98× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,300.0 | 5,700.0 | 1.98× faster |
| logical or | 1,024 elements | 1,734.4 | 874.8 | 1.98× faster |
| expm1 | 3 elements | 458.0 | 231.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,750.0 | 2,900.0 | 1.98× faster |
| integer operator.add | 1,024 elements, int64 | 784.3 | 395.3 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,650.0 | 9,900.0 | 1.98× faster |
| frombuffer | 1,024 elements | 363.5 | 183.0 | 1.99× faster |
| exp | 3 elements | 460.0 | 231.5 | 1.99× faster |
| isfinite | 3 elements | 433.5 | 217.5 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,700.0 | 9,350.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 600.0 | 300.0 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,440.0 | 720.0 | 2.00× faster |
| isnan | 3 elements | 434.0 | 217.0 | 2.00× faster |
| ndim | 3 elements | 286.0 | 143.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.5 | 2,900.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.5 | 2,400.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 960.1 | 480.0 | 2.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 31,530.4 | 15,740.2 | 2.00× faster |
| log10 | 3 elements | 480.5 | 239.0 | 2.01× faster |
| bitwise invert | 1,024 elements | 616.9 | 306.6 | 2.01× faster |
| ndim | 1,024 elements | 285.0 | 141.5 | 2.01× faster |
| integer pow | 3 elements, int64 | 396.3 | 196.7 | 2.01× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,280.2 | 6,095.1 | 2.01× faster |
| bitwise not | 1,024 elements | 613.6 | 304.5 | 2.02× faster |
| tan | 3 elements | 386.3 | 191.7 | 2.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,150.5 | 9,500.0 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,550.5 | 2,250.5 | 2.02× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 910.0 | 450.0 | 2.02× faster |
| fmin.different | 3 elements | 406.5 | 201.0 | 2.02× faster |
| signbit | 3 elements | 435.0 | 215.0 | 2.02× faster |
| arccos | 3 elements | 380.8 | 188.1 | 2.02× faster |
| sin | 3 elements | 378.0 | 186.7 | 2.02× faster |
| integer multiply | 3 elements, int64 | 399.1 | 197.1 | 2.02× faster |
| sign | 3 elements | 384.9 | 190.0 | 2.03× faster |
| integer power | 3 elements, int64 | 395.8 | 195.1 | 2.03× faster |
| log | 3 elements | 464.5 | 228.5 | 2.03× faster |
| integer greater equal | 3 elements, int64 | 400.5 | 197.0 | 2.03× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,700.0 | 2.04× faster |
| Array method: flatten | 1,024 elements | 506.5 | 248.4 | 2.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 32,395.4 | 15,880.2 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,500.0 | 2.04× faster |
| diagonal | 1 × 3 | 909.0 | 445.5 | 2.04× faster |
| log2 | 3 elements | 467.5 | 229.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,400.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,200.0 | 2.05× faster |
| arcsin | 3 elements | 473.0 | 231.0 | 2.05× faster |
| arange | 3 elements | 457.3 | 223.3 | 2.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,050.5 | 2.05× faster |
| integer operator.invert | 1,024 elements, int64 | 667.2 | 325.6 | 2.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,700.0 | 2.05× faster |
| expm1 | 1,024 elements | 5,785.6 | 2,815.0 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| integer less | 3 elements, int64 | 400.1 | 194.5 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 3,500.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| integer less equal | 3 elements, int64 | 397.6 | 193.1 | 2.06× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 46,550.5 | 22,600.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,650.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| cos | 3 elements | 379.4 | 183.9 | 2.06× faster |
| dot | 1,024 elements | 722.7 | 349.8 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,590.1 | 2,220.0 | 2.07× faster |
| 3D vector component-wise division | pre-existing rows | 422.4 | 204.2 | 2.07× faster |
| column stack | 1,024 elements | 3,105.0 | 1,501.0 | 2.07× faster |
| left shift | 3 elements | 406.3 | 196.4 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,900.0 | 2,850.5 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| integer equal | 3 elements, int64 | 400.7 | 193.4 | 2.07× faster |
| squeeze | 1 × 16 × 64 | 373.0 | 180.0 | 2.07× faster |
| Arguments: take clip | 8 × 3, float64 | 1,410.0 | 680.1 | 2.07× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,364.2 | 657.5 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 8,000.0 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,650.5 | 2.08× faster |
| size | 1,024 elements | 325.5 | 156.5 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,650.5 | 5,600.0 | 2.08× faster |
| Output reuse: right shift | 8 × 3, int64 | 875.0 | 420.0 | 2.08× faster |
| integer greater | 3 elements, int64 | 403.3 | 193.4 | 2.09× faster |
| Array method: all | 1,024 elements | 1,707.1 | 818.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,850.0 | 2,800.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,600.0 | 2,200.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 7,264.7 | 3,473.1 | 2.09× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,640.0 | 1,260.0 | 2.10× faster |
| floor | 3 elements | 412.6 | 196.8 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,050.0 | 500.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| equal | 3 elements | 426.2 | 202.9 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,150.0 | 2,450.5 | 2.10× faster |
| invert | 1,024 elements | 642.0 | 305.3 | 2.10× faster |
| ceil | 3 elements | 408.1 | 193.9 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,000.0 | 950.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,900.0 | 2.11× faster |
| isinf | 3 elements | 458.5 | 217.5 | 2.11× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,540.0 | 730.0 | 2.11× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 900.0 | 2.11× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 595.5 | 282.0 | 2.11× faster |
| Output reuse: clip | 512 × 3, float64 | 3,275.1 | 1,550.0 | 2.11× faster |
| maximum | 3 elements | 444.3 | 210.1 | 2.11× faster |
| hypot | 3 elements | 417.7 | 197.4 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,240.1 | 2,470.1 | 2.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 870.1 | 410.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,950.5 | 9,400.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,000.0 | 8,000.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,200.0 | 10,900.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 22,150.0 | 10,400.0 | 2.13× faster |
| integer mod | 3 elements, int64 | 421.1 | 197.7 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,300.0 | 2.13× faster |
| Output reuse: invert | 8 × 3, int64 | 490.0 | 230.0 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,880.1 | 1,350.0 | 2.13× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,740.1 | 5,030.1 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,200.0 | 2.14× faster |
| Output reuse: ceil | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,530.2 | 3,990.1 | 2.14× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,390.0 | 650.0 | 2.14× faster |
| integer positive | 3 elements, int64 | 362.9 | 169.7 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,700.0 | 3,600.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 750.0 | 350.0 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,800.0 | 5,500.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,750.5 | 9,200.0 | 2.15× faster |
| integer remainder | 3 elements, int64 | 418.3 | 194.6 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 422.2 | 196.4 | 2.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| arcsin | 1,024 elements | 6,096.6 | 2,833.5 | 2.15× faster |
| bitwise or | 3 elements | 409.7 | 190.4 | 2.15× faster |
| invert | 3 elements | 368.0 | 170.4 | 2.16× faster |
| less | 3 elements | 416.0 | 192.6 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,500.5 | 11,800.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,350.0 | 9,400.5 | 2.16× faster |
| bitwise and | 3 elements | 409.9 | 189.3 | 2.17× faster |
| bitwise invert | 3 elements | 367.7 | 169.7 | 2.17× faster |
| copy | 3 elements | 531.0 | 245.0 | 2.17× faster |
| logical and | 3 elements | 423.4 | 195.3 | 2.17× faster |
| bitwise not | 3 elements | 367.8 | 169.5 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 46,901.0 | 21,601.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,300.0 | 2.17× faster |
| Output reuse: floor | 8 × 3, float64 | 500.0 | 230.0 | 2.17× faster |
| bitwise xor | 3 elements | 421.9 | 193.8 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,000.5 | 12,400.0 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.0 | 1,950.0 | 2.18× faster |
| empty like | 1,024 elements | 400.0 | 183.5 | 2.18× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| integer subtract | 3 elements, int64 | 396.9 | 181.9 | 2.18× faster |
| integer not equal | 3 elements, int64 | 425.1 | 194.8 | 2.18× faster |
| logical not | 3 elements | 371.8 | 170.2 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,250.5 | 12,000.0 | 2.19× faster |
| Arguments: tobytes order | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,490.0 | 680.0 | 2.19× faster |
| 2D vector component-wise division | pre-existing rows | 438.5 | 200.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,550.5 | 2.19× faster |
| Output reuse: take | 8 × 3, float64 | 2,120.0 | 965.1 | 2.20× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,800.0 | 3,550.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| greater | 3 elements | 424.5 | 192.8 | 2.20× faster |
| integer divmod | 3 elements, int64 | 1,017.0 | 461.9 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,500.5 | 8,850.5 | 2.20× faster |
| 2D vector absolute value | pre-existing rows | 389.3 | 176.6 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 41,318.5 | 18,709.8 | 2.21× faster |
| integer absolute | 3 elements, int64 | 365.6 | 165.4 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| less equal | 3 elements | 438.7 | 198.1 | 2.21× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,495.0 | 2,480.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,100.0 | 2,300.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,500.5 | 11,500.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,650.0 | 5,700.0 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| squared length | 1,024 elements | 792.6 | 356.1 | 2.23× faster |
| positive | 3 elements | 375.3 | 168.4 | 2.23× faster |
| integer negative | 3 elements, int64 | 393.2 | 176.4 | 2.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 2,600.0 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,350.5 | 1,500.0 | 2.23× faster |
| Array method: copy | 1,024 elements | 601.9 | 269.4 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.5 | 1,900.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 2,500.0 | 2.24× faster |
| arctan | 1,024 elements | 6,542.6 | 2,918.0 | 2.24× faster |
| integer abs | 3 elements, int64 | 369.4 | 164.7 | 2.24× faster |
| random.randint | 1,024 elements | 13,421.2 | 5,981.1 | 2.24× faster |
| Output reuse: arccos | 512 × 3, float64 | 8,850.1 | 3,940.1 | 2.25× faster |
| minimum | 3 elements | 473.3 | 210.4 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,800.0 | 800.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,500.0 | 10,000.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.5 | 2,400.0 | 2.25× faster |
| integer minimum | 3 elements, int64 | 402.9 | 178.6 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,490.0 | 660.0 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 485.5 | 214.8 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,750.0 | 1,650.0 | 2.27× faster |
| squared distance | 1,024 elements | 1,811.2 | 795.0 | 2.28× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,890.1 | 3,900.0 | 2.28× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 7,500.0 | 2.28× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,200.5 | 7,100.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 3,100.0 | 2.29× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 310.0 | 2.29× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,350.2 | 4,080.1 | 2.29× faster |
| sqrt | 3 elements | 368.5 | 160.6 | 2.29× faster |
| integer maximum | 3 elements, int64 | 408.5 | 177.8 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 650.5 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,350.5 | 11,400.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,200.5 | 10,900.0 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| operator.matmul | 1,024 elements | 1,012.0 | 437.0 | 2.32× faster |
| greater equal | 3 elements | 446.0 | 192.5 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,200.0 | 11,700.0 | 2.32× faster |
| Array method: max | 3 elements | 692.0 | 297.1 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,100.0 | 3,900.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,500.0 | 7,500.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| integer operator.subtract | 3 elements, int64 | 456.1 | 195.4 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 1,600.0 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 382.8 | 163.3 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,750.0 | 9,700.0 | 2.35× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,300.0 | 980.0 | 2.35× faster |
| integer operator.equal | 3 elements, int64 | 478.4 | 203.5 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.less | 3 elements, int64 | 454.5 | 192.4 | 2.36× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 6,800.0 | 2.37× faster |
| integer operator.bitwise and | 3 elements, int64 | 474.2 | 200.2 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,250.5 | 11,500.0 | 2.37× faster |
| integer operator.power | 3 elements, int64 | 456.5 | 192.3 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,001.0 | 10,100.0 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,800.5 | 10,000.0 | 2.38× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,620.0 | 680.0 | 2.38× faster |
| size | 3 elements | 367.0 | 154.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,100.0 | 10,100.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,750.5 | 9,500.0 | 2.39× faster |
| integer operator.add | 3 elements, int64 | 458.2 | 191.1 | 2.40× faster |
| arcsinh | 1,024 elements | 18,249.2 | 7,597.1 | 2.40× faster |
| cumprod | 1,024 elements | 5,533.6 | 2,299.1 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| integer operator.not equal | 3 elements, int64 | 451.4 | 187.0 | 2.41× faster |
| absolute | 3 elements | 420.0 | 173.9 | 2.42× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,000.0 | 7,450.5 | 2.42× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,850.5 | 2.42× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,800.0 | 5,700.0 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,000.5 | 9,900.0 | 2.42× faster |
| result type | 1,024 elements | 268.7 | 110.8 | 2.43× faster |
| integer operator.remainder | 3 elements, int64 | 468.3 | 192.9 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.5 | 2,100.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| Array method: min | 3 elements | 690.7 | 283.3 | 2.44× faster |
| 2D vector unary plus | pre-existing rows | 396.3 | 162.5 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,100.0 | 2,500.0 | 2.44× faster |
| 3D vector unary plus | pre-existing rows | 396.6 | 162.5 | 2.44× faster |
| in-place mod | 1,024 elements | 8,301.0 | 3,400.0 | 2.44× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,420.0 | 990.0 | 2.44× faster |
| abs | 3 elements | 444.1 | 181.3 | 2.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 3,100.5 | 2.45× faster |
| integer operator.greater | 3 elements, int64 | 459.8 | 187.5 | 2.45× faster |
| sin out | 512 elements | 3,410.0 | 1,390.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,850.5 | 2.46× faster |
| argmax | 1,024 elements | 1,833.5 | 745.5 | 2.46× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 7,400.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,150.0 | 2,500.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,600.0 | 2.46× faster |
| integer operator.greater equal | 3 elements, int64 | 461.1 | 187.0 | 2.47× faster |
| Output reuse: hypot | 8 × 3, float64 | 950.0 | 385.1 | 2.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,450.5 | 9,500.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,700.0 | 2.47× faster |
| result type | 3 elements | 269.7 | 109.1 | 2.47× faster |
| divmod | 3 elements | 999.5 | 404.0 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,250.0 | 2.48× faster |
| operator.right shift | 3 elements | 478.7 | 192.9 | 2.48× faster |
| negative | 3 elements | 409.4 | 164.8 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,950.5 | 3,600.0 | 2.49× faster |
| arccos | 1,024 elements | 6,829.7 | 2,743.8 | 2.49× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,700.0 | 2.49× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 750.0 | 300.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 650.0 | 260.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.5 | 2,800.0 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.5 | 1,600.0 | 2.50× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,750.4 | 11,490.1 | 2.50× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,760.1 | 1,100.0 | 2.51× faster |
| copysign | 1,024 elements | 1,337.0 | 532.5 | 2.51× faster |
| Output reuse: exp | 512 × 3, float64 | 7,650.1 | 3,040.1 | 2.52× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,010.0 | 400.0 | 2.52× faster |
| exp | 1,024 elements | 5,689.6 | 2,252.5 | 2.53× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 285.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,850.0 | 3,500.5 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,050.0 | 1,600.0 | 2.53× faster |
| shape | 3 elements | 300.0 | 118.5 | 2.53× faster |
| integer operator.bitwise or | 3 elements, int64 | 481.4 | 190.1 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.5 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| shape | 1,024 elements | 299.0 | 118.0 | 2.53× faster |
| integer operator.invert | 3 elements, int64 | 417.2 | 164.0 | 2.54× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,300.0 | 6,800.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,200.5 | 4,400.0 | 2.55× faster |
| integer operator.positive | 3 elements, int64 | 415.7 | 163.3 | 2.55× faster |
| prod | 1,024 elements | 3,084.5 | 1,211.0 | 2.55× faster |
| operator.left shift | 3 elements | 476.7 | 187.1 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,450.0 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 290.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,700.0 | 2.55× faster |
| where | 1,024 elements | 1,815.1 | 710.3 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,350.5 | 1,700.0 | 2.56× faster |
| sort | 3 elements, non-monotonic | 1,709.0 | 667.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,600.0 | 2.56× faster |
| operator.floordiv | 3 elements | 487.1 | 189.9 | 2.57× faster |
| Arguments: interp period | 512 elements | 17,815.2 | 6,935.1 | 2.57× faster |
| integer operator.multiply | 3 elements, int64 | 456.2 | 177.5 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,000.0 | 3,500.0 | 2.57× faster |
| bool | scalar 1,024 | 302.5 | 117.5 | 2.57× faster |
| bool | scalar 3 | 303.0 | 117.5 | 2.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,900.0 | 2.58× faster |
| integer remainder | 1,024 elements, int64 | 7,895.9 | 3,053.4 | 2.59× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,892.0 | 3,049.7 | 2.59× faster |
| vstack | 1,024 elements | 3,483.5 | 1,346.0 | 2.59× faster |
| operator.xor | 3 elements | 485.4 | 186.8 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,730.0 | 1,050.0 | 2.60× faster |
| Array method: prod | 3 elements | 741.5 | 284.5 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 2,300.0 | 2.61× faster |
| integer mod | 1,024 elements, int64 | 7,986.2 | 3,053.7 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,450.0 | 1,700.0 | 2.62× faster |
| reshape | 1,024 elements | 899.0 | 343.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 800.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 419.0 | 159.4 | 2.63× faster |
| nonzero | 3 elements | 707.5 | 268.5 | 2.64× faster |
| unravel index | 3 elements | 983.5 | 373.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 1,800.0 | 2.64× faster |
| nanmax | 1,024 elements, finite/NaN | 3,655.0 | 1,381.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| copy | 1,024 elements | 862.0 | 325.0 | 2.65× faster |
| integer operator.negative | 3 elements, int64 | 434.2 | 163.5 | 2.66× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.5 | 600.0 | 2.67× faster |
| Output reuse: cos | 512 × 3, float64 | 9,450.1 | 3,540.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.5 | 1,700.0 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| sin | 1,024 elements | 6,606.9 | 2,459.5 | 2.69× faster |
| Output reuse: minimum | 8 × 3, float64 | 780.0 | 290.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,250.0 | 3,800.0 | 2.70× faster |
| Output reuse: take | 512 × 3, float64 | 4,165.0 | 1,540.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,600.0 | 1,700.0 | 2.71× faster |
| array equiv | 1,024 elements | 2,761.0 | 1,019.5 | 2.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,000.5 | 4,800.0 | 2.71× faster |
| random.rand | 3 elements | 773.0 | 285.0 | 2.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,100.5 | 7,400.5 | 2.72× faster |
| 3D vector negation | pre-existing rows | 431.1 | 158.2 | 2.73× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 16,650.5 | 6,100.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| nanmin | 1,024 elements, finite/NaN | 3,743.5 | 1,367.5 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,000.5 | 9,100.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| cos | 1,024 elements | 6,868.4 | 2,492.4 | 2.76× faster |
| 2D vector negation | pre-existing rows | 429.5 | 155.6 | 2.76× faster |
| transpose | 1 × 3 | 515.0 | 186.5 | 2.76× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,400.0 | 6,300.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,250.5 | 1,900.0 | 2.76× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,850.0 | 1,390.0 | 2.77× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,360.0 | 490.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,000.0 | 9,000.0 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 1,600.0 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.5 | 1,600.0 | 2.78× faster |
| Output reuse: fmin | 8 × 3, float64 | 780.0 | 280.0 | 2.79× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,815.0 | 1,010.0 | 2.79× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,175.1 | 780.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,750.0 | 7,400.5 | 2.80× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,020.0 | 720.0 | 2.81× faster |
| Output reuse: less equal | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,100.0 | 6,800.5 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| transpose | 16 × 64 | 539.0 | 191.5 | 2.81× faster |
| Output reuse: less | 8 × 3, float64 | 760.0 | 270.0 | 2.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,005.1 | 1,420.0 | 2.82× faster |
| log10 | 1,024 elements | 8,855.6 | 3,132.5 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,750.0 | 8,750.5 | 2.83× faster |
| diag | 3 elements | 1,247.5 | 441.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,650.5 | 2,700.0 | 2.83× faster |
| round.decimals | 3 elements | 3,296.5 | 1,162.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,550.0 | 1,950.5 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 740.0 | 260.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.5 | 2,000.0 | 2.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,100.5 | 6,700.0 | 2.85× faster |
| integer divmod | 1,024 elements, int64 | 10,111.6 | 3,546.6 | 2.85× faster |
| reshape | 3 elements | 912.5 | 320.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,550.5 | 4,400.0 | 2.85× faster |
| Output reuse: fmax | 8 × 3, float64 | 800.0 | 280.0 | 2.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,601.0 | 7,900.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| degrees | 1,024 elements | 1,836.1 | 639.9 | 2.87× faster |
| fliplr | 1,024 elements | 456.0 | 158.5 | 2.88× faster |
| Array protocol: reversed | 1,024 int64 elements | 36,936.0 | 12,814.7 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,500.0 | 8,500.0 | 2.88× faster |
| array equal | 1,024 elements | 2,242.5 | 775.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,950.5 | 2,400.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,500.0 | 4,300.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 550.0 | 2.91× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,315.1 | 4,230.1 | 2.91× faster |
| nonzero | 1,024 elements | 3,180.5 | 1,092.0 | 2.91× faster |
| integer positive | 1,024 elements, int64 | 677.6 | 232.3 | 2.92× faster |
| operator.divmod | 1,024 elements | 10,514.8 | 3,602.8 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,150.0 | 2,100.0 | 2.93× faster |
| integer divide | 3 elements, int64 | 919.0 | 313.8 | 2.93× faster |
| Array method: sum | 1,024 elements | 939.4 | 320.2 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,350.0 | 2.94× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,380.0 | 470.0 | 2.94× faster |
| integer true divide | 3 elements, int64 | 921.1 | 313.3 | 2.94× faster |
| count nonzero | 3 elements | 410.5 | 139.5 | 2.94× faster |
| Arguments: index range | 512 × 3, float64 | 27,650.4 | 9,375.1 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| integer operator.true divide | 3 elements, int64 | 951.1 | 322.2 | 2.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,100.0 | 2.95× faster |
| Output reuse: equal | 8 × 3, float64 | 740.1 | 250.0 | 2.96× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,000.0 | 2,700.0 | 2.96× faster |
| operator.floordiv | 1,024 elements | 7,983.4 | 2,681.3 | 2.98× faster |
| around.decimals | 3 elements | 3,326.5 | 1,114.0 | 2.99× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,450.1 | 820.0 | 2.99× faster |
| diag | 32 elements | 1,640.0 | 548.0 | 2.99× faster |
| rad2deg | 1,024 elements | 1,822.6 | 608.7 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,301.0 | 9,450.5 | 2.99× faster |
| Output reuse: sin | 512 × 3, float64 | 9,945.1 | 3,320.1 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,950.5 | 1,650.5 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: copysign | 8 × 3, float64 | 750.0 | 250.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.5 | 1,200.0 | 3.00× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 486.5 | 162.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,351.0 | 9,100.0 | 3.01× faster |
| interp | 3 elements | 1,006.5 | 333.0 | 3.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,750.5 | 1,900.0 | 3.03× faster |
| integer floor divide | 1,024 elements, int64 | 8,087.1 | 2,667.8 | 3.03× faster |
| Array method: any | 3 elements | 1,300.0 | 427.5 | 3.04× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,770.0 | 580.1 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,600.0 | 8,700.0 | 3.06× faster |
| Array protocol: iter | 3 int64 elements | 752.3 | 246.0 | 3.06× faster |
| Output reuse: greater equal | 8 × 3, float64 | 750.0 | 245.0 | 3.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| isneginf | 1,024 elements | 2,210.5 | 720.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,450.5 | 2,100.0 | 3.07× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,830.1 | 920.0 | 3.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| Output reuse: greater | 8 × 3, float64 | 770.0 | 250.0 | 3.08× faster |
| interp.unordered | 3 elements | 1,042.5 | 338.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 3,500.5 | 3.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,010.0 | 650.0 | 3.09× faster |
| vstack | 3 elements | 2,370.0 | 764.5 | 3.10× faster |
| Output reuse: round | 8 × 3, float64 | 1,460.0 | 470.0 | 3.11× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,930.0 | 620.0 | 3.11× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,480.3 | 5,610.1 | 3.12× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,370.0 | 760.0 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: not equal | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| distance | 1,024 elements | 2,760.4 | 879.2 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,050.5 | 1,600.0 | 3.16× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,155.1 | 1,630.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: positive | 512 × 3, float64 | 1,235.0 | 390.0 | 3.17× faster |
| integer operator.positive | 1,024 elements, int64 | 709.2 | 223.9 | 3.17× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,650.0 | 6,500.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| ptp | 1,024 elements | 3,215.0 | 1,010.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,101.0 | 8,500.5 | 3.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 728.2 | 228.1 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.5 | 1,300.0 | 3.19× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| fliplr | 3 elements | 458.0 | 143.0 | 3.20× faster |
| array equiv | 3 elements | 2,128.0 | 664.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.0 | 1,700.0 | 3.21× faster |
| searchsorted | 1,024 elements | 15,131.2 | 4,712.1 | 3.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,500.0 | 1,400.0 | 3.21× faster |
| int64 | scalar 1,024 | 368.5 | 114.5 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,850.5 | 1,500.0 | 3.23× faster |
| column stack | 3 elements | 2,209.0 | 683.0 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| int64 | scalar 3 | 380.0 | 117.0 | 3.25× faster |
| stack | 1,024 elements | 3,382.4 | 1,041.3 | 3.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,790.0 | 550.0 | 3.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,900.0 | 6,700.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,250.5 | 1,600.0 | 3.28× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,300.0 | 700.0 | 3.29× faster |
| intp | scalar 1,024 | 376.5 | 114.5 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,650.0 | 500.0 | 3.30× faster |
| in-place right shift | 1,024 elements | 1,650.0 | 500.0 | 3.30× faster |
| tan | 1,024 elements | 8,556.0 | 2,587.3 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| diff | 1,024 elements | 3,504.5 | 1,047.0 | 3.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,550.0 | 3.35× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,160.0 | 640.0 | 3.38× faster |
| Array protocol: iter | 1,024 int64 elements | 38,953.5 | 11,537.2 | 3.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| flatnonzero | 1,024 elements | 3,974.5 | 1,164.5 | 3.41× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| isposinf | 1,024 elements | 2,675.5 | 780.0 | 3.43× faster |
| eye | 2 × 2 | 1,391.5 | 405.5 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,600.5 | 2,500.0 | 3.44× faster |
| matmul | 3 elements | 796.7 | 230.3 | 3.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| intp | scalar 3 | 398.0 | 114.5 | 3.48× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| outer | 1,024 elements | 12,513.2 | 3,569.6 | 3.51× faster |
| argmin | 1,024 elements | 1,856.0 | 529.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,001.0 | 3,700.0 | 3.51× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,435.0 | 1,260.0 | 3.52× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,750.5 | 3,900.5 | 3.53× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,700.0 | 3.53× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,240.1 | 2,050.0 | 3.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| Output reuse: clip | 8 × 3, float64 | 2,690.1 | 760.0 | 3.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,950.0 | 550.0 | 3.55× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,435.0 | 1,250.1 | 3.55× faster |
| Output reuse: tan | 512 × 3, float64 | 12,140.1 | 3,420.0 | 3.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,500.0 | 3,800.0 | 3.55× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,695.1 | 1,040.0 | 3.55× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,545.2 | 2,960.1 | 3.56× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,900.0 | 3,900.0 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| integer operator.matmul | 3 elements, int64 | 805.9 | 224.8 | 3.58× faster |
| eye | 32 × 32 | 1,797.5 | 501.0 | 3.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,800.0 | 4,100.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,200.0 | 3,650.0 | 3.62× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,690.0 | 1,020.0 | 3.62× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,510.0 | 970.0 | 3.62× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,535.0 | 700.0 | 3.62× faster |
| vecdot | 3 elements | 741.0 | 204.0 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,450.0 | 3,700.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,100.0 | 2,500.0 | 3.64× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,640.0 | 1,000.0 | 3.64× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,320.0 | 360.0 | 3.67× faster |
| Output reuse: stack | 8 × 3, float64 | 3,230.0 | 880.0 | 3.67× faster |
| positive | 1,024 elements | 885.9 | 241.3 | 3.67× faster |
| not equal | 3 elements | 881.6 | 239.9 | 3.67× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,900.0 | 4,050.5 | 3.68× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,050.5 | 1,100.0 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,370.0 | 370.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,450.5 | 3,900.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,500.0 | 3.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,500.0 | 3,900.0 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,500.0 | 3,900.0 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,900.0 | 4,000.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| frombuffer.offset | 3 elements | 726.0 | 194.5 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,200.0 | 3,800.0 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,350.0 | 4,100.0 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,350.0 | 1,160.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 948.8 | 252.4 | 3.76× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,610.0 | 960.0 | 3.76× faster |
| Output reuse: radians | 512 × 3, float64 | 2,410.0 | 640.0 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 939.0 | 249.3 | 3.77× faster |
| ravel multi index | 3 elements | 1,134.0 | 301.0 | 3.77× faster |
| count nonzero | 1,024 elements | 1,045.5 | 277.5 | 3.77× faster |
| trace | 32 × 32 | 1,485.5 | 394.0 | 3.77× faster |
| array equal | 3 elements | 1,725.5 | 457.5 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 4,000.0 | 3.77× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,650.0 | 700.0 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,550.5 | 1,200.0 | 3.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,450.5 | 1,700.0 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 978.8 | 257.8 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 956.1 | 251.4 | 3.80× faster |
| full like | 1,024 elements | 1,325.5 | 348.0 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 960.8 | 252.2 | 3.81× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,410.1 | 370.0 | 3.81× faster |
| all | 1,024 elements | 2,822.4 | 740.2 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 955.6 | 250.3 | 3.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 972.8 | 254.5 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,000.0 | 3,400.0 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,300.5 | 4,000.0 | 3.83× faster |
| flatnonzero | 3 elements | 1,455.5 | 380.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,250.0 | 3.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D vector addition | indexed row, tuple as left operand | 965.5 | 250.9 | 3.85× faster |
| stack | 3 elements | 2,502.7 | 650.0 | 3.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,850.5 | 1,000.0 | 3.85× faster |
| full | 1,024 elements | 1,093.0 | 283.5 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,350.0 | 3,200.0 | 3.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,705.0 | 960.0 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 966.6 | 250.2 | 3.86× faster |
| trace | 1 × 3 | 1,432.0 | 370.5 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,150.5 | 3,400.0 | 3.87× faster |
| broadcast arrays | 3 elements | 1,599.0 | 412.5 | 3.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 982.0 | 253.1 | 3.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 978.4 | 252.1 | 3.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,600.5 | 3,500.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,000.0 | 3,600.0 | 3.89× faster |
| cumsum | 1,024 elements | 4,808.1 | 1,236.0 | 3.89× faster |
| 2D vector addition | indexed row, tuple as right operand | 973.8 | 250.2 | 3.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,450.0 | 1,400.0 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,801.0 | 3,800.0 | 3.90× faster |
| frombuffer.offset | 1,024 elements | 760.0 | 195.0 | 3.90× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,205.1 | 2,360.0 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,900.0 | 3,300.0 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 3,500.0 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,700.0 | 4,000.0 | 3.92× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 996.8 | 253.7 | 3.93× faster |
| broadcast shapes | 3 elements | 1,407.0 | 358.0 | 3.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 997.7 | 253.7 | 3.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,500.0 | 3.94× faster |
| fabs | 1,024 elements | 1,964.5 | 497.5 | 3.95× faster |
| ix  | 1,024 elements | 2,982.9 | 754.8 | 3.95× faster |
| sinh | 1,024 elements | 11,744.7 | 2,965.5 | 3.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 1,300.0 | 3.96× faster |
| Array method: sum | 3 elements | 667.3 | 167.3 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,017.2 | 253.6 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,650.0 | 3,900.0 | 4.01× faster |
| rollaxis | 16 × 64 | 847.0 | 209.5 | 4.04× faster |
| Arguments: searchsorted right | 512 elements | 1,295.0 | 320.0 | 4.05× faster |
| broadcast arrays | 1,024 elements | 1,705.0 | 421.0 | 4.05× faster |
| broadcast shapes | 1,024 elements | 1,458.0 | 359.0 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,850.0 | 700.0 | 4.07× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,090.1 | 2,230.1 | 4.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,650.0 | 1,140.0 | 4.08× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 754.7 | 185.0 | 4.08× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,900.0 | 7,800.0 | 4.09× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| moveaxis | 16 × 64 | 3,622.0 | 885.0 | 4.09× faster |
| moveaxis | 1 × 3 | 3,549.5 | 867.0 | 4.09× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,033.3 | 251.5 | 4.11× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,160.0 | 1,010.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| amax | 1,024 elements | 1,980.6 | 478.7 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 3D vector subtraction | existing row, tuple as right operand | 799.7 | 192.8 | 4.15× faster |
| diff | 3 elements | 2,640.0 | 635.5 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,550.5 | 3,500.0 | 4.16× faster |
| amin | 1,024 elements | 1,990.6 | 476.6 | 4.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 772.4 | 184.8 | 4.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,550.5 | 3,000.0 | 4.18× faster |
| where | 3 elements | 874.5 | 208.8 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 778.3 | 185.6 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,300.0 | 3,400.0 | 4.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.5 | 700.0 | 4.21× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,845.1 | 2,570.0 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,250.0 | 2,900.0 | 4.22× faster |
| 2D vector subtraction | existing row, tuple as right operand | 770.5 | 182.4 | 4.22× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 31,301.0 | 7,400.0 | 4.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,410.3 | 4,105.1 | 4.24× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,590.0 | 610.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,600.0 | 3,900.0 | 4.26× faster |
| ix  | 3 elements | 2,979.2 | 699.6 | 4.26× faster |
| Array method: any | 1,024 elements | 1,754.5 | 411.0 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 765.3 | 179.1 | 4.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,550.0 | 3,400.0 | 4.28× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 801.1 | 187.1 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,150.5 | 1,900.0 | 4.29× faster |
| rollaxis | 1 × 3 | 908.5 | 211.5 | 4.30× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,020.0 | 470.0 | 4.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 809.8 | 187.7 | 4.31× faster |
| 2D vector addition | existing row, tuple as right operand | 779.8 | 180.7 | 4.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,200.5 | 1,900.0 | 4.32× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector subtraction | existing row, tuple as left operand | 802.3 | 184.8 | 4.34× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,390.0 | 320.0 | 4.34× faster |
| arctan2 | 1,024 elements | 15,479.2 | 3,555.5 | 4.35× faster |
| full | 3 elements | 750.5 | 172.0 | 4.36× faster |
| 2D vector addition | existing row, tuple as left operand | 805.5 | 184.4 | 4.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| deg2rad | 1,024 elements | 1,827.3 | 417.2 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 807.5 | 184.2 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as left operand | 825.1 | 188.0 | 4.39× faster |
| 3D vector addition | existing row, tuple as right operand | 802.8 | 182.9 | 4.39× faster |
| Output reuse: sum | 512 × 3, float64 | 9,130.2 | 2,080.0 | 4.39× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 805.9 | 182.5 | 4.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,750.5 | 1,300.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,110.0 | 250.0 | 4.44× faster |
| 3D vector addition | existing row, tuple as left operand | 840.0 | 188.2 | 4.46× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,430.0 | 320.0 | 4.47× faster |
| Arguments: index range | 8 × 3, float64 | 3,040.0 | 680.0 | 4.47× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,620.2 | 2,370.0 | 4.48× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,835.0 | 855.0 | 4.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,401.0 | 1,200.0 | 4.50× faster |
| interp.unordered | 1,024 elements | 65,009.9 | 14,338.2 | 4.53× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,090.0 | 460.0 | 4.54× faster |
| full like | 3 elements | 1,069.5 | 235.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,650.5 | 800.0 | 4.56× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,490.0 | 1,420.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| radians | 1,024 elements | 1,832.9 | 400.5 | 4.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| take | 3 elements | 1,376.5 | 299.5 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| hstack | 1,024 elements | 2,452.5 | 531.9 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,850.0 | 1,700.0 | 4.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,560.0 | 770.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,400.0 | 1,600.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| identity | 2 × 2 | 2,049.0 | 442.5 | 4.63× faster |
| ones | 1,024 elements | 1,370.3 | 295.4 | 4.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,135.1 | 890.1 | 4.65× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,810.1 | 820.0 | 4.65× faster |
| expand dims | 1,024 elements | 2,124.5 | 457.0 | 4.65× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,430.0 | 520.1 | 4.67× faster |
| Array method: all | 3 elements | 1,293.6 | 276.6 | 4.68× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,510.1 | 2,030.0 | 4.68× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.5 | 4.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,335.0 | 920.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.5 | 700.0 | 4.71× faster |
| expand dims | 3 elements | 2,085.0 | 442.0 | 4.72× faster |
| around | 1,024 elements | 2,079.5 | 440.5 | 4.72× faster |
| Output reuse: std | 512 × 3, float64 | 31,215.5 | 6,580.1 | 4.74× faster |
| unique: return index | 512 elements | 14,765.2 | 3,110.1 | 4.75× faster |
| 2D vector cross product | pre-existing rows | 536.4 | 112.4 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| Arguments: searchsorted right | 8 elements | 1,340.0 | 280.0 | 4.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,600.1 | 750.0 | 4.80× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 5,400.0 | 4.81× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,060.4 | 6,450.0 | 4.82× faster |
| cross | 1,024 × 3 | 31,578.4 | 6,556.5 | 4.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,280.1 | 680.0 | 4.82× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,430.0 | 710.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| unique: return counts | 512 elements | 14,875.2 | 3,075.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,300.0 | 1,700.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 8,300.0 | 1,700.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,300.0 | 1,700.0 | 4.88× faster |
| zeros like: dtype=bool | 8 elements | 1,245.0 | 255.0 | 4.88× faster |
| array | 1,024 elements | 28,675.4 | 5,857.4 | 4.90× faster |
| repeat | 3 elements | 1,166.0 | 238.0 | 4.90× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,630.1 | 740.0 | 4.91× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 5,300.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,850.5 | 1,600.0 | 4.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 8,350.0 | 1,700.0 | 4.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,200.0 | 4.92× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,050.1 | 1,430.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 1,500.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,400.5 | 1,500.0 | 4.93× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,145.0 | 840.0 | 4.93× faster |
| round | 1,024 elements | 1,955.7 | 394.8 | 4.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.0 | 1,200.0 | 4.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,900.4 | 6,025.1 | 4.96× faster |
| Output reuse: var | 512 × 3, float64 | 29,510.4 | 5,920.1 | 4.98× faster |
| Arguments: unique equal nan | 512 elements | 13,635.2 | 2,735.0 | 4.99× faster |
| identity | 32 × 32 | 2,648.0 | 530.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,500.5 | 1,100.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.5 | 700.0 | 5.00× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,130.1 | 2,795.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 8,100.0 | 1,600.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 8,100.5 | 1,600.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,300.5 | 650.0 | 5.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 8,150.5 | 1,600.0 | 5.09× faster |
| Arguments: std ddof | 512 × 3, float64 | 32,145.4 | 6,300.1 | 5.10× faster |
| broadcast to | 3 elements | 3,021.5 | 592.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,150.5 | 1,400.0 | 5.11× faster |
| Arguments: var correction | 512 × 3, float64 | 29,400.4 | 5,730.1 | 5.13× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,490.0 | 290.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.5 | 700.0 | 5.14× faster |
| Arguments: std correction | 512 × 3, float64 | 30,940.4 | 6,010.1 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.5 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,750.5 | 1,500.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.5 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.5 | 600.0 | 5.17× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,920.1 | 1,530.0 | 5.18× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,300.1 | 830.0 | 5.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| indices | 32 × 32 | 3,883.1 | 748.0 | 5.19× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,090.4 | 5,795.1 | 5.19× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 240.0 | 5.21× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,650.0 | 700.0 | 5.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| zeros like: dtype=int | 8 elements | 1,255.0 | 240.0 | 5.23× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| broadcast to | 1,024 elements | 3,027.5 | 577.5 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 8,400.0 | 1,600.0 | 5.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,830.1 | 920.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,900.0 | 1,500.0 | 5.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.5 | 900.0 | 5.28× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,270.0 | 430.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.5 | 1,000.0 | 5.30× faster |
| ones like | 1,024 elements | 1,636.5 | 308.0 | 5.31× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,195.1 | 785.1 | 5.34× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,155.0 | 590.0 | 5.35× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,430.1 | 1,760.0 | 5.36× faster |
| zeros like: dtype=bool | 512 elements | 1,340.0 | 250.0 | 5.36× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,650.1 | 1,425.1 | 5.37× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,130.1 | 1,510.0 | 5.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,710.1 | 500.0 | 5.42× faster |
| ravel multi index | 1,024 elements | 7,086.1 | 1,294.0 | 5.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,600.0 | 4,301.0 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,150.0 | 1,300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| operator.matmul | 3 elements | 906.5 | 164.5 | 5.51× faster |
| linalg.det | 32 × 32 | 10,503.1 | 1,898.2 | 5.53× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 650.0 | 5.54× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 32,255.4 | 5,820.1 | 5.54× faster |
| outer | 3 elements | 2,166.5 | 390.0 | 5.56× faster |
| determinant | 32 × 32 | 10,603.6 | 1,906.2 | 5.56× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,785.0 | 500.1 | 5.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,400.0 | 1,500.5 | 5.60× faster |
| linspace: dtype=int64 | 512 samples | 8,100.1 | 1,435.1 | 5.64× faster |
| array split | 1,024 elements | 9,407.6 | 1,645.0 | 5.72× faster |
| zeros like: dtype=float | 512 elements | 1,490.0 | 260.0 | 5.73× faster |
| clip | 1,024 elements | 3,181.4 | 554.7 | 5.74× faster |
| dot | 3 elements | 603.9 | 104.4 | 5.78× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,800.0 | 650.0 | 5.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 650.0 | 5.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| meshgrid | two 32-element vectors | 21,095.3 | 3,581.0 | 5.89× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 22,602.3 | 3,834.6 | 5.89× faster |
| 2D vector dot product | pre-existing rows | 630.0 | 106.8 | 5.90× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,945.9 | 11,655.2 | 5.92× faster |
| 3D vector dot product | pre-existing rows | 635.4 | 107.3 | 5.92× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,230.2 | 2,400.1 | 5.93× faster |
| argmin | 3 elements | 1,518.0 | 256.0 | 5.93× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 58,805.8 | 9,880.1 | 5.95× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,965.0 | 330.0 | 5.95× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,515.1 | 590.0 | 5.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,150.0 | 1,200.0 | 5.96× faster |
| argmax | 3 elements | 1,542.5 | 258.0 | 5.98× faster |
| argwhere | 1,024 elements | 6,388.3 | 1,068.0 | 5.98× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,525.1 | 1,090.0 | 5.99× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.5 | 1,100.0 | 6.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,385.5 | 6,000.1 | 6.06× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,520.1 | 580.0 | 6.07× faster |
| Array method: mean | 1,024 elements | 3,266.5 | 537.5 | 6.08× faster |
| zeros like: dtype=int | 512 elements | 1,580.1 | 260.0 | 6.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.5 | 1,000.0 | 6.10× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,795.9 | 11,425.2 | 6.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| Output reuse: mean | 512 × 3, float64 | 12,675.2 | 2,070.0 | 6.12× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,960.0 | 320.0 | 6.13× faster |
| random.uniform | 3 elements | 2,184.0 | 356.5 | 6.13× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,755.9 | 10,240.1 | 6.13× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,001.0 | 3,750.5 | 6.13× faster |
| split | 1,024 elements | 10,435.6 | 1,697.0 | 6.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,500.0 | 560.0 | 6.25× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,530.0 | 240.0 | 6.38× faster |
| Array protocol: contains | 1,024 int64 elements | 2,430.7 | 380.7 | 6.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,500.0 | 700.0 | 6.43× faster |
| sum | 1,024 elements | 2,111.1 | 328.1 | 6.43× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,375.1 | 990.0 | 6.44× faster |
| array split | 3 elements | 8,517.1 | 1,301.5 | 6.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,800.0 | 1,800.0 | 6.56× faster |
| linspace: dtype=bool | 512 samples | 7,290.1 | 1,110.0 | 6.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,200.1 | 790.0 | 6.58× faster |
| squared length | 3 elements | 700.5 | 106.3 | 6.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| ones like | 3 elements | 1,283.0 | 194.0 | 6.61× faster |
| ptp | 3 elements | 2,568.0 | 387.5 | 6.63× faster |
| split | 3 elements | 9,404.6 | 1,417.0 | 6.64× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,935.1 | 290.0 | 6.67× faster |
| Arguments: interp period | 8 elements | 10,690.1 | 1,600.1 | 6.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.5 | 400.0 | 6.75× faster |
| Output reuse: amin | 512 × 3, float64 | 18,600.3 | 2,730.1 | 6.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,800.0 | 700.0 | 6.86× faster |
| 3D vector squared length | pre-existing rows | 717.5 | 104.6 | 6.86× faster |
| linspace: dtype=float64 | 512 samples | 6,655.1 | 970.0 | 6.86× faster |
| 2D vector squared length | pre-existing rows | 719.4 | 104.6 | 6.88× faster |
| Output reuse: prod | 512 × 3, float64 | 8,810.2 | 1,280.0 | 6.88× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,100.1 | 740.0 | 6.89× faster |
| Array method: mean | 3 elements | 2,717.0 | 393.0 | 6.91× faster |
| around | 3 elements | 1,549.0 | 224.0 | 6.92× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,135.1 | 1,030.0 | 6.93× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,285.1 | 760.1 | 6.95× faster |
| argsort | 3 elements, non-monotonic | 1,754.5 | 252.0 | 6.96× faster |
| hstack | 3 elements | 1,690.4 | 239.4 | 7.06× faster |
| isneginf | 3 elements | 1,514.5 | 214.0 | 7.08× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,865.2 | 2,805.0 | 7.08× faster |
| meshgrid | two 3-element vectors | 18,482.2 | 2,589.5 | 7.14× faster |
| ones | 3 elements | 1,087.4 | 152.2 | 7.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,450.0 | 340.0 | 7.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,700.0 | 1,900.0 | 7.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,920.0 | 400.0 | 7.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 450.0 | 7.33× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,980.0 | 270.0 | 7.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,765.4 | 3,750.0 | 7.40× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,360.1 | 1,525.1 | 7.45× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,325.3 | 2,690.0 | 7.56× faster |
| searchsorted | 3 elements | 1,423.5 | 187.5 | 7.59× faster |
| zeros like | 3 elements | 1,206.6 | 156.8 | 7.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,850.5 | 500.0 | 7.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,650.0 | 600.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| zeros like | 1,024 elements | 1,590.8 | 205.2 | 7.75× faster |
| inner | 3 elements | 1,472.0 | 188.5 | 7.81× faster |
| linspace: endpoint=False | 512 samples | 5,475.0 | 700.0 | 7.82× faster |
| Array protocol: repr | 1,024 int64 elements | 44,980.1 | 5,727.5 | 7.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.5 | 400.0 | 7.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,400.0 | 1,950.0 | 7.90× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 4,750.0 | 600.0 | 7.92× faster |
| Output reuse: prod | 8 × 3, float64 | 2,415.0 | 305.0 | 7.92× faster |
| round | 3 elements | 1,370.3 | 171.7 | 7.98× faster |
| Output reuse: amax | 512 × 3, float64 | 19,025.2 | 2,380.0 | 7.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: sum | 8 × 3, float64 | 2,570.1 | 320.0 | 8.03× faster |
| prod | 3 elements | 1,699.0 | 211.5 | 8.03× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,860.0 | 230.0 | 8.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,400.5 | 1,900.0 | 8.11× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,355.0 | 660.0 | 8.11× faster |
| linspace | 1,024 elements | 6,351.5 | 780.1 | 8.14× faster |
| Output reuse: amax | 8 × 3, float64 | 2,690.0 | 330.0 | 8.15× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,320.1 | 1,140.0 | 8.18× faster |
| interp.periodic | 3 elements | 12,915.7 | 1,577.5 | 8.19× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,770.0 | 460.0 | 8.20× faster |
| diagflat | 32 elements | 5,070.6 | 616.0 | 8.23× faster |
| linspace: dtype=int64 | 8 samples | 6,835.1 | 830.0 | 8.24× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,582.3 | 2,742.0 | 8.24× faster |
| linspace: retstep=True | 512 samples | 6,260.0 | 760.1 | 8.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,870.1 | 710.0 | 8.27× faster |
| Output reuse: amin | 8 × 3, float64 | 2,750.1 | 330.0 | 8.33× faster |
| Output reuse: all | 8 × 3, float64 | 2,540.0 | 300.0 | 8.47× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,030.1 | 710.0 | 8.49× faster |
| indices | 2 × 2 | 2,718.0 | 316.0 | 8.60× faster |
| diagflat | 3 elements | 4,589.1 | 528.0 | 8.69× faster |
| isposinf | 3 elements | 1,875.5 | 214.5 | 8.74× faster |
| isclose | 1,024 elements | 22,972.8 | 2,617.0 | 8.78× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,045.0 | 230.0 | 8.89× faster |
| Arguments: unique options | 512 elements | 34,880.4 | 3,910.1 | 8.92× faster |
| Output reuse: any | 8 × 3, float64 | 2,590.0 | 290.0 | 8.93× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,980.0 | 215.0 | 9.21× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,395.0 | 260.0 | 9.21× faster |
| cumsum | 3 elements | 2,190.5 | 237.0 | 9.24× faster |
| unique: return index | 8 elements | 5,790.0 | 620.0 | 9.34× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,100.0 | 2,900.0 | 9.34× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,870.5 | 3,690.0 | 9.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,200.0 | 1,500.0 | 9.47× faster |
| clip | 3 elements | 2,451.1 | 257.8 | 9.51× faster |
| mean | 1,024 elements | 3,846.6 | 403.5 | 9.53× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,940.0 | 620.0 | 9.58× faster |
| tile | 1,024 elements | 4,646.6 | 483.5 | 9.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,700.0 | 1,400.0 | 9.79× faster |
| linspace: dtype=bool | 8 samples | 6,300.1 | 640.0 | 9.84× faster |
| squared distance | 3 elements | 1,149.1 | 115.7 | 9.93× faster |
| any | 1,024 elements | 2,764.0 | 277.0 | 9.98× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,520.0 | 250.0 | 10.08× faster |
| std | 1,024 elements | 16,513.7 | 1,632.5 | 10.12× faster |
| amin | 3 elements | 1,712.9 | 168.0 | 10.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,050.8 | 5,780.1 | 10.22× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,040.1 | 590.0 | 10.24× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,175.0 | 310.0 | 10.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,751.0 | 2,800.0 | 10.27× faster |
| Output reuse: all | 512 × 3, float64 | 8,530.1 | 830.0 | 10.28× faster |
| amax | 3 elements | 1,707.6 | 166.0 | 10.29× faster |
| 2D vector squared distance | pre-existing rows | 1,153.3 | 112.1 | 10.29× faster |
| 3D vector squared distance | pre-existing rows | 1,194.2 | 114.6 | 10.42× faster |
| cumprod | 3 elements | 1,929.1 | 184.5 | 10.46× faster |
| determinant | 3 × 3 | 3,201.8 | 303.9 | 10.54× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 59,495.8 | 5,645.1 | 10.54× faster |
| linspace: dtype=float64 | 8 samples | 6,115.1 | 580.0 | 10.54× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,640.0 | 250.0 | 10.56× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 66,505.9 | 6,270.0 | 10.61× faster |
| linspace: endpoint=False | 8 samples | 4,900.1 | 460.0 | 10.65× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,001.0 | 1,500.0 | 10.67× faster |
| sum | 3 elements | 1,797.7 | 166.9 | 10.77× faster |
| linalg.det | 3 × 3 | 3,268.3 | 303.4 | 10.77× faster |
| unravel index | 1,024 elements | 17,693.7 | 1,635.5 | 10.82× faster |
| linspace: retstep=True | 8 samples | 5,365.1 | 495.1 | 10.84× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,820.1 | 260.0 | 10.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,285.8 | 5,900.1 | 10.90× faster |
| any | 3 elements | 3,189.0 | 292.0 | 10.92× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,555.8 | 5,810.1 | 10.94× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,500.9 | 5,785.1 | 10.98× faster |
| Output reuse: any | 512 × 3, float64 | 8,415.1 | 760.0 | 11.07× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,760.8 | 5,840.1 | 11.09× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,765.8 | 5,820.1 | 11.13× faster |
| nansum | 1,024 elements, finite/NaN | 9,632.1 | 863.5 | 11.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 25,660.4 | 2,300.0 | 11.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 25,825.4 | 2,290.1 | 11.28× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,890.0 | 340.0 | 11.44× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,865.1 | 335.0 | 11.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,850.0 | 1,200.0 | 11.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,001.0 | 1,200.0 | 11.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,001.0 | 1,200.0 | 11.67× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 26,895.4 | 2,270.0 | 11.85× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,780.1 | 400.0 | 11.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,400.5 | 1,200.0 | 12.00× faster |
| 2D vector distance | pre-existing rows | 2,061.6 | 168.7 | 12.22× faster |
| allclose | 1,024 elements | 28,090.4 | 2,292.0 | 12.26× faster |
| 3D vector distance | pre-existing rows | 2,086.7 | 169.5 | 12.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,901.0 | 1,200.0 | 12.42× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,870.1 | 390.0 | 12.49× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,100.5 | 1,200.0 | 12.58× faster |
| 3D vector length (norm) | pre-existing rows | 1,524.6 | 120.9 | 12.61× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,101.0 | 2,300.0 | 12.65× faster |
| distance | 3 elements | 2,279.6 | 179.8 | 12.68× faster |
| 2D vector length (norm) | pre-existing rows | 1,521.5 | 119.9 | 12.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,350.5 | 1,200.0 | 12.79× faster |
| mean | 3 elements | 3,407.0 | 264.5 | 12.88× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,910.0 | 295.0 | 13.25× faster |
| linalg.norm | 3 elements | 1,603.1 | 119.4 | 13.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 1,100.0 | 13.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,450.5 | 2,000.0 | 13.73× faster |
| all | 3 elements | 2,370.2 | 170.8 | 13.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 500.0 | 14.20× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,280.0 | 230.0 | 14.26× faster |
| nansum | 3 elements, finite/NaN | 5,455.1 | 370.5 | 14.72× faster |
| normalize | 3 elements | 2,383.3 | 160.1 | 14.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,880.3 | 1,440.0 | 15.19× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,885.1 | 245.0 | 15.86× faster |
| argwhere | 3 elements | 2,974.6 | 187.1 | 15.90× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 346,869.6 | 21,685.3 | 16.00× faster |
| 2D vector normalization | pre-existing rows | 2,472.2 | 152.2 | 16.24× faster |
| 3D vector normalization | pre-existing rows | 2,501.9 | 153.7 | 16.28× faster |
| tile | 3 elements | 3,847.1 | 235.0 | 16.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 800.0 | 16.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,401.0 | 800.0 | 16.75× faster |
| Output reuse: mean | 8 × 3, float64 | 5,545.0 | 330.0 | 16.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,500.0 | 800.0 | 16.88× faster |
| nanmin | 3 elements, finite/NaN | 3,165.5 | 186.5 | 16.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,700.5 | 800.0 | 17.13× faster |
| roll | 1,024 elements | 11,300.7 | 655.0 | 17.25× faster |
| nanmax | 3 elements, finite/NaN | 3,293.0 | 185.0 | 17.80× faster |
| linspace | 3 elements | 5,738.4 | 316.5 | 18.13× faster |
| Array protocol: contains | 3 int64 elements | 1,894.4 | 103.8 | 18.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.5 | 800.0 | 18.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.5 | 800.0 | 18.50× faster |
| Output reuse: var | 8 × 3, float64 | 12,305.1 | 660.0 | 18.64× faster |
| Output reuse: std | 8 × 3, float64 | 12,695.2 | 680.0 | 18.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 800.0 | 18.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,300.0 | 750.0 | 19.07× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,400.2 | 580.0 | 19.66× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,545.1 | 330.0 | 19.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,200.0 | 600.0 | 20.33× faster |
| roll | 3 elements | 10,033.1 | 490.5 | 20.45× faster |
| unique: axis=0, return counts | 512 × 2 | 239,653.2 | 11,665.1 | 20.54× faster |
| Arguments: var correction | 8 × 3, float64 | 11,440.2 | 540.0 | 21.19× faster |
| unique: axis=0, return index | 512 × 2 | 252,243.4 | 11,825.1 | 21.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,800.5 | 600.0 | 21.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 600.0 | 21.50× faster |
| random.randint | 3 elements | 6,969.1 | 323.5 | 21.54× faster |
| Arguments: unique equal nan | 8 elements | 11,210.2 | 520.0 | 21.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,200.0 | 600.0 | 22.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,630.3 | 880.0 | 22.31× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,955.8 | 2,770.0 | 22.37× faster |
| unique: return counts | 8 elements | 11,590.2 | 510.0 | 22.73× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,355.2 | 540.0 | 22.88× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 276,908.7 | 12,025.2 | 23.03× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,290.9 | 2,680.1 | 23.24× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,980.9 | 2,700.0 | 23.33× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,115.8 | 2,660.1 | 23.35× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,840.2 | 505.0 | 23.45× faster |
| Arguments: std correction | 8 × 3, float64 | 11,745.2 | 500.0 | 23.49× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,155.7 | 2,380.0 | 24.02× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,180.1 | 460.0 | 24.30× faster |
| unique | 3 elements | 8,900.0 | 353.0 | 25.21× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,350.5 | 600.0 | 25.58× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,400.5 | 600.0 | 25.67× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,300.5 | 600.0 | 27.17× faster |
| Arguments: unique options | 8 elements | 22,000.3 | 800.0 | 27.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,910.3 | 790.0 | 27.73× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,700.5 | 600.0 | 27.83× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,025.8 | 1,930.1 | 30.06× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,375.8 | 1,910.1 | 30.56× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,755.8 | 1,820.1 | 32.28× faster |
| isclose | 3 elements | 20,883.8 | 563.5 | 37.06× faster |
| std | 3 elements | 14,573.7 | 381.0 | 38.25× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 54,745.7 | 1,000.0 | 54.75× faster |
| allclose | 3 elements | 22,653.8 | 401.0 | 56.49× faster |
| unique: axis=0, return index | 8 × 2 | 44,250.6 | 710.0 | 62.32× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 63,570.8 | 930.0 | 68.36× faster |
| unique: axis=0, return counts | 8 × 2 | 51,465.7 | 750.0 | 68.62× faster |
| 3D vector cross product | pre-existing rows | 21,470.3 | 163.5 | 131.32× faster |
| cross | 3 elements | 22,311.3 | 161.9 | 137.81× faster |
| Array protocol: repr | 3 int64 elements | 32,080.4 | 169.7 | 189.04× faster |
| coplanar | 4 points | 28,474.9 | 73.5 | 387.41× faster |
| coplanar | 1,024 points | 1,352,370.4 | 1,510.0 | 895.61× faster |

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

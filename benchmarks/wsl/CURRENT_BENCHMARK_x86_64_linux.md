# nvarray full benchmark (x86_64, linux)

**2026-12-15 20:34 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1951/1997**
Median nvarray vs NumPy: **2.65× faster** · Average nvarray vs NumPy: **4.93× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,470.1 | 2,820.0 | 1.92× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,325.4 | 19,970.7 | 1.62× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,140.4 | 17,370.6 | 1.56× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,620.5 | 19,370.7 | 1.42× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 744.5 | 950.5 | 1.28× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,150.0 | 2,700.0 | 1.26× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 714.7 | 879.1 | 1.23× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 727.5 | 885.5 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 26,301.0 | 31,901.0 | 1.21× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 739.0 | 883.6 | 1.20× slower |
| right shift **NumPy wins** | 1,024 elements | 852.5 | 1,015.7 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,700.0 | 19,850.5 | 1.19× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 766.0 | 909.6 | 1.19× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,000.5 | 17,800.0 | 1.19× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,000.0 | 17,601.0 | 1.17× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 778.4 | 893.3 | 1.15× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 859.4 | 981.5 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,300.0 | 19,700.0 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,301.0 | 17,400.0 | 1.14× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 777.8 | 883.2 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,401.0 | 17,401.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,201.0 | 28,401.0 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,500.0 | 19,701.0 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,501.0 | 19,701.0 | 1.13× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 789.3 | 880.6 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,700.0 | 17,401.0 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,701.0 | 25,000.5 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,100.5 | 17,600.0 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,700.5 | 17,050.5 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,000.0 | 17,201.0 | 1.08× slower |
| vecdot **NumPy wins** | 1,024 elements | 837.0 | 896.0 | 1.07× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 740.1 | 780.0 | 1.05× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 2,000.0 | 1.05× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 21,645.8 | 22,770.8 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 117.5 | 122.0 | 1.04× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,350.1 | 2,440.1 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 117.5 | 121.5 | 1.03× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,960.7 | 19,555.7 | 1.03× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,725.7 | 7,961.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 118.0 | 121.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 119.0 | 122.0 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 27,201.0 | 27,301.0 | 1.00× slower |
| random.uniform **NumPy wins** | 1,024 elements | 8,327.7 | 8,358.2 | 1.00× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 20,880.7 | 20,950.7 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 190.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 190.0 | same speed |
| Array method: tobytes | 3 elements | 159.8 | 159.7 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 81.4 | 81.3 | 1.00× faster |
| Array method: transpose | 3 elements | 309.0 | 306.5 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 82.0 | 81.2 | 1.01× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,200.5 | 24,850.5 | 1.01× faster |
| isfinite | 1,024 elements | 674.0 | 659.0 | 1.02× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,470.0 | 1,430.1 | 1.03× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,170.2 | 6,000.2 | 1.03× faster |
| integer equal | 1,024 elements, int64 | 669.2 | 648.2 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 142,123.9 | 135,485.2 | 1.05× faster |
| Array method: tolist | 1,024 elements | 26,094.9 | 24,809.9 | 1.05× faster |
| left shift | 1,024 elements | 802.0 | 761.2 | 1.05× faster |
| Output reuse: less | 512 × 3, float64 | 880.0 | 830.0 | 1.06× faster |
| Output reuse: less equal | 512 × 3, float64 | 880.1 | 830.0 | 1.06× faster |
| integer not equal | 1,024 elements, int64 | 699.2 | 658.6 | 1.06× faster |
| Array method: tolist | 3 elements | 207.5 | 195.2 | 1.06× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,720.1 | 4,425.1 | 1.07× faster |
| Output reuse: not equal | 512 × 3, float64 | 890.0 | 830.0 | 1.07× faster |
| power | 1,024 elements | 14,541.1 | 13,554.6 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 120,474.6 | 112,283.8 | 1.07× faster |
| pow | 1,024 elements | 14,646.6 | 13,642.6 | 1.07× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,440.1 | 1,340.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 215.0 | 200.0 | 1.07× faster |
| fmin.different | 1,024 elements | 739.0 | 686.5 | 1.08× faster |
| Output reuse: greater | 512 × 3, float64 | 900.0 | 830.0 | 1.08× faster |
| integer operator.equal | 1,024 elements, int64 | 723.1 | 663.8 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 280.9 | 257.4 | 1.09× faster |
| Output reuse: isnan | 512 × 3, float64 | 710.0 | 650.0 | 1.09× faster |
| Output reuse: arcsin | 8 × 3, float64 | 690.0 | 630.0 | 1.10× faster |
| integer operator.not equal | 1,024 elements, int64 | 764.1 | 695.5 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 220.0 | 200.0 | 1.10× faster |
| Output reuse: square | 512 × 3, float64 | 860.0 | 780.0 | 1.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.5 | 2,900.0 | 1.10× faster |
| fmin | 1,024 elements | 856.5 | 773.5 | 1.11× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 830.0 | 1.11× faster |
| Output reuse: log | 8 × 3, float64 | 610.0 | 550.0 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 320.0 | 288.5 | 1.11× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| operator.left shift | 1,024 elements | 845.9 | 757.1 | 1.12× faster |
| bincount | 1,024 elements | 1,445.1 | 1,290.5 | 1.12× faster |
| logical not | 1,024 elements | 1,139.4 | 1,017.2 | 1.12× faster |
| Output reuse: equal | 512 × 3, float64 | 920.0 | 820.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 93,135.9 | 83,004.8 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 455.9 | 402.1 | 1.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,900.0 | 1.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,501.0 | 14,500.5 | 1.14× faster |
| fmax | 1,024 elements | 875.0 | 765.5 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 116,046.2 | 101,464.2 | 1.14× faster |
| Arguments: bincount weights | 512 elements | 1,110.0 | 970.0 | 1.14× faster |
| Output reuse: expm1 | 8 × 3, float64 | 630.0 | 550.0 | 1.15× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,510.0 | 1,305.0 | 1.16× faster |
| interp | 1,024 elements | 6,924.7 | 5,953.7 | 1.16× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 180.1 | 1.17× faster |
| divmod | 1,024 elements | 9,913.2 | 8,476.4 | 1.17× faster |
| power | 3 elements | 455.1 | 386.5 | 1.18× faster |
| Output reuse: log1p | 8 × 3, float64 | 660.0 | 560.0 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 590.0 | 500.0 | 1.18× faster |
| mod | 1,024 elements | 7,629.3 | 6,459.2 | 1.18× faster |
| pow | 3 elements | 461.1 | 389.7 | 1.18× faster |
| square | 3 elements | 399.5 | 336.5 | 1.19× faster |
| Output reuse: trunc | 512 × 3, float64 | 880.0 | 740.1 | 1.19× faster |
| take | 1,024 elements | 2,776.6 | 2,333.6 | 1.19× faster |
| remainder | 1,024 elements | 7,668.9 | 6,441.1 | 1.19× faster |
| Output reuse: arctan | 8 × 3, float64 | 640.0 | 535.0 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 17,401.0 | 14,501.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 240.0 | 200.0 | 1.20× faster |
| Output reuse: signbit | 512 × 3, float64 | 685.1 | 570.0 | 1.20× faster |
| Output reuse: log2 | 8 × 3, float64 | 650.0 | 540.0 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 1,620.1 | 1,345.1 | 1.20× faster |
| Array method: transpose | 1,024 elements | 329.0 | 271.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 243.5 | 199.0 | 1.22× faster |
| Output reuse: exp | 8 × 3, float64 | 650.0 | 530.1 | 1.23× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 3,000.0 | 1.23× faster |
| floor divide | 1,024 elements | 8,663.7 | 7,013.8 | 1.24× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,350.1 | 1,090.1 | 1.24× faster |
| trunc | 1,024 elements | 721.5 | 582.5 | 1.24× faster |
| Array method: reshape | 1,024 elements | 259.7 | 208.0 | 1.25× faster |
| isinf | 1,024 elements | 652.5 | 522.5 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| remainder | 3 elements | 435.1 | 347.9 | 1.25× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,060.0 | 840.0 | 1.26× faster |
| mod | 3 elements | 436.1 | 344.5 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 10,510.3 | 8,280.3 | 1.27× faster |
| unique | 1,024 elements | 12,068.4 | 9,451.3 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 900.0 | 1.28× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,090.0 | 850.0 | 1.28× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,405.1 | 3,410.1 | 1.29× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,850.0 | 1.30× faster |
| Output reuse: degrees | 8 × 3, float64 | 520.0 | 400.0 | 1.30× faster |
| Output reuse: divide | 512 × 3, float64 | 1,510.0 | 1,160.1 | 1.30× faster |
| Output reuse: log10 | 8 × 3, float64 | 730.0 | 560.0 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,846.0 | 2,177.6 | 1.31× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,881.6 | 2,186.1 | 1.32× faster |
| less | 1,024 elements | 620.2 | 469.8 | 1.32× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| logical and | 1,024 elements | 1,651.5 | 1,235.0 | 1.34× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,700.1 | 1,270.0 | 1.34× faster |
| multiply | 1,024 elements | 701.5 | 524.0 | 1.34× faster |
| Array method: ravel | 3 elements | 192.2 | 143.5 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,240.4 | 9,130.3 | 1.34× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,730.1 | 2,035.1 | 1.34× faster |
| Array method: ravel | 1,024 elements | 192.1 | 143.1 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,720.1 | 1,280.1 | 1.34× faster |
| subtract | 1,024 elements | 718.8 | 532.3 | 1.35× faster |
| less equal | 1,024 elements | 622.2 | 459.2 | 1.35× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,370.0 | 1,010.0 | 1.36× faster |
| Output reuse: hypot | 512 × 3, float64 | 11,665.4 | 8,540.2 | 1.37× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 300.0 | 1.37× faster |
| integer minimum | 1,024 elements, int64 | 772.2 | 562.4 | 1.37× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,650.0 | 1,200.0 | 1.38× faster |
| equal | 1,024 elements | 636.0 | 461.7 | 1.38× faster |
| nvarray | 1,024 elements | 341.5 | 247.9 | 1.38× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 450.0 | 1.38× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,310.0 | 950.1 | 1.38× faster |
| Output reuse: floor | 512 × 3, float64 | 870.1 | 630.0 | 1.38× faster |
| isnan | 1,024 elements | 591.5 | 428.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,300.0 | 1.38× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,595.4 | 9,090.3 | 1.39× faster |
| not equal | 1,024 elements | 640.4 | 462.1 | 1.39× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,470.0 | 1,060.1 | 1.39× faster |
| Output reuse: square | 8 × 3, float64 | 500.0 | 360.0 | 1.39× faster |
| nvarray | 3 elements | 220.2 | 158.5 | 1.39× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,640.1 | 2,610.1 | 1.39× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,550.2 | 3,260.1 | 1.40× faster |
| greater | 1,024 elements | 641.1 | 459.0 | 1.40× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,160.1 | 830.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 1,000.0 | 1.40× faster |
| floor divide | 3 elements | 444.2 | 315.9 | 1.41× faster |
| trunc | 3 elements | 523.0 | 371.5 | 1.41× faster |
| Output reuse: rint | 512 × 3, float64 | 860.1 | 610.0 | 1.41× faster |
| Arguments: take clip | 512 × 3, float64 | 2,910.1 | 2,060.1 | 1.41× faster |
| Array method: reshape | 3 elements | 261.9 | 185.3 | 1.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,200.0 | 1.42× faster |
| logical xor | 1,024 elements | 1,649.4 | 1,162.2 | 1.42× faster |
| empty | 1,024 elements | 227.9 | 160.5 | 1.42× faster |
| divide | 1,024 elements | 964.2 | 677.4 | 1.42× faster |
| true divide | 1,024 elements | 962.9 | 676.3 | 1.42× faster |
| greater equal | 1,024 elements | 655.0 | 458.6 | 1.43× faster |
| Arguments: interp period | 512 elements | 17,630.7 | 12,325.4 | 1.43× faster |
| integer multiply | 1,024 elements, int64 | 809.0 | 565.5 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 789.1 | 550.1 | 1.43× faster |
| Output reuse: ceil | 512 × 3, float64 | 890.0 | 620.0 | 1.44× faster |
| sqrt | 1,024 elements | 1,120.7 | 779.0 | 1.44× faster |
| integer absolute | 1,024 elements, int64 | 674.7 | 468.6 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,250.0 | 1.44× faster |
| Arguments: empty like shape | 8 × 3, float64 | 490.0 | 340.0 | 1.44× faster |
| integer abs | 1,024 elements, int64 | 679.5 | 471.0 | 1.44× faster |
| Output reuse: sinh | 8 × 3, float64 | 780.0 | 540.0 | 1.44× faster |
| flip | 3 elements | 550.5 | 380.5 | 1.45× faster |
| Output reuse: isfinite | 512 × 3, float64 | 770.0 | 530.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.5 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| zeros | 3 elements | 203.5 | 138.7 | 1.47× faster |
| float64 | scalar 3 | 197.0 | 134.0 | 1.47× faster |
| rint | 1,024 elements | 923.0 | 624.5 | 1.48× faster |
| empty | 3 elements | 220.1 | 148.9 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,500.0 | 1.48× faster |
| flip | 1,024 elements | 566.5 | 382.5 | 1.48× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 905.0 | 610.0 | 1.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,900.0 | 4,650.5 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,900.0 | 3,300.0 | 1.48× faster |
| random.seed | seed value | 1,648.4 | 1,107.0 | 1.49× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.5 | 1,100.0 | 1.50× faster |
| zeros | 1,024 elements | 330.2 | 220.0 | 1.50× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,725.1 | 1,810.1 | 1.51× faster |
| fromiter | 1,024 elements | 22,786.3 | 15,130.5 | 1.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 704.9 | 467.4 | 1.51× faster |
| Output reuse: cos | 8 × 3, float64 | 620.1 | 410.0 | 1.51× faster |
| squeeze | 1 × 3 | 376.0 | 248.5 | 1.51× faster |
| square | 1,024 elements | 729.5 | 481.5 | 1.52× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 970.1 | 640.0 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 670.0 | 440.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 3,150.5 | 1.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,050.0 | 1.52× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 580.0 | 380.0 | 1.53× faster |
| integer negative | 1,024 elements, int64 | 623.1 | 408.2 | 1.53× faster |
| Output reuse: trunc | 8 × 3, float64 | 520.0 | 340.0 | 1.53× faster |
| sign | 1,024 elements | 1,227.3 | 802.4 | 1.53× faster |
| Arguments: fromiter count | 8 Python integers | 920.0 | 600.0 | 1.53× faster |
| Arguments: bincount weights | 8 elements | 600.0 | 390.0 | 1.54× faster |
| signbit | 1,024 elements | 590.0 | 383.0 | 1.54× faster |
| concatenate | 3 elements | 641.0 | 415.0 | 1.54× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| Array method: astype | 1,024 elements | 865.1 | 558.9 | 1.55× faster |
| integer operator.negative | 1,024 elements, int64 | 631.0 | 406.5 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| add | 1,024 elements | 847.1 | 544.5 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,090.0 | 700.0 | 1.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,700.0 | 4,300.0 | 1.56× faster |
| rad2deg | 3 elements | 406.1 | 260.6 | 1.56× faster |
| Output reuse: negative | 512 × 3, float64 | 780.1 | 500.0 | 1.56× faster |
| Array method: prod | 1,024 elements | 1,957.6 | 1,253.0 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,700.5 | 3,000.0 | 1.57× faster |
| hypot | 1,024 elements | 9,697.2 | 6,176.4 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 660.0 | 420.0 | 1.57× faster |
| atleast 1d | 3 elements | 332.0 | 211.0 | 1.57× faster |
| atleast 1d | 1,024 elements | 331.5 | 210.5 | 1.57× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,100.0 | 2,600.0 | 1.58× faster |
| Output reuse: sin | 8 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,110.1 | 700.0 | 1.59× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,000.0 | 630.1 | 1.59× faster |
| iterable | 1,024 elements | 180.5 | 113.5 | 1.59× faster |
| iterable | 3 elements | 181.5 | 113.5 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.5 | 1,000.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.5 | 1,000.0 | 1.60× faster |
| sqrt out | 512 elements | 865.1 | 540.0 | 1.60× faster |
| Output reuse: arccos | 8 × 3, float64 | 690.1 | 430.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| Array method: flatten | 3 elements | 292.6 | 181.8 | 1.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 900.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 1,800.0 | 1.61× faster |
| float64 | scalar 1,024 | 210.5 | 130.5 | 1.61× faster |
| concatenate | 1,024 elements | 1,089.5 | 675.0 | 1.61× faster |
| abs | 1,024 elements | 663.5 | 410.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| maximum | 1,024 elements | 771.5 | 474.2 | 1.63× faster |
| where(condition): 1d | 8 elements | 440.0 | 270.0 | 1.63× faster |
| fabs | 3 elements | 425.0 | 260.5 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,200.5 | 6,250.5 | 1.63× faster |
| Arguments: empty like shape | 512 × 3, float64 | 555.0 | 340.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| floor | 1,024 elements | 647.5 | 396.4 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,300.5 | 6,300.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| absolute | 1,024 elements | 675.5 | 412.6 | 1.64× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 66,682.2 | 40,676.3 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 5,250.5 | 3,200.0 | 1.64× faster |
| Output reuse: tan | 8 × 3, float64 | 690.0 | 420.1 | 1.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 850.0 | 1.65× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 850.0 | 1.65× faster |
| ceil | 1,024 elements | 686.1 | 416.1 | 1.65× faster |
| Array method: copy | 3 elements | 282.5 | 170.9 | 1.65× faster |
| minimum | 1,024 elements | 777.2 | 469.8 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,900.0 | 1.66× faster |
| degrees | 3 elements | 372.6 | 225.0 | 1.66× faster |
| Output reuse: add | 512 × 3, float64 | 1,160.1 | 700.0 | 1.66× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 580.1 | 350.0 | 1.66× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,360.0 | 3,230.3 | 1.66× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,180.0 | 710.0 | 1.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 65,367.2 | 39,001.3 | 1.68× faster |
| deg2rad | 3 elements | 369.6 | 220.4 | 1.68× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,110.0 | 660.1 | 1.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,100.1 | 2,435.1 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,550.5 | 2,700.0 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.5 | 800.0 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.5 | 800.0 | 1.69× faster |
| matmul | 1,024 elements | 992.1 | 586.3 | 1.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,600.0 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 877.8 | 518.2 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,900.0 | 2,300.5 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,300.0 | 1.70× faster |
| frombuffer.writable | 1,024 elements | 308.5 | 181.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.5 | 6,000.5 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,912.3 | 41,121.4 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,701.0 | 1,000.0 | 1.70× faster |
| Output reuse: remainder | 8 × 3, float64 | 970.0 | 570.0 | 1.70× faster |
| array | 3 elements | 415.8 | 243.9 | 1.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,400.0 | 1.71× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 2,400.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,390.1 | 810.1 | 1.72× faster |
| integer add | 1,024 elements, int64 | 719.4 | 419.2 | 1.72× faster |
| Array method: max | 1,024 elements | 866.0 | 504.5 | 1.72× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 408.7 | 237.8 | 1.72× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 900.0 | 1.72× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,080.1 | 1,785.1 | 1.73× faster |
| integer subtract | 1,024 elements, int64 | 762.2 | 441.4 | 1.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,340.0 | 775.1 | 1.73× faster |
| Output reuse: logical not | 8 × 3, float64 | 545.0 | 315.0 | 1.73× faster |
| Output reuse: power | 8 × 3, float64 | 1,160.0 | 670.0 | 1.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,450.1 | 1,410.1 | 1.74× faster |
| fmin | 3 elements | 448.5 | 257.5 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,185.1 | 680.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,201.0 | 13,300.0 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| subtract | 3 elements | 415.2 | 237.2 | 1.75× faster |
| round.decimals | 1,024 elements | 4,869.2 | 2,767.1 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,400.5 | 2,500.0 | 1.76× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,340.1 | 760.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,700.0 | 1.76× faster |
| multiply | 3 elements | 414.9 | 234.7 | 1.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 16,801.0 | 9,500.0 | 1.77× faster |
| add | 3 elements | 420.1 | 236.8 | 1.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.5 | 900.5 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,001.0 | 12,900.5 | 1.78× faster |
| copysign | 3 elements | 452.0 | 253.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,700.0 | 6,000.0 | 1.78× faster |
| log2 | 1,024 elements | 5,558.2 | 3,115.1 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,800.0 | 1.79× faster |
| frombuffer.writable | 3 elements | 325.0 | 182.0 | 1.79× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,447.3 | 38,871.3 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,300.0 | 2,400.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,401.0 | 13,050.5 | 1.79× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,220.0 | 680.0 | 1.79× faster |
| Arguments: take clip | 8 × 3, float64 | 1,400.1 | 780.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,800.5 | 12,701.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 880.0 | 490.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,500.5 | 2,500.0 | 1.80× faster |
| 3D vector addition | pre-existing rows | 425.2 | 236.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,801.0 | 12,650.5 | 1.80× faster |
| sin out | 8 elements | 470.0 | 260.0 | 1.81× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,050.0 | 1.81× faster |
| empty like | 3 elements | 366.0 | 202.0 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| fmax | 3 elements | 461.5 | 254.0 | 1.82× faster |
| bincount | 3 elements | 472.0 | 259.5 | 1.82× faster |
| 3D vector component-wise multiplication | pre-existing rows | 430.7 | 235.8 | 1.83× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,225.1 | 670.0 | 1.83× faster |
| bitwise xor | 1,024 elements | 722.9 | 395.2 | 1.83× faster |
| 2D vector component-wise multiplication | pre-existing rows | 426.1 | 232.7 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,900.0 | 12,501.0 | 1.83× faster |
| Output reuse: round | 512 × 3, float64 | 1,870.1 | 1,020.1 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 300.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,401.0 | 2,400.0 | 1.83× faster |
| isscalar | 1,024 elements | 818.0 | 446.0 | 1.83× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,530.5 | 7,370.3 | 1.84× faster |
| Array protocol: unpickle | 3 int64 elements | 4,942.6 | 2,690.7 | 1.84× faster |
| 2D vector subtraction | pre-existing rows | 430.4 | 234.3 | 1.84× faster |
| atleast 2d | 1,024 elements | 576.5 | 313.0 | 1.84× faster |
| 2D vector addition | pre-existing rows | 428.2 | 232.4 | 1.84× faster |
| Output reuse: invert | 512 × 3, int64 | 850.0 | 460.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,501.0 | 13,201.0 | 1.86× faster |
| integer power | 1,024 elements, int64 | 2,027.8 | 1,092.1 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: radians | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.5 | 700.0 | 1.86× faster |
| var | 1,024 elements | 16,533.6 | 8,893.8 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,899.5 | 4,248.1 | 1.86× faster |
| around.decimals | 1,024 elements | 4,996.7 | 2,685.6 | 1.86× faster |
| expm1 | 1,024 elements | 5,388.7 | 2,893.6 | 1.86× faster |
| true divide | 3 elements | 403.6 | 216.7 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 750.0 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,400.0 | 1.88× faster |
| log | 1,024 elements | 5,230.2 | 2,785.6 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 2,034.2 | 1,082.2 | 1.88× faster |
| logical xor | 3 elements | 416.9 | 221.5 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,501.0 | 13,000.0 | 1.88× faster |
| divide | 3 elements | 408.6 | 216.6 | 1.89× faster |
| arctan | 3 elements | 374.5 | 198.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| fromiter | 3 elements | 834.5 | 441.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 950.5 | 1.89× faster |
| integer operator.power | 1,024 elements, int64 | 2,053.1 | 1,082.8 | 1.90× faster |
| normalize | 1,024 elements | 3,723.4 | 1,953.0 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,300.0 | 3,300.0 | 1.91× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 803.1 | 420.5 | 1.91× faster |
| bitwise and | 1,024 elements | 748.3 | 391.7 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,401.0 | 11,200.5 | 1.91× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,300.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,550.5 | 2,900.0 | 1.91× faster |
| log1p | 1,024 elements | 6,724.2 | 3,511.1 | 1.92× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,400.5 | 1.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 2,400.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,600.0 | 2,400.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,051.0 | 11,500.0 | 1.92× faster |
| var | 3 elements | 15,363.0 | 8,011.8 | 1.92× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,820.1 | 1,470.0 | 1.92× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 812.9 | 423.5 | 1.92× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.0 | 390.0 | 1.92× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 750.1 | 390.0 | 1.92× faster |
| Array method: min | 1,024 elements | 1,000.3 | 518.5 | 1.93× faster |
| 3D vector subtraction | pre-existing rows | 458.8 | 237.8 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,251.0 | 11,000.0 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 850.1 | 440.0 | 1.93× faster |
| Output reuse: log | 512 × 3, float64 | 7,190.3 | 3,720.1 | 1.93× faster |
| log10 | 3 elements | 423.0 | 218.5 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,327.3 | 685.4 | 1.94× faster |
| linalg.norm | 1,024 elements | 1,880.6 | 971.0 | 1.94× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,550.1 | 800.1 | 1.94× faster |
| where(condition): 2d | 512 × 2 | 5,220.2 | 2,690.1 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,530.2 | 2,330.1 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| nonzero | 3 elements | 946.0 | 486.5 | 1.94× faster |
| bitwise or | 1,024 elements | 727.2 | 373.9 | 1.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.5 | 900.0 | 1.95× faster |
| frombuffer | 3 elements | 350.5 | 180.0 | 1.95× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 750.0 | 385.0 | 1.95× faster |
| operator.xor | 1,024 elements | 778.6 | 398.9 | 1.95× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 210.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,200.0 | 1.95× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 900.0 | 460.0 | 1.96× faster |
| radians | 3 elements | 471.7 | 241.0 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,701.0 | 2,400.0 | 1.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 31,441.0 | 16,050.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 5,000.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 2,500.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 5,100.0 | 1.96× faster |
| frombuffer | 1,024 elements | 353.0 | 180.0 | 1.96× faster |
| arcsinh | 3 elements | 458.0 | 233.5 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,600.0 | 1.96× faster |
| arctan2 | 3 elements | 450.2 | 229.5 | 1.96× faster |
| sinh | 3 elements | 440.5 | 224.5 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.5 | 2,900.0 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,650.5 | 11,000.0 | 1.97× faster |
| Output reuse: take | 8 × 3, float64 | 1,900.1 | 960.0 | 1.98× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.5 | 2,400.0 | 1.98× faster |
| Array method: astype | 3 elements | 378.5 | 191.1 | 1.98× faster |
| diagonal | 32 × 32 | 894.5 | 451.5 | 1.98× faster |
| integer true divide | 1,024 elements, int64 | 3,145.3 | 1,586.0 | 1.98× faster |
| logical or | 3 elements | 434.2 | 218.8 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,251.0 | 10,200.0 | 1.99× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 32,521.1 | 16,370.6 | 1.99× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 31,876.1 | 16,040.6 | 1.99× faster |
| bitwise invert | 1,024 elements | 601.9 | 302.6 | 1.99× faster |
| atleast 2d | 3 elements | 613.0 | 308.0 | 1.99× faster |
| isfinite | 3 elements | 405.5 | 203.5 | 1.99× faster |
| invert | 1,024 elements | 597.6 | 299.8 | 1.99× faster |
| ndim | 3 elements | 277.5 | 139.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.5 | 2.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 40,781.4 | 20,410.7 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 600.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,801.0 | 9,900.5 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| sqrt out | 8 elements | 440.0 | 220.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 800.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: tobytes order | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,001.0 | 8,000.0 | 2.00× faster |
| fmin.different | 3 elements | 395.5 | 197.5 | 2.00× faster |
| bitwise not | 1,024 elements | 611.7 | 304.3 | 2.01× faster |
| integer operator.add | 1,024 elements, int64 | 771.2 | 382.8 | 2.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,350.5 | 8,600.0 | 2.02× faster |
| log1p | 3 elements | 435.0 | 215.5 | 2.02× faster |
| isnan | 3 elements | 379.5 | 188.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,500.0 | 5,200.0 | 2.02× faster |
| diagonal | 1 × 3 | 889.5 | 440.0 | 2.02× faster |
| integer subtract | 3 elements, int64 | 413.7 | 204.6 | 2.02× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,580.0 | 780.0 | 2.03× faster |
| expm1 | 3 elements | 451.5 | 222.5 | 2.03× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,500.2 | 2,710.1 | 2.03× faster |
| integer divide | 1,024 elements, int64 | 2,690.3 | 1,325.3 | 2.03× faster |
| isinf | 3 elements | 404.0 | 199.0 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,300.0 | 3,100.0 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,300.0 | 3,100.0 | 2.03× faster |
| integer floor divide | 3 elements, int64 | 491.1 | 241.6 | 2.03× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,556.6 | 1,257.7 | 2.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,801.0 | 11,201.0 | 2.04× faster |
| log2 | 3 elements | 424.5 | 208.5 | 2.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,470.3 | 4,160.2 | 2.04× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,320.4 | 6,540.2 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 2,400.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 2,400.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,101.0 | 9,801.0 | 2.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 22,200.5 | 10,801.0 | 2.06× faster |
| sin | 3 elements | 373.9 | 181.8 | 2.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,500.0 | 5,100.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 8,300.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,700.0 | 3,250.5 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 3,200.0 | 2.06× faster |
| logical or | 1,024 elements | 1,639.9 | 794.4 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.5 | 1,550.0 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,550.5 | 2,200.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,100.5 | 10,200.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,900.0 | 2.07× faster |
| operator.divmod | 3 elements | 987.0 | 476.7 | 2.07× faster |
| floor | 3 elements | 380.3 | 183.3 | 2.07× faster |
| arange | 3 elements | 482.5 | 232.5 | 2.08× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,000.3 | 4,815.2 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,500.0 | 2.08× faster |
| where(condition): 2d | 8 × 2 | 770.0 | 370.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 4,975.1 | 2,390.1 | 2.08× faster |
| cos | 3 elements | 382.0 | 183.4 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 2,400.0 | 2.08× faster |
| Output reuse: stack | 512 × 3, float64 | 7,970.3 | 3,825.2 | 2.08× faster |
| arccos | 3 elements | 373.5 | 179.2 | 2.08× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 614.5 | 294.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| Array method: flatten | 1,024 elements | 526.2 | 251.1 | 2.10× faster |
| integer power | 3 elements, int64 | 408.6 | 194.9 | 2.10× faster |
| ndim | 1,024 elements | 291.5 | 139.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| tan | 3 elements | 380.1 | 181.0 | 2.10× faster |
| dot | 1,024 elements | 821.0 | 390.7 | 2.10× faster |
| Array method: copy | 1,024 elements | 502.0 | 238.1 | 2.11× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,080.1 | 1,460.1 | 2.11× faster |
| integer pow | 3 elements, int64 | 411.0 | 194.8 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,900.5 | 9,901.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,700.0 | 2,700.0 | 2.11× faster |
| repeat | 1,024 elements | 2,796.1 | 1,322.1 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| negative | 1,024 elements | 697.5 | 329.6 | 2.12× faster |
| Output reuse: log2 | 512 × 3, float64 | 8,640.4 | 4,080.2 | 2.12× faster |
| Array protocol: pickle | 3 int64 elements | 7,239.7 | 3,418.6 | 2.12× faster |
| Output reuse: arcsin | 512 × 3, float64 | 8,920.3 | 4,210.2 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 2,100.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,201.0 | 10,000.0 | 2.12× faster |
| arcsin | 3 elements | 440.5 | 207.5 | 2.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.5 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| sign | 3 elements | 373.4 | 175.6 | 2.13× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,600.0 | 9,200.0 | 2.13× faster |
| arcsin | 1,024 elements | 6,542.7 | 3,067.1 | 2.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 750.0 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,601.0 | 12,000.0 | 2.13× faster |
| exp | 3 elements | 444.5 | 208.0 | 2.14× faster |
| log | 3 elements | 467.0 | 218.5 | 2.14× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,610.1 | 1,220.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: right shift | 8 × 3, int64 | 750.0 | 350.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,700.0 | 2.15× faster |
| signbit | 3 elements | 417.5 | 194.0 | 2.15× faster |
| arctan | 1,024 elements | 6,578.2 | 3,052.6 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,701.0 | 9,601.0 | 2.16× faster |
| ceil | 3 elements | 412.0 | 191.0 | 2.16× faster |
| integer equal | 3 elements, int64 | 414.6 | 191.9 | 2.16× faster |
| 3D vector component-wise division | pre-existing rows | 448.4 | 207.5 | 2.16× faster |
| hypot | 3 elements | 425.2 | 196.7 | 2.16× faster |
| integer divmod | 3 elements, int64 | 977.8 | 451.9 | 2.16× faster |
| positive | 3 elements | 393.1 | 181.6 | 2.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,750.5 | 2.17× faster |
| right shift | 3 elements | 417.0 | 192.1 | 2.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.1 | 350.0 | 2.17× faster |
| maximum | 3 elements | 427.8 | 196.9 | 2.17× faster |
| left shift | 3 elements | 422.4 | 194.4 | 2.17× faster |
| bitwise and | 3 elements | 420.3 | 193.0 | 2.18× faster |
| integer greater equal | 3 elements, int64 | 415.5 | 190.7 | 2.18× faster |
| bitwise not | 3 elements | 366.1 | 168.0 | 2.18× faster |
| integer positive | 3 elements, int64 | 363.3 | 166.6 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,951.0 | 9,601.0 | 2.18× faster |
| bitwise invert | 3 elements | 365.2 | 167.2 | 2.18× faster |
| invert | 3 elements | 357.3 | 163.5 | 2.19× faster |
| isscalar | 3 elements | 872.0 | 399.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,801.0 | 11,800.0 | 2.19× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,170.1 | 535.0 | 2.19× faster |
| integer negative | 3 elements, int64 | 367.1 | 167.8 | 2.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,402.0 | 25,301.0 | 2.19× faster |
| empty like | 1,024 elements | 420.5 | 192.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,600.0 | 2.19× faster |
| integer less | 3 elements, int64 | 414.8 | 189.2 | 2.19× faster |
| bitwise or | 3 elements | 415.5 | 189.5 | 2.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,701.0 | 2,600.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 2,550.0 | 2.20× faster |
| Output reuse: divide | 8 × 3, float64 | 780.0 | 355.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,000.0 | 5,000.0 | 2.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,301.0 | 1,500.0 | 2.20× faster |
| interp.periodic | 1,024 elements | 38,873.3 | 17,650.6 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,601.0 | 11,601.0 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,300.2 | 2,400.1 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,301.0 | 2,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,301.0 | 2,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,301.0 | 2,400.0 | 2.21× faster |
| Array method: all | 1,024 elements | 1,707.1 | 772.7 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,050.5 | 5,000.5 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,750.0 | 2,600.0 | 2.21× faster |
| logical and | 3 elements | 425.3 | 192.3 | 2.21× faster |
| arange | 1,024 elements | 758.0 | 342.6 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 56,002.0 | 25,300.5 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 454.5 | 205.3 | 2.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,305.2 | 3,750.2 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| copy | 3 elements | 533.5 | 240.5 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 389.5 | 175.5 | 2.22× faster |
| integer remainder | 3 elements, int64 | 443.9 | 200.0 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,200.5 | 10,450.5 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| integer operator.subtract | 1,024 elements, int64 | 840.5 | 378.0 | 2.22× faster |
| operator.matmul | 1,024 elements | 853.5 | 383.5 | 2.23× faster |
| integer absolute | 3 elements, int64 | 365.0 | 164.0 | 2.23× faster |
| Output reuse: rint | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,470.1 | 660.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,800.0 | 2,600.0 | 2.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,451.0 | 11,401.0 | 2.23× faster |
| squared distance | 1,024 elements | 1,959.1 | 877.1 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 850.0 | 2.24× faster |
| integer add | 3 elements, int64 | 412.0 | 184.3 | 2.24× faster |
| squared length | 1,024 elements | 770.4 | 344.3 | 2.24× faster |
| minimum | 3 elements | 442.5 | 197.3 | 2.24× faster |
| logical not | 3 elements | 368.2 | 164.1 | 2.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,301.0 | 8,600.0 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.0 | 1,800.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: add | 8 × 3, float64 | 810.0 | 360.0 | 2.25× faster |
| integer abs | 3 elements, int64 | 369.3 | 164.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,201.0 | 10,300.0 | 2.25× faster |
| random.randint | 1,024 elements | 14,212.0 | 6,305.3 | 2.25× faster |
| not equal | 3 elements | 429.4 | 190.5 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,151.0 | 10,700.0 | 2.26× faster |
| integer greater | 3 elements, int64 | 422.8 | 187.3 | 2.26× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,040.0 | 460.1 | 2.26× faster |
| greater | 3 elements | 429.7 | 190.1 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,200.0 | 2,300.0 | 2.26× faster |
| integer mod | 3 elements, int64 | 476.2 | 210.6 | 2.26× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,201.0 | 2,300.0 | 2.26× faster |
| integer multiply | 3 elements, int64 | 425.1 | 187.7 | 2.26× faster |
| Output reuse: abs | 8 × 3, float64 | 510.0 | 225.0 | 2.27× faster |
| Output reuse: clip | 512 × 3, float64 | 3,265.1 | 1,440.1 | 2.27× faster |
| integer operator.invert | 1,024 elements, int64 | 662.3 | 292.0 | 2.27× faster |
| Output reuse: positive | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| bitwise xor | 3 elements | 431.7 | 189.7 | 2.28× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: sqrt | 8 × 3, float64 | 490.1 | 215.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,701.0 | 2,500.0 | 2.28× faster |
| 2D vector absolute value | pre-existing rows | 370.0 | 162.2 | 2.28× faster |
| integer operator.absolute | 3 elements, int64 | 417.4 | 182.9 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,650.5 | 10,800.0 | 2.28× faster |
| integer not equal | 3 elements, int64 | 435.8 | 190.9 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.5 | 700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,801.0 | 10,400.0 | 2.29× faster |
| 3D vector absolute value | pre-existing rows | 369.3 | 161.3 | 2.29× faster |
| column stack | 1,024 elements | 3,038.6 | 1,326.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,500.0 | 2,400.0 | 2.29× faster |
| less | 3 elements | 437.1 | 190.7 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,501.0 | 2,400.0 | 2.29× faster |
| Output reuse: floor | 8 × 3, float64 | 530.0 | 230.0 | 2.30× faster |
| Output reuse: sign | 8 × 3, float64 | 530.0 | 230.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,551.0 | 11,950.5 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,001.0 | 1,300.0 | 2.31× faster |
| equal | 3 elements | 438.5 | 189.9 | 2.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,550.0 | 2,400.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| sqrt | 3 elements | 361.5 | 156.2 | 2.31× faster |
| integer maximum | 3 elements, int64 | 419.2 | 180.9 | 2.32× faster |
| Output reuse: isnan | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| Output reuse: isinf | 8 × 3, float64 | 510.1 | 220.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,150.5 | 11,700.0 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,600.0 | 10,600.0 | 2.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 310.0 | 2.32× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,880.1 | 1,240.0 | 2.32× faster |
| Output reuse: subtract | 8 × 3, float64 | 790.0 | 340.0 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 790.0 | 340.0 | 2.32× faster |
| diag | 32 elements | 1,680.6 | 720.5 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 600.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,100.0 | 900.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.5 | 2,400.0 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.5 | 600.0 | 2.33× faster |
| integer operator.power | 3 elements, int64 | 446.2 | 190.5 | 2.34× faster |
| integer minimum | 3 elements, int64 | 416.9 | 177.4 | 2.35× faster |
| size | 1,024 elements | 351.5 | 149.5 | 2.35× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.5 | 1,700.0 | 2.35× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,521.0 | 12,115.4 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,601.0 | 8,750.5 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,301.0 | 12,001.0 | 2.36× faster |
| size | 3 elements | 360.0 | 152.5 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,100.5 | 10,200.0 | 2.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 520.0 | 220.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,600.0 | 3,200.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| divmod | 3 elements | 985.6 | 413.9 | 2.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 20,501.0 | 8,600.0 | 2.38× faster |
| absolute | 3 elements | 378.7 | 158.8 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,050.5 | 10,501.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,400.0 | 3,100.0 | 2.39× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 310.0 | 2.39× faster |
| less equal | 3 elements | 453.0 | 189.2 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,300.1 | 960.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,750.5 | 2,400.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,400.5 | 3,500.0 | 2.40× faster |
| exp | 1,024 elements | 5,462.2 | 2,273.1 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,700.5 | 3,200.0 | 2.41× faster |
| greater equal | 3 elements | 457.8 | 190.1 | 2.41× faster |
| Output reuse: negative | 8 × 3, float64 | 530.0 | 220.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,951.0 | 11,601.0 | 2.41× faster |
| arcsinh | 1,024 elements | 17,928.1 | 7,433.8 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| operator.right shift | 3 elements | 438.2 | 181.6 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,450.0 | 600.0 | 2.42× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 21,100.5 | 8,700.0 | 2.43× faster |
| integer true divide | 3 elements, int64 | 977.5 | 402.7 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| abs | 3 elements | 383.5 | 157.9 | 2.43× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,290.1 | 530.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,050.5 | 3,300.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| in-place mod | 3 elements | 1,100.0 | 450.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,650.0 | 1,900.0 | 2.45× faster |
| integer less equal | 3 elements, int64 | 479.6 | 195.6 | 2.45× faster |
| cumprod | 1,024 elements | 5,429.2 | 2,210.8 | 2.46× faster |
| integer operator.not equal | 3 elements, int64 | 459.8 | 187.2 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,650.0 | 2,300.0 | 2.46× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,600.1 | 650.1 | 2.46× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,290.0 | 930.0 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.bitwise and | 3 elements, int64 | 458.6 | 185.9 | 2.47× faster |
| result type | 3 elements | 300.5 | 121.8 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| in-place mod | 1,024 elements | 8,400.0 | 3,400.0 | 2.47× faster |
| integer operator.bitwise or | 3 elements, int64 | 457.3 | 184.8 | 2.47× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,455.4 | 3,815.2 | 2.48× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,650.5 | 2.48× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 19,400.5 | 7,800.0 | 2.49× faster |
| integer operator.remainder | 3 elements, int64 | 466.3 | 187.2 | 2.49× faster |
| operator.left shift | 3 elements | 472.7 | 189.5 | 2.49× faster |
| result type | 1,024 elements | 290.7 | 116.5 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 2,800.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 800.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.5 | 2,800.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,001.0 | 4,000.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.5 | 600.0 | 2.50× faster |
| integer operator.equal | 3 elements, int64 | 470.2 | 188.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,501.0 | 600.0 | 2.50× faster |
| Output reuse: take | 512 × 3, float64 | 3,980.1 | 1,590.1 | 2.50× faster |
| operator.xor | 3 elements | 463.1 | 184.3 | 2.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,815.1 | 1,120.1 | 2.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.5 | 2,600.5 | 2.52× faster |
| Output reuse: cos | 512 × 3, float64 | 8,390.3 | 3,330.2 | 2.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 21,300.0 | 8,450.5 | 2.52× faster |
| operator.floordiv | 3 elements | 466.3 | 184.9 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,801.0 | 2,300.0 | 2.52× faster |
| Output reuse: ceil | 8 × 3, float64 | 580.1 | 230.0 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,300.5 | 1,700.0 | 2.53× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 19,801.0 | 7,800.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,100.5 | 2,400.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,350.0 | 2,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.5 | 2,100.0 | 2.55× faster |
| integer operator.less | 3 elements, int64 | 475.7 | 186.7 | 2.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,950.5 | 3,900.0 | 2.55× faster |
| arccos | 1,024 elements | 6,845.9 | 2,681.2 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,150.5 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,150.0 | 2.56× faster |
| integer operator.greater equal | 3 elements, int64 | 477.5 | 186.5 | 2.56× faster |
| integer operator.add | 3 elements, int64 | 453.8 | 177.2 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 2,050.5 | 800.0 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,101.0 | 1,600.0 | 2.56× faster |
| integer divmod | 1,024 elements, int64 | 9,503.3 | 3,700.2 | 2.57× faster |
| Array method: min | 3 elements | 650.7 | 253.2 | 2.57× faster |
| integer operator.negative | 3 elements, int64 | 418.1 | 162.6 | 2.57× faster |
| integer operator.multiply | 3 elements, int64 | 455.7 | 176.9 | 2.58× faster |
| operator.divmod | 1,024 elements | 9,323.9 | 3,619.2 | 2.58× faster |
| where | 1,024 elements | 1,803.7 | 699.4 | 2.58× faster |
| copy | 1,024 elements | 820.5 | 318.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,200.0 | 2,400.0 | 2.58× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,395.6 | 6,725.2 | 2.59× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,300.5 | 6,300.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.5 | 1,700.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,300.0 | 3,200.0 | 2.59× faster |
| Output reuse: exp | 512 × 3, float64 | 7,200.2 | 2,770.1 | 2.60× faster |
| integer operator.invert | 3 elements, int64 | 421.9 | 162.3 | 2.60× faster |
| rad2deg | 1,024 elements | 2,037.7 | 783.4 | 2.60× faster |
| integer remainder | 1,024 elements, int64 | 7,822.2 | 3,002.4 | 2.61× faster |
| integer operator.subtract | 3 elements, int64 | 459.7 | 176.4 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,650.0 | 2.61× faster |
| sin out | 512 elements | 3,390.1 | 1,300.1 | 2.61× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,205.0 | 460.1 | 2.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| integer operator.less equal | 3 elements, int64 | 490.2 | 186.9 | 2.62× faster |
| integer operator.greater | 3 elements, int64 | 504.5 | 192.2 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,400.0 | 3,200.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,800.0 | 6,400.0 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,600.0 | 2.62× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 800.0 | 2.62× faster |
| column stack | 3 elements | 1,864.1 | 709.0 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,850.0 | 700.0 | 2.64× faster |
| integer operator.positive | 3 elements, int64 | 429.0 | 162.3 | 2.64× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,810.2 | 1,440.1 | 2.65× faster |
| integer mod | 1,024 elements, int64 | 8,525.2 | 3,221.5 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,992.6 | 3,003.1 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,101.0 | 9,800.0 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.5 | 2.66× faster |
| negative | 3 elements | 459.2 | 172.3 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 3D vector negation | pre-existing rows | 422.6 | 158.1 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,401.0 | 9,500.0 | 2.67× faster |
| prod | 1,024 elements | 2,822.6 | 1,055.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,801.0 | 7,400.0 | 2.68× faster |
| bool | scalar 3 | 310.0 | 115.5 | 2.68× faster |
| log10 | 1,024 elements | 8,530.3 | 3,178.1 | 2.68× faster |
| 2D vector negation | pre-existing rows | 423.6 | 157.6 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,650.5 | 2,100.0 | 2.69× faster |
| 2D vector unary plus | pre-existing rows | 445.3 | 165.3 | 2.69× faster |
| copysign | 1,024 elements | 1,398.1 | 518.5 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,701.0 | 2.70× faster |
| unravel index | 3 elements | 1,014.0 | 374.5 | 2.71× faster |
| 3D vector unary plus | pre-existing rows | 451.1 | 166.2 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.5 | 1,400.0 | 2.71× faster |
| integer divide | 3 elements, int64 | 972.4 | 357.9 | 2.72× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,401.0 | 7,500.0 | 2.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,550.5 | 1,300.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,950.5 | 7,300.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,300.0 | 3,401.0 | 2.73× faster |
| Array method: prod | 3 elements | 796.5 | 291.0 | 2.74× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 20,000.5 | 7,301.0 | 2.74× faster |
| cos | 1,024 elements | 6,791.7 | 2,470.0 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,451.0 | 7,800.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,050.5 | 2,200.0 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,201.0 | 7,700.5 | 2.75× faster |
| Output reuse: sin | 512 × 3, float64 | 8,840.3 | 3,210.1 | 2.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,370.1 | 860.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,100.5 | 3,300.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 5,250.0 | 1,900.0 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.5 | 2,200.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.5 | 1,600.0 | 2.78× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,785.1 | 1,000.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,850.5 | 2,100.0 | 2.79× faster |
| integer positive | 1,024 elements, int64 | 658.0 | 236.1 | 2.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,905.1 | 1,400.1 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| argmax | 1,024 elements | 1,824.6 | 653.5 | 2.79× faster |
| Output reuse: hypot | 8 × 3, float64 | 980.0 | 350.0 | 2.80× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,240.1 | 800.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,100.0 | 9,301.0 | 2.81× faster |
| reshape | 1,024 elements | 890.0 | 317.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,701.0 | 9,150.5 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| count nonzero | 3 elements | 412.5 | 146.5 | 2.82× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,115.0 | 750.0 | 2.82× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,920.1 | 1,035.1 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,051.0 | 3,900.0 | 2.83× faster |
| round.decimals | 3 elements | 3,271.1 | 1,153.0 | 2.84× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,101.0 | 2,500.0 | 2.84× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| trace | 32 × 32 | 1,437.6 | 504.0 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 700.0 | 245.0 | 2.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,001.0 | 4,550.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.5 | 2,100.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,900.5 | 3,800.0 | 2.87× faster |
| diag | 3 elements | 1,266.5 | 441.0 | 2.87× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,300.0 | 800.5 | 2.87× faster |
| nanmin | 1,024 elements, finite/NaN | 4,383.7 | 1,523.6 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| shape | 1,024 elements | 333.0 | 115.5 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.5 | 1,300.0 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,385.0 | 480.0 | 2.89× faster |
| Array method: max | 3 elements | 644.9 | 223.5 | 2.89× faster |
| transpose | 16 × 64 | 521.0 | 180.5 | 2.89× faster |
| Arguments: index range | 512 × 3, float64 | 30,116.0 | 10,425.4 | 2.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,801.0 | 2,700.0 | 2.89× faster |
| sin | 1,024 elements | 6,616.3 | 2,288.8 | 2.89× faster |
| shape | 3 elements | 335.5 | 116.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.5 | 2,100.5 | 2.90× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,830.4 | 4,070.2 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,951.0 | 9,601.0 | 2.91× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 484.0 | 166.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,001.0 | 2,400.0 | 2.92× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,020.1 | 690.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.5 | 1,500.0 | 2.93× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,970.1 | 670.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| Array method: sum | 1,024 elements | 939.3 | 319.3 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| Output reuse: maximum | 8 × 3, float64 | 795.1 | 270.0 | 2.94× faster |
| transpose | 1 × 3 | 527.5 | 179.0 | 2.95× faster |
| intp | scalar 1,024 | 386.5 | 131.0 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 2,400.0 | 2.96× faster |
| interp.unordered | 3 elements | 1,030.5 | 348.0 | 2.96× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.5 | 1,300.0 | 2.96× faster |
| vstack | 1,024 elements | 3,039.1 | 1,019.0 | 2.98× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 26,751.0 | 8,950.5 | 2.99× faster |
| operator.floordiv | 1,024 elements | 7,806.3 | 2,607.2 | 2.99× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 810.1 | 270.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,201.0 | 1,400.0 | 3.00× faster |
| broadcast arrays | 1,024 elements | 1,530.6 | 508.0 | 3.01× faster |
| interp | 3 elements | 1,019.0 | 337.5 | 3.02× faster |
| vstack | 3 elements | 2,173.6 | 718.5 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,051.0 | 9,600.0 | 3.03× faster |
| Output reuse: positive | 512 × 3, float64 | 1,060.0 | 350.0 | 3.03× faster |
| isneginf | 1,024 elements | 1,983.1 | 653.5 | 3.03× faster |
| diff | 1,024 elements | 3,322.6 | 1,092.0 | 3.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,100.0 | 3.05× faster |
| eye | 2 × 2 | 1,351.1 | 442.5 | 3.05× faster |
| around.decimals | 3 elements | 3,337.1 | 1,087.0 | 3.07× faster |
| Output reuse: fmax | 8 × 3, float64 | 860.0 | 280.0 | 3.07× faster |
| integer floor divide | 1,024 elements, int64 | 9,164.9 | 2,982.4 | 3.07× faster |
| Output reuse: minimum | 8 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| array equiv | 1,024 elements | 2,665.6 | 866.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,451.0 | 9,201.0 | 3.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| integer operator.true divide | 3 elements, int64 | 934.4 | 299.5 | 3.12× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,810.2 | 1,540.1 | 3.12× faster |
| integer operator.positive | 1,024 elements, int64 | 710.0 | 226.8 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,850.1 | 590.0 | 3.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,350.0 | 1,700.0 | 3.15× faster |
| sort | 3 elements, non-monotonic | 1,104.0 | 349.5 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,650.0 | 2,100.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,201.0 | 8,900.5 | 3.17× faster |
| array equal | 1,024 elements | 2,199.6 | 692.5 | 3.18× faster |
| Output reuse: round | 8 × 3, float64 | 1,495.0 | 470.0 | 3.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 716.8 | 224.2 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| bool | scalar 1,024 | 369.5 | 115.0 | 3.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.5 | 1,800.0 | 3.22× faster |
| array equiv | 3 elements | 1,942.6 | 601.0 | 3.23× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 25,001.0 | 7,700.0 | 3.25× faster |
| ptp | 1,024 elements | 2,934.6 | 903.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 24,800.0 | 7,600.0 | 3.26× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,595.1 | 1,100.0 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: copysign | 8 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.5 | 2,000.0 | 3.30× faster |
| Output reuse: stack | 8 × 3, float64 | 2,840.1 | 860.0 | 3.30× faster |
| fliplr | 3 elements | 468.0 | 141.5 | 3.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,600.0 | 3.31× faster |
| reshape | 3 elements | 923.5 | 278.5 | 3.32× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,655.4 | 3,210.1 | 3.32× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,641.2 | 10,727.4 | 3.32× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,330.0 | 400.0 | 3.33× faster |
| int64 | scalar 3 | 373.0 | 112.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,850.5 | 1,150.0 | 3.35× faster |
| Output reuse: tan | 512 × 3, float64 | 11,060.4 | 3,300.1 | 3.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,290.1 | 680.0 | 3.37× faster |
| Output reuse: greater equal | 8 × 3, float64 | 810.1 | 240.0 | 3.38× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,515.1 | 1,040.1 | 3.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,100.0 | 3.38× faster |
| int64 | scalar 1,024 | 381.0 | 112.5 | 3.39× faster |
| Output reuse: not equal | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| Output reuse: less | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| Output reuse: less equal | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| Output reuse: equal | 8 × 3, float64 | 780.1 | 230.0 | 3.39× faster |
| isposinf | 1,024 elements | 2,569.6 | 757.0 | 3.39× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,940.1 | 570.0 | 3.40× faster |
| random.rand | 3 elements | 974.0 | 286.0 | 3.41× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| nanmax | 1,024 elements, finite/NaN | 5,281.7 | 1,544.6 | 3.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,950.1 | 570.0 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.5 | 1,400.0 | 3.43× faster |
| degrees | 1,024 elements | 1,816.7 | 529.1 | 3.43× faster |
| Output reuse: greater | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 1,800.0 | 3.44× faster |
| intp | scalar 3 | 387.5 | 112.5 | 3.44× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,970.0 | 570.0 | 3.46× faster |
| Array protocol: iter | 3 int64 elements | 783.7 | 226.6 | 3.46× faster |
| count nonzero | 1,024 elements | 950.5 | 273.0 | 3.48× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,125.0 | 610.0 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,601.0 | 3,900.0 | 3.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| fliplr | 1,024 elements | 499.0 | 142.5 | 3.50× faster |
| eye | 32 × 32 | 1,634.1 | 464.0 | 3.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,000.5 | 1,700.0 | 3.53× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| distance | 1,024 elements | 3,337.3 | 940.1 | 3.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,235.1 | 1,190.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| tan | 1,024 elements | 8,540.0 | 2,388.4 | 3.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,601.0 | 3,800.0 | 3.58× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,821.1 | 8,605.3 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,351.0 | 4,000.0 | 3.59× faster |
| Array protocol: iter | 1,024 int64 elements | 36,948.2 | 10,298.3 | 3.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,700.0 | 3.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,435.2 | 1,235.1 | 3.59× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,370.0 | 380.0 | 3.61× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,255.2 | 2,010.1 | 3.61× faster |
| searchsorted | 1,024 elements | 13,400.5 | 3,708.6 | 3.61× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,725.1 | 1,030.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,380.1 | 380.0 | 3.63× faster |
| argmin | 1,024 elements | 1,809.6 | 498.0 | 3.63× faster |
| Arguments: searchsorted right | 512 elements | 1,310.1 | 360.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,200.5 | 3,900.0 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,950.5 | 4,100.0 | 3.65× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,480.1 | 680.0 | 3.65× faster |
| Array method: any | 3 elements | 1,496.0 | 410.0 | 3.65× faster |
| stack | 1,024 elements | 3,914.6 | 1,068.2 | 3.66× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 600.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: radians | 512 × 3, float64 | 2,350.1 | 640.1 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,100.5 | 4,100.0 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,800.0 | 1,300.0 | 3.69× faster |
| full | 1,024 elements | 1,183.5 | 320.5 | 3.69× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 995.5 | 269.1 | 3.70× faster |
| matmul | 3 elements | 830.8 | 224.2 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,900.0 | 3,750.5 | 3.71× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,101.0 | 3,800.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,101.0 | 3,800.0 | 3.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,730.1 | 1,005.0 | 3.71× faster |
| positive | 1,024 elements | 892.5 | 240.3 | 3.71× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 350.0 | 3.71× faster |
| frombuffer.offset | 1,024 elements | 693.0 | 186.5 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,200.0 | 2,200.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,100.0 | 4,050.5 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,001.0 | 800.0 | 3.75× faster |
| fabs | 1,024 elements | 1,749.1 | 466.0 | 3.75× faster |
| frombuffer.offset | 3 elements | 697.0 | 185.5 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,650.5 | 3,600.0 | 3.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,500.0 | 1,450.0 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,026.8 | 270.3 | 3.80× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 981.9 | 258.4 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,201.0 | 4,000.0 | 3.80× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 998.3 | 261.5 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,401.0 | 2,200.0 | 3.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,300.5 | 4,000.0 | 3.83× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,105.1 | 550.0 | 3.83× faster |
| trace | 1 × 3 | 1,461.0 | 381.5 | 3.83× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,601.0 | 3,800.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 988.3 | 256.8 | 3.85× faster |
| outer | 1,024 elements | 11,921.4 | 3,097.1 | 3.85× faster |
| broadcast shapes | 3 elements | 1,355.0 | 352.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,500.0 | 3,500.0 | 3.86× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,915.1 | 1,015.0 | 3.86× faster |
| Arguments: index range | 8 × 3, float64 | 3,090.1 | 800.0 | 3.86× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,430.1 | 370.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,009.9 | 260.3 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 986.8 | 253.9 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,150.5 | 4,150.5 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.5 | 3,700.0 | 3.89× faster |
| sinh | 1,024 elements | 11,440.4 | 2,939.1 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,250.5 | 3,400.0 | 3.90× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,950.5 | 500.0 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,450.5 | 3,700.0 | 3.91× faster |
| ravel multi index | 3 elements | 1,194.5 | 305.0 | 3.92× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,350.1 | 1,110.1 | 3.92× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,650.1 | 930.1 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,019.6 | 259.8 | 3.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,750.5 | 700.0 | 3.93× faster |
| broadcast arrays | 3 elements | 1,600.1 | 406.5 | 3.94× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.5 | 800.0 | 3.94× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,150.5 | 800.0 | 3.94× faster |
| broadcast shapes | 1,024 elements | 1,386.5 | 351.5 | 3.94× faster |
| ix  | 3 elements | 3,762.2 | 953.6 | 3.95× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,018.9 | 258.2 | 3.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,850.5 | 3,500.0 | 3.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.0 | 3,600.0 | 3.97× faster |
| Output reuse: clip | 8 × 3, float64 | 3,000.1 | 755.1 | 3.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,016.8 | 255.9 | 3.97× faster |
| Array method: sum | 3 elements | 642.9 | 161.4 | 3.98× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,036.8 | 260.1 | 3.99× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 12,140.4 | 3,040.1 | 3.99× faster |
| rollaxis | 1 × 3 | 833.5 | 208.5 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,200.5 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,400.5 | 4,100.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,201.0 | 3,300.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.5 | 700.0 | 4.00× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,031.0 | 257.4 | 4.01× faster |
| linalg.det | 32 × 32 | 10,449.4 | 2,608.6 | 4.01× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,850.5 | 3,700.0 | 4.01× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,650.5 | 3,400.0 | 4.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,700.0 | 3,400.0 | 4.03× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,049.4 | 260.2 | 4.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 16,985.6 | 4,210.1 | 4.03× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,650.5 | 1,400.0 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,057.8 | 261.4 | 4.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 3,900.0 | 4.05× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 827.7 | 204.2 | 4.05× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 37,501.0 | 9,200.5 | 4.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,100.5 | 3,200.0 | 4.09× faster |
| flatnonzero | 3 elements | 1,551.1 | 378.5 | 4.10× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,050.3 | 255.4 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,501.0 | 4,000.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.5 | 800.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.5 | 800.0 | 4.13× faster |
| full like | 1,024 elements | 1,467.1 | 355.5 | 4.13× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,063.6 | 257.5 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| integer operator.matmul | 3 elements, int64 | 798.1 | 193.0 | 4.14× faster |
| hstack | 1,024 elements | 2,421.6 | 585.5 | 4.14× faster |
| rollaxis | 16 × 64 | 873.0 | 211.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.5 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.5 | 700.0 | 4.14× faster |
| array equal | 3 elements | 1,803.1 | 434.5 | 4.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,300.0 | 4.15× faster |
| determinant | 32 × 32 | 10,534.4 | 2,535.7 | 4.15× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,450.1 | 1,070.0 | 4.16× faster |
| stack | 3 elements | 2,868.4 | 689.5 | 4.16× faster |
| full | 3 elements | 822.0 | 197.5 | 4.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| ix  | 1,024 elements | 3,374.5 | 809.0 | 4.17× faster |
| cumsum | 1,024 elements | 4,445.2 | 1,062.5 | 4.18× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 12,255.4 | 2,925.1 | 4.19× faster |
| diff | 3 elements | 2,566.6 | 610.0 | 4.21× faster |
| inner | 3 elements | 1,322.0 | 314.0 | 4.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.5 | 700.0 | 4.21× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 788.4 | 186.8 | 4.22× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,140.0 | 270.0 | 4.22× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,340.1 | 790.0 | 4.23× faster |
| 2D vector subtraction | existing row, tuple as left operand | 802.3 | 189.5 | 4.23× faster |
| Output reuse: sum | 512 × 3, float64 | 8,680.3 | 2,050.1 | 4.23× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,330.0 | 550.0 | 4.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,700.5 | 3,700.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,401.0 | 800.0 | 4.25× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 37,001.0 | 8,701.0 | 4.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 807.6 | 189.6 | 4.26× faster |
| where | 3 elements | 867.2 | 203.5 | 4.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 8,100.0 | 1,900.0 | 4.26× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,450.1 | 340.0 | 4.26× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,440.1 | 570.0 | 4.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,850.5 | 3,700.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,300.5 | 3,100.0 | 4.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.5 | 1,300.0 | 4.31× faster |
| ones | 3 elements | 1,091.1 | 252.3 | 4.32× faster |
| Array method: any | 1,024 elements | 1,870.1 | 432.0 | 4.33× faster |
| Arguments: prod dtype | 512 × 3, float64 | 10,740.4 | 2,480.1 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,800.0 | 1,800.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,430.0 | 330.0 | 4.33× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,730.1 | 630.0 | 4.33× faster |
| Arguments: searchsorted right | 8 elements | 1,300.1 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.5 | 300.0 | 4.33× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,170.1 | 960.0 | 4.34× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 795.2 | 183.0 | 4.35× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,215.2 | 970.0 | 4.35× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,055.3 | 2,080.0 | 4.35× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 801.5 | 184.1 | 4.35× faster |
| 2D vector addition | existing row, tuple as left operand | 819.1 | 188.1 | 4.35× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,050.5 | 700.0 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,050.5 | 700.0 | 4.36× faster |
| amax | 1,024 elements | 1,947.6 | 446.8 | 4.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,301.0 | 1,900.0 | 4.37× faster |
| moveaxis | 1 × 3 | 3,639.6 | 833.0 | 4.37× faster |
| all | 1,024 elements | 3,024.5 | 691.0 | 4.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,800.0 | 3,600.0 | 4.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,800.5 | 3,600.0 | 4.39× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 750.5 | 4.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 750.5 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,850.5 | 1,100.0 | 4.41× faster |
| amin | 1,024 elements | 2,057.1 | 465.6 | 4.42× faster |
| 3D vector subtraction | existing row, tuple as left operand | 847.4 | 191.7 | 4.42× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 847.4 | 191.7 | 4.42× faster |
| vecdot | 3 elements | 727.5 | 164.5 | 4.42× faster |
| 2D vector subtraction | existing row, tuple as right operand | 820.6 | 185.5 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.5 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.5 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,101.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,101.0 | 700.0 | 4.43× faster |
| identity | 2 × 2 | 1,875.1 | 421.5 | 4.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.5 | 1,100.0 | 4.46× faster |
| 2D vector addition | existing row, tuple as right operand | 821.8 | 183.9 | 4.47× faster |
| arctan2 | 1,024 elements | 15,371.5 | 3,435.5 | 4.47× faster |
| 3D vector addition | existing row, tuple as left operand | 859.1 | 191.5 | 4.49× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 837.6 | 186.5 | 4.49× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,595.1 | 800.1 | 4.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,950.5 | 1,100.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.5 | 700.0 | 4.50× faster |
| moveaxis | 16 × 64 | 3,685.1 | 818.0 | 4.51× faster |
| take | 3 elements | 1,375.6 | 304.0 | 4.52× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 846.3 | 187.0 | 4.53× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.5 | 750.0 | 4.53× faster |
| identity | 32 × 32 | 2,246.6 | 495.5 | 4.53× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,901.0 | 1,300.0 | 4.54× faster |
| rint | 3 elements | 1,113.5 | 245.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.5 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.5 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.5 | 700.5 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,200.5 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,201.0 | 700.0 | 4.57× faster |
| 3D vector subtraction | existing row, tuple as right operand | 860.2 | 187.9 | 4.58× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| unique: return counts | 512 elements | 15,095.5 | 3,290.1 | 4.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,180.2 | 910.0 | 4.59× faster |
| 3D vector addition | existing row, tuple as right operand | 857.8 | 186.5 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| around | 1,024 elements | 1,972.1 | 424.5 | 4.65× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,001.0 | 1,500.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,160.3 | 1,950.0 | 4.70× faster |
| flatnonzero | 1,024 elements | 5,521.7 | 1,172.5 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,301.0 | 700.0 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,301.0 | 700.0 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.5 | 1,500.0 | 4.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,185.2 | 880.0 | 4.76× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,220.1 | 675.0 | 4.77× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,501.0 | 5,550.5 | 4.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,450.5 | 1,350.5 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,350.5 | 700.0 | 4.79× faster |
| ones | 1,024 elements | 1,451.3 | 302.4 | 4.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,250.5 | 1,300.5 | 4.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| zeros like: dtype=bool | 8 elements | 1,260.0 | 260.0 | 4.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,590.1 | 740.1 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.5 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.5 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,401.0 | 700.0 | 4.86× faster |
| interp.unordered | 1,024 elements | 64,391.7 | 13,250.0 | 4.86× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 16,370.5 | 3,365.2 | 4.86× faster |
| radians | 1,024 elements | 1,925.7 | 395.8 | 4.87× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,301.0 | 1,500.0 | 4.87× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,300.3 | 1,700.0 | 4.88× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,295.1 | 470.0 | 4.88× faster |
| Arguments: unique equal nan | 512 elements | 15,540.5 | 3,180.1 | 4.89× faster |
| array | 1,024 elements | 30,528.1 | 6,245.6 | 4.89× faster |
| full like | 3 elements | 1,112.0 | 227.0 | 4.90× faster |
| Output reuse: std | 512 × 3, float64 | 29,541.1 | 6,020.2 | 4.91× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,790.1 | 770.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,745.2 | 1,370.1 | 4.92× faster |
| deg2rad | 1,024 elements | 1,801.3 | 365.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 750.5 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,701.0 | 750.5 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,500.0 | 4.93× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,610.1 | 730.1 | 4.94× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,975.3 | 1,600.1 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.5 | 700.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 1,500.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,901.1 | 5,980.2 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.5 | 700.0 | 5.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,830.2 | 965.1 | 5.00× faster |
| 2D vector cross product | pre-existing rows | 569.4 | 113.6 | 5.01× faster |
| unique: return index | 512 elements | 14,760.5 | 2,940.1 | 5.02× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,101.0 | 1,400.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 1,100.0 | 5.09× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,165.1 | 620.0 | 5.11× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,220.1 | 820.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| nonzero | 1,024 elements | 4,442.7 | 861.0 | 5.16× faster |
| Arguments: std correction | 512 × 3, float64 | 33,446.2 | 6,475.3 | 5.17× faster |
| expand dims | 1,024 elements | 2,150.1 | 415.5 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,250.5 | 1,400.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.5 | 1,400.0 | 5.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 34,766.2 | 6,690.2 | 5.20× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,120.2 | 1,370.0 | 5.20× faster |
| repeat | 3 elements | 1,167.0 | 224.5 | 5.20× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,001.0 | 5,001.0 | 5.20× faster |
| expand dims | 3 elements | 2,169.1 | 416.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,650.5 | 700.0 | 5.21× faster |
| cross | 1,024 × 3 | 36,048.2 | 6,858.6 | 5.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,700.0 | 700.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.5 | 1,400.0 | 5.29× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,915.1 | 740.1 | 5.29× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,370.3 | 1,390.1 | 5.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| Output reuse: prod | 512 × 3, float64 | 8,490.3 | 1,590.1 | 5.34× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,001.0 | 4,300.0 | 5.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.5 | 1,100.0 | 5.36× faster |
| Array method: all | 3 elements | 1,252.4 | 232.8 | 5.38× faster |
| indices | 32 × 32 | 3,877.1 | 720.5 | 5.38× faster |
| zeros like: dtype=float | 8 elements | 1,240.1 | 230.1 | 5.39× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,375.7 | 3,595.1 | 5.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,200.3 | 1,705.1 | 5.40× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,570.1 | 660.0 | 5.41× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| ones like | 1,024 elements | 1,792.6 | 330.0 | 5.43× faster |
| inner | 1,024 elements | 2,409.6 | 443.5 | 5.43× faster |
| broadcast to | 3 elements | 3,015.6 | 555.0 | 5.43× faster |
| meshgrid | two 32-element vectors | 17,385.1 | 3,177.6 | 5.47× faster |
| zeros like: dtype=bool | 512 elements | 1,370.0 | 250.0 | 5.48× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.5 | 1,200.0 | 5.50× faster |
| zeros like: dtype=int | 8 elements | 1,265.1 | 230.0 | 5.50× faster |
| operator.matmul | 3 elements | 767.5 | 139.5 | 5.50× faster |
| zeros like: dtype=float | 512 elements | 1,490.1 | 270.0 | 5.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,300.0 | 5.54× faster |
| round | 1,024 elements | 2,063.0 | 372.4 | 5.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,590.1 | 645.1 | 5.57× faster |
| broadcast to | 1,024 elements | 3,128.1 | 561.5 | 5.57× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,350.1 | 780.0 | 5.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,166.1 | 5,530.2 | 5.64× faster |
| Arguments: var dtype | 512 × 3, float64 | 33,481.2 | 5,910.2 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,801.0 | 1,200.0 | 5.67× faster |
| Arguments: var correction | 512 × 3, float64 | 33,786.2 | 5,940.2 | 5.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| linspace: dtype=int64 | 512 samples | 8,230.3 | 1,430.1 | 5.76× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,752.2 | 11,910.4 | 5.77× faster |
| Array method: mean | 1,024 elements | 3,419.1 | 589.0 | 5.80× faster |
| Output reuse: var | 512 × 3, float64 | 31,296.1 | 5,390.1 | 5.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.5 | 1,100.0 | 5.82× faster |
| zeros like: dtype=int | 512 elements | 1,530.0 | 260.0 | 5.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,000.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| dot | 3 elements | 690.4 | 116.8 | 5.91× faster |
| clip | 1,024 elements | 3,285.9 | 547.4 | 6.00× faster |
| outer | 3 elements | 2,160.6 | 358.0 | 6.04× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,975.1 | 490.1 | 6.07× faster |
| Output reuse: mean | 512 × 3, float64 | 12,605.5 | 2,070.1 | 6.09× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,340.0 | 220.0 | 6.09× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,990.1 | 490.0 | 6.10× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,147.3 | 11,320.4 | 6.11× faster |
| argmin | 3 elements | 1,527.1 | 249.5 | 6.12× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,490.1 | 565.1 | 6.18× faster |
| split | 1,024 elements | 10,107.8 | 1,635.6 | 6.18× faster |
| ravel multi index | 1,024 elements | 5,690.7 | 914.0 | 6.23× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,345.7 | 3,105.1 | 6.23× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,517.1 | 9,865.3 | 6.24× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,500.0 | 3,600.0 | 6.25× faster |
| Arguments: interp period | 8 elements | 11,045.3 | 1,760.1 | 6.28× faster |
| Output reuse: amin | 512 × 3, float64 | 18,265.6 | 2,900.1 | 6.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.5 | 500.0 | 6.30× faster |
| 3D vector squared length | pre-existing rows | 675.2 | 106.8 | 6.32× faster |
| Array protocol: contains | 1,024 int64 elements | 2,291.7 | 361.9 | 6.33× faster |
| array split | 1,024 elements | 9,596.8 | 1,505.6 | 6.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: ptp | 512 × 3, float64 | 34,876.2 | 5,430.2 | 6.42× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,900.1 | 450.0 | 6.44× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,930.2 | 1,075.0 | 6.45× faster |
| ptp | 3 elements | 2,250.1 | 348.5 | 6.46× faster |
| split | 3 elements | 9,169.3 | 1,411.1 | 6.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,250.5 | 500.0 | 6.50× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,740.2 | 1,030.0 | 6.54× faster |
| 2D vector dot product | pre-existing rows | 720.2 | 110.0 | 6.55× faster |
| meshgrid | two 3-element vectors | 18,485.1 | 2,819.6 | 6.56× faster |
| ones like | 3 elements | 1,365.5 | 207.5 | 6.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.5 | 500.0 | 6.60× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,350.5 | 2,160.1 | 6.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,525.0 | 380.0 | 6.64× faster |
| around | 3 elements | 1,436.1 | 216.0 | 6.65× faster |
| array split | 3 elements | 8,399.3 | 1,259.5 | 6.67× faster |
| 3D vector dot product | pre-existing rows | 736.7 | 110.3 | 6.68× faster |
| random.uniform | 3 elements | 2,034.4 | 304.0 | 6.69× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 65,942.2 | 9,800.4 | 6.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 450.0 | 6.78× faster |
| sum | 1,024 elements | 2,126.3 | 313.1 | 6.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,300.2 | 780.0 | 6.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 22,580.8 | 3,311.1 | 6.82× faster |
| linspace: dtype=bool | 512 samples | 7,420.3 | 1,080.1 | 6.87× faster |
| hstack | 3 elements | 1,678.4 | 244.0 | 6.88× faster |
| Array method: mean | 3 elements | 2,987.6 | 432.5 | 6.91× faster |
| searchsorted | 3 elements | 1,348.0 | 195.0 | 6.91× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,443.2 | 3,099.6 | 6.92× faster |
| linspace: dtype=float64 | 512 samples | 6,620.2 | 950.1 | 6.97× faster |
| argwhere | 1,024 elements | 6,845.6 | 980.9 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,900.0 | 700.0 | 7.00× faster |
| 2D vector squared length | pre-existing rows | 747.5 | 106.5 | 7.02× faster |
| argmax | 3 elements | 1,569.6 | 222.5 | 7.05× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,850.0 | 400.0 | 7.12× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,200.4 | 1,570.1 | 7.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,000.0 | 700.0 | 7.14× faster |
| isneginf | 3 elements | 1,416.0 | 197.5 | 7.17× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,090.1 | 290.0 | 7.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,960.0 | 270.0 | 7.26× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,610.1 | 220.0 | 7.32× faster |
| zeros like | 1,024 elements | 1,479.7 | 201.3 | 7.35× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,140.0 | 290.0 | 7.38× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,470.2 | 740.0 | 7.39× faster |
| indices | 2 × 2 | 2,684.6 | 363.0 | 7.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,630.1 | 490.0 | 7.41× faster |
| zeros like | 3 elements | 1,111.6 | 148.6 | 7.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| linspace: endpoint=False | 512 samples | 5,565.1 | 740.0 | 7.52× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,170.1 | 680.1 | 7.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,700.5 | 1,800.0 | 7.61× faster |
| squared length | 3 elements | 757.3 | 99.1 | 7.64× faster |
| argsort | 3 elements, non-monotonic | 1,918.6 | 250.0 | 7.67× faster |
| Output reuse: amax | 512 × 3, float64 | 17,855.6 | 2,320.1 | 7.70× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,820.3 | 1,010.0 | 7.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,401.0 | 1,600.0 | 7.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,650.5 | 600.0 | 7.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 500.5 | 7.79× faster |
| interp.periodic | 3 elements | 11,276.4 | 1,436.6 | 7.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.5 | 400.0 | 7.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,050.1 | 260.0 | 7.88× faster |
| round | 3 elements | 1,450.0 | 183.1 | 7.92× faster |
| linspace: dtype=int64 | 8 samples | 6,835.3 | 860.1 | 7.95× faster |
| Arguments: unique options | 512 elements | 35,126.2 | 4,395.1 | 7.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.5 | 400.0 | 8.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,801.0 | 1,700.0 | 8.12× faster |
| Output reuse: prod | 8 × 3, float64 | 2,520.1 | 310.0 | 8.13× faster |
| Output reuse: any | 8 × 3, float64 | 2,820.1 | 345.0 | 8.17× faster |
| Array protocol: repr | 1,024 int64 elements | 46,768.5 | 5,679.8 | 8.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.5 | 400.0 | 8.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,150.5 | 1,700.0 | 8.32× faster |
| linspace: dtype=float64 | 8 samples | 6,005.2 | 720.0 | 8.34× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,940.1 | 230.0 | 8.44× faster |
| linspace: retstep=True | 512 samples | 6,330.2 | 750.1 | 8.44× faster |
| Output reuse: sum | 8 × 3, float64 | 2,710.1 | 320.0 | 8.47× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,640.9 | 3,380.1 | 8.47× faster |
| prod | 3 elements | 1,700.6 | 199.5 | 8.52× faster |
| linspace | 1,024 elements | 7,258.3 | 842.8 | 8.61× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,415.1 | 280.0 | 8.63× faster |
| any | 3 elements | 2,257.6 | 261.0 | 8.65× faster |
| diagflat | 32 elements | 5,412.7 | 623.0 | 8.69× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,500.2 | 630.0 | 8.73× faster |
| cumsum | 3 elements | 1,914.1 | 217.0 | 8.82× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,290.2 | 710.0 | 8.86× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,960.2 | 670.0 | 8.90× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,100.1 | 235.0 | 8.94× faster |
| Output reuse: amin | 8 × 3, float64 | 2,870.1 | 320.0 | 8.97× faster |
| isposinf | 3 elements | 1,769.6 | 197.0 | 8.98× faster |
| isclose | 1,024 elements | 25,816.4 | 2,853.1 | 9.05× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,601.0 | 3,100.0 | 9.23× faster |
| diagflat | 3 elements | 4,598.2 | 495.5 | 9.28× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,320.1 | 250.0 | 9.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,001.0 | 1,500.0 | 9.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,075.2 | 650.0 | 9.35× faster |
| mean | 1,024 elements | 3,785.6 | 401.5 | 9.43× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,411.1 | 3,750.2 | 9.44× faster |
| Output reuse: amax | 8 × 3, float64 | 2,930.1 | 310.0 | 9.45× faster |
| unique: return index | 8 elements | 6,060.2 | 640.0 | 9.47× faster |
| tile | 1,024 elements | 4,434.7 | 466.0 | 9.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,500.0 | 1,400.0 | 9.64× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,430.1 | 250.0 | 9.72× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,315.4 | 950.1 | 9.80× faster |
| Output reuse: all | 8 × 3, float64 | 2,955.1 | 300.0 | 9.85× faster |
| clip | 3 elements | 2,740.3 | 275.5 | 9.95× faster |
| unique with inverse indices | 512 elements, int64, reversed | 31,051.0 | 3,100.0 | 10.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,201.0 | 1,400.0 | 10.14× faster |
| amax | 3 elements | 1,664.0 | 164.0 | 10.15× faster |
| cumprod | 3 elements | 1,881.4 | 183.5 | 10.25× faster |
| linspace: endpoint=False | 8 samples | 5,130.2 | 500.0 | 10.26× faster |
| linalg.det | 3 × 3 | 3,136.0 | 304.9 | 10.29× faster |
| linspace: dtype=bool | 8 samples | 6,420.3 | 620.0 | 10.36× faster |
| amin | 3 elements | 1,705.4 | 164.0 | 10.40× faster |
| determinant | 3 × 3 | 3,150.1 | 302.7 | 10.41× faster |
| nansum | 1,024 elements, finite/NaN | 8,497.8 | 811.5 | 10.47× faster |
| squared distance | 3 elements | 1,285.2 | 122.7 | 10.47× faster |
| std | 1,024 elements | 22,698.3 | 2,140.1 | 10.61× faster |
| Output reuse: all | 512 × 3, float64 | 8,490.3 | 790.0 | 10.75× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,145.2 | 570.0 | 10.78× faster |
| 3D vector squared distance | pre-existing rows | 1,270.5 | 117.4 | 10.82× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,150.1 | 290.0 | 10.86× faster |
| any | 1,024 elements | 2,882.6 | 263.0 | 10.96× faster |
| 2D vector squared distance | pre-existing rows | 1,266.5 | 115.1 | 11.00× faster |
| linspace: retstep=True | 8 samples | 5,570.2 | 500.1 | 11.14× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,815.1 | 250.0 | 11.26× faster |
| sum | 3 elements | 1,817.5 | 161.3 | 11.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,080.9 | 2,265.0 | 11.51× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,730.2 | 410.0 | 11.54× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,850.1 | 420.0 | 11.55× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,817.0 | 5,160.2 | 11.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 26,450.9 | 2,230.1 | 11.86× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,857.0 | 5,130.2 | 11.86× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,890.1 | 320.0 | 12.16× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 27,415.9 | 2,250.1 | 12.18× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,501.0 | 2,500.0 | 12.20× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 69,167.3 | 5,640.2 | 12.26× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,187.1 | 5,230.2 | 12.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,750.5 | 1,200.0 | 12.29× faster |
| Output reuse: nanmin | 8 × 3, float64 | 4,070.2 | 330.0 | 12.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,952.1 | 5,160.2 | 12.39× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,900.5 | 1,200.0 | 12.42× faster |
| allclose | 1,024 elements | 29,397.5 | 2,362.6 | 12.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,927.2 | 5,200.2 | 12.49× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,001.0 | 1,200.0 | 12.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,001.0 | 1,200.0 | 12.50× faster |
| Output reuse: nanmax | 8 × 3, float64 | 4,140.2 | 330.0 | 12.55× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,800.5 | 2,200.0 | 12.64× faster |
| mean | 3 elements | 3,266.1 | 257.0 | 12.71× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 65,227.1 | 5,130.2 | 12.71× faster |
| distance | 3 elements | 2,584.7 | 203.2 | 12.72× faster |
| Output reuse: any | 512 × 3, float64 | 7,820.2 | 610.0 | 12.82× faster |
| linalg.norm | 3 elements | 1,713.5 | 131.9 | 12.99× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,307.2 | 5,060.2 | 13.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,050.0 | 1,200.0 | 13.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,801.0 | 1,100.0 | 13.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,150.5 | 1,200.0 | 13.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,200.5 | 1,200.0 | 13.50× faster |
| 2D vector distance | pre-existing rows | 2,278.1 | 165.9 | 13.73× faster |
| unravel index | 1,024 elements | 16,938.6 | 1,224.5 | 13.83× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,470.1 | 250.0 | 13.88× faster |
| all | 3 elements | 2,370.5 | 170.5 | 13.90× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,340.7 | 1,530.1 | 13.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 450.0 | 14.00× faster |
| nansum | 3 elements, finite/NaN | 4,860.2 | 345.0 | 14.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.5 | 450.0 | 14.22× faster |
| nanmax | 3 elements, finite/NaN | 4,148.6 | 286.5 | 14.48× faster |
| 3D vector distance | pre-existing rows | 2,545.2 | 172.8 | 14.73× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,870.1 | 260.0 | 14.88× faster |
| argwhere | 3 elements | 3,027.6 | 202.9 | 14.92× faster |
| 2D vector length (norm) | pre-existing rows | 1,938.3 | 125.3 | 15.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,101.0 | 900.0 | 15.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,200.5 | 900.0 | 15.78× faster |
| 3D vector length (norm) | pre-existing rows | 1,986.5 | 125.7 | 15.80× faster |
| normalize | 3 elements | 2,727.7 | 167.3 | 16.30× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 360,732.4 | 22,075.8 | 16.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,700.5 | 900.0 | 17.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,701.0 | 900.0 | 17.45× faster |
| tile | 3 elements | 3,888.1 | 221.5 | 17.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,150.5 | 800.0 | 17.69× faster |
| roll | 1,024 elements | 9,985.8 | 563.5 | 17.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,201.0 | 800.0 | 17.75× faster |
| 3D vector normalization | pre-existing rows | 2,912.6 | 158.8 | 18.34× faster |
| Output reuse: mean | 8 × 3, float64 | 6,150.2 | 330.0 | 18.64× faster |
| Array protocol: contains | 3 int64 elements | 1,913.9 | 102.6 | 18.65× faster |
| nanmin | 3 elements, finite/NaN | 3,792.1 | 203.0 | 18.68× faster |
| 2D vector normalization | pre-existing rows | 2,954.1 | 155.9 | 18.95× faster |
| unique: axis=0, return counts | 512 × 2 | 236,882.8 | 12,365.4 | 19.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,501.0 | 800.0 | 19.38× faster |
| linspace | 3 elements | 6,263.3 | 323.1 | 19.39× faster |
| Arguments: unique equal nan | 8 elements | 11,045.4 | 565.1 | 19.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,700.5 | 700.0 | 19.57× faster |
| Arguments: var correction | 8 × 3, float64 | 11,580.4 | 590.0 | 19.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,800.0 | 800.0 | 19.75× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,855.4 | 590.0 | 20.09× faster |
| unique: axis=0, return index | 512 × 2 | 253,033.3 | 12,395.4 | 20.41× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 273,514.0 | 13,100.4 | 20.88× faster |
| random.randint | 3 elements | 6,829.8 | 326.0 | 20.95× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,200.4 | 580.0 | 21.04× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,475.6 | 920.0 | 21.17× faster |
| Output reuse: var | 8 × 3, float64 | 13,270.5 | 620.1 | 21.40× faster |
| Output reuse: std | 8 × 3, float64 | 13,840.5 | 640.0 | 21.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,000.5 | 600.0 | 21.67× faster |
| Arguments: std correction | 8 × 3, float64 | 12,185.4 | 560.0 | 21.76× faster |
| roll | 3 elements | 9,404.8 | 430.5 | 21.85× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,410.4 | 520.0 | 21.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,200.5 | 600.0 | 22.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 7,130.2 | 320.0 | 22.28× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,930.4 | 530.0 | 22.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,601.0 | 600.0 | 22.67× faster |
| unique: return counts | 8 elements | 11,745.4 | 510.0 | 23.03× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,387.0 | 2,660.1 | 23.08× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,117.0 | 2,640.1 | 23.53× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,182.1 | 2,630.1 | 23.64× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,742.0 | 2,590.1 | 23.84× faster |
| Arguments: unique options | 8 elements | 22,640.7 | 930.0 | 24.34× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,500.0 | 600.0 | 25.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 16,000.5 | 600.0 | 26.67× faster |
| unique with inverse indices | 8 elements, float64, reversed | 17,600.5 | 650.0 | 27.08× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,196.9 | 2,200.0 | 27.36× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,865.8 | 820.1 | 27.88× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,051.0 | 600.0 | 28.42× faster |
| unique | 3 elements | 9,500.0 | 330.1 | 28.78× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,531.9 | 1,940.1 | 29.65× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,571.9 | 1,940.1 | 29.67× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,067.0 | 1,835.1 | 33.28× faster |
| isclose | 3 elements | 21,303.7 | 602.5 | 35.36× faster |
| std | 3 elements | 15,490.5 | 417.0 | 37.15× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 55,506.9 | 1,070.1 | 51.87× faster |
| allclose | 3 elements | 23,541.3 | 404.0 | 58.27× faster |
| unique: axis=0, return index | 8 × 2 | 44,111.4 | 710.0 | 62.13× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 62,912.1 | 920.1 | 68.38× faster |
| unique: axis=0, return counts | 8 × 2 | 51,716.7 | 730.0 | 70.84× faster |
| cross | 3 elements | 25,036.9 | 185.9 | 134.68× faster |
| 3D vector cross product | pre-existing rows | 23,217.8 | 164.8 | 140.88× faster |
| Array protocol: repr | 3 int64 elements | 32,266.1 | 173.0 | 186.51× faster |
| coplanar | 4 points | 35,227.3 | 81.5 | 432.24× faster |
| coplanar | 1,024 points | 1,293,821.9 | 1,520.0 | 851.20× faster |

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

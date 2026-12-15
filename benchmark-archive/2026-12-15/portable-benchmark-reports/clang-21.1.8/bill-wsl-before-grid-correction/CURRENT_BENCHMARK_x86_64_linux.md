# nvarray full benchmark (x86_64, linux)

Measured on `bill-wsl` with Clang 21.1.8 and NumPy 2.5.5 from the `integration/shared-transcendentals` worktree. This run includes the Linux x86-64 binary64 detection fix (source archive SHA-256 prefix `d5e1926f26c3`).

**2026-12-14 20:09 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1914/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.93× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 910.0 | 2,600.0 | 2.86× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 870.0 | 2,430.0 | 2.79× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 870.0 | 2,410.0 | 2.77× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 900.0 | 2,405.0 | 2.67× slower |
| floor **NumPy wins** | 1,024 elements | 689.9 | 1,744.1 | 2.53× slower |
| ceil **NumPy wins** | 1,024 elements | 699.0 | 1,676.9 | 2.40× slower |
| trunc **NumPy wins** | 1,024 elements | 787.5 | 1,778.5 | 2.26× slower |
| rint **NumPy wins** | 1,024 elements | 786.5 | 1,711.0 | 2.18× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 21,570.3 | 40,655.4 | 1.88× slower |
| power **NumPy wins** | 1,024 elements | 14,776.7 | 26,924.3 | 1.82× slower |
| pow **NumPy wins** | 1,024 elements | 14,803.7 | 26,723.8 | 1.81× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,335.1 | 14,640.2 | 1.57× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,550.5 | 27,400.5 | 1.48× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,710.1 | 12,860.2 | 1.48× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,646.1 | 9,808.6 | 1.48× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,860.2 | 20,210.2 | 1.46× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,860.1 | 18,630.2 | 1.45× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,650.2 | 13,720.2 | 1.42× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,410.1 | 16,140.2 | 1.41× slower |
| arctan **NumPy wins** | 1,024 elements | 6,492.1 | 9,085.6 | 1.40× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,901.0 | 23,501.0 | 1.39× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,650.0 | 24,201.0 | 1.37× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 21,370.2 | 29,295.3 | 1.37× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,100.0 | 24,600.5 | 1.36× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,700.0 | 23,600.0 | 1.33× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,550.0 | 26,200.5 | 1.27× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,900.0 | 18,850.5 | 1.27× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 2,155.1 | 2,710.1 | 1.26× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,200.0 | 17,800.0 | 1.25× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,200.0 | 17,800.0 | 1.25× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,800.0 | 18,401.0 | 1.24× slower |
| asarray **NumPy wins** | 3 elements | 121.0 | 149.0 | 1.23× slower |
| asarray **NumPy wins** | 1,024 elements | 121.0 | 149.0 | 1.23× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,300.0 | 18,800.0 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,300.0 | 21,200.0 | 1.23× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 741.7 | 897.2 | 1.21× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,520.1 | 9,070.1 | 1.21× slower |
| log **NumPy wins** | 1,024 elements | 5,328.1 | 6,401.6 | 1.20× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 744.0 | 886.9 | 1.19× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,091.6 | 7,243.6 | 1.19× slower |
| arccos **NumPy wins** | 1,024 elements | 6,918.3 | 8,191.5 | 1.18× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 742.5 | 877.8 | 1.18× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,200.5 | 2,600.0 | 1.18× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 750.4 | 886.2 | 1.18× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 869.5 | 1,024.4 | 1.18× slower |
| right shift **NumPy wins** | 1,024 elements | 887.3 | 1,044.2 | 1.18× slower |
| log1p **NumPy wins** | 1,024 elements | 6,824.1 | 8,008.6 | 1.17× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,900.0 | 18,600.5 | 1.17× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.0 | 23,150.5 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,000.0 | 20,800.5 | 1.16× slower |
| arctan2 **NumPy wins** | 1,024 elements | 15,569.2 | 17,949.2 | 1.15× slower |
| log2 **NumPy wins** | 1,024 elements | 5,564.1 | 6,411.6 | 1.15× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 774.8 | 891.2 | 1.15× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 772.5 | 882.6 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,200.0 | 20,601.0 | 1.13× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,801.0 | 22,400.0 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,000.0 | 18,100.0 | 1.13× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,865.1 | 8,880.1 | 1.13× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 781.2 | 880.7 | 1.13× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 785.9 | 883.5 | 1.12× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,330.2 | 18,155.2 | 1.11× slower |
| vecdot **NumPy wins** | 1,024 elements | 851.0 | 945.0 | 1.11× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,460.1 | 11,530.1 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,500.0 | 20,350.5 | 1.10× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,600.0 | 16,000.0 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,700.0 | 18,250.5 | 1.09× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,100.0 | 1,200.0 | 1.09× slower |
| 2D arccos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,100.0 | 1,200.0 | 1.09× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,100.0 | 1,200.0 | 1.09× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,100.0 | 1,200.0 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,500.0 | 17,750.5 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,000.0 | 18,201.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,400.0 | 18,600.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,900.0 | 17,900.0 | 1.06× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,300.0 | 16,200.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 121.0 | 126.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 121.5 | 125.5 | 1.03× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,550.0 | 1,600.0 | 1.03× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,900.0 | same speed |
| isfinite | 1,024 elements | 684.0 | 681.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 82.1 | 81.7 | 1.00× faster |
| divide | 1,024 elements | 1,134.9 | 1,128.1 | 1.01× faster |
| expm1 | 1,024 elements | 5,550.1 | 5,491.1 | 1.01× faster |
| true divide | 1,024 elements | 987.7 | 976.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 82.5 | 81.3 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 271.2 | 264.2 | 1.03× faster |
| Output reuse: arcsin | 8 × 3, float64 | 565.0 | 550.0 | 1.03× faster |
| integer equal | 1,024 elements, int64 | 681.1 | 662.7 | 1.03× faster |
| random.uniform | 1,024 elements | 8,056.1 | 7,792.6 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 136,179.5 | 131,455.5 | 1.04× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,805.1 | 4,635.0 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,600.0 | 1.04× faster |
| Array method: tolist | 3 elements | 218.2 | 209.2 | 1.04× faster |
| exp | 1,024 elements | 5,513.1 | 5,244.1 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 111,488.2 | 105,707.7 | 1.05× faster |
| integer not equal | 1,024 elements, int64 | 711.3 | 669.5 | 1.06× faster |
| Output reuse: power | 8 × 3, float64 | 1,010.0 | 950.0 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,510.1 | 7,970.1 | 1.07× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 710.0 | 1.07× faster |
| fmin.different | 1,024 elements | 780.5 | 728.5 | 1.07× faster |
| Output reuse: arctan | 8 × 3, float64 | 580.0 | 540.0 | 1.07× faster |
| power | 3 elements | 470.2 | 436.6 | 1.08× faster |
| Array method: tolist | 1,024 elements | 26,308.3 | 24,362.3 | 1.08× faster |
| Output reuse: degrees | 8 × 3, float64 | 470.0 | 435.0 | 1.08× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,940.1 | 5,480.1 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,000.0 | 13,801.0 | 1.09× faster |
| logical not | 1,024 elements | 1,110.4 | 1,021.3 | 1.09× faster |
| Arguments: asarray copy | 8 × 3, float64 | 185.0 | 170.0 | 1.09× faster |
| left shift | 1,024 elements | 805.4 | 738.7 | 1.09× faster |
| Output reuse: log1p | 8 × 3, float64 | 600.0 | 550.0 | 1.09× faster |
| operator.left shift | 1,024 elements | 807.7 | 740.2 | 1.09× faster |
| integer operator.equal | 1,024 elements, int64 | 724.8 | 662.5 | 1.09× faster |
| Output reuse: log | 8 × 3, float64 | 560.0 | 510.0 | 1.10× faster |
| fmax | 1,024 elements | 870.0 | 791.5 | 1.10× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,460.1 | 2,230.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 107,714.2 | 97,445.1 | 1.11× faster |
| pow | 3 elements | 469.5 | 423.1 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| interp | 1,024 elements | 6,321.1 | 5,633.6 | 1.12× faster |
| Array method: tobytes | 3 elements | 162.5 | 144.8 | 1.12× faster |
| fmin | 1,024 elements | 906.0 | 798.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 457.7 | 402.3 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 309.5 | 272.0 | 1.14× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,520.1 | 1,330.1 | 1.14× faster |
| Array method: transpose | 1,024 elements | 320.5 | 279.0 | 1.15× faster |
| Array method: transpose | 3 elements | 318.5 | 277.0 | 1.15× faster |
| integer operator.not equal | 1,024 elements, int64 | 758.7 | 658.6 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 85,648.0 | 74,036.8 | 1.16× faster |
| bincount | 1,024 elements | 1,320.0 | 1,135.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,530.3 | 2,175.5 | 1.16× faster |
| Output reuse: exp | 512 × 3, float64 | 7,795.0 | 6,665.0 | 1.17× faster |
| Arguments: astype copy | 8 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| Output reuse: log2 | 8 × 3, float64 | 565.0 | 480.0 | 1.18× faster |
| mod | 1,024 elements | 7,872.1 | 6,634.1 | 1.19× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 1,250.0 | 1.20× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,370.0 | 1,140.0 | 1.20× faster |
| remainder | 1,024 elements | 7,844.8 | 6,524.4 | 1.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,325.1 | 3,590.0 | 1.20× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,505.0 | 1,240.1 | 1.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,800.0 | 1.21× faster |
| Output reuse: square | 512 × 3, float64 | 875.0 | 720.0 | 1.22× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 450.0 | 1.22× faster |
| square | 3 elements | 411.5 | 336.5 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 239.0 | 195.0 | 1.23× faster |
| round.decimals | 1,024 elements | 4,747.5 | 3,850.5 | 1.23× faster |
| mod | 3 elements | 429.2 | 347.7 | 1.23× faster |
| floor divide | 3 elements | 433.6 | 351.2 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 23,800.5 | 19,200.0 | 1.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,840.0 | 3,900.0 | 1.24× faster |
| sinh | 1,024 elements | 11,693.1 | 9,410.6 | 1.24× faster |
| Output reuse: trunc | 8 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| Output reuse: sinh | 8 × 3, float64 | 710.0 | 570.0 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 3,200.0 | 1.25× faster |
| Output reuse: square | 8 × 3, float64 | 450.0 | 360.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 272.9 | 218.2 | 1.25× faster |
| Output reuse: less equal | 512 × 3, float64 | 940.0 | 750.0 | 1.25× faster |
| trunc | 3 elements | 451.5 | 360.0 | 1.25× faster |
| remainder | 3 elements | 437.6 | 348.6 | 1.26× faster |
| around.decimals | 1,024 elements | 4,823.1 | 3,827.0 | 1.26× faster |
| Output reuse: less | 512 × 3, float64 | 960.0 | 760.0 | 1.26× faster |
| Output reuse: log10 | 8 × 3, float64 | 645.0 | 510.0 | 1.26× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 750.0 | 1.27× faster |
| log10 | 1,024 elements | 8,551.6 | 6,745.1 | 1.27× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 23,900.0 | 18,800.0 | 1.27× faster |
| Output reuse: exp | 8 × 3, float64 | 580.0 | 455.0 | 1.27× faster |
| Output reuse: greater equal | 512 × 3, float64 | 990.0 | 770.0 | 1.29× faster |
| equal | 1,024 elements | 617.8 | 479.4 | 1.29× faster |
| Output reuse: equal | 512 × 3, float64 | 970.1 | 750.0 | 1.29× faster |
| isinf | 1,024 elements | 696.5 | 537.5 | 1.30× faster |
| Output reuse: isnan | 512 × 3, float64 | 740.0 | 570.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| floor divide | 1,024 elements | 9,334.4 | 7,170.3 | 1.30× faster |
| not equal | 1,024 elements | 615.2 | 472.5 | 1.30× faster |
| Arguments: bincount weights | 512 elements | 1,120.0 | 860.0 | 1.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 32,701.0 | 25,100.0 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,710.0 | 1,310.0 | 1.31× faster |
| logical and | 1,024 elements | 1,628.6 | 1,244.9 | 1.31× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,480.1 | 1,130.0 | 1.31× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,819.7 | 15,097.2 | 1.31× faster |
| Output reuse: floor divide | 8 × 3, float64 | 880.0 | 670.0 | 1.31× faster |
| logical xor | 1,024 elements | 1,639.1 | 1,247.6 | 1.31× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 600.0 | 455.0 | 1.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 32,800.0 | 24,850.5 | 1.32× faster |
| round | 1,024 elements | 2,013.6 | 1,524.2 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,800.0 | 1.32× faster |
| isnan | 1,024 elements | 591.0 | 445.0 | 1.33× faster |
| Output reuse: greater | 512 × 3, float64 | 1,000.0 | 750.1 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,200.0 | 1.33× faster |
| Output reuse: sign | 512 × 3, float64 | 1,680.0 | 1,260.0 | 1.33× faster |
| unique | 1,024 elements | 12,694.1 | 9,504.0 | 1.34× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,075.1 | 9,030.1 | 1.34× faster |
| Array method: ravel | 3 elements | 195.2 | 145.8 | 1.34× faster |
| Array method: ravel | 1,024 elements | 195.3 | 145.7 | 1.34× faster |
| where(condition): 1d | 8 elements | 450.0 | 335.0 | 1.34× faster |
| around | 1,024 elements | 2,021.5 | 1,503.5 | 1.34× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,430.2 | 12,945.1 | 1.35× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.5 | 4,900.0 | 1.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,010.0 | 745.1 | 1.36× faster |
| less | 1,024 elements | 636.0 | 467.5 | 1.36× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,410.1 | 9,115.1 | 1.36× faster |
| divmod | 1,024 elements | 11,250.6 | 8,257.3 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,009.9 | 2,196.5 | 1.37× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,454.7 | 14,870.7 | 1.38× faster |
| Output reuse: signbit | 512 × 3, float64 | 720.1 | 520.0 | 1.38× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,645.1 | 9,115.1 | 1.39× faster |
| greater | 1,024 elements | 645.8 | 463.8 | 1.39× faster |
| sqrt | 1,024 elements | 1,568.8 | 1,121.7 | 1.40× faster |
| less equal | 1,024 elements | 653.2 | 467.0 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,500.0 | 1.40× faster |
| squeeze | 1 × 3 | 356.5 | 254.0 | 1.40× faster |
| greater equal | 1,024 elements | 654.9 | 466.6 | 1.40× faster |
| Arguments: fromiter count | 512 Python integers | 10,625.1 | 7,560.1 | 1.41× faster |
| Output reuse: arccos | 8 × 3, float64 | 580.0 | 410.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,200.0 | 1.42× faster |
| nvarray | 3 elements | 208.2 | 146.8 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 793.7 | 556.6 | 1.43× faster |
| Array method: reshape | 3 elements | 275.0 | 192.7 | 1.43× faster |
| zeros | 1,024 elements | 321.9 | 225.1 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 794.0 | 554.5 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 4,600.0 | 1.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,330.1 | 1,620.0 | 1.44× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,080.0 | 750.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,900.0 | 3,400.0 | 1.44× faster |
| empty | 1,024 elements | 232.3 | 160.5 | 1.45× faster |
| Output reuse: remainder | 8 × 3, float64 | 870.0 | 600.0 | 1.45× faster |
| float64 | scalar 3 | 199.5 | 137.5 | 1.45× faster |
| float64 | scalar 1,024 | 199.0 | 137.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,020.0 | 700.0 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,560.0 | 1,070.0 | 1.46× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 630.0 | 430.0 | 1.47× faster |
| Output reuse: logical not | 8 × 3, float64 | 470.0 | 320.1 | 1.47× faster |
| integer subtract | 1,024 elements, int64 | 759.8 | 517.3 | 1.47× faster |
| zeros | 3 elements | 208.4 | 141.7 | 1.47× faster |
| sign | 1,024 elements | 1,268.3 | 862.1 | 1.47× faster |
| empty | 3 elements | 206.2 | 140.0 | 1.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,720.0 | 1,160.1 | 1.48× faster |
| atleast 1d | 1,024 elements | 354.5 | 239.0 | 1.48× faster |
| Output reuse: divide | 512 × 3, float64 | 1,560.0 | 1,050.1 | 1.49× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,600.0 | 1.50× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 540.0 | 1.50× faster |
| atleast 1d | 3 elements | 364.0 | 241.0 | 1.51× faster |
| concatenate | 3 elements | 645.0 | 424.0 | 1.52× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,725.0 | 1,790.1 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,380.0 | 905.1 | 1.52× faster |
| fromiter | 1,024 elements | 22,678.7 | 14,872.2 | 1.52× faster |
| random.seed | seed value | 1,763.5 | 1,152.5 | 1.53× faster |
| subtract | 1,024 elements | 805.4 | 523.4 | 1.54× faster |
| iterable | 1,024 elements | 179.0 | 116.0 | 1.54× faster |
| flip | 1,024 elements | 585.0 | 379.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,130.0 | 730.0 | 1.55× faster |
| nvarray | 1,024 elements | 316.4 | 203.8 | 1.55× faster |
| signbit | 1,024 elements | 612.5 | 394.5 | 1.55× faster |
| flip | 3 elements | 573.0 | 368.5 | 1.55× faster |
| sqrt out | 512 elements | 860.0 | 550.0 | 1.56× faster |
| Output reuse: radians | 8 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Array method: astype | 1,024 elements | 902.1 | 575.7 | 1.57× faster |
| Array method: prod | 1,024 elements | 1,949.5 | 1,238.5 | 1.57× faster |
| hypot | 1,024 elements | 9,799.1 | 6,218.6 | 1.58× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 950.0 | 1.58× faster |
| where(condition): 1d | 512 elements | 1,440.0 | 910.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| Arguments: take clip | 512 × 3, float64 | 2,845.0 | 1,790.1 | 1.59× faster |
| iterable | 3 elements | 184.5 | 116.0 | 1.59× faster |
| multiply | 1,024 elements | 841.8 | 529.2 | 1.59× faster |
| integer multiply | 1,024 elements, int64 | 937.8 | 588.3 | 1.59× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,810.0 | 2,390.0 | 1.59× faster |
| minimum | 1,024 elements | 761.0 | 477.3 | 1.59× faster |
| radians | 3 elements | 369.2 | 230.9 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,250.0 | 780.0 | 1.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,000.0 | 14,300.0 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.5 | 900.0 | 1.61× faster |
| Output reuse: invert | 512 × 3, int64 | 790.0 | 490.0 | 1.61× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,600.0 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 2,600.0 | 1.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,220.0 | 755.0 | 1.62× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,490.0 | 920.0 | 1.62× faster |
| degrees | 3 elements | 372.6 | 230.0 | 1.62× faster |
| maximum | 1,024 elements | 772.1 | 476.6 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,755.7 | 39,895.4 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,290.7 | 38,890.5 | 1.63× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,225.0 | 2,595.0 | 1.63× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,200.1 | 7,490.1 | 1.63× faster |
| Output reuse: isfinite | 512 × 3, float64 | 800.0 | 490.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,800.0 | 6,000.0 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| rad2deg | 3 elements | 375.7 | 229.4 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,000.0 | 3,050.5 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,800.0 | 1.64× faster |
| add | 3 elements | 432.9 | 263.4 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,610.0 | 1,585.0 | 1.65× faster |
| add | 1,024 elements | 952.0 | 577.7 | 1.65× faster |
| take | 1,024 elements | 2,437.5 | 1,476.5 | 1.65× faster |
| var | 1,024 elements | 12,903.1 | 7,805.1 | 1.65× faster |
| deg2rad | 3 elements | 378.9 | 229.0 | 1.65× faster |
| copysign | 3 elements | 427.0 | 258.0 | 1.66× faster |
| Array method: copy | 3 elements | 294.2 | 177.4 | 1.66× faster |
| Array method: flatten | 3 elements | 297.2 | 178.9 | 1.66× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,130.0 | 680.0 | 1.66× faster |
| integer operator.multiply | 1,024 elements, int64 | 864.4 | 520.0 | 1.66× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,350.0 | 810.0 | 1.67× faster |
| Array protocol: unpickle | 1,024 int64 elements | 6,000.6 | 3,598.6 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 5,060.3 | 3,020.3 | 1.68× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 950.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 6,000.0 | 1.68× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 774.9 | 459.5 | 1.69× faster |
| Output reuse: add | 512 × 3, float64 | 1,130.0 | 670.0 | 1.69× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,080.0 | 640.0 | 1.69× faster |
| fabs | 3 elements | 410.0 | 242.5 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,350.5 | 6,100.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate | 1,024 elements | 1,239.5 | 727.0 | 1.70× faster |
| square | 1,024 elements | 796.5 | 467.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.0 | 5,800.0 | 1.71× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 23,100.0 | 13,500.5 | 1.71× faster |
| array | 3 elements | 390.0 | 227.8 | 1.71× faster |
| frombuffer.writable | 1,024 elements | 288.5 | 168.5 | 1.71× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| subtract | 3 elements | 405.4 | 235.5 | 1.72× faster |
| integer add | 1,024 elements, int64 | 779.4 | 452.6 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,650.0 | 2,700.0 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,800.0 | 1.72× faster |
| Arguments: bincount weights | 8 elements | 620.0 | 360.0 | 1.72× faster |
| Arguments: empty like shape | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| logical or | 3 elements | 410.2 | 237.4 | 1.73× faster |
| Output reuse: rint | 8 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 745.0 | 430.0 | 1.73× faster |
| atleast 2d | 3 elements | 603.0 | 348.0 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,500.0 | 3,750.0 | 1.73× faster |
| atleast 2d | 1,024 elements | 604.0 | 348.0 | 1.74× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 990.0 | 570.0 | 1.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,801.0 | 13,700.0 | 1.74× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,130.0 | 650.0 | 1.74× faster |
| var | 3 elements | 11,016.6 | 6,332.1 | 1.74× faster |
| multiply | 3 elements | 408.8 | 234.9 | 1.74× faster |
| Arguments: transpose axes | 8 × 3, float64 | 680.0 | 390.0 | 1.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 802.0 | 459.5 | 1.75× faster |
| Array method: min | 1,024 elements | 910.2 | 521.2 | 1.75× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,600.0 | 13,500.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,850.5 | 2,200.0 | 1.75× faster |
| log | 3 elements | 433.0 | 246.5 | 1.76× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,780.1 | 1,580.1 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,400.0 | 2,500.0 | 1.76× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,270.0 | 720.0 | 1.76× faster |
| Arguments: fromiter count | 8 Python integers | 940.0 | 530.0 | 1.77× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,430.7 | 39,095.4 | 1.78× faster |
| frombuffer.writable | 3 elements | 299.5 | 168.5 | 1.78× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,400.0 | 12,600.5 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.5 | 900.0 | 1.78× faster |
| fmin | 3 elements | 467.0 | 262.5 | 1.78× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,065.1 | 6,775.1 | 1.78× faster |
| arctan | 3 elements | 437.5 | 245.5 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,300.0 | 1.78× faster |
| integer abs | 1,024 elements, int64 | 688.1 | 385.8 | 1.78× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 32,400.4 | 18,130.2 | 1.79× faster |
| Arguments: transpose axes | 512 × 3, float64 | 715.0 | 400.0 | 1.79× faster |
| Array method: max | 1,024 elements | 929.2 | 519.8 | 1.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 403.5 | 225.6 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.5 | 1,900.0 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 770.0 | 430.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,850.0 | 2,700.0 | 1.80× faster |
| rint | 3 elements | 401.0 | 222.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 2,600.0 | 1.81× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,630.0 | 2,560.0 | 1.81× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,495.8 | 38,960.4 | 1.81× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 370.0 | 1.81× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| log10 | 3 elements | 425.0 | 233.5 | 1.82× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,080.1 | 6,635.0 | 1.82× faster |
| expm1 | 3 elements | 416.5 | 228.5 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| true divide | 3 elements | 397.1 | 217.5 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,350.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,700.0 | 5,300.0 | 1.83× faster |
| integer absolute | 1,024 elements, int64 | 703.1 | 384.1 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 300.0 | 1.83× faster |
| logical xor | 3 elements | 409.2 | 223.1 | 1.83× faster |
| frombuffer | 1,024 elements | 337.5 | 184.0 | 1.83× faster |
| empty like | 3 elements | 368.0 | 200.5 | 1.84× faster |
| Output reuse: floor | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,050.5 | 13,050.5 | 1.84× faster |
| fmax | 3 elements | 497.0 | 269.5 | 1.84× faster |
| sinh | 3 elements | 464.0 | 251.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,800.0 | 2,600.0 | 1.85× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.1 | 410.0 | 1.85× faster |
| frombuffer | 3 elements | 353.5 | 190.5 | 1.86× faster |
| arcsinh | 3 elements | 452.0 | 243.5 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,950.0 | 12,900.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| arcsin | 3 elements | 452.5 | 243.5 | 1.86× faster |
| 3D vector subtraction | pre-existing rows | 437.8 | 235.4 | 1.86× faster |
| integer negative | 1,024 elements, int64 | 636.6 | 342.1 | 1.86× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| Output reuse: negative | 512 × 3, float64 | 915.0 | 490.1 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,300.0 | 2,300.0 | 1.87× faster |
| log2 | 3 elements | 431.5 | 230.5 | 1.87× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,350.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,550.5 | 5,100.0 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| sin out | 8 elements | 450.0 | 240.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,251.0 | 12,400.0 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 439.8 | 234.4 | 1.88× faster |
| bincount | 3 elements | 444.0 | 236.5 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,000.5 | 5,850.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,150.5 | 12,250.5 | 1.89× faster |
| Output reuse: divide | 8 × 3, float64 | 700.0 | 370.0 | 1.89× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,270.1 | 670.0 | 1.90× faster |
| 3D vector addition | pre-existing rows | 443.6 | 233.6 | 1.90× faster |
| integer pow | 3 elements, int64 | 394.4 | 207.5 | 1.90× faster |
| arctan2 | 3 elements | 455.8 | 239.4 | 1.90× faster |
| 2D vector subtraction | pre-existing rows | 435.9 | 228.9 | 1.90× faster |
| bitwise and | 3 elements | 447.0 | 234.7 | 1.90× faster |
| integer power | 3 elements, int64 | 396.3 | 208.0 | 1.91× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,550.0 | 11,300.0 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,300.5 | 3,300.0 | 1.91× faster |
| arcsinh | 1,024 elements | 18,230.7 | 9,545.1 | 1.91× faster |
| integer operator.absolute | 1,024 elements, int64 | 715.3 | 374.5 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,650.0 | 12,900.5 | 1.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,300.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 2,300.0 | 1.91× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| Output reuse: isfinite | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D vector addition | pre-existing rows | 442.6 | 231.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 360.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,500.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| fromiter | 3 elements | 765.5 | 397.5 | 1.93× faster |
| where(condition): 2d | 8 × 2 | 800.0 | 415.0 | 1.93× faster |
| arccos | 3 elements | 377.3 | 195.5 | 1.93× faster |
| linalg.norm | 1,024 elements | 1,762.7 | 912.2 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 445.2 | 230.3 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 600.0 | 310.0 | 1.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 700.0 | 360.0 | 1.94× faster |
| bitwise xor | 1,024 elements | 900.2 | 462.6 | 1.95× faster |
| diagonal | 1 × 3 | 886.5 | 455.5 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,550.5 | 12,100.0 | 1.95× faster |
| Output reuse: sqrt | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: signbit | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| isscalar | 1,024 elements | 856.5 | 437.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,351.0 | 11,901.0 | 1.96× faster |
| normalize | 1,024 elements | 3,385.7 | 1,725.3 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,700.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,400.0 | 10,900.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.5 | 2,800.0 | 1.96× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 610.1 | 310.0 | 1.97× faster |
| repeat | 1,024 elements | 2,940.0 | 1,493.5 | 1.97× faster |
| log1p | 3 elements | 459.5 | 233.0 | 1.97× faster |
| ndim | 3 elements | 283.5 | 143.5 | 1.98× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 32,015.3 | 16,205.1 | 1.98× faster |
| integer operator.negative | 1,024 elements, int64 | 650.1 | 328.8 | 1.98× faster |
| Output reuse: concatenate | 8 × 3, float64 | 950.0 | 480.0 | 1.98× faster |
| ndim | 1,024 elements | 284.5 | 143.5 | 1.98× faster |
| fmin.different | 3 elements | 401.5 | 202.5 | 1.98× faster |
| diagonal | 32 × 32 | 906.5 | 457.0 | 1.98× faster |
| exp | 3 elements | 468.0 | 235.5 | 1.99× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,570.0 | 790.0 | 1.99× faster |
| isfinite | 3 elements | 421.5 | 212.0 | 1.99× faster |
| divide | 3 elements | 459.0 | 230.8 | 1.99× faster |
| isnan | 3 elements | 391.0 | 196.5 | 1.99× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,395.0 | 700.0 | 1.99× faster |
| matmul | 1,024 elements | 962.0 | 482.1 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 750.5 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.5 | 2.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 32,035.4 | 16,025.2 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 440.0 | 220.1 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| sqrt out | 8 elements | 440.0 | 220.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 900.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,450.5 | 12,200.0 | 2.00× faster |
| isscalar | 3 elements | 836.5 | 417.0 | 2.01× faster |
| isinf | 3 elements | 413.5 | 206.0 | 2.01× faster |
| operator.xor | 1,024 elements | 779.9 | 388.2 | 2.01× faster |
| integer operator.subtract | 1,024 elements, int64 | 786.7 | 390.9 | 2.01× faster |
| tan | 3 elements | 406.5 | 201.9 | 2.01× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,430.0 | 710.0 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,000.5 | 10,400.0 | 2.02× faster |
| Output reuse: vecdot | 8 × 3, float64 | 930.0 | 460.0 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,650.5 | 2,300.0 | 2.02× faster |
| integer power | 1,024 elements, int64 | 2,041.9 | 1,008.6 | 2.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,100.5 | 11,900.0 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 351.5 | 173.5 | 2.03× faster |
| Output reuse: left shift | 8 × 3, int64 | 770.0 | 380.0 | 2.03× faster |
| sin | 3 elements | 376.9 | 185.7 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,300.0 | 10,000.0 | 2.03× faster |
| copy | 3 elements | 544.5 | 267.5 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,600.0 | 10,600.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,600.0 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 809.0 | 396.6 | 2.04× faster |
| integer pow | 1,024 elements, int64 | 2,054.4 | 1,006.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,700.0 | 2,300.0 | 2.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 33,125.4 | 16,200.2 | 2.04× faster |
| Output reuse: isinf | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,507.9 | 4,157.1 | 2.05× faster |
| logical or | 1,024 elements | 1,640.2 | 801.3 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,100.0 | 2.05× faster |
| in-place mod | 1,024 elements | 8,400.0 | 4,100.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,500.5 | 10,000.0 | 2.05× faster |
| integer multiply | 3 elements, int64 | 492.0 | 239.7 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,500.0 | 9,500.0 | 2.05× faster |
| signbit | 3 elements | 428.5 | 208.5 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,150.5 | 9,801.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,700.0 | 5,200.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,700.0 | 2.06× faster |
| cos | 3 elements | 379.7 | 184.2 | 2.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,500.5 | 9,450.5 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 600.0 | 290.0 | 2.07× faster |
| Output reuse: sin | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,180.1 | 2,480.0 | 2.09× faster |
| bitwise invert | 1,024 elements | 620.1 | 296.8 | 2.09× faster |
| where(condition): 2d | 512 × 2 | 5,350.1 | 2,560.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,200.0 | 2.09× faster |
| Output reuse: invert | 8 × 3, int64 | 460.0 | 220.0 | 2.09× faster |
| operator.divmod | 3 elements | 1,032.4 | 493.4 | 2.09× faster |
| arange | 3 elements | 465.5 | 222.2 | 2.09× faster |
| Array method: astype | 3 elements | 416.5 | 198.4 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| Array method: flatten | 1,024 elements | 519.4 | 247.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: stack | 512 × 3, float64 | 8,035.1 | 3,810.1 | 2.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,750.0 | 2.11× faster |
| Output reuse: cos | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,350.5 | 4,900.0 | 2.11× faster |
| Output reuse: take | 8 × 3, float64 | 2,050.0 | 970.0 | 2.11× faster |
| 3D vector component-wise division | pre-existing rows | 433.6 | 204.8 | 2.12× faster |
| minimum | 3 elements | 418.4 | 197.5 | 2.12× faster |
| Arguments: take clip | 8 × 3, float64 | 1,420.0 | 670.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,500.0 | 8,250.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,050.5 | 11,800.0 | 2.12× faster |
| 2D vector component-wise division | pre-existing rows | 429.3 | 202.2 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| bitwise and | 1,024 elements | 889.3 | 418.3 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,800.0 | 8,350.5 | 2.13× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 370.0 | 2.14× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,942.7 | 3,718.4 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 418.5 | 195.9 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,200.0 | 2.14× faster |
| maximum | 3 elements | 419.3 | 196.2 | 2.14× faster |
| arange | 1,024 elements | 746.3 | 348.6 | 2.14× faster |
| right shift | 3 elements | 403.7 | 188.5 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| integer mod | 1,024 elements, int64 | 7,999.6 | 3,730.2 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,050.5 | 2.15× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 48,100.0 | 22,400.0 | 2.15× faster |
| absolute | 1,024 elements | 685.9 | 319.3 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,700.0 | 2.15× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,900.0 | 1,350.0 | 2.15× faster |
| integer remainder | 1,024 elements, int64 | 7,950.8 | 3,699.7 | 2.15× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,393.9 | 647.7 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 650.0 | 2.15× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,400.0 | 650.0 | 2.15× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,210.0 | 1,490.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,350.0 | 4,800.0 | 2.16× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,510.0 | 700.0 | 2.16× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,335.0 | 2,470.1 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| left shift | 3 elements | 406.6 | 188.2 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,150.5 | 12,100.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,100.0 | 9,300.0 | 2.16× faster |
| integer remainder | 3 elements, int64 | 417.0 | 192.6 | 2.17× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 609.5 | 281.5 | 2.17× faster |
| dot | 1,024 elements | 783.5 | 361.8 | 2.17× faster |
| logical and | 3 elements | 414.5 | 191.4 | 2.17× faster |
| integer mod | 3 elements, int64 | 417.1 | 192.6 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| sign | 3 elements | 380.2 | 175.4 | 2.17× faster |
| floor | 3 elements | 401.8 | 185.3 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,750.5 | 9,100.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,300.0 | 2.17× faster |
| hypot | 3 elements | 426.7 | 195.9 | 2.18× faster |
| greater | 3 elements | 421.4 | 193.2 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 3,300.0 | 2.18× faster |
| Output reuse: fabs | 8 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| not equal | 3 elements | 418.7 | 191.9 | 2.18× faster |
| negative | 1,024 elements | 660.6 | 302.4 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 2,700.0 | 2.19× faster |
| Array method: copy | 1,024 elements | 533.1 | 243.8 | 2.19× faster |
| integer divmod | 3 elements, int64 | 981.0 | 448.4 | 2.19× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 2,600.0 | 2.19× faster |
| integer true divide | 1,024 elements, int64 | 2,480.7 | 1,130.3 | 2.19× faster |
| less | 3 elements | 416.0 | 189.5 | 2.20× faster |
| integer less equal | 3 elements, int64 | 423.2 | 192.7 | 2.20× faster |
| ceil | 3 elements | 404.8 | 184.2 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,000.0 | 9,100.0 | 2.20× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,660.0 | 1,210.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,000.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,900.0 | 11,750.5 | 2.20× faster |
| invert | 1,024 elements | 645.9 | 292.6 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,725.1 | 2,140.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| invert | 3 elements | 366.8 | 165.9 | 2.21× faster |
| integer greater equal | 3 elements, int64 | 416.3 | 188.2 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 48,450.5 | 21,900.0 | 2.21× faster |
| integer greater | 3 elements, int64 | 417.8 | 188.8 | 2.21× faster |
| column stack | 1,024 elements | 3,057.5 | 1,380.5 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,300.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,850.5 | 9,400.0 | 2.22× faster |
| bitwise invert | 3 elements | 366.3 | 165.1 | 2.22× faster |
| integer less | 3 elements, int64 | 417.1 | 187.9 | 2.22× faster |
| integer equal | 3 elements, int64 | 421.5 | 189.8 | 2.22× faster |
| integer positive | 3 elements, int64 | 374.0 | 168.3 | 2.22× faster |
| integer abs | 3 elements, int64 | 364.3 | 163.9 | 2.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 310.0 | 2.23× faster |
| bitwise not | 3 elements | 369.3 | 165.9 | 2.23× faster |
| equal | 3 elements | 418.5 | 187.9 | 2.23× faster |
| bitwise not | 1,024 elements | 650.6 | 291.6 | 2.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,700.0 | 2.23× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,520.0 | 680.0 | 2.24× faster |
| bitwise or | 3 elements | 447.4 | 200.1 | 2.24× faster |
| integer negative | 3 elements, int64 | 373.0 | 166.8 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,200.0 | 5,000.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| size | 3 elements | 352.0 | 157.0 | 2.24× faster |
| abs | 1,024 elements | 663.5 | 295.9 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,650.0 | 2.24× faster |
| integer divide | 1,024 elements, int64 | 2,840.9 | 1,264.4 | 2.25× faster |
| logical not | 3 elements | 376.4 | 167.5 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,765.4 | 12,730.2 | 2.26× faster |
| positive | 3 elements | 372.9 | 165.0 | 2.26× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 750.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,350.5 | 2,800.0 | 2.27× faster |
| integer operator.power | 1,024 elements, int64 | 2,080.7 | 916.1 | 2.27× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 955.1 | 420.0 | 2.27× faster |
| sqrt | 3 elements | 375.7 | 164.9 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,701.0 | 11,700.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,250.5 | 2,300.0 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,200.0 | 10,600.0 | 2.28× faster |
| integer absolute | 3 elements, int64 | 371.4 | 162.6 | 2.28× faster |
| Array protocol: pickle | 3 int64 elements | 7,801.6 | 3,414.8 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 689.4 | 301.7 | 2.29× faster |
| integer add | 3 elements, int64 | 447.2 | 195.7 | 2.29× faster |
| operator.matmul | 1,024 elements | 884.5 | 387.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| squared distance | 1,024 elements | 1,817.2 | 791.7 | 2.30× faster |
| Output reuse: clip | 512 × 3, float64 | 3,470.1 | 1,510.0 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,000.0 | 2.30× faster |
| size | 1,024 elements | 369.5 | 160.5 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,800.5 | 10,750.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,000.0 | 2,600.0 | 2.31× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,850.5 | 7,300.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,700.0 | 10,700.0 | 2.31× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,610.0 | 1,130.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,900.0 | 2.32× faster |
| integer operator.power | 3 elements, int64 | 449.4 | 193.9 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,950.0 | 12,050.5 | 2.32× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,597.4 | 1,119.8 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,600.0 | 10,600.0 | 2.32× faster |
| less equal | 3 elements | 445.1 | 190.8 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.5 | 1,500.0 | 2.33× faster |
| greater equal | 3 elements | 446.5 | 191.2 | 2.34× faster |
| random.randint | 1,024 elements | 15,128.7 | 6,471.6 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,300.0 | 9,950.5 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 1,900.0 | 2.34× faster |
| nonzero | 3 elements | 680.5 | 290.5 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,900.0 | 11,900.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,150.5 | 10,300.0 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 2,300.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,000.0 | 2.35× faster |
| Arguments: tobytes order | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,350.0 | 12,050.5 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| bitwise xor | 3 elements | 473.9 | 201.1 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| array split | 1,024 elements | 9,434.6 | 3,997.5 | 2.36× faster |
| integer subtract | 3 elements, int64 | 437.1 | 185.1 | 2.36× faster |
| integer not equal | 3 elements, int64 | 444.4 | 187.8 | 2.37× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| integer minimum | 3 elements, int64 | 417.7 | 175.7 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,850.0 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 379.6 | 159.5 | 2.38× faster |
| nonzero | 1,024 elements | 3,297.5 | 1,385.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.5 | 2,350.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,100.0 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,250.5 | 10,150.0 | 2.39× faster |
| Array method: all | 1,024 elements | 1,779.8 | 744.6 | 2.39× faster |
| sin out | 512 elements | 3,610.0 | 1,510.0 | 2.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,700.0 | 9,900.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,750.0 | 2,400.0 | 2.40× faster |
| integer maximum | 3 elements, int64 | 422.8 | 176.4 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 381.8 | 158.9 | 2.40× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,680.1 | 1,115.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,300.0 | 2,200.0 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,900.0 | 4,100.0 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 474.0 | 196.3 | 2.41× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 7,400.0 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,500.0 | 3,100.0 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,300.0 | 2.42× faster |
| squared length | 1,024 elements | 850.6 | 350.9 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 850.0 | 350.0 | 2.43× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,360.0 | 970.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,600.0 | 2,300.0 | 2.43× faster |
| absolute | 3 elements | 381.1 | 156.5 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,600.0 | 2.44× faster |
| abs | 3 elements | 383.2 | 157.1 | 2.44× faster |
| divmod | 3 elements | 1,086.5 | 445.2 | 2.44× faster |
| interp.periodic | 1,024 elements | 41,112.5 | 16,823.2 | 2.44× faster |
| Output reuse: cos | 512 × 3, float64 | 8,970.1 | 3,670.1 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 900.0 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,450.5 | 5,500.0 | 2.45× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 290.0 | 2.45× faster |
| result type | 1,024 elements | 268.9 | 109.8 | 2.45× faster |
| Output reuse: sin | 512 × 3, float64 | 9,220.1 | 3,760.0 | 2.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 650.5 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,150.0 | 3,300.0 | 2.47× faster |
| 3D vector unary plus | pre-existing rows | 403.6 | 163.4 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| Output reuse: take | 512 × 3, float64 | 4,060.0 | 1,640.0 | 2.48× faster |
| result type | 3 elements | 271.2 | 109.3 | 2.48× faster |
| operator.right shift | 3 elements | 462.0 | 186.1 | 2.48× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,450.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,200.0 | 3,300.0 | 2.48× faster |
| 2D vector unary plus | pre-existing rows | 404.8 | 162.8 | 2.49× faster |
| operator.floordiv | 3 elements | 489.6 | 196.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| operator.left shift | 3 elements | 462.3 | 183.8 | 2.52× faster |
| integer operator.bitwise or | 3 elements, int64 | 464.1 | 184.3 | 2.52× faster |
| Output reuse: tan | 512 × 3, float64 | 11,810.1 | 4,680.1 | 2.52× faster |
| shape | 1,024 elements | 302.0 | 119.5 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,050.0 | 1,600.0 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 3,900.0 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,650.0 | 650.0 | 2.54× faster |
| shape | 3 elements | 303.5 | 119.5 | 2.54× faster |
| column stack | 3 elements | 1,947.5 | 766.0 | 2.54× faster |
| integer operator.bitwise and | 3 elements, int64 | 468.2 | 183.9 | 2.55× faster |
| integer operator.equal | 3 elements, int64 | 474.4 | 186.3 | 2.55× faster |
| bool | scalar 3 | 301.5 | 118.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,750.5 | 2,250.0 | 2.56× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.1 | 270.0 | 2.56× faster |
| inner | 1,024 elements | 1,033.0 | 404.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| cumprod | 1,024 elements | 5,675.5 | 2,214.7 | 2.56× faster |
| split | 1,024 elements | 10,328.1 | 4,027.5 | 2.56× faster |
| bool | scalar 1,024 | 315.5 | 123.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| negative | 3 elements | 406.0 | 157.8 | 2.57× faster |
| Output reuse: fmax | 8 × 3, float64 | 695.1 | 270.0 | 2.57× faster |
| integer operator.greater | 3 elements, int64 | 476.5 | 184.9 | 2.58× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,400.0 | 1,700.0 | 2.59× faster |
| operator.divmod | 1,024 elements | 9,705.1 | 3,744.1 | 2.59× faster |
| copy | 1,024 elements | 884.0 | 341.0 | 2.59× faster |
| integer operator.greater equal | 3 elements, int64 | 480.6 | 185.3 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 423.9 | 163.4 | 2.59× faster |
| random.rand | 3 elements | 713.5 | 275.0 | 2.59× faster |
| integer operator.less equal | 3 elements, int64 | 478.8 | 184.5 | 2.60× faster |
| integer operator.less | 3 elements, int64 | 479.9 | 184.9 | 2.60× faster |
| integer divmod | 1,024 elements, int64 | 9,438.4 | 3,635.1 | 2.60× faster |
| integer operator.not equal | 3 elements, int64 | 479.4 | 184.5 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| integer operator.invert | 3 elements, int64 | 419.0 | 160.6 | 2.61× faster |
| integer operator.absolute | 3 elements, int64 | 414.8 | 158.9 | 2.61× faster |
| integer operator.multiply | 3 elements, int64 | 471.7 | 180.4 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 650.0 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| Output reuse: copysign | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| integer operator.positive | 3 elements, int64 | 427.9 | 163.6 | 2.62× faster |
| where | 1,024 elements | 1,885.8 | 720.7 | 2.62× faster |
| copysign | 1,024 elements | 1,382.0 | 526.5 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,500.0 | 4,000.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,900.0 | 3,000.0 | 2.63× faster |
| empty like | 1,024 elements | 498.0 | 189.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,200.0 | 3,100.0 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: maximum | 8 × 3, float64 | 715.1 | 270.0 | 2.65× faster |
| flatnonzero | 1,024 elements | 3,980.0 | 1,496.0 | 2.66× faster |
| Array method: prod | 3 elements | 762.5 | 286.5 | 2.66× faster |
| argmax | 1,024 elements | 1,609.0 | 604.5 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,850.0 | 9,700.0 | 2.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,950.5 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| prod | 1,024 elements | 3,027.0 | 1,134.5 | 2.67× faster |
| operator.xor | 3 elements | 488.2 | 182.8 | 2.67× faster |
| Arguments: interp period | 512 elements | 17,760.2 | 6,635.1 | 2.68× faster |
| integer operator.add | 3 elements, int64 | 477.2 | 178.2 | 2.68× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,170.0 | 810.0 | 2.68× faster |
| Output reuse: less | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 670.0 | 250.0 | 2.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| integer operator.subtract | 3 elements, int64 | 478.4 | 176.5 | 2.71× faster |
| array equiv | 1,024 elements | 2,519.0 | 929.0 | 2.71× faster |
| nanmin | 1,024 elements, finite/NaN | 3,686.5 | 1,359.0 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,500.0 | 1,650.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| sin | 1,024 elements | 6,606.4 | 2,406.0 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,600.0 | 7,500.0 | 2.75× faster |
| integer divide | 3 elements, int64 | 985.1 | 358.4 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,300.5 | 9,200.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,150.0 | 7,300.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,801.0 | 9,700.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,400.0 | 3,400.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,700.0 | 1,700.0 | 2.76× faster |
| nanmax | 1,024 elements, finite/NaN | 3,678.0 | 1,329.5 | 2.77× faster |
| Array method: sum | 1,024 elements | 958.6 | 346.4 | 2.77× faster |
| 2D vector negation | pre-existing rows | 429.7 | 155.2 | 2.77× faster |
| integer floor divide | 1,024 elements, int64 | 8,002.4 | 2,883.0 | 2.78× faster |
| array split | 3 elements | 8,660.6 | 3,118.0 | 2.78× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,100.0 | 395.0 | 2.78× faster |
| 3D vector negation | pre-existing rows | 433.6 | 155.7 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,930.0 | 1,410.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,200.0 | 3,300.0 | 2.79× faster |
| Output reuse: equal | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| operator.floordiv | 1,024 elements | 8,084.1 | 2,895.7 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,900.5 | 2,100.0 | 2.81× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,840.1 | 1,010.0 | 2.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,600.0 | 7,300.0 | 2.82× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,060.0 | 730.0 | 2.82× faster |
| Output reuse: round | 8 × 3, float64 | 1,440.0 | 510.0 | 2.82× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,200.0 | 7,500.0 | 2.83× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,885.0 | 1,020.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,360.0 | 480.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,500.5 | 9,701.0 | 2.83× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,900.0 | 670.0 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,550.0 | 1,600.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,750.0 | 9,400.0 | 2.85× faster |
| tan | 1,024 elements | 9,332.4 | 3,277.3 | 2.85× faster |
| Output reuse: not equal | 8 × 3, float64 | 685.0 | 240.0 | 2.85× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,170.0 | 760.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,030.1 | 1,410.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,301.0 | 9,200.5 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| transpose | 16 × 64 | 521.5 | 181.0 | 2.88× faster |
| isneginf | 1,024 elements | 1,997.0 | 690.5 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,050.5 | 1,400.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| transpose | 1 × 3 | 537.0 | 185.0 | 2.90× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,420.1 | 830.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,750.0 | 600.0 | 2.92× faster |
| split | 3 elements | 9,454.6 | 3,234.5 | 2.92× faster |
| cos | 1,024 elements | 6,921.7 | 2,365.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| vstack | 1,024 elements | 3,087.0 | 1,053.0 | 2.93× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 471.0 | 160.5 | 2.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,700.0 | 2.94× faster |
| Array method: min | 3 elements | 681.5 | 231.7 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| unravel index | 3 elements | 977.0 | 331.5 | 2.95× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| count nonzero | 3 elements | 396.0 | 134.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,100.0 | 9,500.0 | 2.96× faster |
| diag | 3 elements | 1,296.0 | 437.5 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,050.5 | 9,800.0 | 2.96× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.5 | 1,500.0 | 2.97× faster |
| Array method: max | 3 elements | 694.8 | 233.8 | 2.97× faster |
| Output reuse: less equal | 8 × 3, float64 | 700.0 | 235.0 | 2.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| around.decimals | 3 elements | 3,179.0 | 1,059.0 | 3.00× faster |
| interp.unordered | 3 elements | 867.0 | 288.5 | 3.01× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,950.0 | 2,300.0 | 3.02× faster |
| round.decimals | 3 elements | 3,197.5 | 1,058.0 | 3.02× faster |
| diag | 32 elements | 1,665.0 | 549.0 | 3.03× faster |
| vstack | 3 elements | 2,249.5 | 740.5 | 3.04× faster |
| fliplr | 3 elements | 458.0 | 150.5 | 3.04× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| int64 | scalar 3 | 349.0 | 114.5 | 3.05× faster |
| reshape | 1,024 elements | 971.0 | 318.5 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| degrees | 1,024 elements | 1,807.1 | 589.2 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| rad2deg | 1,024 elements | 1,814.4 | 587.6 | 3.09× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,650.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| Arguments: index range | 512 × 3, float64 | 28,255.3 | 9,090.1 | 3.11× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,150.0 | 2,300.0 | 3.11× faster |
| integer positive | 1,024 elements, int64 | 716.1 | 229.8 | 3.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,800.0 | 2,500.0 | 3.12× faster |
| fliplr | 1,024 elements | 454.5 | 145.5 | 3.12× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| integer operator.true divide | 3 elements, int64 | 948.3 | 303.0 | 3.13× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,905.2 | 5,710.1 | 3.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| array equal | 1,024 elements | 2,218.5 | 705.0 | 3.15× faster |
| integer operator.positive | 1,024 elements, int64 | 738.6 | 234.6 | 3.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,250.5 | 2,300.5 | 3.15× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,995.1 | 950.0 | 3.15× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| integer true divide | 3 elements, int64 | 978.9 | 309.3 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| reshape | 3 elements | 907.5 | 285.0 | 3.18× faster |
| eye | 2 × 2 | 1,292.5 | 405.5 | 3.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,150.0 | 3.22× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,255.0 | 700.0 | 3.22× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,801.0 | 1,800.0 | 3.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 761.9 | 236.2 | 3.23× faster |
| intp | scalar 1,024 | 370.5 | 114.5 | 3.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| ptp | 1,024 elements | 3,078.0 | 945.5 | 3.26× faster |
| interp | 3 elements | 964.5 | 296.0 | 3.26× faster |
| int64 | scalar 1,024 | 373.5 | 114.5 | 3.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| intp | scalar 3 | 374.0 | 114.5 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,445.0 | 440.0 | 3.28× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.5 | 3.28× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,600.0 | 1,400.0 | 3.29× faster |
| Array protocol: reversed | 1,024 int64 elements | 36,127.9 | 10,992.1 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 764.5 | 232.6 | 3.29× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,030.1 | 1,520.0 | 3.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.0 | 1,400.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,650.0 | 2,000.0 | 3.33× faster |
| distance | 1,024 elements | 3,060.5 | 919.2 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| sort | 3 elements, non-monotonic | 1,078.0 | 322.5 | 3.34× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,350.0 | 1,600.0 | 3.34× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.5 | 1,600.0 | 3.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| array equiv | 3 elements | 2,017.0 | 601.5 | 3.35× faster |
| stack | 1,024 elements | 3,444.7 | 1,026.8 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,050.5 | 1,200.0 | 3.38× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: clip | 8 × 3, float64 | 2,585.0 | 760.0 | 3.40× faster |
| Output reuse: stack | 8 × 3, float64 | 3,030.0 | 890.0 | 3.40× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,080.0 | 610.0 | 3.41× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 29,051.0 | 8,500.0 | 3.42× faster |
| eye | 32 × 32 | 1,723.0 | 502.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| Array protocol: iter | 1,024 int64 elements | 36,608.4 | 10,611.1 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,600.0 | 3,900.0 | 3.49× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,750.0 | 8,800.0 | 3.49× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,050.0 | 2,300.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,650.0 | 1,040.0 | 3.51× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,050.0 | 3.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,445.1 | 1,260.0 | 3.53× faster |
| Output reuse: positive | 512 × 3, float64 | 1,235.0 | 350.0 | 3.53× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,350.0 | 4,350.0 | 3.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| broadcast arrays | 1,024 elements | 1,560.0 | 441.5 | 3.53× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 982.6 | 277.7 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| Array method: any | 3 elements | 1,400.0 | 395.0 | 3.54× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 990.6 | 278.9 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,500.0 | 3,800.0 | 3.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,920.0 | 540.0 | 3.56× faster |
| matmul | 3 elements | 835.8 | 235.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,655.1 | 2,975.0 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,450.0 | 3.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 1,700.0 | 3.59× faster |
| searchsorted | 1,024 elements | 14,008.2 | 3,896.0 | 3.60× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,015.3 | 282.1 | 3.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| isposinf | 1,024 elements | 2,664.5 | 738.5 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,000.0 | 3,600.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,650.0 | 4,050.0 | 3.62× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,012.5 | 279.3 | 3.63× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,850.0 | 510.0 | 3.63× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,035.1 | 285.1 | 3.63× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.5 | 1,500.0 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,037.3 | 284.9 | 3.64× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,025.1 | 281.3 | 3.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,720.0 | 1,020.0 | 3.65× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,019.0 | 279.4 | 3.65× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,660.0 | 2,100.1 | 3.65× faster |
| trace | 32 × 32 | 1,454.5 | 398.5 | 3.65× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 600.0 | 3.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 300.0 | 3.67× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,530.1 | 690.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,950.5 | 3,800.0 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,700.0 | 4,000.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,800.0 | 3,750.0 | 3.68× faster |
| full | 1,024 elements | 1,065.5 | 288.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| argmin | 1,024 elements | 1,687.5 | 455.5 | 3.70× faster |
| ravel multi index | 3 elements | 1,073.5 | 289.5 | 3.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,651.0 | 3,950.0 | 3.71× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,450.0 | 930.0 | 3.71× faster |
| frombuffer.offset | 3 elements | 671.5 | 181.0 | 3.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,600.0 | 3,900.0 | 3.74× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,680.0 | 1,250.0 | 3.74× faster |
| positive | 1,024 elements | 891.2 | 237.8 | 3.75× faster |
| frombuffer.offset | 1,024 elements | 678.5 | 181.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 4,000.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,900.0 | 2,100.0 | 3.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,880.0 | 1,030.0 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 989.8 | 261.2 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,900.0 | 3,400.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,900.0 | 3,400.0 | 3.79× faster |
| 2D vector addition | indexed row, tuple as right operand | 996.3 | 262.5 | 3.80× faster |
| outer | 1,024 elements | 12,080.1 | 3,182.0 | 3.80× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,000.0 | 4,200.0 | 3.81× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,830.0 | 480.0 | 3.81× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,300.0 | 340.0 | 3.82× faster |
| count nonzero | 1,024 elements | 975.0 | 254.5 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,850.0 | 3,600.0 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,100.0 | 3,400.0 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,027.3 | 266.5 | 3.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,009.8 | 261.8 | 3.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,100.0 | 2,100.0 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,022.0 | 264.6 | 3.86× faster |
| Output reuse: radians | 512 × 3, float64 | 2,400.0 | 620.0 | 3.87× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,100.5 | 3,900.0 | 3.87× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,795.0 | 980.0 | 3.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 998.5 | 256.5 | 3.89× faster |
| broadcast arrays | 3 elements | 1,591.5 | 408.5 | 3.90× faster |
| integer operator.matmul | 3 elements, int64 | 825.6 | 211.7 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 4,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,300.0 | 1,100.0 | 3.91× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,290.0 | 330.0 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,900.0 | 3,800.5 | 3.92× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,020.0 | 260.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,950.5 | 3,300.5 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,700.0 | 4,000.0 | 3.92× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,730.0 | 950.0 | 3.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,750.5 | 4,000.0 | 3.94× faster |
| broadcast shapes | 1,024 elements | 1,399.0 | 355.0 | 3.94× faster |
| Array method: any | 1,024 elements | 1,777.5 | 451.0 | 3.94× faster |
| array equal | 3 elements | 1,728.0 | 438.0 | 3.95× faster |
| rollaxis | 16 × 64 | 853.0 | 215.5 | 3.96× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,031.5 | 260.4 | 3.96× faster |
| flatnonzero | 3 elements | 1,547.0 | 390.0 | 3.97× faster |
| rollaxis | 1 × 3 | 849.0 | 213.5 | 3.98× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 14,000.0 | 3,500.0 | 4.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,480.0 | 1,120.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| stack | 3 elements | 2,524.2 | 630.0 | 4.01× faster |
| trace | 1 × 3 | 1,489.0 | 370.5 | 4.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,500.0 | 3,600.5 | 4.03× faster |
| where | 3 elements | 923.8 | 229.1 | 4.03× faster |
| broadcast shapes | 3 elements | 1,434.5 | 355.5 | 4.04× faster |
| Array method: sum | 3 elements | 672.5 | 166.6 | 4.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,750.5 | 3,400.0 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,059.8 | 261.8 | 4.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,050.0 | 1,000.0 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 812.2 | 200.2 | 4.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.5 | 3,500.0 | 4.06× faster |
| bitwise or | 1,024 elements | 1,777.7 | 438.1 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,000.0 | 3,200.0 | 4.06× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,955.0 | 480.0 | 4.07× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| diff | 1,024 elements | 3,574.0 | 875.0 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,050.0 | 500.0 | 4.10× faster |
| moveaxis | 16 × 64 | 3,512.5 | 851.0 | 4.13× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,890.1 | 2,390.0 | 4.14× faster |
| linalg.det | 32 × 32 | 10,695.1 | 2,583.2 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| linspace: dtype=int64 | 512 samples | 8,520.1 | 2,055.1 | 4.15× faster |
| vecdot | 3 elements | 734.0 | 177.0 | 4.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,420.1 | 340.0 | 4.18× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,375.1 | 2,230.0 | 4.20× faster |
| moveaxis | 1 × 3 | 3,599.0 | 855.0 | 4.21× faster |
| cumsum | 1,024 elements | 4,579.1 | 1,087.0 | 4.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,650.0 | 3,000.0 | 4.22× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,580.2 | 2,505.0 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,100.0 | 3,100.0 | 4.23× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 785.1 | 185.7 | 4.23× faster |
| full like | 1,024 elements | 1,336.0 | 315.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: searchsorted right | 512 elements | 1,320.0 | 310.0 | 4.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,150.0 | 4.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,615.1 | 1,080.0 | 4.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 3,600.0 | 4.28× faster |
| determinant | 32 × 32 | 12,016.1 | 2,806.9 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,000.0 | 700.0 | 4.29× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,420.0 | 330.0 | 4.30× faster |
| ix  | 1,024 elements | 3,142.6 | 730.0 | 4.30× faster |
| Output reuse: sum | 512 × 3, float64 | 9,135.1 | 2,120.0 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as left operand | 810.2 | 187.9 | 4.31× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 808.5 | 187.4 | 4.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,200.5 | 4.33× faster |
| 2D vector subtraction | existing row, tuple as right operand | 795.6 | 183.6 | 4.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,600.5 | 3,600.0 | 4.33× faster |
| 2D vector addition | existing row, tuple as left operand | 807.5 | 186.2 | 4.34× faster |
| interp.unordered | 1,024 elements | 59,590.7 | 13,731.7 | 4.34× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,390.0 | 320.0 | 4.34× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,050.5 | 700.0 | 4.36× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,860.1 | 885.0 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 825.8 | 189.3 | 4.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,400.0 | 3,300.0 | 4.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 783.7 | 179.5 | 4.37× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,750.0 | 400.0 | 4.38× faster |
| 2D vector addition | existing row, tuple as right operand | 806.2 | 184.2 | 4.38× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,700.0 | 4.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,001.0 | 3,400.0 | 4.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,950.5 | 1,800.0 | 4.42× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 837.3 | 189.3 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.5 | 700.0 | 4.43× faster |
| fabs | 1,024 elements | 1,829.5 | 412.5 | 4.44× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 802.3 | 180.8 | 4.44× faster |
| 3D vector addition | existing row, tuple as right operand | 831.5 | 186.7 | 4.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 32,530.4 | 7,300.1 | 4.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,900.0 | 650.0 | 4.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,620.1 | 810.0 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as left operand | 843.8 | 188.8 | 4.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 3,400.0 | 4.47× faster |
| 3D vector addition | existing row, tuple as left operand | 849.4 | 189.9 | 4.47× faster |
| all | 1,024 elements | 3,032.1 | 677.6 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as right operand | 830.1 | 184.8 | 4.49× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 829.4 | 184.6 | 4.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,350.0 | 300.0 | 4.50× faster |
| ix  | 3 elements | 3,159.9 | 702.1 | 4.50× faster |
| expand dims | 1,024 elements | 2,110.5 | 468.0 | 4.51× faster |
| amax | 1,024 elements | 2,080.1 | 460.8 | 4.51× faster |
| identity | 32 × 32 | 2,474.5 | 545.0 | 4.54× faster |
| hstack | 1,024 elements | 2,496.3 | 549.7 | 4.54× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,650.5 | 800.0 | 4.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| amin | 1,024 elements | 2,075.9 | 452.9 | 4.58× faster |
| deg2rad | 1,024 elements | 1,827.7 | 398.4 | 4.59× faster |
| full | 3 elements | 791.5 | 172.5 | 4.59× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,785.1 | 2,130.0 | 4.59× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,350.0 | 510.0 | 4.61× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,900.1 | 2,360.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,135.0 | 460.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| unique: return counts | 512 elements | 15,250.2 | 3,275.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 750.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| take | 3 elements | 1,310.0 | 280.5 | 4.67× faster |
| Arguments: searchsorted right | 8 elements | 1,310.0 | 280.0 | 4.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,305.0 | 920.0 | 4.68× faster |
| 2D vector cross product | pre-existing rows | 532.0 | 113.4 | 4.69× faster |
| diff | 3 elements | 2,744.0 | 583.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.5 | 700.0 | 4.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,340.1 | 920.0 | 4.72× faster |
| Arguments: index range | 8 × 3, float64 | 3,120.1 | 660.0 | 4.73× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,605.1 | 550.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.5 | 1,200.0 | 4.75× faster |
| identity | 2 × 2 | 2,043.0 | 429.5 | 4.76× faster |
| indices | 32 × 32 | 4,028.0 | 846.0 | 4.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,350.0 | 700.0 | 4.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,930.0 | 820.0 | 4.79× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,280.1 | 890.0 | 4.81× faster |
| zeros like: dtype=bool | 8 elements | 1,255.0 | 260.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,450.0 | 300.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,900.5 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,050.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,840.1 | 790.0 | 4.86× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,810.1 | 1,400.1 | 4.86× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,630.0 | 540.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Array method: all | 3 elements | 1,317.1 | 269.7 | 4.88× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,300.0 | 470.1 | 4.89× faster |
| radians | 1,024 elements | 1,840.9 | 376.1 | 4.89× faster |
| expand dims | 3 elements | 2,079.0 | 423.0 | 4.91× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.5 | 600.0 | 4.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.5 | 600.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.5 | 1,400.0 | 4.93× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,430.0 | 290.0 | 4.93× faster |
| full like | 3 elements | 998.0 | 202.0 | 4.94× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,780.1 | 765.0 | 4.94× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,200.0 | 5,300.0 | 4.94× faster |
| repeat | 3 elements | 1,152.0 | 232.5 | 4.95× faster |
| Output reuse: std | 512 × 3, float64 | 31,615.3 | 6,380.1 | 4.96× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,800.1 | 565.0 | 4.96× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,720.1 | 750.0 | 4.96× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,150.5 | 5,250.5 | 4.98× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,540.1 | 710.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 650.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 1,500.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.5 | 1,500.0 | 5.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,410.0 | 680.0 | 5.01× faster |
| ones | 1,024 elements | 1,427.7 | 284.5 | 5.02× faster |
| Arguments: unique equal nan | 512 elements | 13,910.2 | 2,770.1 | 5.02× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,550.0 | 1,100.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| Output reuse: var | 512 × 3, float64 | 30,250.3 | 5,960.1 | 5.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,300.0 | 650.0 | 5.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| unique: return index | 512 elements | 15,105.1 | 2,970.1 | 5.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,955.2 | 2,930.1 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.5 | 1,400.0 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.0 | 1,100.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,280.1 | 830.0 | 5.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 950.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.5 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,690.4 | 6,130.0 | 5.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,515.4 | 6,060.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,650.0 | 700.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,010.1 | 1,715.0 | 5.25× faster |
| Arguments: std correction | 512 × 3, float64 | 31,185.3 | 5,935.1 | 5.25× faster |
| inner | 3 elements | 836.0 | 158.5 | 5.27× faster |
| cross | 1,024 × 3 | 32,236.4 | 6,105.5 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,070.2 | 3,790.0 | 5.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,295.0 | 810.0 | 5.30× faster |
| operator.matmul | 3 elements | 778.0 | 146.5 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,575.3 | 5,715.0 | 5.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,750.5 | 700.0 | 5.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 650.0 | 5.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 650.0 | 5.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,850.0 | 900.0 | 5.39× faster |
| zeros like: dtype=float | 8 elements | 1,240.0 | 230.0 | 5.39× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,275.1 | 1,530.0 | 5.41× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,300.0 | 610.0 | 5.41× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,330.0 | 430.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,050.0 | 5.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 900.0 | 5.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,100.0 | 5.45× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,640.1 | 1,400.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,550.0 | 1,200.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 1,350.0 | 5.48× faster |
| array | 1,024 elements | 28,872.3 | 5,254.5 | 5.49× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,300.0 | 5.54× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,460.1 | 1,520.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,800.0 | 1,400.0 | 5.57× faster |
| Arguments: var dtype | 512 × 3, float64 | 31,240.4 | 5,600.0 | 5.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,350.5 | 600.0 | 5.58× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,350.5 | 600.0 | 5.58× faster |
| Arguments: var correction | 512 × 3, float64 | 30,220.3 | 5,410.1 | 5.59× faster |
| outer | 3 elements | 2,136.0 | 381.5 | 5.60× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,650.0 | 650.0 | 5.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 1,300.0 | 5.62× faster |
| zeros like: dtype=int | 8 elements | 1,350.0 | 240.0 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.5 | 1,100.0 | 5.64× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,700.5 | 4,200.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,150.0 | 5.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,350.0 | 1,300.0 | 5.65× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,920.1 | 870.0 | 5.66× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,510.1 | 620.0 | 5.66× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.5 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,300.0 | 5.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,300.0 | 5.69× faster |
| zeros like: dtype=float | 512 elements | 1,595.0 | 280.0 | 5.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.5 | 1,000.0 | 5.70× faster |
| zeros like: dtype=bool | 512 elements | 1,430.0 | 250.0 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| ones like | 1,024 elements | 1,761.0 | 307.0 | 5.74× faster |
| zeros like: dtype=int | 512 elements | 1,610.0 | 280.0 | 5.75× faster |
| broadcast to | 3 elements | 3,187.5 | 553.5 | 5.76× faster |
| Array method: mean | 1,024 elements | 3,347.0 | 580.0 | 5.77× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,970.2 | 3,445.1 | 5.80× faster |
| meshgrid | two 32-element vectors | 18,389.2 | 3,157.5 | 5.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 69,095.7 | 11,775.1 | 5.87× faster |
| ravel multi index | 1,024 elements | 5,095.6 | 868.0 | 5.87× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,000.0 | 5.90× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,630.1 | 615.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.5 | 550.0 | 5.91× faster |
| random.uniform | 3 elements | 1,921.5 | 325.0 | 5.91× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 63,480.7 | 10,690.1 | 5.94× faster |
| Output reuse: mean | 512 × 3, float64 | 12,615.2 | 2,110.0 | 5.98× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,530.0 | 590.0 | 5.98× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 200.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 200.0 | 6.00× faster |
| dot | 3 elements | 673.0 | 111.4 | 6.04× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 70,345.7 | 11,600.1 | 6.06× faster |
| ones | 3 elements | 999.7 | 164.4 | 6.08× faster |
| broadcast to | 1,024 elements | 3,259.5 | 534.5 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,830.0 | 300.0 | 6.10× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,000.5 | 3,600.0 | 6.11× faster |
| clip | 1,024 elements | 3,387.3 | 552.8 | 6.13× faster |
| sum | 1,024 elements | 2,144.2 | 349.1 | 6.14× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,700.1 | 1,250.0 | 6.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Output reuse: ptp | 512 × 3, float64 | 35,860.4 | 5,790.0 | 6.19× faster |
| 2D vector dot product | pre-existing rows | 683.7 | 110.3 | 6.20× faster |
| Output reuse: prod | 512 × 3, float64 | 8,955.1 | 1,430.0 | 6.26× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,820.0 | 290.0 | 6.28× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,445.0 | 230.0 | 6.28× faster |
| ptp | 3 elements | 2,252.5 | 354.0 | 6.36× faster |
| 3D vector dot product | pre-existing rows | 700.8 | 109.5 | 6.40× faster |
| Arguments: interp period | 8 elements | 10,790.1 | 1,665.1 | 6.48× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 200.0 | 6.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,625.7 | 9,875.1 | 6.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 900.0 | 6.56× faster |
| Array protocol: contains | 1,024 int64 elements | 2,397.9 | 365.5 | 6.56× faster |
| Array method: mean | 3 elements | 2,815.5 | 426.5 | 6.60× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,150.0 | 780.0 | 6.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,295.0 | 800.0 | 6.62× faster |
| meshgrid | two 3-element vectors | 16,476.2 | 2,482.0 | 6.64× faster |
| argmax | 3 elements | 1,369.5 | 206.0 | 6.65× faster |
| linspace: dtype=float64 | 512 samples | 6,850.0 | 1,030.0 | 6.65× faster |
| searchsorted | 3 elements | 1,210.5 | 180.5 | 6.71× faster |
| argsort | 3 elements, non-monotonic | 1,575.0 | 234.5 | 6.72× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,195.1 | 1,070.0 | 6.72× faster |
| isneginf | 3 elements | 1,389.5 | 204.5 | 6.79× faster |
| 2D vector squared length | pre-existing rows | 726.2 | 106.2 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,800.5 | 700.0 | 6.86× faster |
| 3D vector squared length | pre-existing rows | 731.6 | 106.6 | 6.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| Output reuse: amax | 512 × 3, float64 | 18,670.2 | 2,710.0 | 6.89× faster |
| squared length | 3 elements | 734.1 | 105.9 | 6.93× faster |
| ones like | 3 elements | 1,396.0 | 199.0 | 7.02× faster |
| argmin | 3 elements | 1,480.5 | 210.5 | 7.03× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,840.0 | 260.0 | 7.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,550.0 | 500.0 | 7.10× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,385.2 | 2,020.0 | 7.12× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,910.1 | 970.0 | 7.12× faster |
| hstack | 3 elements | 1,727.3 | 240.7 | 7.18× faster |
| around | 3 elements | 1,473.0 | 205.0 | 7.19× faster |
| Output reuse: prod | 8 × 3, float64 | 2,230.0 | 310.0 | 7.19× faster |
| Output reuse: amin | 512 × 3, float64 | 18,270.2 | 2,530.0 | 7.22× faster |
| linspace: dtype=bool | 512 samples | 7,880.1 | 1,090.0 | 7.23× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,460.0 | 340.0 | 7.24× faster |
| argwhere | 1,024 elements | 6,502.7 | 891.5 | 7.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,800.0 | 650.0 | 7.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: sum | 8 × 3, float64 | 2,370.1 | 320.1 | 7.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,200.0 | 700.0 | 7.43× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,020.1 | 270.0 | 7.48× faster |
| zeros like | 1,024 elements | 1,553.2 | 207.1 | 7.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,330.1 | 710.0 | 7.51× faster |
| zeros like | 3 elements | 1,147.6 | 151.5 | 7.57× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,030.0 | 400.0 | 7.58× faster |
| std | 1,024 elements | 13,629.2 | 1,785.5 | 7.63× faster |
| Output reuse: amin | 8 × 3, float64 | 2,530.1 | 330.0 | 7.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,301.0 | 1,600.0 | 7.69× faster |
| diagflat | 32 elements | 5,143.6 | 668.5 | 7.69× faster |
| linspace: endpoint=False | 512 samples | 5,790.1 | 750.0 | 7.72× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,780.0 | 230.0 | 7.74× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 450.0 | 7.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,800.0 | 1,900.0 | 7.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 400.0 | 7.88× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,285.0 | 670.0 | 7.89× faster |
| linspace: dtype=int64 | 8 samples | 7,085.1 | 890.0 | 7.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,105.1 | 1,010.0 | 8.02× faster |
| Output reuse: amax | 8 × 3, float64 | 2,650.0 | 330.0 | 8.03× faster |
| Array protocol: repr | 1,024 int64 elements | 46,050.5 | 5,670.1 | 8.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 400.0 | 8.12× faster |
| interp.periodic | 3 elements | 12,361.1 | 1,517.0 | 8.15× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,535.2 | 1,155.0 | 8.26× faster |
| Output reuse: all | 8 × 3, float64 | 2,480.0 | 300.0 | 8.27× faster |
| linspace: retstep=True | 512 samples | 6,560.1 | 790.0 | 8.30× faster |
| determinant | 3 × 3 | 3,260.3 | 390.4 | 8.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,200.0 | 1,700.0 | 8.35× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,865.1 | 700.0 | 8.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,210.0 | 740.0 | 8.39× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,960.4 | 3,450.0 | 8.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,200.0 | 500.0 | 8.40× faster |
| prod | 3 elements | 1,658.5 | 197.0 | 8.42× faster |
| indices | 2 × 2 | 2,853.0 | 337.0 | 8.47× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| round | 3 elements | 1,411.6 | 166.0 | 8.50× faster |
| isclose | 1,024 elements | 21,783.7 | 2,550.0 | 8.54× faster |
| linspace | 1,024 elements | 7,003.6 | 818.8 | 8.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,550.5 | 1,700.0 | 8.56× faster |
| isposinf | 3 elements | 1,754.0 | 204.5 | 8.58× faster |
| Output reuse: any | 8 × 3, float64 | 2,495.1 | 290.0 | 8.60× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,900.1 | 440.0 | 8.86× faster |
| cumsum | 3 elements | 2,000.0 | 222.5 | 8.99× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,070.0 | 230.0 | 9.00× faster |
| Arguments: unique options | 512 elements | 35,405.4 | 3,915.0 | 9.04× faster |
| tile | 1,024 elements | 4,672.1 | 493.0 | 9.48× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,255.1 | 1,185.1 | 9.50× faster |
| mean | 1,024 elements | 3,895.0 | 407.0 | 9.57× faster |
| unique: return index | 8 elements | 6,105.1 | 635.0 | 9.61× faster |
| unique: return index, return counts, return inverse | 512 elements | 36,205.4 | 3,760.1 | 9.63× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,300.0 | 650.0 | 9.69× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,545.1 | 260.0 | 9.79× faster |
| diagflat | 3 elements | 4,969.6 | 506.0 | 9.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 1,500.0 | 9.87× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,175.1 | 620.0 | 9.96× faster |
| clip | 3 elements | 2,628.9 | 262.4 | 10.02× faster |
| cumprod | 3 elements | 1,879.8 | 187.2 | 10.04× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,550.0 | 250.0 | 10.20× faster |
| amax | 3 elements | 1,732.9 | 168.4 | 10.29× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,470.0 | 240.0 | 10.29× faster |
| nansum | 1,024 elements, finite/NaN | 8,614.1 | 831.5 | 10.36× faster |
| sum | 3 elements | 1,779.0 | 170.7 | 10.42× faster |
| any | 3 elements | 2,531.5 | 242.0 | 10.46× faster |
| linalg.det | 3 × 3 | 3,245.9 | 309.7 | 10.48× faster |
| squared distance | 3 elements | 1,236.8 | 117.7 | 10.51× faster |
| amin | 3 elements | 1,756.6 | 167.0 | 10.52× faster |
| linspace: dtype=float64 | 8 samples | 6,330.1 | 600.0 | 10.55× faster |
| linspace: retstep=True | 8 samples | 5,705.1 | 540.0 | 10.57× faster |
| 3D vector squared distance | pre-existing rows | 1,249.2 | 117.6 | 10.62× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,730.0 | 350.0 | 10.66× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,950.5 | 2,800.0 | 10.70× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 29,000.0 | 2,700.0 | 10.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,000.0 | 1,300.0 | 10.77× faster |
| linspace: dtype=bool | 8 samples | 6,695.1 | 620.0 | 10.80× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,810.0 | 260.0 | 10.81× faster |
| Output reuse: all | 512 × 3, float64 | 8,790.1 | 810.0 | 10.85× faster |
| 2D vector squared distance | pre-existing rows | 1,269.9 | 115.6 | 10.99× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,300.0 | 1,300.0 | 11.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,655.0 | 330.0 | 11.08× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 59,710.6 | 5,370.0 | 11.12× faster |
| linspace: endpoint=False | 8 samples | 5,080.1 | 450.0 | 11.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,295.3 | 2,290.0 | 11.48× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,020.8 | 5,620.1 | 11.57× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 66,930.7 | 5,685.1 | 11.77× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,240.0 | 190.0 | 11.79× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,500.7 | 5,040.1 | 11.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 26,815.2 | 2,270.1 | 11.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,355.7 | 5,355.1 | 11.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.0 | 1,200.0 | 11.83× faster |
| 3D vector distance | pre-existing rows | 2,135.1 | 179.8 | 11.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,360.7 | 5,330.0 | 11.89× faster |
| allclose | 1,024 elements | 25,315.3 | 2,123.5 | 11.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 27,585.3 | 2,310.0 | 11.94× faster |
| any | 1,024 elements | 2,962.5 | 247.5 | 11.97× faster |
| distance | 3 elements | 2,168.7 | 180.1 | 12.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,500.0 | 1,200.0 | 12.08× faster |
| 2D vector distance | pre-existing rows | 2,163.6 | 179.0 | 12.09× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,730.0 | 390.0 | 12.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,600.5 | 1,200.0 | 12.17× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,430.7 | 5,270.1 | 12.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,700.0 | 1,200.0 | 12.25× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,105.7 | 5,155.1 | 12.44× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,865.1 | 390.0 | 12.47× faster |
| Output reuse: any | 512 × 3, float64 | 8,135.1 | 650.0 | 12.52× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,360.0 | 260.0 | 12.92× faster |
| linalg.norm | 3 elements | 1,605.3 | 123.9 | 12.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,650.5 | 1,200.0 | 13.04× faster |
| 2D vector length (norm) | pre-existing rows | 1,631.5 | 124.6 | 13.09× faster |
| all | 3 elements | 2,502.5 | 190.2 | 13.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,800.0 | 1,200.0 | 13.17× faster |
| mean | 3 elements | 3,288.0 | 244.5 | 13.45× faster |
| 3D vector length (norm) | pre-existing rows | 1,677.5 | 123.8 | 13.55× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,975.1 | 290.0 | 13.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 1,100.0 | 14.09× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 22,140.2 | 1,540.0 | 14.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,950.0 | 1,100.0 | 14.50× faster |
| nansum | 3 elements, finite/NaN | 5,130.6 | 351.5 | 14.60× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,370.0 | 230.0 | 14.65× faster |
| unravel index | 1,024 elements | 14,907.2 | 1,014.5 | 14.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| Output reuse: mean | 8 × 3, float64 | 5,140.0 | 330.0 | 15.58× faster |
| normalize | 3 elements | 2,486.9 | 152.9 | 16.26× faster |
| argwhere | 3 elements | 3,075.3 | 186.7 | 16.47× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,965.1 | 240.0 | 16.52× faster |
| Output reuse: var | 8 × 3, float64 | 11,410.2 | 690.0 | 16.54× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 347,968.7 | 20,335.2 | 17.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,900.5 | 400.0 | 17.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,900.0 | 800.0 | 17.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,900.5 | 800.0 | 17.38× faster |
| 3D vector normalization | pre-existing rows | 2,685.9 | 154.0 | 17.44× faster |
| linspace | 3 elements | 5,636.5 | 321.9 | 17.51× faster |
| 2D vector normalization | pre-existing rows | 2,749.3 | 156.7 | 17.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,050.0 | 800.0 | 17.56× faster |
| roll | 1,024 elements | 9,947.6 | 564.5 | 17.62× faster |
| nanmax | 3 elements, finite/NaN | 3,321.0 | 183.0 | 18.15× faster |
| tile | 3 elements | 4,078.0 | 223.0 | 18.29× faster |
| Output reuse: std | 8 × 3, float64 | 12,270.2 | 670.0 | 18.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.5 | 800.0 | 18.38× faster |
| nanmin | 3 elements, finite/NaN | 3,281.5 | 178.0 | 18.44× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,200.1 | 330.0 | 18.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,050.0 | 800.0 | 18.81× faster |
| Array protocol: contains | 3 int64 elements | 1,900.3 | 100.7 | 18.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 800.0 | 18.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 800.0 | 18.88× faster |
| unique: axis=0, return counts | 512 × 2 | 242,872.7 | 12,560.1 | 19.34× faster |
| random.randint | 3 elements | 7,521.6 | 376.5 | 19.98× faster |
| roll | 3 elements | 9,160.1 | 456.0 | 20.09× faster |
| unique: axis=0, return index | 512 × 2 | 257,112.8 | 12,155.1 | 21.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,700.0 | 600.0 | 21.17× faster |
| Arguments: unique equal nan | 8 elements | 11,520.1 | 540.0 | 21.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 600.0 | 21.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,855.1 | 550.1 | 21.55× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 278,033.0 | 12,810.1 | 21.70× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,110.3 | 920.0 | 21.86× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,770.7 | 2,725.0 | 22.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,400.5 | 600.0 | 22.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,550.0 | 600.0 | 22.58× faster |
| Arguments: var correction | 8 × 3, float64 | 11,600.2 | 510.0 | 22.75× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,680.6 | 2,665.0 | 23.14× faster |
| unique: return counts | 8 elements | 11,785.2 | 500.0 | 23.57× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,290.1 | 520.0 | 23.63× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,485.7 | 2,620.0 | 23.85× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,440.7 | 2,610.0 | 23.92× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,590.1 | 470.0 | 24.66× faster |
| Arguments: std correction | 8 × 3, float64 | 12,205.1 | 490.0 | 24.91× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,190.1 | 480.0 | 25.40× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,600.0 | 600.0 | 26.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,900.0 | 600.0 | 26.50× faster |
| unique | 3 elements | 9,100.0 | 339.3 | 26.82× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,955.6 | 2,180.1 | 27.04× faster |
| Arguments: unique options | 8 elements | 23,580.3 | 850.0 | 27.74× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 59,270.6 | 2,100.0 | 28.22× faster |
| unique: return index, return counts, return inverse | 8 elements | 23,740.2 | 840.0 | 28.26× faster |
| unique with inverse indices | 8 elements, float64, reversed | 17,500.5 | 600.0 | 29.17× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,130.6 | 1,920.0 | 29.23× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,800.0 | 600.0 | 29.67× faster |
| isclose | 3 elements | 17,692.2 | 577.0 | 30.66× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,655.6 | 1,870.0 | 31.90× faster |
| std | 3 elements | 11,664.1 | 327.0 | 35.67× faster |
| allclose | 3 elements | 20,609.7 | 362.0 | 56.93× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 57,210.6 | 975.0 | 58.68× faster |
| unique: axis=0, return index | 8 × 2 | 45,885.5 | 710.0 | 64.63× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 65,175.7 | 920.0 | 70.84× faster |
| unique: axis=0, return counts | 8 × 2 | 53,975.6 | 730.0 | 73.94× faster |
| 3D vector cross product | pre-existing rows | 22,266.2 | 163.7 | 136.02× faster |
| cross | 3 elements | 23,389.3 | 162.6 | 143.85× faster |
| Array protocol: repr | 3 int64 elements | 32,472.3 | 168.2 | 193.06× faster |
| coplanar | 4 points | 31,340.3 | 83.0 | 377.59× faster |
| coplanar | 1,024 points | 1,303,167.0 | 1,610.0 | 809.42× faster |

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

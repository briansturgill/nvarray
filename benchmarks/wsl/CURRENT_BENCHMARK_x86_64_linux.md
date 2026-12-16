# nvarray full benchmark (x86_64, linux)

**2026-12-15 17:59 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1946/1997**
Median nvarray vs NumPy: **2.59× faster** · Average nvarray vs NumPy: **4.79× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,140.2 | 19,870.3 | 1.51× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,000.2 | 20,740.3 | 1.48× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,370.1 | 16,315.3 | 1.43× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 726.5 | 925.7 | 1.27× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 718.2 | 910.0 | 1.27× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 718.6 | 909.4 | 1.27× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 722.1 | 909.8 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,000.0 | 21,400.0 | 1.26× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,350.5 | 18,900.0 | 1.23× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,500.0 | 18,900.0 | 1.22× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,401.0 | 20,900.0 | 1.20× slower |
| right shift **NumPy wins** | 1,024 elements | 897.7 | 1,074.6 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,800.0 | 21,100.0 | 1.19× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,800.0 | 18,701.0 | 1.18× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 764.1 | 903.4 | 1.18× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,200.0 | 2,600.0 | 1.18× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,164.1 | 7,181.1 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,000.0 | 20,801.0 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,500.5 | 17,900.0 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,600.0 | 19,101.0 | 1.15× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 769.3 | 885.0 | 1.15× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 761.6 | 875.9 | 1.15× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 23,001.0 | 26,301.0 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,300.0 | 18,600.0 | 1.14× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 902.0 | 1,028.4 | 1.14× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 758.4 | 864.3 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,401.0 | 18,600.0 | 1.13× slower |
| vecdot **NumPy wins** | 1,024 elements | 845.5 | 957.5 | 1.13× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 530.0 | 600.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 23,000.0 | 26,000.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 23,700.0 | 26,100.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,601.0 | 25,900.0 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,750.5 | 18,300.0 | 1.09× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,710.2 | 17,985.2 | 1.08× slower |
| divide **NumPy wins** | 1,024 elements | 972.0 | 1,031.8 | 1.06× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,550.0 | 1,645.0 | 1.06× slower |
| true divide **NumPy wins** | 1,024 elements | 977.4 | 1,022.7 | 1.05× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 24,600.0 | 25,701.0 | 1.04× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 540.0 | 560.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 120.0 | 124.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 117.5 | 121.0 | 1.03× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 555.1 | 570.0 | 1.03× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 659.9 | 676.8 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 120.5 | 123.5 | 1.02× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 540.0 | 550.0 | 1.02× slower |
| Output reuse: log1p **NumPy wins** | 8 × 3, float64 | 560.0 | 570.0 | 1.02× slower |
| isfinite **NumPy wins** | 1,024 elements | 698.5 | 704.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.5 | 121.0 | 1.00× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 696.9 | 698.4 | 1.00× slower |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,900.0 | same speed |
| Output reuse: exp | 8 × 3, float64 | 540.0 | 540.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 81.1 | 80.9 | 1.00× faster |
| bincount | 1,024 elements | 1,335.5 | 1,331.0 | 1.00× faster |
| Array method: transpose | 1,024 elements | 286.5 | 283.5 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 82.5 | 81.3 | 1.01× faster |
| fmin | 1,024 elements | 865.5 | 851.5 | 1.02× faster |
| greater equal | 1,024 elements | 632.4 | 618.1 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 22,285.3 | 21,715.3 | 1.03× faster |
| fmax | 1,024 elements | 849.0 | 827.0 | 1.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 3,600.0 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 141,540.4 | 136,833.3 | 1.03× faster |
| Array method: tolist | 3 elements | 214.2 | 206.4 | 1.04× faster |
| Array method: tolist | 1,024 elements | 25,806.8 | 24,772.3 | 1.04× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,750.5 | 3,600.0 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,450.1 | 2,350.0 | 1.04× faster |
| Output reuse: isinf | 512 × 3, float64 | 800.0 | 760.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 116,443.0 | 110,614.0 | 1.05× faster |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| power | 1,024 elements | 14,748.7 | 13,915.2 | 1.06× faster |
| Output reuse: arcsin | 8 × 3, float64 | 595.0 | 560.0 | 1.06× faster |
| integer operator.equal | 1,024 elements, int64 | 698.2 | 656.5 | 1.06× faster |
| left shift | 1,024 elements | 888.8 | 834.6 | 1.06× faster |
| logical not | 1,024 elements | 1,188.8 | 1,115.8 | 1.07× faster |
| trunc | 3 elements | 455.5 | 426.0 | 1.07× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 21,420.3 | 20,000.3 | 1.07× faster |
| Output reuse: degrees | 8 × 3, float64 | 450.0 | 420.0 | 1.07× faster |
| pow | 1,024 elements | 14,800.7 | 13,780.2 | 1.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,200.0 | 1.08× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 175.0 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 277.5 | 255.5 | 1.09× faster |
| divmod | 1,024 elements | 10,102.6 | 9,291.9 | 1.09× faster |
| Output reuse: log10 | 8 × 3, float64 | 610.0 | 560.0 | 1.09× faster |
| Array method: reshape | 1,024 elements | 267.4 | 244.4 | 1.09× faster |
| fmin.different | 1,024 elements | 797.5 | 727.5 | 1.10× faster |
| integer operator.not equal | 1,024 elements, int64 | 738.9 | 670.5 | 1.10× faster |
| floor divide | 3 elements | 439.3 | 397.5 | 1.11× faster |
| Array method: tobytes | 3 elements | 159.1 | 143.9 | 1.11× faster |
| pow | 3 elements | 451.2 | 406.6 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 358.5 | 322.5 | 1.11× faster |
| Array method: transpose | 3 elements | 316.0 | 284.0 | 1.11× faster |
| operator.left shift | 1,024 elements | 830.2 | 744.5 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 113,638.5 | 101,781.9 | 1.12× faster |
| power | 3 elements | 457.9 | 408.4 | 1.12× faster |
| random.uniform | 1,024 elements | 8,196.6 | 7,288.1 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,541.2 | 2,240.6 | 1.13× faster |
| floor divide | 1,024 elements | 8,905.1 | 7,726.7 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 89,135.7 | 77,008.0 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 15,300.0 | 13,200.0 | 1.16× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 180.0 | 1.17× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,500.0 | 1,285.0 | 1.17× faster |
| mod | 3 elements | 436.4 | 373.7 | 1.17× faster |
| remainder | 3 elements | 435.0 | 371.5 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 453.5 | 387.0 | 1.17× faster |
| Output reuse: sinh | 8 × 3, float64 | 670.0 | 570.0 | 1.18× faster |
| Output reuse: isnan | 512 × 3, float64 | 730.1 | 620.0 | 1.18× faster |
| Output reuse: cos | 8 × 3, float64 | 520.0 | 440.0 | 1.18× faster |
| remainder | 1,024 elements | 7,805.3 | 6,600.7 | 1.18× faster |
| mod | 1,024 elements | 7,803.9 | 6,581.3 | 1.19× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 910.0 | 1.19× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,510.1 | 1,270.0 | 1.19× faster |
| interp | 1,024 elements | 6,362.6 | 5,339.1 | 1.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,950.5 | 3,300.0 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| square | 3 elements | 419.0 | 348.0 | 1.20× faster |
| subtract | 1,024 elements | 737.9 | 612.4 | 1.20× faster |
| Output reuse: not equal | 512 × 3, float64 | 940.0 | 780.0 | 1.21× faster |
| Output reuse: floor divide | 8 × 3, float64 | 810.1 | 670.0 | 1.21× faster |
| Output reuse: equal | 512 × 3, float64 | 940.0 | 770.0 | 1.22× faster |
| Output reuse: less | 512 × 3, float64 | 940.0 | 770.0 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 247.0 | 202.0 | 1.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,770.1 | 3,890.1 | 1.23× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,460.0 | 1,190.0 | 1.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 950.0 | 770.0 | 1.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 950.0 | 770.0 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 670.0 | 1.24× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 450.0 | 1.24× faster |
| Output reuse: signbit | 512 × 3, float64 | 710.0 | 570.0 | 1.25× faster |
| less equal | 1,024 elements | 618.1 | 496.0 | 1.25× faster |
| Array method: reshape | 3 elements | 268.3 | 215.2 | 1.25× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,410.0 | 1,130.0 | 1.25× faster |
| less | 1,024 elements | 610.2 | 488.3 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: greater | 512 × 3, float64 | 965.0 | 770.0 | 1.25× faster |
| maximum | 1,024 elements | 773.3 | 617.0 | 1.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,540.0 | 3,610.1 | 1.26× faster |
| Output reuse: sin | 8 × 3, float64 | 555.1 | 440.0 | 1.26× faster |
| not equal | 1,024 elements | 646.5 | 509.1 | 1.27× faster |
| equal | 1,024 elements | 638.1 | 499.8 | 1.28× faster |
| isinf | 1,024 elements | 680.5 | 533.0 | 1.28× faster |
| greater | 1,024 elements | 676.0 | 528.3 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: trunc | 512 × 3, float64 | 940.1 | 730.0 | 1.29× faster |
| Output reuse: tan | 8 × 3, float64 | 580.0 | 450.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,986.5 | 2,309.3 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,730.0 | 1,330.0 | 1.30× faster |
| Output reuse: arccos | 8 × 3, float64 | 600.0 | 460.0 | 1.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 1,300.0 | 1.31× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,350.0 | 1,030.0 | 1.31× faster |
| Output reuse: remainder | 8 × 3, float64 | 800.1 | 610.0 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 160.0 | 1.31× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,070.0 | 4,595.0 | 1.32× faster |
| Array method: ravel | 1,024 elements | 192.9 | 145.1 | 1.33× faster |
| isnan | 1,024 elements | 600.5 | 450.5 | 1.33× faster |
| add | 1,024 elements | 755.7 | 566.9 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 440.0 | 330.0 | 1.33× faster |
| Output reuse: square | 512 × 3, float64 | 920.0 | 690.0 | 1.33× faster |
| nvarray | 3 elements | 192.9 | 144.4 | 1.34× faster |
| logical and | 1,024 elements | 1,677.5 | 1,254.7 | 1.34× faster |
| Array method: ravel | 3 elements | 193.1 | 144.3 | 1.34× faster |
| Array method: flatten | 3 elements | 293.2 | 218.7 | 1.34× faster |
| Output reuse: sign | 512 × 3, float64 | 1,730.0 | 1,280.0 | 1.35× faster |
| trunc | 1,024 elements | 793.5 | 584.0 | 1.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,100.0 | 1.36× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,500.0 | 1,100.0 | 1.36× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,235.1 | 3,095.0 | 1.37× faster |
| Output reuse: power | 8 × 3, float64 | 960.0 | 700.0 | 1.37× faster |
| empty | 1,024 elements | 229.0 | 166.6 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,600.2 | 9,850.1 | 1.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,630.0 | 1,180.0 | 1.38× faster |
| logical xor | 1,024 elements | 1,653.1 | 1,195.8 | 1.38× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,270.1 | 1,635.1 | 1.39× faster |
| multiply | 1,024 elements | 803.0 | 577.8 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 780.9 | 561.2 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 775.5 | 556.2 | 1.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 990.1 | 710.0 | 1.39× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| squeeze | 1 × 3 | 353.0 | 251.5 | 1.40× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,650.5 | 2,600.0 | 1.40× faster |
| Array method: copy | 3 elements | 291.4 | 206.3 | 1.41× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 410.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,400.5 | 3,100.0 | 1.42× faster |
| fromiter | 1,024 elements | 21,599.3 | 15,161.7 | 1.42× faster |
| Output reuse: floor | 512 × 3, float64 | 910.0 | 635.0 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,320.2 | 8,595.1 | 1.43× faster |
| Output reuse: divide | 512 × 3, float64 | 1,550.0 | 1,080.0 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 10,810.2 | 7,530.1 | 1.44× faster |
| concatenate | 3 elements | 706.5 | 490.0 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,700.0 | 1.44× faster |
| integer subtract | 1,024 elements, int64 | 705.1 | 487.9 | 1.45× faster |
| Output reuse: ceil | 512 × 3, float64 | 900.0 | 620.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 3,300.0 | 1.45× faster |
| Arguments: transpose axes | 8 × 3, float64 | 640.0 | 440.0 | 1.45× faster |
| integer multiply | 1,024 elements, int64 | 823.3 | 564.7 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| zeros | 3 elements | 243.5 | 166.5 | 1.46× faster |
| fmax | 3 elements | 462.5 | 316.0 | 1.46× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| sqrt | 1,024 elements | 1,168.0 | 797.4 | 1.46× faster |
| float64 | scalar 3 | 195.5 | 133.0 | 1.47× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,070.0 | 725.0 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 2,700.0 | 1.48× faster |
| float64 | scalar 1,024 | 196.5 | 132.5 | 1.48× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 1,100.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,300.0 | 4,200.0 | 1.50× faster |
| Arguments: transpose axes | 512 × 3, float64 | 660.0 | 440.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 490.0 | 325.0 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,450.0 | 3,600.0 | 1.51× faster |
| ceil | 1,024 elements | 720.1 | 475.1 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,710.0 | 2,440.1 | 1.52× faster |
| sqrt out | 512 elements | 890.0 | 585.1 | 1.52× faster |
| integer abs | 1,024 elements, int64 | 707.8 | 464.8 | 1.52× faster |
| flip | 1,024 elements | 585.5 | 384.0 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,175.0 | 770.0 | 1.53× faster |
| signbit | 1,024 elements | 622.0 | 407.5 | 1.53× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,100.0 | 720.0 | 1.53× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,360.0 | 890.0 | 1.53× faster |
| multiply | 3 elements | 415.3 | 270.9 | 1.53× faster |
| where(condition): 1d | 8 elements | 460.0 | 300.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,900.0 | 4,500.0 | 1.53× faster |
| square | 1,024 elements | 753.5 | 490.0 | 1.54× faster |
| degrees | 3 elements | 396.1 | 257.4 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.5 | 1,200.0 | 1.54× faster |
| empty | 3 elements | 219.5 | 142.1 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,160.0 | 750.0 | 1.55× faster |
| Array method: astype | 1,024 elements | 890.3 | 575.6 | 1.55× faster |
| Output reuse: invert | 512 × 3, int64 | 820.0 | 530.0 | 1.55× faster |
| copysign | 3 elements | 418.5 | 270.0 | 1.55× faster |
| flip | 3 elements | 596.0 | 384.5 | 1.55× faster |
| Arguments: bincount weights | 8 elements | 590.0 | 380.0 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| add | 3 elements | 422.3 | 270.5 | 1.56× faster |
| subtract | 3 elements | 421.6 | 269.7 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,300.0 | 2,750.5 | 1.56× faster |
| Array method: prod | 1,024 elements | 2,092.0 | 1,338.0 | 1.56× faster |
| sign | 1,024 elements | 1,295.7 | 828.0 | 1.56× faster |
| Output reuse: isfinite | 512 × 3, float64 | 830.0 | 530.0 | 1.57× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,605.1 | 2,940.1 | 1.57× faster |
| Arguments: empty like shape | 512 × 3, float64 | 510.0 | 325.0 | 1.57× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: take clip | 512 × 3, float64 | 2,750.1 | 1,750.0 | 1.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,405.0 | 1,530.0 | 1.57× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,710.0 | 1,720.1 | 1.58× faster |
| Output reuse: rint | 512 × 3, float64 | 930.0 | 590.0 | 1.58× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,215.1 | 7,740.1 | 1.58× faster |
| random.seed | seed value | 1,669.5 | 1,057.0 | 1.58× faster |
| nvarray | 1,024 elements | 308.5 | 195.1 | 1.58× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,740.1 | 2,990.0 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,230.0 | 775.0 | 1.59× faster |
| array | 3 elements | 368.2 | 231.5 | 1.59× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 1,100.0 | 1.59× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.5 | 2,700.0 | 1.59× faster |
| atleast 1d | 1,024 elements | 365.0 | 229.0 | 1.59× faster |
| atleast 1d | 3 elements | 367.0 | 229.5 | 1.60× faster |
| iterable | 3 elements | 189.5 | 118.5 | 1.60× faster |
| Array method: min | 1,024 elements | 886.7 | 554.2 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 930.0 | 580.0 | 1.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,500.0 | 2,800.0 | 1.61× faster |
| integer operator.multiply | 1,024 elements, int64 | 835.1 | 519.1 | 1.61× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 900.0 | 1.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 900.0 | 1.61× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.5 | 900.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,600.0 | 1.62× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.0 | 470.0 | 1.62× faster |
| iterable | 1,024 elements | 191.0 | 118.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,100.0 | 1.62× faster |
| sin out | 8 elements | 470.0 | 290.0 | 1.62× faster |
| Array method: max | 1,024 elements | 885.6 | 545.2 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| true divide | 3 elements | 401.7 | 247.0 | 1.63× faster |
| concatenate | 1,024 elements | 1,218.5 | 748.5 | 1.63× faster |
| deg2rad | 3 elements | 413.8 | 254.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,700.0 | 1.63× faster |
| Output reuse: isinf | 8 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,500.0 | 920.0 | 1.63× faster |
| minimum | 1,024 elements | 790.8 | 483.9 | 1.63× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 465.0 | 1.63× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,125.8 | 38,620.5 | 1.63× faster |
| take | 1,024 elements | 2,467.0 | 1,509.0 | 1.63× faster |
| hypot | 1,024 elements | 11,901.1 | 7,271.2 | 1.64× faster |
| divide | 3 elements | 408.5 | 249.2 | 1.64× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,725.1 | 7,135.1 | 1.64× faster |
| radians | 3 elements | 389.0 | 236.5 | 1.64× faster |
| fmin | 3 elements | 455.0 | 276.5 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| 3D vector component-wise multiplication | pre-existing rows | 436.7 | 263.8 | 1.66× faster |
| rad2deg | 3 elements | 381.9 | 230.3 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.5 | 600.0 | 1.67× faster |
| Output reuse: invert | 8 × 3, int64 | 435.0 | 260.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,100.0 | 2,450.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 930.0 | 555.1 | 1.68× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,790.9 | 38,625.5 | 1.68× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| var | 1,024 elements | 13,159.2 | 7,804.1 | 1.69× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,130.1 | 670.0 | 1.69× faster |
| floor | 1,024 elements | 802.0 | 474.6 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,400.0 | 2,600.0 | 1.69× faster |
| Output reuse: ceil | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 390.0 | 1.69× faster |
| frombuffer.writable | 1,024 elements | 295.0 | 174.0 | 1.70× faster |
| 3D vector subtraction | pre-existing rows | 445.1 | 262.3 | 1.70× faster |
| 2D vector subtraction | pre-existing rows | 442.3 | 260.6 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,200.0 | 6,000.0 | 1.70× faster |
| frombuffer.writable | 3 elements | 296.0 | 174.0 | 1.70× faster |
| rint | 1,024 elements | 743.5 | 437.0 | 1.70× faster |
| sin | 3 elements | 399.6 | 234.8 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 742.0 | 434.9 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.0 | 5,800.0 | 1.71× faster |
| unique | 1,024 elements | 14,340.7 | 8,382.7 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.5 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.5 | 700.0 | 1.71× faster |
| Output reuse: add | 512 × 3, float64 | 1,150.0 | 670.0 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 910.0 | 530.0 | 1.72× faster |
| integer add | 1,024 elements, int64 | 729.2 | 424.4 | 1.72× faster |
| around.decimals | 1,024 elements | 4,633.6 | 2,694.0 | 1.72× faster |
| Output reuse: stack | 512 × 3, float64 | 7,910.1 | 4,595.1 | 1.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 900.0 | 1.72× faster |
| log1p | 3 elements | 420.5 | 244.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,000.0 | 5,800.0 | 1.72× faster |
| arctan2 | 3 elements | 448.1 | 259.7 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,473.9 | 3,171.8 | 1.73× faster |
| linalg.norm | 1,024 elements | 1,662.3 | 962.4 | 1.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,850.0 | 1.73× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 750.0 | 1.73× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 750.0 | 1.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,830.2 | 6,825.1 | 1.73× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 460.0 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 2,700.0 | 1.74× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,801.0 | 8,500.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,100.0 | 5,800.0 | 1.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 3,100.0 | 1.74× faster |
| log2 | 1,024 elements | 5,780.1 | 3,310.5 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,550.5 | 2,600.0 | 1.75× faster |
| Output reuse: round | 512 × 3, float64 | 1,980.0 | 1,130.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 7,200.0 | 4,100.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| bitwise not | 1,024 elements | 629.2 | 357.5 | 1.76× faster |
| normalize | 1,024 elements | 3,182.7 | 1,807.6 | 1.76× faster |
| round.decimals | 1,024 elements | 4,717.6 | 2,674.0 | 1.76× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 600.0 | 340.0 | 1.76× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,200.0 | 680.0 | 1.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 412.6 | 233.4 | 1.77× faster |
| sqrt out | 8 elements | 460.0 | 260.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 2,600.0 | 1.77× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,150.0 | 650.0 | 1.77× faster |
| var | 3 elements | 11,476.2 | 6,476.6 | 1.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| bitwise and | 1,024 elements | 761.3 | 429.2 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 7,100.0 | 4,000.0 | 1.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,200.0 | 1,800.0 | 1.78× faster |
| zeros | 1,024 elements | 442.2 | 248.4 | 1.78× faster |
| bincount | 3 elements | 407.0 | 228.5 | 1.78× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 550.0 | 1.78× faster |
| integer absolute | 1,024 elements, int64 | 811.5 | 455.2 | 1.78× faster |
| Arguments: fromiter count | 8 Python integers | 910.0 | 510.0 | 1.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,500.0 | 4,200.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| bitwise xor | 1,024 elements | 779.9 | 435.6 | 1.79× faster |
| expm1 | 3 elements | 420.0 | 234.5 | 1.79× faster |
| bitwise invert | 1,024 elements | 684.0 | 380.5 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 3D vector addition | pre-existing rows | 473.5 | 263.0 | 1.80× faster |
| fabs | 3 elements | 436.5 | 242.0 | 1.80× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.0 | 360.0 | 1.81× faster |
| Output reuse: multiply | 8 × 3, float64 | 650.0 | 360.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 3,100.0 | 1.81× faster |
| 2D vector component-wise multiplication | pre-existing rows | 470.8 | 260.6 | 1.81× faster |
| bitwise or | 1,024 elements | 774.7 | 428.8 | 1.81× faster |
| arcsinh | 3 elements | 426.5 | 236.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,270.0 | 700.0 | 1.81× faster |
| arcsin | 1,024 elements | 6,679.1 | 3,679.5 | 1.82× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 71,506.0 | 39,375.6 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,700.5 | 12,500.0 | 1.82× faster |
| integer greater equal | 3 elements, int64 | 409.5 | 224.8 | 1.82× faster |
| expm1 | 1,024 elements | 5,658.1 | 3,106.0 | 1.82× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,440.0 | 790.0 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,300.0 | 1.83× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 70,825.9 | 38,720.5 | 1.83× faster |
| atleast 2d | 1,024 elements | 631.0 | 344.5 | 1.83× faster |
| 2D vector addition | pre-existing rows | 474.1 | 258.7 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,400.0 | 1.83× faster |
| integer less equal | 3 elements, int64 | 403.7 | 220.1 | 1.83× faster |
| empty like | 3 elements | 376.0 | 204.5 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,550.0 | 12,800.0 | 1.84× faster |
| integer equal | 3 elements, int64 | 404.6 | 219.8 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,400.0 | 5,100.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 2,600.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,050.5 | 11,400.0 | 1.85× faster |
| integer pow | 1,024 elements, int64 | 2,010.2 | 1,088.6 | 1.85× faster |
| Output reuse: add | 8 × 3, float64 | 665.0 | 360.0 | 1.85× faster |
| logical xor | 3 elements | 423.2 | 229.1 | 1.85× faster |
| integer power | 1,024 elements, int64 | 2,085.7 | 1,127.8 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,700.0 | 1.85× faster |
| integer power | 3 elements, int64 | 409.8 | 221.1 | 1.85× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,875.4 | 17,190.2 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: vecdot | 8 × 3, float64 | 910.0 | 490.0 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 4,985.6 | 2,684.5 | 1.86× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 776.9 | 417.6 | 1.86× faster |
| logical or | 3 elements | 421.5 | 226.5 | 1.86× faster |
| matmul | 1,024 elements | 919.5 | 493.4 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,700.0 | 12,700.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,150.5 | 12,400.0 | 1.87× faster |
| integer operator.absolute | 1,024 elements, int64 | 709.6 | 379.4 | 1.87× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,332.7 | 712.5 | 1.87× faster |
| left shift | 3 elements | 440.2 | 235.3 | 1.87× faster |
| isnan | 3 elements | 396.5 | 211.5 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,000.0 | 12,800.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,250.0 | 1,200.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 775.8 | 413.5 | 1.88× faster |
| log | 1,024 elements | 5,507.6 | 2,933.5 | 1.88× faster |
| bitwise and | 3 elements | 404.3 | 215.3 | 1.88× faster |
| fromiter | 3 elements | 769.0 | 409.5 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 790.0 | 420.0 | 1.88× faster |
| integer operator.power | 1,024 elements, int64 | 2,041.4 | 1,082.2 | 1.89× faster |
| integer add | 3 elements, int64 | 405.9 | 215.1 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,800.0 | 12,600.0 | 1.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| 2D vector component-wise division | pre-existing rows | 434.3 | 229.8 | 1.89× faster |
| Output reuse: log2 | 512 × 3, float64 | 8,075.1 | 4,260.1 | 1.90× faster |
| not equal | 3 elements | 429.0 | 225.8 | 1.90× faster |
| 3D vector component-wise division | pre-existing rows | 440.7 | 231.9 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.5 | 1,000.0 | 1.90× faster |
| integer greater | 3 elements, int64 | 406.0 | 213.3 | 1.90× faster |
| right shift | 3 elements | 414.4 | 217.7 | 1.90× faster |
| log10 | 3 elements | 446.5 | 234.5 | 1.90× faster |
| bitwise or | 3 elements | 415.1 | 218.0 | 1.90× faster |
| sinh | 3 elements | 469.0 | 246.0 | 1.91× faster |
| rint | 3 elements | 421.5 | 221.0 | 1.91× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,435.0 | 1,800.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| integer multiply | 3 elements, int64 | 408.6 | 213.9 | 1.91× faster |
| less | 3 elements | 453.5 | 237.4 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,500.0 | 12,300.0 | 1.91× faster |
| ceil | 3 elements | 434.3 | 227.3 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,300.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,300.0 | 1.91× faster |
| log1p | 1,024 elements | 7,050.6 | 3,685.0 | 1.91× faster |
| arange | 1,024 elements | 799.2 | 417.7 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,400.0 | 1.92× faster |
| Output reuse: negative | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| arcsin | 3 elements | 433.0 | 225.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,800.0 | 5,100.0 | 1.92× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 650.0 | 1.92× faster |
| hypot | 3 elements | 508.2 | 264.2 | 1.92× faster |
| bitwise xor | 3 elements | 423.6 | 219.9 | 1.93× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,800.0 | 1.93× faster |
| integer not equal | 3 elements, int64 | 426.2 | 220.6 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 600.0 | 310.1 | 1.93× faster |
| log2 | 3 elements | 420.5 | 217.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| dot | 1,024 elements | 741.3 | 381.7 | 1.94× faster |
| fmin.different | 3 elements | 428.0 | 220.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,900.0 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 429.6 | 220.5 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,400.0 | 7,900.0 | 1.95× faster |
| integer mod | 3 elements, int64 | 429.6 | 219.9 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,150.0 | 1,100.0 | 1.95× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| frombuffer | 1,024 elements | 345.0 | 176.5 | 1.95× faster |
| greater | 3 elements | 461.3 | 235.8 | 1.96× faster |
| Arguments: take clip | 8 × 3, float64 | 1,350.0 | 690.0 | 1.96× faster |
| Output reuse: concatenate | 8 × 3, float64 | 900.0 | 460.0 | 1.96× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 7,200.0 | 1.96× faster |
| equal | 3 elements | 428.0 | 218.5 | 1.96× faster |
| integer true divide | 1,024 elements, int64 | 2,545.6 | 1,298.7 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,200.5 | 10,301.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,700.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,950.0 | 12,200.0 | 1.96× faster |
| integer divide | 1,024 elements, int64 | 2,555.1 | 1,300.4 | 1.96× faster |
| integer remainder | 3 elements, int64 | 432.8 | 220.2 | 1.97× faster |
| Output reuse: right shift | 8 × 3, int64 | 770.0 | 390.0 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,350.5 | 10,800.0 | 1.98× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,345.1 | 680.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,400.0 | 9,800.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.5 | 5,201.0 | 1.98× faster |
| where(condition): 2d | 512 × 2 | 5,785.1 | 2,920.0 | 1.98× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,350.0 | 2,700.0 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,350.5 | 2,700.0 | 1.98× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,505.5 | 1,264.2 | 1.98× faster |
| ndim | 1,024 elements | 284.0 | 143.0 | 1.99× faster |
| Output reuse: left shift | 8 × 3, int64 | 775.0 | 390.0 | 1.99× faster |
| Output reuse: take | 8 × 3, float64 | 2,050.0 | 1,030.0 | 1.99× faster |
| invert | 3 elements | 412.2 | 206.8 | 1.99× faster |
| frombuffer | 3 elements | 351.0 | 176.0 | 1.99× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 32,110.5 | 16,100.2 | 1.99× faster |
| integer less | 3 elements, int64 | 427.6 | 214.2 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,100.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,250.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 750.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 850.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,420.0 | 710.0 | 2.00× faster |
| arctan | 3 elements | 416.0 | 207.5 | 2.00× faster |
| isfinite | 3 elements | 432.5 | 215.0 | 2.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,300.0 | 7,600.0 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,950.5 | 10,400.0 | 2.01× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,760.1 | 1,370.0 | 2.01× faster |
| floor | 3 elements | 494.8 | 245.5 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,850.5 | 9,350.5 | 2.02× faster |
| atleast 2d | 3 elements | 666.0 | 330.0 | 2.02× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,785.1 | 1,380.0 | 2.02× faster |
| logical not | 3 elements | 400.6 | 198.4 | 2.02× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,296.8 | 4,108.8 | 2.02× faster |
| arccos | 3 elements | 385.3 | 190.8 | 2.02× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.5 | 2,600.0 | 2.02× faster |
| integer subtract | 3 elements, int64 | 416.9 | 206.4 | 2.02× faster |
| integer negative | 1,024 elements, int64 | 710.0 | 351.3 | 2.02× faster |
| integer divmod | 3 elements, int64 | 963.4 | 475.7 | 2.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 32,675.4 | 16,130.2 | 2.03× faster |
| tan | 3 elements | 401.9 | 198.0 | 2.03× faster |
| less equal | 3 elements | 443.8 | 218.5 | 2.03× faster |
| ndim | 3 elements | 290.5 | 143.0 | 2.03× faster |
| logical or | 1,024 elements | 1,717.5 | 845.0 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.5 | 2,900.0 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,700.0 | 2,800.0 | 2.04× faster |
| isscalar | 3 elements | 845.0 | 415.0 | 2.04× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,530.0 | 750.1 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,900.0 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,300.0 | 2.04× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 225.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,450.0 | 9,500.5 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,450.0 | 5,100.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,000.0 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,810.1 | 1,370.0 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,550.5 | 12,450.5 | 2.05× faster |
| signbit | 3 elements | 426.5 | 207.5 | 2.06× faster |
| transpose | 16 × 64 | 699.0 | 340.0 | 2.06× faster |
| isscalar | 1,024 elements | 826.5 | 402.0 | 2.06× faster |
| log | 3 elements | 464.0 | 225.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,350.0 | 2,600.0 | 2.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,200.0 | 9,800.5 | 2.06× faster |
| operator.xor | 1,024 elements | 788.6 | 382.6 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,850.5 | 12,050.5 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,650.0 | 800.0 | 2.06× faster |
| size | 1,024 elements | 325.0 | 157.5 | 2.06× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 47,901.0 | 23,200.0 | 2.06× faster |
| integer pow | 3 elements, int64 | 415.3 | 201.0 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,220.1 | 4,940.1 | 2.07× faster |
| Array method: flatten | 1,024 elements | 519.7 | 251.1 | 2.07× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| Output reuse: log | 512 × 3, float64 | 7,690.1 | 3,710.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,700.0 | 2.07× faster |
| operator.divmod | 3 elements | 1,023.7 | 493.1 | 2.08× faster |
| squared distance | 1,024 elements | 1,786.6 | 859.1 | 2.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,500.0 | 8,400.0 | 2.08× faster |
| copy | 3 elements | 533.0 | 255.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,800.0 | 2,300.0 | 2.09× faster |
| integer operator.add | 1,024 elements, int64 | 951.1 | 455.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 9,600.0 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,300.0 | 11,601.0 | 2.09× faster |
| arange | 3 elements | 477.0 | 227.4 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,750.5 | 11,300.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,300.0 | 4,900.0 | 2.10× faster |
| diagonal | 1 × 3 | 901.0 | 427.5 | 2.11× faster |
| bitwise invert | 3 elements | 415.3 | 196.9 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,150.5 | 4,800.0 | 2.11× faster |
| Array method: copy | 1,024 elements | 524.6 | 247.9 | 2.12× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 48,900.5 | 23,100.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,495.0 | 705.0 | 2.12× faster |
| exp | 3 elements | 469.5 | 221.0 | 2.12× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,525.1 | 2,130.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| repeat | 1,024 elements | 2,912.0 | 1,369.0 | 2.13× faster |
| arctan | 1,024 elements | 6,643.6 | 3,123.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,800.5 | 4,600.0 | 2.13× faster |
| diagonal | 32 × 32 | 964.5 | 452.5 | 2.13× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 7,800.0 | 2.14× faster |
| inner | 1,024 elements | 958.5 | 447.5 | 2.14× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 900.0 | 420.1 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,500.0 | 2,100.0 | 2.14× faster |
| isinf | 3 elements | 439.5 | 205.0 | 2.14× faster |
| logical and | 3 elements | 428.2 | 199.5 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.5 | 2,000.0 | 2.15× faster |
| cos | 3 elements | 480.4 | 223.3 | 2.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 650.0 | 2.15× faster |
| integer positive | 3 elements, int64 | 411.6 | 190.9 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,500.0 | 9,500.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,950.5 | 9,700.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,100.0 | 9,300.0 | 2.16× faster |
| Array method: all | 1,024 elements | 1,614.3 | 746.8 | 2.16× faster |
| maximum | 3 elements | 436.8 | 201.9 | 2.16× faster |
| integer operator.negative | 1,024 elements, int64 | 692.1 | 319.7 | 2.16× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| interp.periodic | 1,024 elements | 39,166.5 | 18,060.2 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 2,000.0 | 2.17× faster |
| invert | 1,024 elements | 702.0 | 322.4 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,200.0 | 2.18× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,270.0 | 1,040.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,101.0 | 9,200.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| Array method: astype | 3 elements | 433.8 | 198.3 | 2.19× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 35,345.5 | 16,120.2 | 2.19× faster |
| positive | 3 elements | 397.6 | 181.2 | 2.19× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,245.1 | 2,390.0 | 2.19× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,355.1 | 2,440.0 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.0 | 2,550.0 | 2.20× faster |
| exp | 1,024 elements | 5,714.1 | 2,599.5 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 2,500.0 | 2.20× faster |
| in-place floor divide | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| arccos | 1,024 elements | 6,915.4 | 3,133.6 | 2.21× faster |
| squared length | 1,024 elements | 835.2 | 377.9 | 2.21× faster |
| sign | 3 elements | 401.5 | 181.0 | 2.22× faster |
| Output reuse: clip | 512 × 3, float64 | 3,350.0 | 1,510.0 | 2.22× faster |
| greater equal | 3 elements | 483.1 | 217.4 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,300.5 | 9,100.0 | 2.23× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,630.1 | 4,315.1 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,300.5 | 8,200.0 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,610.0 | 720.0 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,500.0 | 3,800.0 | 2.24× faster |
| integer negative | 3 elements, int64 | 403.9 | 180.3 | 2.24× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 650.0 | 290.0 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 393.5 | 175.0 | 2.25× faster |
| bitwise not | 3 elements | 413.3 | 183.7 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 800.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Arguments: tobytes order | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| integer operator.invert | 1,024 elements, int64 | 691.8 | 307.1 | 2.25× faster |
| Array protocol: pickle | 3 int64 elements | 7,580.8 | 3,355.7 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,610.0 | 710.0 | 2.27× faster |
| column stack | 1,024 elements | 3,261.0 | 1,438.0 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,900.0 | 2,600.0 | 2.27× faster |
| size | 3 elements | 360.0 | 158.5 | 2.27× faster |
| negative | 1,024 elements | 710.3 | 312.6 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,400.5 | 11,600.0 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,550.5 | 7,700.0 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: hypot | 8 × 3, float64 | 800.0 | 350.0 | 2.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 634.5 | 277.5 | 2.29× faster |
| absolute | 1,024 elements | 707.5 | 309.2 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,400.0 | 2.29× faster |
| minimum | 3 elements | 467.3 | 203.7 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| array split | 1,024 elements | 9,566.6 | 4,159.1 | 2.30× faster |
| abs | 1,024 elements | 700.7 | 304.1 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,450.5 | 11,900.0 | 2.31× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,000.0 | 7,800.0 | 2.31× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,300.1 | 4,025.1 | 2.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,350.5 | 10,500.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,700.0 | 3,750.5 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,700.0 | 3,750.5 | 2.32× faster |
| integer operator.power | 3 elements, int64 | 447.1 | 192.5 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,950.0 | 11,600.0 | 2.32× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,840.1 | 3,790.0 | 2.33× faster |
| integer maximum | 3 elements, int64 | 420.1 | 180.1 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| integer operator.less | 3 elements, int64 | 463.8 | 198.4 | 2.34× faster |
| divmod | 3 elements | 1,004.7 | 429.6 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,600.0 | 11,800.0 | 2.34× faster |
| sqrt | 3 elements | 378.0 | 161.4 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,600.0 | 10,500.0 | 2.34× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,950.1 | 3,820.0 | 2.34× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,320.0 | 990.0 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,750.5 | 1,600.0 | 2.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,450.0 | 2.34× faster |
| Output reuse: fmin | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,500.0 | 10,000.0 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| copysign | 1,024 elements | 1,291.5 | 548.0 | 2.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,900.0 | 9,700.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,900.0 | 800.0 | 2.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,600.0 | 9,900.0 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,900.0 | 9,601.0 | 2.39× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,050.0 | 440.0 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| column stack | 3 elements | 1,915.0 | 801.5 | 2.39× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,650.0 | 7,800.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,095.1 | 875.0 | 2.39× faster |
| in-place mod | 1,024 elements | 8,150.5 | 3,400.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,000.0 | 2,500.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| integer operator.not equal | 3 elements, int64 | 458.2 | 190.6 | 2.40× faster |
| integer minimum | 3 elements, int64 | 431.1 | 179.2 | 2.41× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,200.0 | 2.41× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| Array method: max | 3 elements | 640.7 | 265.3 | 2.42× faster |
| random.rand | 3 elements | 657.0 | 272.0 | 2.42× faster |
| operator.matmul | 1,024 elements | 940.0 | 389.0 | 2.42× faster |
| Array method: min | 3 elements | 648.5 | 268.3 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,600.0 | 1,900.0 | 2.42× faster |
| Output reuse: not equal | 8 × 3, float64 | 655.0 | 270.0 | 2.43× faster |
| result type | 3 elements | 264.5 | 109.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| integer operator.less equal | 3 elements, int64 | 453.1 | 186.5 | 2.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,100.0 | 9,900.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,610.0 | 1,070.0 | 2.44× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 6,600.0 | 2.44× faster |
| Output reuse: take | 512 × 3, float64 | 4,090.1 | 1,675.0 | 2.44× faster |
| integer operator.equal | 3 elements, int64 | 454.1 | 185.8 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 660.0 | 270.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.5 | 1,800.0 | 2.44× faster |
| result type | 1,024 elements | 267.7 | 109.4 | 2.45× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,400.5 | 6,700.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,800.0 | 4,000.0 | 2.45× faster |
| abs | 3 elements | 391.8 | 159.6 | 2.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,600.0 | 10,000.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,150.5 | 2,500.0 | 2.46× faster |
| integer operator.remainder | 3 elements, int64 | 470.3 | 190.9 | 2.46× faster |
| array split | 3 elements | 8,355.6 | 3,388.5 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.greater | 3 elements, int64 | 461.7 | 187.1 | 2.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,700.0 | 2.47× faster |
| integer abs | 3 elements, int64 | 409.9 | 165.8 | 2.47× faster |
| absolute | 3 elements | 392.0 | 158.5 | 2.47× faster |
| integer operator.bitwise and | 3 elements, int64 | 453.2 | 182.9 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| Output reuse: fmax | 8 × 3, float64 | 670.0 | 270.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,200.0 | 3,300.0 | 2.48× faster |
| split | 1,024 elements | 10,665.1 | 4,289.6 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,200.0 | 4,100.0 | 2.49× faster |
| arcsinh | 1,024 elements | 19,001.3 | 7,622.6 | 2.49× faster |
| integer operator.add | 3 elements, int64 | 475.3 | 190.2 | 2.50× faster |
| integer operator.greater equal | 3 elements, int64 | 459.9 | 184.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,250.5 | 2,500.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,000.0 | 3,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 280.0 | 2.50× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,150.0 | 5,650.5 | 2.50× faster |
| operator.right shift | 3 elements | 475.4 | 189.7 | 2.51× faster |
| integer operator.bitwise or | 3 elements, int64 | 457.4 | 182.5 | 2.51× faster |
| Array method: sum | 1,024 elements | 927.4 | 370.0 | 2.51× faster |
| sin out | 512 elements | 3,610.0 | 1,440.0 | 2.51× faster |
| cumprod | 1,024 elements | 5,593.9 | 2,214.8 | 2.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 750.0 | 2.53× faster |
| random.randint | 1,024 elements | 13,977.2 | 5,517.1 | 2.53× faster |
| integer operator.multiply | 3 elements, int64 | 452.5 | 178.6 | 2.53× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 280.0 | 2.54× faster |
| nonzero | 3 elements | 679.5 | 267.5 | 2.54× faster |
| shape | 3 elements | 307.5 | 121.0 | 2.54× faster |
| operator.left shift | 3 elements | 478.5 | 188.1 | 2.54× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,450.4 | 11,575.1 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,901.0 | 5,450.0 | 2.55× faster |
| argmax | 1,024 elements | 1,722.5 | 675.0 | 2.55× faster |
| bool | scalar 1,024 | 307.5 | 120.5 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 690.0 | 270.0 | 2.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,850.5 | 5,800.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,600.0 | 2.56× faster |
| integer mod | 1,024 elements, int64 | 7,988.9 | 3,115.6 | 2.56× faster |
| bool | scalar 3 | 308.0 | 120.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,750.5 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,550.0 | 4,100.0 | 2.57× faster |
| integer operator.subtract | 3 elements, int64 | 493.2 | 191.6 | 2.57× faster |
| Output reuse: maximum | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| integer remainder | 1,024 elements, int64 | 8,034.1 | 3,116.7 | 2.58× faster |
| integer absolute | 3 elements, int64 | 463.2 | 179.4 | 2.58× faster |
| Output reuse: cos | 512 × 3, float64 | 8,950.1 | 3,460.1 | 2.59× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D vector absolute value | pre-existing rows | 424.8 | 163.8 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,852.6 | 3,005.9 | 2.61× faster |
| Output reuse: trunc | 8 × 3, float64 | 915.0 | 350.0 | 2.61× faster |
| unravel index | 3 elements | 878.0 | 335.5 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,600.0 | 4,050.0 | 2.62× faster |
| 3D vector unary plus | pre-existing rows | 432.8 | 165.1 | 2.62× faster |
| 2D vector unary plus | pre-existing rows | 431.3 | 164.5 | 2.62× faster |
| operator.floordiv | 3 elements | 500.3 | 190.8 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,900.0 | 2,250.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,900.0 | 3,000.0 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.0 | 1,500.0 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,801.0 | 2,200.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| integer operator.positive | 3 elements, int64 | 426.6 | 161.0 | 2.65× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,660.1 | 1,380.0 | 2.65× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,000.0 | 6,400.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,850.0 | 2,200.0 | 2.66× faster |
| around.decimals | 3 elements | 3,068.0 | 1,153.5 | 2.66× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,795.0 | 1,050.0 | 2.66× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,770.0 | 1,040.0 | 2.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| Arguments: interp period | 512 elements | 18,005.3 | 6,750.1 | 2.67× faster |
| 3D vector absolute value | pre-existing rows | 433.2 | 162.4 | 2.67× faster |
| integer operator.absolute | 3 elements, int64 | 427.9 | 160.4 | 2.67× faster |
| prod | 1,024 elements | 2,995.0 | 1,122.0 | 2.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,110.0 | 790.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,800.5 | 9,650.5 | 2.67× faster |
| reshape | 1,024 elements | 941.5 | 351.5 | 2.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 2,500.0 | 2.68× faster |
| operator.xor | 3 elements | 499.3 | 186.2 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,600.0 | 2.69× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,070.0 | 770.0 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,900.1 | 1,450.0 | 2.69× faster |
| where | 1,024 elements | 2,091.0 | 776.8 | 2.69× faster |
| array equiv | 1,024 elements | 2,675.5 | 992.5 | 2.70× faster |
| Array method: prod | 3 elements | 824.0 | 305.5 | 2.70× faster |
| Output reuse: exp | 512 × 3, float64 | 7,795.1 | 2,890.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,100.0 | 8,900.0 | 2.71× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,950.0 | 720.0 | 2.71× faster |
| sin | 1,024 elements | 6,615.5 | 2,442.4 | 2.71× faster |
| log10 | 1,024 elements | 8,786.6 | 3,242.5 | 2.71× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,275.0 | 470.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| operator.divmod | 1,024 elements | 9,619.1 | 3,536.9 | 2.72× faster |
| nanmin | 1,024 elements, finite/NaN | 3,701.1 | 1,359.0 | 2.72× faster |
| nanmax | 1,024 elements, finite/NaN | 3,810.5 | 1,397.5 | 2.73× faster |
| integer divmod | 1,024 elements, int64 | 9,399.6 | 3,446.0 | 2.73× faster |
| transpose | 1 × 3 | 526.0 | 192.5 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,650.0 | 1,700.0 | 2.74× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,250.5 | 3,000.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,950.5 | 1,800.0 | 2.75× faster |
| integer operator.negative | 3 elements, int64 | 446.0 | 162.1 | 2.75× faster |
| copy | 1,024 elements | 930.5 | 338.0 | 2.75× faster |
| Output reuse: round | 8 × 3, float64 | 1,380.1 | 500.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,700.0 | 1,700.0 | 2.76× faster |
| vstack | 1,024 elements | 3,253.5 | 1,175.5 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,301.0 | 9,500.0 | 2.77× faster |
| integer true divide | 3 elements, int64 | 932.4 | 336.4 | 2.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| integer divide | 3 elements, int64 | 938.9 | 337.7 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,900.0 | 3,200.5 | 2.78× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,350.5 | 7,300.0 | 2.79× faster |
| reshape | 3 elements | 911.0 | 326.5 | 2.79× faster |
| Output reuse: greater equal | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| shape | 1,024 elements | 338.0 | 121.0 | 2.79× faster |
| round.decimals | 3 elements | 2,998.5 | 1,071.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| integer operator.invert | 3 elements, int64 | 451.0 | 160.7 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,400.0 | 6,900.0 | 2.81× faster |
| Output reuse: sin | 512 × 3, float64 | 9,200.1 | 3,260.1 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| 3D vector negation | pre-existing rows | 450.9 | 159.3 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: greater | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| Output reuse: less | 8 × 3, float64 | 680.1 | 240.0 | 2.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| vstack | 3 elements | 2,379.5 | 836.5 | 2.84× faster |
| 2D vector negation | pre-existing rows | 451.4 | 158.4 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,950.5 | 8,750.5 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,850.5 | 1,700.0 | 2.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,300.5 | 2,550.0 | 2.86× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,901.0 | 7,300.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,750.0 | 2,000.0 | 2.88× faster |
| split | 3 elements | 9,548.6 | 3,317.0 | 2.88× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,310.2 | 4,260.1 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,650.5 | 2,300.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| nonzero | 1,024 elements | 3,256.5 | 1,121.5 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,550.0 | 2,600.0 | 2.90× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,500.0 | 6,700.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,501.0 | 9,100.0 | 2.91× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,400.0 | 480.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,750.5 | 600.0 | 2.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.5 | 1,300.0 | 2.92× faster |
| empty like | 1,024 elements | 567.0 | 193.5 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,350.0 | 800.0 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,501.0 | 9,700.0 | 2.94× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,940.1 | 660.0 | 2.94× faster |
| count nonzero | 3 elements | 409.0 | 139.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,300.0 | 1,800.0 | 2.94× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,855.1 | 965.0 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,700.0 | 9,700.0 | 2.96× faster |
| interp.unordered | 3 elements | 845.5 | 285.5 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,600.0 | 9,300.0 | 2.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,500.0 | 3,200.0 | 2.97× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,470.1 | 830.0 | 2.98× faster |
| cos | 1,024 elements | 7,531.9 | 2,530.7 | 2.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.5 | 2,200.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.5 | 1,500.0 | 3.00× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,715.2 | 5,570.1 | 3.00× faster |
| integer positive | 1,024 elements, int64 | 738.2 | 245.9 | 3.00× faster |
| integer operator.positive | 1,024 elements, int64 | 702.6 | 233.9 | 3.00× faster |
| integer floor divide | 1,024 elements, int64 | 8,151.3 | 2,712.0 | 3.01× faster |
| int64 | scalar 3 | 352.0 | 117.0 | 3.01× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,050.5 | 6,300.0 | 3.02× faster |
| Output reuse: positive | 512 × 3, float64 | 1,120.1 | 370.0 | 3.03× faster |
| diff | 1,024 elements | 3,418.0 | 1,129.0 | 3.03× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,201.0 | 7,000.0 | 3.03× faster |
| operator.floordiv | 1,024 elements | 8,125.1 | 2,679.9 | 3.03× faster |
| array equiv | 3 elements | 2,028.5 | 669.0 | 3.03× faster |
| degrees | 1,024 elements | 1,950.2 | 642.8 | 3.03× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 991.8 | 325.7 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 467.0 | 153.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,320.0 | 1,740.0 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| diag | 3 elements | 1,362.0 | 444.0 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,565.0 | 1,485.0 | 3.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,150.5 | 2,000.0 | 3.08× faster |
| isneginf | 1,024 elements | 2,115.0 | 685.5 | 3.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| array equal | 1,024 elements | 2,299.0 | 743.0 | 3.09× faster |
| ptp | 1,024 elements | 3,091.0 | 998.5 | 3.10× faster |
| int64 | scalar 1,024 | 357.0 | 115.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,350.0 | 3.11× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 24,600.5 | 7,900.0 | 3.11× faster |
| distance | 1,024 elements | 2,895.8 | 928.1 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 1,200.0 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.5 | 1,200.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| argmin | 1,024 elements | 1,606.0 | 512.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,750.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,180.0 | 690.0 | 3.16× faster |
| Output reuse: stack | 8 × 3, float64 | 3,100.0 | 980.0 | 3.16× faster |
| fliplr | 3 elements | 465.0 | 147.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,600.5 | 6,500.0 | 3.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 766.1 | 241.3 | 3.17× faster |
| Arguments: index range | 512 × 3, float64 | 27,630.4 | 8,690.1 | 3.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,897.5 | 11,265.1 | 3.19× faster |
| integer operator.true divide | 3 elements, int64 | 946.1 | 296.4 | 3.19× faster |
| rad2deg | 1,024 elements | 1,847.9 | 578.7 | 3.19× faster |
| intp | scalar 1,024 | 374.0 | 117.0 | 3.20× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| intp | scalar 3 | 366.5 | 114.5 | 3.20× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,530.0 | 790.0 | 3.20× faster |
| fliplr | 1,024 elements | 477.5 | 148.5 | 3.22× faster |
| diag | 32 elements | 1,834.5 | 569.5 | 3.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,800.0 | 1,800.0 | 3.22× faster |
| interp | 3 elements | 958.0 | 297.0 | 3.23× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 996.9 | 308.9 | 3.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,320.1 | 1,020.1 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,400.0 | 1,350.5 | 3.26× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,760.0 | 540.0 | 3.26× faster |
| 2D vector addition | indexed row, tuple as right operand | 987.7 | 302.5 | 3.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,640.0 | 1,110.0 | 3.28× faster |
| searchsorted | 1,024 elements | 14,063.2 | 4,284.1 | 3.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,300.0 | 700.0 | 3.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| Array protocol: iter | 3 int64 elements | 761.8 | 229.4 | 3.32× faster |
| Array method: sum | 3 elements | 635.8 | 191.2 | 3.33× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,930.1 | 580.0 | 3.33× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,009.2 | 303.1 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| stack | 1,024 elements | 3,919.3 | 1,174.8 | 3.34× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,585.1 | 1,070.0 | 3.35× faster |
| Output reuse: clip | 8 × 3, float64 | 2,490.0 | 740.0 | 3.36× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,002.7 | 295.8 | 3.39× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,730.0 | 510.0 | 3.39× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,037.7 | 305.6 | 3.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,770.1 | 520.0 | 3.40× faster |
| ravel multi index | 3 elements | 1,020.5 | 299.5 | 3.41× faster |
| Output reuse: tan | 512 × 3, float64 | 11,810.1 | 3,460.0 | 3.41× faster |
| eye | 2 × 2 | 1,464.5 | 429.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,150.5 | 1,800.0 | 3.42× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,845.1 | 1,410.1 | 3.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 2,750.0 | 800.0 | 3.44× faster |
| count nonzero | 1,024 elements | 925.0 | 268.0 | 3.45× faster |
| Array method: any | 3 elements | 1,460.0 | 422.5 | 3.46× faster |
| sort | 3 elements, non-monotonic | 1,080.0 | 312.0 | 3.46× faster |
| flatnonzero | 1,024 elements | 4,138.6 | 1,194.0 | 3.47× faster |
| isposinf | 1,024 elements | 2,666.5 | 768.0 | 3.47× faster |
| 2D vector addition | indexed row, tuple as left operand | 975.6 | 280.0 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,600.0 | 3,900.0 | 3.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,540.1 | 1,015.0 | 3.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.5 | 1,000.0 | 3.50× faster |
| Output reuse: sum | 512 × 3, float64 | 9,120.1 | 2,600.0 | 3.51× faster |
| where | 3 elements | 885.6 | 251.7 | 3.52× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,410.1 | 1,250.1 | 3.53× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,565.1 | 1,010.0 | 3.53× faster |
| tan | 1,024 elements | 8,745.0 | 2,475.3 | 3.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,250.0 | 1,200.0 | 3.54× faster |
| Array protocol: iter | 1,024 int64 elements | 39,010.0 | 11,013.1 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,650.5 | 3,850.5 | 3.55× faster |
| frombuffer.offset | 3 elements | 692.0 | 195.0 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,200.5 | 4,000.0 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 986.7 | 277.8 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,900.0 | 3,900.0 | 3.56× faster |
| outer | 1,024 elements | 12,514.7 | 3,508.5 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 973.4 | 272.1 | 3.58× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,690.0 | 1,030.1 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,080.1 | 2,810.0 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 964.3 | 268.4 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,050.0 | 1,400.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,650.0 | 3,500.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,200.0 | 4,200.0 | 3.62× faster |
| positive | 1,024 elements | 903.4 | 249.1 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,800.0 | 3,800.0 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,900.0 | 4,100.0 | 3.63× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,170.1 | 1,970.0 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,400.0 | 3.64× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 370.0 | 3.65× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,350.1 | 370.0 | 3.65× faster |
| full like | 1,024 elements | 1,472.5 | 403.0 | 3.65× faster |
| full | 1,024 elements | 1,234.5 | 336.5 | 3.67× faster |
| integer operator.matmul | 3 elements, int64 | 806.5 | 219.7 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,100.5 | 4,100.0 | 3.68× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,950.0 | 800.0 | 3.69× faster |
| array equal | 3 elements | 1,723.5 | 466.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,950.0 | 3,500.0 | 3.70× faster |
| in-place bitwise and | 1,024 elements | 1,300.0 | 350.0 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,025.5 | 275.9 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,000.0 | 2,150.0 | 3.72× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,150.0 | 3,800.0 | 3.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| moveaxis | 1 × 3 | 3,454.0 | 926.0 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,024.9 | 274.6 | 3.73× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,200.0 | 3,800.0 | 3.74× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,031.9 | 275.9 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,100.0 | 3,500.0 | 3.74× faster |
| stack | 3 elements | 2,539.9 | 678.5 | 3.74× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,600.0 | 3,900.0 | 3.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,275.0 | 340.0 | 3.75× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,350.1 | 360.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.5 | 800.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,029.0 | 274.3 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 992.1 | 263.7 | 3.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,900.0 | 1,300.0 | 3.77× faster |
| ix  | 1,024 elements | 3,035.0 | 805.1 | 3.77× faster |
| 2D vector addition | existing row, tuple as left operand | 816.2 | 216.3 | 3.77× faster |
| matmul | 3 elements | 814.6 | 215.8 | 3.77× faster |
| trace | 32 × 32 | 1,505.5 | 398.5 | 3.78× faster |
| eye | 32 × 32 | 1,806.5 | 478.0 | 3.78× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,290.0 | 340.0 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,050.5 | 3,700.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 3,600.0 | 3.81× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 990.0 | 260.0 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 2,100.0 | 3.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 15,250.5 | 4,000.0 | 3.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,750.5 | 3,600.0 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,750.5 | 3,600.0 | 3.82× faster |
| frombuffer.offset | 1,024 elements | 692.5 | 181.0 | 3.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,450.0 | 900.0 | 3.83× faster |
| rollaxis | 1 × 3 | 844.5 | 220.0 | 3.84× faster |
| sinh | 1,024 elements | 11,983.2 | 3,114.0 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.5 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,050.0 | 1,300.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 3,600.0 | 3.89× faster |
| broadcast arrays | 3 elements | 1,642.5 | 422.0 | 3.89× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 797.0 | 204.7 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: radians | 512 × 3, float64 | 2,460.0 | 630.0 | 3.90× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,057.9 | 270.4 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,700.0 | 3,500.0 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,050.0 | 4,100.0 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,350.0 | 600.0 | 3.92× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 33,301.0 | 8,500.0 | 3.92× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,900.0 | 3,800.0 | 3.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.5 | 700.0 | 3.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,520.0 | 1,150.0 | 3.93× faster |
| trace | 1 × 3 | 1,493.5 | 377.5 | 3.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,850.5 | 4,000.0 | 3.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,950.5 | 1,500.0 | 3.97× faster |
| Arguments: searchsorted right | 512 elements | 1,270.0 | 320.0 | 3.97× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,560.2 | 2,660.1 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,701.0 | 3,700.0 | 3.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 15,100.5 | 3,800.0 | 3.97× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,800.0 | 3,200.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,400.0 | 3,100.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| broadcast arrays | 1,024 elements | 1,679.0 | 419.5 | 4.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 812.6 | 201.8 | 4.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,450.5 | 1,100.0 | 4.05× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 32,800.0 | 8,100.0 | 4.05× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,550.0 | 1,120.0 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,250.5 | 3,750.0 | 4.07× faster |
| ix  | 3 elements | 3,147.7 | 773.8 | 4.07× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.5 | 700.0 | 4.07× faster |
| full like | 3 elements | 1,136.5 | 279.0 | 4.07× faster |
| moveaxis | 16 × 64 | 3,657.0 | 897.0 | 4.08× faster |
| full | 3 elements | 875.0 | 214.5 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,610.1 | 2,600.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,100.0 | 3,700.0 | 4.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,350.5 | 4,000.0 | 4.09× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| diff | 3 elements | 2,716.5 | 662.0 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,750.5 | 1,400.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,800.0 | 4.11× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| zeros like: dtype=bool | 8 elements | 1,320.0 | 320.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.5 | 800.0 | 4.13× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,940.1 | 470.0 | 4.13× faster |
| all | 1,024 elements | 2,699.0 | 653.8 | 4.13× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.5 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.5 | 700.0 | 4.14× faster |
| Arguments: index range | 8 × 3, float64 | 2,945.1 | 710.0 | 4.15× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| flatnonzero | 3 elements | 1,537.0 | 370.0 | 4.15× faster |
| cumsum | 1,024 elements | 4,614.6 | 1,109.0 | 4.16× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,920.1 | 940.0 | 4.17× faster |
| 3D vector addition | existing row, tuple as left operand | 848.6 | 203.4 | 4.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 794.2 | 190.2 | 4.18× faster |
| rollaxis | 16 × 64 | 899.5 | 215.0 | 4.18× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,350.0 | 800.0 | 4.19× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,105.2 | 2,170.1 | 4.20× faster |
| 2D vector subtraction | existing row, tuple as right operand | 788.7 | 187.7 | 4.20× faster |
| 3D vector subtraction | existing row, tuple as left operand | 812.9 | 193.4 | 4.20× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 788.2 | 187.4 | 4.21× faster |
| broadcast shapes | 1,024 elements | 1,514.5 | 360.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.5 | 700.0 | 4.21× faster |
| amin | 1,024 elements | 1,949.0 | 461.4 | 4.22× faster |
| broadcast shapes | 3 elements | 1,521.5 | 360.0 | 4.23× faster |
| amax | 1,024 elements | 1,934.5 | 456.3 | 4.24× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 811.9 | 191.5 | 4.24× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,080.1 | 490.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 3,600.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.5 | 800.0 | 4.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,415.2 | 2,215.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,250.5 | 1,700.0 | 4.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 828.1 | 194.0 | 4.27× faster |
| 2D vector addition | existing row, tuple as right operand | 787.8 | 184.5 | 4.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,545.0 | 830.0 | 4.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,465.0 | 1,510.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 350.0 | 4.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,600.0 | 4,100.0 | 4.29× faster |
| vecdot | 3 elements | 729.0 | 169.5 | 4.30× faster |
| interp.unordered | 1,024 elements | 56,362.7 | 13,083.2 | 4.31× faster |
| 3D vector subtraction | existing row, tuple as right operand | 817.0 | 189.5 | 4.31× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,450.0 | 800.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,450.5 | 800.0 | 4.31× faster |
| Array method: any | 1,024 elements | 1,870.0 | 433.5 | 4.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,100.0 | 4.32× faster |
| Output reuse: var | 512 × 3, float64 | 29,510.3 | 6,825.1 | 4.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,540.1 | 1,050.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| arctan2 | 1,024 elements | 15,710.2 | 3,624.6 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,400.0 | 4.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 821.9 | 188.5 | 4.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,160.0 | 720.0 | 4.39× faster |
| 3D vector addition | existing row, tuple as right operand | 820.0 | 186.3 | 4.40× faster |
| ones | 1,024 elements | 1,267.7 | 287.6 | 4.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| identity | 2 × 2 | 2,007.5 | 454.5 | 4.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.5 | 1,200.0 | 4.42× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,695.1 | 610.0 | 4.42× faster |
| Output reuse: std | 512 × 3, float64 | 30,945.4 | 6,990.1 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,650.0 | 1,050.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,120.1 | 930.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,900.0 | 650.0 | 4.46× faster |
| Arguments: searchsorted right | 8 elements | 1,250.0 | 280.0 | 4.46× faster |
| round | 1,024 elements | 1,837.3 | 410.9 | 4.47× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,400.0 | 760.0 | 4.47× faster |
| identity | 32 × 32 | 2,440.5 | 543.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,690.0 | 820.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,150.0 | 700.0 | 4.50× faster |
| expand dims | 3 elements | 2,102.5 | 467.0 | 4.50× faster |
| in-place bitwise and | 3 elements | 900.5 | 200.0 | 4.50× faster |
| Arguments: var correction | 512 × 3, float64 | 29,585.4 | 6,540.1 | 4.52× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 750.0 | 4.53× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,750.4 | 6,555.1 | 4.54× faster |
| Output reuse: sinh | 512 × 3, float64 | 18,210.2 | 4,010.0 | 4.54× faster |
| around | 1,024 elements | 2,005.5 | 441.5 | 4.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,550.5 | 1,000.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,575.4 | 6,685.1 | 4.57× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,480.0 | 760.0 | 4.58× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,410.1 | 525.0 | 4.59× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,290.4 | 6,370.1 | 4.60× faster |
| zeros like: dtype=float | 8 elements | 1,335.0 | 290.0 | 4.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 15,250.5 | 3,300.0 | 4.62× faster |
| Arguments: std correction | 512 × 3, float64 | 30,695.4 | 6,615.1 | 4.64× faster |
| repeat | 3 elements | 1,123.5 | 242.0 | 4.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.5 | 700.0 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.5 | 1,500.0 | 4.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,475.1 | 740.0 | 4.70× faster |
| unique: return index | 512 elements | 15,225.2 | 3,240.1 | 4.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 865.6 | 183.8 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| unique: return counts | 512 elements | 15,275.2 | 3,240.1 | 4.71× faster |
| 2D vector cross product | pre-existing rows | 534.1 | 113.2 | 4.72× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,965.4 | 6,550.1 | 4.73× faster |
| Array method: all | 3 elements | 1,266.0 | 267.5 | 4.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,265.1 | 900.1 | 4.74× faster |
| take | 3 elements | 1,286.5 | 271.0 | 4.75× faster |
| hstack | 1,024 elements | 2,539.5 | 531.3 | 4.78× faster |
| array | 1,024 elements | 29,022.9 | 6,071.4 | 4.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,205.0 | 670.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.5 | 1,400.0 | 4.79× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 895.9 | 186.8 | 4.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,765.1 | 1,600.1 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: mean | 512 × 3, float64 | 12,735.2 | 2,620.0 | 4.86× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,650.0 | 750.0 | 4.87× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,050.1 | 1,650.0 | 4.88× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,540.0 | 520.0 | 4.88× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,901.0 | 5,300.0 | 4.89× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,545.0 | 520.0 | 4.89× faster |
| radians | 1,024 elements | 1,849.1 | 377.7 | 4.90× faster |
| negative | 3 elements | 804.9 | 164.2 | 4.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| cross | 1,024 × 3 | 31,394.4 | 6,342.4 | 4.95× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,500.0 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,750.5 | 950.0 | 5.00× faster |
| Arguments: unique equal nan | 512 elements | 13,440.1 | 2,680.0 | 5.01× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,260.0 | 450.0 | 5.02× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,250.2 | 2,830.0 | 5.04× faster |
| fabs | 1,024 elements | 1,971.5 | 390.0 | 5.06× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,270.1 | 1,830.1 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 650.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| expand dims | 1,024 elements | 2,132.5 | 419.5 | 5.08× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,385.1 | 1,450.0 | 5.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,330.1 | 850.0 | 5.09× faster |
| zeros like: dtype=int | 8 elements | 1,325.1 | 260.0 | 5.10× faster |
| inner | 3 elements | 808.5 | 158.0 | 5.12× faster |
| zeros like: dtype=int | 512 elements | 1,640.0 | 320.0 | 5.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 800.0 | 5.12× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.5 | 1,400.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.5 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.5 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.0 | 1,400.0 | 5.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,480.0 | 285.0 | 5.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 4,850.5 | 5.24× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 33,220.5 | 6,340.1 | 5.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,350.0 | 1,400.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| in-place right shift | 3 elements | 1,050.0 | 200.0 | 5.25× faster |
| zeros like: dtype=bool | 512 elements | 1,470.1 | 280.0 | 5.25× faster |
| broadcast to | 3 elements | 3,056.0 | 582.0 | 5.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,850.0 | 1,100.0 | 5.32× faster |
| meshgrid | two 32-element vectors | 17,657.7 | 3,319.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,450.5 | 1,400.0 | 5.32× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| broadcast to | 1,024 elements | 3,181.5 | 594.5 | 5.35× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,735.0 | 880.0 | 5.38× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,600.0 | 4,200.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.5 | 1,200.0 | 5.42× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 900.5 | 5.44× faster |
| operator.matmul | 3 elements | 824.5 | 151.5 | 5.44× faster |
| clip | 1,024 elements | 3,247.8 | 595.9 | 5.45× faster |
| linalg.det | 32 × 32 | 10,681.6 | 1,952.7 | 5.47× faster |
| determinant | 32 × 32 | 10,690.1 | 1,949.0 | 5.48× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,430.1 | 260.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,050.5 | 1,100.0 | 5.50× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,310.1 | 1,690.0 | 5.51× faster |
| outer | 3 elements | 2,148.0 | 389.5 | 5.51× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,545.1 | 640.0 | 5.54× faster |
| indices | 32 × 32 | 4,072.0 | 732.5 | 5.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,150.0 | 5.57× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,670.0 | 300.0 | 5.57× faster |
| ones like | 1,024 elements | 1,869.0 | 335.0 | 5.58× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,350.5 | 600.0 | 5.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,300.0 | 5.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,900.0 | 1,400.0 | 5.64× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,080.1 | 890.0 | 5.71× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,755.5 | 6,420.1 | 5.73× faster |
| linspace: dtype=int64 | 512 samples | 8,605.1 | 1,480.0 | 5.81× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,695.1 | 1,150.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| deg2rad | 1,024 elements | 2,391.2 | 409.0 | 5.85× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,450.1 | 590.0 | 5.85× faster |
| ravel multi index | 1,024 elements | 5,104.6 | 871.0 | 5.86× faster |
| zeros like: dtype=float | 512 elements | 1,700.0 | 290.0 | 5.86× faster |
| dot | 3 elements | 631.7 | 107.7 | 5.87× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,160.2 | 2,410.0 | 5.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,715.1 | 290.0 | 5.91× faster |
| Output reuse: prod | 8 × 3, float64 | 2,130.0 | 360.0 | 5.92× faster |
| Array method: mean | 1,024 elements | 3,778.1 | 638.0 | 5.92× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,580.1 | 1,280.0 | 5.92× faster |
| 3D vector dot product | pre-existing rows | 653.8 | 110.2 | 5.93× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,604.8 | 3,468.5 | 5.94× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 69,655.9 | 11,675.2 | 5.97× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 200.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 200.0 | 6.00× faster |
| argmin | 3 elements | 1,437.0 | 239.5 | 6.00× faster |
| argwhere | 1,024 elements | 6,507.5 | 1,079.8 | 6.03× faster |
| 2D vector dot product | pre-existing rows | 655.2 | 108.5 | 6.04× faster |
| argmax | 3 elements | 1,377.5 | 226.5 | 6.08× faster |
| random.uniform | 3 elements | 1,999.0 | 326.0 | 6.13× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,560.0 | 580.0 | 6.14× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,881.0 | 11,355.2 | 6.15× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 60,635.8 | 9,840.1 | 6.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| sum | 1,024 elements | 2,173.8 | 349.3 | 6.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,025.8 | 10,275.1 | 6.23× faster |
| ptp | 3 elements | 2,272.5 | 364.5 | 6.23× faster |
| argsort | 3 elements, non-monotonic | 1,609.5 | 257.5 | 6.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,635.1 | 1,050.0 | 6.32× faster |
| ones | 3 elements | 932.0 | 146.7 | 6.35× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,300.0 | 830.0 | 6.39× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,400.5 | 3,500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.5 | 500.0 | 6.40× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,670.1 | 260.0 | 6.42× faster |
| Array protocol: contains | 1,024 int64 elements | 2,337.6 | 360.8 | 6.48× faster |
| 2D vector squared length | pre-existing rows | 702.0 | 107.8 | 6.51× faster |
| around | 3 elements | 1,425.5 | 218.0 | 6.54× faster |
| Output reuse: amax | 512 × 3, float64 | 18,560.2 | 2,835.0 | 6.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,900.0 | 900.0 | 6.56× faster |
| 3D vector squared length | pre-existing rows | 717.4 | 109.3 | 6.56× faster |
| Arguments: interp period | 8 elements | 10,920.2 | 1,650.0 | 6.62× faster |
| squared length | 3 elements | 706.0 | 106.4 | 6.64× faster |
| linspace: dtype=bool | 512 samples | 7,515.1 | 1,130.0 | 6.65× faster |
| meshgrid | two 3-element vectors | 16,133.7 | 2,410.5 | 6.69× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,750.0 | 260.0 | 6.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,800.0 | 1,900.0 | 6.74× faster |
| linspace: dtype=float64 | 512 samples | 7,020.1 | 1,035.1 | 6.78× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,930.1 | 430.0 | 6.81× faster |
| searchsorted | 3 elements | 1,129.5 | 164.5 | 6.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,865.2 | 2,880.1 | 6.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,200.1 | 750.0 | 6.93× faster |
| hstack | 3 elements | 1,679.0 | 242.0 | 6.94× faster |
| Output reuse: amin | 512 × 3, float64 | 19,010.3 | 2,720.1 | 6.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| ones like | 3 elements | 1,485.0 | 212.0 | 7.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,040.0 | 290.0 | 7.03× faster |
| Array method: mean | 3 elements | 2,879.0 | 408.5 | 7.05× faster |
| Output reuse: prod | 512 × 3, float64 | 8,615.1 | 1,220.1 | 7.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,000.0 | 700.0 | 7.14× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,030.1 | 840.0 | 7.18× faster |
| Output reuse: sum | 8 × 3, float64 | 2,300.1 | 320.0 | 7.19× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.5 | 400.0 | 7.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,210.2 | 1,540.0 | 7.28× faster |
| Output reuse: amax | 8 × 3, float64 | 2,480.0 | 340.0 | 7.29× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,225.1 | 710.0 | 7.36× faster |
| round | 3 elements | 1,363.4 | 184.2 | 7.40× faster |
| isneginf | 3 elements | 1,508.5 | 203.5 | 7.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,200.0 | 700.0 | 7.43× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,470.1 | 330.0 | 7.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.5 | 400.0 | 7.50× faster |
| linspace: array endpoints, axis=1 | 512 samples | 30,375.4 | 4,045.0 | 7.51× faster |
| interp.periodic | 3 elements | 11,449.1 | 1,519.0 | 7.54× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,375.3 | 2,690.1 | 7.57× faster |
| Output reuse: amin | 8 × 3, float64 | 2,510.0 | 330.0 | 7.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,500.0 | 1,900.0 | 7.63× faster |
| Output reuse: all | 8 × 3, float64 | 2,380.1 | 310.0 | 7.68× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,400.0 | 700.0 | 7.71× faster |
| linspace: endpoint=False | 512 samples | 5,555.1 | 720.0 | 7.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,000.0 | 1,800.0 | 7.78× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,125.1 | 780.0 | 7.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,150.5 | 400.0 | 7.88× faster |
| Output reuse: any | 8 × 3, float64 | 2,370.0 | 300.0 | 7.90× faster |
| Array protocol: repr | 1,024 int64 elements | 45,311.6 | 5,699.6 | 7.95× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| zeros like | 3 elements | 1,305.6 | 163.2 | 8.00× faster |
| 2D vector squared distance | pre-existing rows | 1,159.9 | 144.0 | 8.05× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,700.5 | 1,700.0 | 8.06× faster |
| linspace: dtype=int64 | 8 samples | 6,895.1 | 850.0 | 8.11× faster |
| 3D vector squared distance | pre-existing rows | 1,185.1 | 145.3 | 8.16× faster |
| diagflat | 32 elements | 5,051.1 | 618.0 | 8.17× faster |
| squared distance | 3 elements | 1,158.7 | 141.4 | 8.19× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,872.3 | 2,417.5 | 8.22× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,705.1 | 450.0 | 8.23× faster |
| diagflat | 3 elements | 4,471.1 | 539.0 | 8.30× faster |
| linspace: retstep=True | 512 samples | 6,430.1 | 775.0 | 8.30× faster |
| indices | 2 × 2 | 2,837.0 | 340.0 | 8.34× faster |
| prod | 3 elements | 1,786.5 | 212.5 | 8.41× faster |
| zeros like | 1,024 elements | 1,735.4 | 205.9 | 8.43× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,360.0 | 280.0 | 8.43× faster |
| clip | 3 elements | 2,565.2 | 303.6 | 8.45× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,090.1 | 720.0 | 8.46× faster |
| linspace | 1,024 elements | 6,831.2 | 799.1 | 8.55× faster |
| cumsum | 3 elements | 1,995.5 | 233.0 | 8.56× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,200.0 | 250.0 | 8.80× faster |
| isposinf | 3 elements | 1,800.0 | 201.5 | 8.93× faster |
| unique: return index | 8 elements | 5,910.1 | 660.0 | 8.95× faster |
| std | 1,024 elements | 14,298.7 | 1,575.5 | 9.08× faster |
| Arguments: unique options | 512 elements | 34,530.4 | 3,800.0 | 9.09× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,940.1 | 980.0 | 9.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 9,920.1 | 1,070.0 | 9.27× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 30,750.5 | 3,300.0 | 9.32× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,815.5 | 3,810.0 | 9.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,540.0 | 270.0 | 9.41× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,220.1 | 660.0 | 9.42× faster |
| any | 3 elements | 2,389.5 | 252.0 | 9.48× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,400.0 | 1,500.0 | 9.60× faster |
| isclose | 1,024 elements | 22,005.8 | 2,291.5 | 9.60× faster |
| tile | 1,024 elements | 4,727.6 | 491.5 | 9.62× faster |
| nansum | 1,024 elements, finite/NaN | 8,677.1 | 898.0 | 9.66× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,660.1 | 270.0 | 9.85× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,565.0 | 360.0 | 9.90× faster |
| determinant | 3 × 3 | 3,108.5 | 313.0 | 9.93× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,495.1 | 250.0 | 9.98× faster |
| Output reuse: all | 512 × 3, float64 | 8,695.1 | 870.0 | 9.99× faster |
| mean | 1,024 elements | 3,987.1 | 398.5 | 10.01× faster |
| amax | 3 elements | 1,686.6 | 167.9 | 10.05× faster |
| amin | 3 elements | 1,696.7 | 168.8 | 10.05× faster |
| linalg.det | 3 × 3 | 3,152.7 | 309.0 | 10.20× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,230.8 | 5,840.1 | 10.31× faster |
| cumprod | 3 elements | 1,936.7 | 187.5 | 10.33× faster |
| linspace: dtype=bool | 8 samples | 6,750.1 | 650.0 | 10.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,150.8 | 5,790.1 | 10.39× faster |
| linspace: dtype=float64 | 8 samples | 6,245.0 | 600.0 | 10.41× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 65,705.9 | 6,300.1 | 10.43× faster |
| linspace: retstep=True | 8 samples | 5,530.1 | 530.0 | 10.43× faster |
| linspace: endpoint=False | 8 samples | 4,940.1 | 470.0 | 10.51× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,355.9 | 6,020.1 | 10.52× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,605.1 | 340.0 | 10.60× faster |
| 3D vector distance | pre-existing rows | 2,219.0 | 208.0 | 10.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,900.0 | 1,300.0 | 10.69× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,040.0 | 190.0 | 10.74× faster |
| sum | 3 elements | 1,827.2 | 169.4 | 10.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,050.5 | 1,300.0 | 10.81× faster |
| distance | 3 elements | 2,092.2 | 193.4 | 10.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,035.9 | 5,830.0 | 10.98× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,550.5 | 2,400.0 | 11.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,585.9 | 5,805.1 | 11.13× faster |
| 2D vector distance | pre-existing rows | 2,229.1 | 198.6 | 11.22× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,440.9 | 5,795.1 | 11.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,335.4 | 2,310.0 | 11.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 26,390.4 | 2,300.1 | 11.47× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 27,375.4 | 2,370.1 | 11.55× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,140.1 | 270.0 | 11.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,040.9 | 5,460.1 | 11.91× faster |
| unique with inverse indices | 512 elements, float64, reversed | 32,300.5 | 2,700.0 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,550.0 | 1,200.0 | 12.12× faster |
| any | 1,024 elements | 2,918.5 | 240.5 | 12.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,220.0 | 430.0 | 12.14× faster |
| Output reuse: any | 512 × 3, float64 | 8,065.1 | 660.0 | 12.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,850.0 | 1,200.0 | 12.37× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,230.1 | 420.0 | 12.45× faster |
| linalg.norm | 3 elements | 1,567.6 | 122.5 | 12.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| unique with inverse indices | 8 elements, int64, reversed | 16,650.0 | 1,300.0 | 12.81× faster |
| 3D vector length (norm) | pre-existing rows | 1,594.4 | 124.1 | 12.85× faster |
| allclose | 1,024 elements | 24,885.8 | 1,922.5 | 12.94× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 6,500.0 | 500.0 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,300.5 | 1,100.0 | 13.00× faster |
| unravel index | 1,024 elements | 15,049.2 | 1,151.5 | 13.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,800.0 | 1,200.0 | 13.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 23,355.3 | 1,730.0 | 13.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,550.5 | 1,150.5 | 13.52× faster |
| all | 3 elements | 2,361.1 | 174.6 | 13.52× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,935.1 | 290.0 | 13.57× faster |
| 2D vector length (norm) | pre-existing rows | 1,659.5 | 121.6 | 13.65× faster |
| mean | 3 elements | 3,302.0 | 240.0 | 13.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,150.5 | 1,100.0 | 13.77× faster |
| nansum | 3 elements, finite/NaN | 5,069.6 | 363.5 | 13.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,001.0 | 1,100.0 | 14.55× faster |
| Output reuse: mean | 8 × 3, float64 | 5,015.1 | 340.1 | 14.75× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,715.1 | 250.0 | 14.86× faster |
| normalize | 3 elements | 2,339.9 | 155.4 | 15.06× faster |
| roll | 1,024 elements | 10,222.1 | 675.5 | 15.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,700.0 | 900.0 | 15.22× faster |
| 2D vector normalization | pre-existing rows | 2,477.6 | 156.3 | 15.85× faster |
| 3D vector normalization | pre-existing rows | 2,502.4 | 157.5 | 15.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,301.0 | 900.0 | 15.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,320.1 | 270.0 | 16.00× faster |
| argwhere | 3 elements | 3,083.3 | 189.9 | 16.24× faster |
| Output reuse: var | 8 × 3, float64 | 11,205.1 | 690.0 | 16.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.5 | 900.0 | 16.67× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 341,004.5 | 20,445.3 | 16.68× faster |
| tile | 3 elements | 4,048.1 | 236.5 | 17.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,450.0 | 900.0 | 17.17× faster |
| unique with inverse indices | 512 elements, int64, reversed | 61,801.0 | 3,600.0 | 17.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 900.0 | 17.22× faster |
| linspace | 3 elements | 5,346.1 | 310.1 | 17.24× faster |
| roll | 3 elements | 9,245.1 | 527.5 | 17.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,400.0 | 800.0 | 18.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,125.1 | 340.0 | 18.02× faster |
| Output reuse: std | 8 × 3, float64 | 11,610.2 | 640.0 | 18.14× faster |
| Array protocol: contains | 3 int64 elements | 1,845.3 | 100.8 | 18.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,200.5 | 800.0 | 19.00× faster |
| nanmax | 3 elements, finite/NaN | 3,370.5 | 177.0 | 19.04× faster |
| nanmin | 3 elements, finite/NaN | 3,341.5 | 174.5 | 19.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,700.5 | 700.0 | 19.57× faster |
| Arguments: unique equal nan | 8 elements | 10,985.1 | 560.0 | 19.62× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,190.3 | 1,020.0 | 19.79× faster |
| random.randint | 3 elements | 6,612.6 | 317.0 | 20.86× faster |
| unique: axis=0, return counts | 512 × 2 | 245,573.3 | 11,665.1 | 21.05× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,695.2 | 550.0 | 21.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 600.0 | 21.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,950.5 | 600.0 | 21.58× faster |
| unique: axis=0, return index | 512 × 2 | 255,813.4 | 11,590.2 | 22.07× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,245.2 | 550.0 | 22.26× faster |
| unique: return counts | 8 elements | 11,810.1 | 530.0 | 22.28× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,455.8 | 2,790.0 | 22.39× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,175.9 | 2,720.0 | 22.86× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,810.8 | 2,740.0 | 22.92× faster |
| Arguments: var correction | 8 × 3, float64 | 11,730.1 | 510.0 | 23.00× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 281,973.8 | 12,130.2 | 23.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,000.0 | 600.0 | 23.33× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 63,630.9 | 2,690.0 | 23.65× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,625.2 | 480.0 | 24.22× faster |
| Arguments: std correction | 8 × 3, float64 | 12,025.2 | 495.0 | 24.29× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,650.2 | 470.0 | 24.79× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,005.8 | 2,325.0 | 24.95× faster |
| unique | 3 elements | 10,200.0 | 386.2 | 26.41× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,645.3 | 840.0 | 26.96× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,675.8 | 2,090.0 | 27.12× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 16,500.5 | 600.0 | 27.50× faster |
| Arguments: unique options | 8 elements | 22,345.3 | 810.0 | 27.59× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,850.5 | 600.0 | 28.08× faster |
| unique with inverse indices | 8 elements, float64, reversed | 18,300.0 | 650.0 | 28.15× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,005.8 | 2,030.0 | 28.57× faster |
| isclose | 3 elements | 17,754.7 | 605.5 | 29.32× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,850.8 | 1,940.0 | 30.85× faster |
| std | 3 elements | 12,135.2 | 327.0 | 37.11× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 54,875.7 | 990.0 | 55.43× faster |
| allclose | 3 elements | 20,000.8 | 345.5 | 57.89× faster |
| unique: axis=0, return index | 8 × 2 | 45,780.6 | 730.0 | 62.71× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 65,165.9 | 920.0 | 70.83× faster |
| unique: axis=0, return counts | 8 × 2 | 53,180.7 | 745.1 | 71.37× faster |
| 3D vector cross product | pre-existing rows | 21,757.3 | 163.9 | 132.75× faster |
| cross | 3 elements | 23,212.3 | 165.8 | 140.00× faster |
| Array protocol: repr | 3 int64 elements | 32,020.4 | 204.3 | 156.73× faster |
| coplanar | 4 points | 29,156.4 | 74.0 | 394.01× faster |
| coplanar | 1,024 points | 1,324,500.1 | 1,677.0 | 789.80× faster |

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

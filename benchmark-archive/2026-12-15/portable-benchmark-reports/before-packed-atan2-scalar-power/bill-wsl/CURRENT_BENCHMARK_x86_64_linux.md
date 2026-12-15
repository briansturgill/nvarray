# nvarray full benchmark (x86_64, linux)

**2026-12-15 13:25 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1930/1997**
Median nvarray vs NumPy: **2.69× faster** · Average nvarray vs NumPy: **4.98× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 900.0 | 2,550.0 | 2.83× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 890.0 | 2,485.1 | 2.79× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 890.0 | 2,360.1 | 2.65× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 915.0 | 2,410.0 | 2.63× slower |
| ceil **NumPy wins** | 1,024 elements | 676.8 | 1,650.8 | 2.44× slower |
| floor **NumPy wins** | 1,024 elements | 684.7 | 1,649.1 | 2.41× slower |
| trunc **NumPy wins** | 1,024 elements | 722.5 | 1,720.5 | 2.38× slower |
| rint **NumPy wins** | 1,024 elements | 788.0 | 1,609.5 | 2.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,600.0 | 34,800.5 | 1.87× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,785.1 | 20,970.2 | 1.52× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,890.1 | 18,655.2 | 1.45× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,380.2 | 16,445.3 | 1.45× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,975.0 | 2,630.1 | 1.33× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,400.0 | 21,950.0 | 1.26× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 2,600.0 | 1.24× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,700.0 | 23,100.0 | 1.24× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 720.9 | 882.9 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 17,800.0 | 1.21× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 29,850.0 | 36,100.5 | 1.21× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 746.5 | 901.6 | 1.21× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 739.5 | 885.8 | 1.20× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,104.6 | 7,256.6 | 1.19× slower |
| log **NumPy wins** | 1,024 elements | 5,210.6 | 6,174.1 | 1.18× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 751.4 | 885.0 | 1.18× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 770.3 | 898.0 | 1.17× slower |
| right shift **NumPy wins** | 1,024 elements | 869.0 | 1,012.5 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,500.0 | 22,701.0 | 1.16× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,660.1 | 8,855.1 | 1.16× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 815.3 | 938.6 | 1.15× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 765.6 | 877.8 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,800.0 | 22,700.5 | 1.15× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 885.1 | 1,013.0 | 1.14× slower |
| log2 **NumPy wins** | 1,024 elements | 5,394.6 | 6,167.1 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,100.0 | 18,200.5 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,400.0 | 19,401.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 20,401.0 | 22,601.0 | 1.11× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 796.4 | 880.7 | 1.11× slower |
| vecdot **NumPy wins** | 1,024 elements | 820.0 | 903.0 | 1.10× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,125.1 | 10,045.1 | 1.10× slower |
| log1p **NumPy wins** | 1,024 elements | 6,848.1 | 7,514.1 | 1.10× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,800.2 | 18,115.2 | 1.08× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 8,090.1 | 8,685.1 | 1.07× slower |
| 2D where with reversed rows **NumPy wins** | 8 × 12 source, bool, transposed-strided | 1,400.0 | 1,500.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,400.0 | 17,500.0 | 1.07× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 21,970.3 | 23,425.3 | 1.07× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 850.0 | 900.0 | 1.06× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,900.0 | 1.06× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,210.1 | 10,740.2 | 1.05× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,376.6 | 6,707.1 | 1.05× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,375.1 | 5,623.1 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 120.0 | 125.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.5 | 126.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 120.5 | 126.0 | 1.05× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 21,940.3 | 22,865.3 | 1.04× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,550.0 | 1,610.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 121.0 | 124.5 | 1.03× slower |
| true divide **NumPy wins** | 1,024 elements | 948.3 | 966.6 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 14,567.2 | 14,843.2 | 1.02× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,530.0 | 4,585.1 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 82.3 | 83.3 | 1.01× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,460.7 | 2,489.8 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 14,522.2 | 14,681.2 | 1.01× slower |
| Array method: tolist **NumPy wins** | 1,024 elements | 25,806.3 | 26,026.3 | 1.01× slower |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 82.8 | 82.8 | same speed |
| divide | 1,024 elements | 954.9 | 952.7 | 1.00× faster |
| left shift | 1,024 elements | 725.5 | 722.6 | 1.00× faster |
| isfinite | 1,024 elements | 626.0 | 622.5 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 266.5 | 262.0 | 1.02× faster |
| integer equal | 1,024 elements, int64 | 680.2 | 663.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 151.3 | 147.2 | 1.03× faster |
| Array method: tolist | 3 elements | 210.6 | 204.3 | 1.03× faster |
| arctan | 1,024 elements | 6,354.6 | 6,162.1 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,675.1 | 8,385.1 | 1.03× faster |
| Output reuse: log1p | 8 × 3, float64 | 580.0 | 560.0 | 1.04× faster |
| exp | 1,024 elements | 5,442.1 | 5,247.6 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,335.0 | 2,250.0 | 1.04× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 133,530.3 | 126,155.2 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 111,300.5 | 104,825.4 | 1.06× faster |
| Output reuse: exp | 512 × 3, float64 | 7,610.1 | 7,080.1 | 1.07× faster |
| integer not equal | 1,024 elements, int64 | 710.2 | 659.7 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,705.1 | 8,050.1 | 1.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 790.0 | 730.0 | 1.08× faster |
| Array method: tolist.rows | 3 × 3 float64 | 317.0 | 291.5 | 1.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,635.1 | 8,805.1 | 1.09× faster |
| integer operator.equal | 1,024 elements, int64 | 723.0 | 660.5 | 1.09× faster |
| Output reuse: log | 8 × 3, float64 | 570.0 | 520.0 | 1.10× faster |
| random.uniform | 1,024 elements | 7,961.1 | 7,246.1 | 1.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,100.0 | 2,800.0 | 1.11× faster |
| operator.left shift | 1,024 elements | 798.9 | 719.2 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 200.0 | 180.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Output reuse: degrees | 8 × 3, float64 | 460.0 | 410.0 | 1.12× faster |
| fmin.different | 1,024 elements | 784.5 | 698.5 | 1.12× faster |
| Array method: transpose | 3 elements | 313.0 | 278.5 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| logical not | 1,024 elements | 1,130.5 | 1,002.4 | 1.13× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,540.0 | 1,360.0 | 1.13× faster |
| integer operator.not equal | 1,024 elements, int64 | 750.0 | 662.1 | 1.13× faster |
| divmod | 1,024 elements | 9,306.0 | 8,180.1 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 107,666.9 | 94,608.8 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 479.8 | 421.4 | 1.14× faster |
| fmax | 1,024 elements | 849.5 | 746.0 | 1.14× faster |
| interp | 1,024 elements | 6,234.1 | 5,437.1 | 1.15× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,275.1 | 5,440.1 | 1.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 3,100.0 | 1.16× faster |
| arctan2 | 1,024 elements | 15,318.7 | 13,188.2 | 1.16× faster |
| fmin | 1,024 elements | 889.0 | 765.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 86,836.7 | 74,523.5 | 1.17× faster |
| Array method: transpose | 1,024 elements | 331.5 | 284.0 | 1.17× faster |
| bincount | 1,024 elements | 1,293.0 | 1,099.5 | 1.18× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,690.0 | 3,985.0 | 1.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,800.0 | 1.18× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| mod | 1,024 elements | 7,572.2 | 6,361.8 | 1.19× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 460.0 | 1.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| square | 3 elements | 389.5 | 324.0 | 1.20× faster |
| Array method: reshape | 1,024 elements | 259.0 | 213.8 | 1.21× faster |
| Output reuse: square | 512 × 3, float64 | 880.0 | 725.0 | 1.21× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,400.0 | 1,150.0 | 1.22× faster |
| size | 3 elements | 309.0 | 253.5 | 1.22× faster |
| power | 3 elements | 468.4 | 384.1 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 745.1 | 610.0 | 1.22× faster |
| pow | 3 elements | 469.2 | 383.7 | 1.22× faster |
| Output reuse: arctan | 8 × 3, float64 | 590.0 | 480.0 | 1.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 960.1 | 780.0 | 1.23× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 770.0 | 1.23× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 470.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Output reuse: log10 | 8 × 3, float64 | 620.0 | 500.0 | 1.24× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,545.1 | 1,240.0 | 1.25× faster |
| around.decimals | 1,024 elements | 4,676.1 | 3,744.0 | 1.25× faster |
| round | 1,024 elements | 1,884.8 | 1,508.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: arcsin | 8 × 3, float64 | 600.0 | 480.0 | 1.25× faster |
| remainder | 1,024 elements | 7,991.3 | 6,380.3 | 1.25× faster |
| round.decimals | 1,024 elements | 4,632.6 | 3,695.1 | 1.25× faster |
| Output reuse: square | 8 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| isinf | 1,024 elements | 645.0 | 512.5 | 1.26× faster |
| floor divide | 1,024 elements | 8,610.9 | 6,841.3 | 1.26× faster |
| Output reuse: equal | 512 × 3, float64 | 945.0 | 750.0 | 1.26× faster |
| log10 | 1,024 elements | 8,342.1 | 6,617.1 | 1.26× faster |
| Output reuse: less equal | 512 × 3, float64 | 950.0 | 750.1 | 1.27× faster |
| Output reuse: trunc | 8 × 3, float64 | 470.0 | 370.0 | 1.27× faster |
| Output reuse: exp | 8 × 3, float64 | 585.0 | 460.0 | 1.27× faster |
| trunc | 3 elements | 419.0 | 329.0 | 1.27× faster |
| Output reuse: less | 512 × 3, float64 | 960.1 | 750.0 | 1.28× faster |
| Arguments: bincount weights | 512 elements | 1,130.0 | 880.0 | 1.28× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 450.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,798.8 | 2,170.1 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 220.0 | 170.0 | 1.29× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,640.0 | 3,570.0 | 1.30× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,070.8 | 14,630.7 | 1.30× faster |
| around | 1,024 elements | 1,914.5 | 1,467.5 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,715.0 | 1,310.1 | 1.31× faster |
| Output reuse: greater | 512 × 3, float64 | 1,010.0 | 770.0 | 1.31× faster |
| flip | 3 elements | 533.5 | 404.5 | 1.32× faster |
| unique | 1,024 elements | 12,395.2 | 9,393.1 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 253.0 | 191.5 | 1.32× faster |
| remainder | 3 elements | 450.1 | 339.7 | 1.32× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,550.0 | 1,165.0 | 1.33× faster |
| less | 1,024 elements | 608.8 | 457.1 | 1.33× faster |
| mod | 3 elements | 453.5 | 340.3 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,050.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.5 | 900.0 | 1.33× faster |
| logical and | 1,024 elements | 1,629.2 | 1,219.0 | 1.34× faster |
| Array method: ravel | 1,024 elements | 186.5 | 139.5 | 1.34× faster |
| less equal | 1,024 elements | 611.9 | 457.0 | 1.34× faster |
| Output reuse: sign | 512 × 3, float64 | 1,690.0 | 1,260.0 | 1.34× faster |
| Array method: ravel | 3 elements | 189.4 | 140.2 | 1.35× faster |
| Output reuse: signbit | 512 × 3, float64 | 730.0 | 540.0 | 1.35× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,100.5 | 10,400.0 | 1.36× faster |
| subtract | 1,024 elements | 709.0 | 521.9 | 1.36× faster |
| Output reuse: power | 8 × 3, float64 | 1,010.0 | 740.0 | 1.36× faster |
| Output reuse: floor divide | 8 × 3, float64 | 890.0 | 650.0 | 1.37× faster |
| vector norm: ord=3, axis=0 | 512 elements | 11,970.1 | 8,735.1 | 1.37× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,607.8 | 14,215.7 | 1.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,055.2 | 8,730.1 | 1.38× faster |
| integer maximum | 1,024 elements, int64 | 767.8 | 556.0 | 1.38× faster |
| logical xor | 1,024 elements | 1,612.9 | 1,166.4 | 1.38× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,090.1 | 8,740.1 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,300.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,300.0 | 1.38× faster |
| not equal | 1,024 elements | 645.4 | 465.8 | 1.39× faster |
| equal | 1,024 elements | 634.3 | 457.3 | 1.39× faster |
| add | 1,024 elements | 728.9 | 525.1 | 1.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,015.0 | 730.1 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 782.6 | 560.3 | 1.40× faster |
| Array method: reshape | 3 elements | 262.7 | 188.0 | 1.40× faster |
| fromiter | 1,024 elements | 20,870.8 | 14,875.2 | 1.40× faster |
| Arguments: fromiter count | 512 Python integers | 10,570.2 | 7,490.1 | 1.41× faster |
| greater | 1,024 elements | 645.7 | 457.1 | 1.41× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 14,701.0 | 10,400.0 | 1.41× faster |
| where(condition): 1d | 8 elements | 410.0 | 290.0 | 1.41× faster |
| squeeze | 1 × 3 | 349.0 | 246.5 | 1.42× faster |
| isnan | 1,024 elements | 669.0 | 472.5 | 1.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 3,100.0 | 1.42× faster |
| random.seed | seed value | 1,587.5 | 1,116.5 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 30,050.5 | 21,000.0 | 1.43× faster |
| Output reuse: divide | 512 × 3, float64 | 1,560.0 | 1,090.1 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,800.0 | 4,750.0 | 1.43× faster |
| Output reuse: remainder | 8 × 3, float64 | 860.0 | 600.0 | 1.43× faster |
| flip | 1,024 elements | 531.0 | 370.0 | 1.44× faster |
| sqrt | 1,024 elements | 1,116.8 | 776.1 | 1.44× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 590.0 | 410.0 | 1.44× faster |
| float64 | scalar 3 | 191.5 | 133.0 | 1.44× faster |
| greater equal | 1,024 elements | 658.9 | 457.6 | 1.44× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,600.1 | 1,110.1 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| floor divide | 3 elements | 453.6 | 313.9 | 1.45× faster |
| multiply | 1,024 elements | 804.3 | 556.4 | 1.45× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,360.0 | 1,630.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 480.0 | 330.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,120.0 | 765.0 | 1.46× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| float64 | scalar 1,024 | 195.0 | 132.5 | 1.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,090.0 | 740.0 | 1.47× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 9,200.0 | 1.48× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 3,400.5 | 2,300.0 | 1.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,700.0 | 4,500.0 | 1.49× faster |
| Array method: prod | 1,024 elements | 1,822.5 | 1,223.5 | 1.49× faster |
| Output reuse: sinh | 8 × 3, float64 | 710.0 | 475.0 | 1.49× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.5 | 2,600.0 | 1.50× faster |
| nvarray | 3 elements | 218.5 | 145.5 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,270.0 | 845.0 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,450.5 | 11,600.0 | 1.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,255.0 | 830.0 | 1.51× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 12,600.0 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,350.0 | 890.0 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,600.0 | 11,600.0 | 1.52× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,200.0 | 9,301.0 | 1.53× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,700.0 | 12,900.0 | 1.53× faster |
| sign | 1,024 elements | 1,225.6 | 802.2 | 1.53× faster |
| empty | 1,024 elements | 244.0 | 159.5 | 1.53× faster |
| iterable | 3 elements | 177.5 | 115.5 | 1.54× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,815.0 | 1,170.0 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,820.0 | 2,440.1 | 1.57× faster |
| zeros | 3 elements | 220.3 | 140.7 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| signbit | 1,024 elements | 579.5 | 369.0 | 1.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,800.0 | 14,500.0 | 1.57× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,760.0 | 1.57× faster |
| sqrt out | 512 elements | 850.0 | 540.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,700.0 | 2,350.0 | 1.57× faster |
| Arguments: take clip | 512 × 3, float64 | 2,850.1 | 1,810.0 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 900.0 | 570.0 | 1.58× faster |
| concatenate | 3 elements | 632.5 | 400.5 | 1.58× faster |
| concatenate | 1,024 elements | 1,116.0 | 706.0 | 1.58× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,160.2 | 7,675.1 | 1.58× faster |
| Output reuse: radians | 8 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| atleast 1d | 1,024 elements | 345.5 | 217.5 | 1.59× faster |
| atleast 1d | 3 elements | 345.0 | 217.0 | 1.59× faster |
| iterable | 1,024 elements | 180.0 | 113.0 | 1.59× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 61,590.7 | 38,645.4 | 1.59× faster |
| integer multiply | 1,024 elements, int64 | 838.1 | 525.0 | 1.60× faster |
| hypot | 1,024 elements | 9,725.8 | 6,085.9 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| Output reuse: negative | 512 × 3, float64 | 820.0 | 510.0 | 1.61× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,800.0 | 14,801.0 | 1.61× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,700.0 | 14,100.0 | 1.61× faster |
| zeros | 1,024 elements | 358.0 | 221.9 | 1.61× faster |
| Array method: astype | 1,024 elements | 907.4 | 561.9 | 1.61× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,600.0 | 1.62× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,180.1 | 2,580.0 | 1.62× faster |
| minimum | 1,024 elements | 784.9 | 484.4 | 1.62× faster |
| maximum | 1,024 elements | 760.8 | 469.2 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.5 | 2,700.0 | 1.63× faster |
| square | 1,024 elements | 732.5 | 448.5 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,520.1 | 930.0 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,260.0 | 770.0 | 1.64× faster |
| empty | 3 elements | 227.3 | 138.4 | 1.64× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,356.8 | 3,259.9 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,190.0 | 720.0 | 1.65× faster |
| frombuffer.writable | 1,024 elements | 282.0 | 170.5 | 1.65× faster |
| Array method: max | 1,024 elements | 860.2 | 518.0 | 1.66× faster |
| copysign | 3 elements | 418.5 | 252.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Arguments: bincount weights | 8 elements | 600.0 | 360.0 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,040.0 | 620.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,200.0 | 2,500.0 | 1.68× faster |
| fabs | 3 elements | 383.5 | 228.0 | 1.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,900.0 | 14,200.0 | 1.68× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 950.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,600.0 | 1.69× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,370.0 | 1,400.0 | 1.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,140.0 | 670.0 | 1.70× faster |
| Array method: min | 1,024 elements | 864.4 | 505.8 | 1.71× faster |
| Output reuse: isfinite | 512 × 3, float64 | 840.0 | 490.1 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,050.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 700.0 | 1.71× faster |
| array | 3 elements | 385.3 | 224.4 | 1.72× faster |
| nvarray | 1,024 elements | 342.2 | 199.1 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,100.0 | 5,850.0 | 1.73× faster |
| take | 1,024 elements | 2,670.5 | 1,544.5 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,400.0 | 3,700.0 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 900.0 | 520.0 | 1.73× faster |
| Arguments: transpose axes | 512 × 3, float64 | 675.0 | 390.0 | 1.73× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 68,065.8 | 39,300.4 | 1.73× faster |
| integer subtract | 1,024 elements, int64 | 730.4 | 420.3 | 1.74× faster |
| expm1 | 3 elements | 381.5 | 219.0 | 1.74× faster |
| where(condition): 1d | 512 elements | 1,430.0 | 820.0 | 1.74× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 392.8 | 225.1 | 1.75× faster |
| atleast 2d | 3 elements | 617.0 | 353.0 | 1.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,800.1 | 1,600.0 | 1.75× faster |
| Array method: flatten | 3 elements | 317.6 | 181.2 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,000.0 | 5,700.0 | 1.75× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,960.8 | 39,295.5 | 1.75× faster |
| Array method: copy | 3 elements | 307.7 | 175.2 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,500.0 | 1.76× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,485.8 | 39,460.5 | 1.76× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,360.0 | 770.0 | 1.77× faster |
| Output reuse: rint | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Arguments: transpose axes | 8 × 3, float64 | 655.1 | 370.0 | 1.77× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,645.4 | 17,855.3 | 1.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 400.0 | 1.77× faster |
| degrees | 3 elements | 401.7 | 226.1 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,030.2 | 6,760.0 | 1.78× faster |
| integer operator.multiply | 1,024 elements, int64 | 921.1 | 517.5 | 1.78× faster |
| Output reuse: abs | 512 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| rad2deg | 3 elements | 404.4 | 227.1 | 1.78× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 840.0 | 470.0 | 1.79× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,180.0 | 660.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,200.5 | 12,400.0 | 1.79× faster |
| Output reuse: invert | 512 × 3, int64 | 860.0 | 480.0 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 780.0 | 435.0 | 1.79× faster |
| Output reuse: arccos | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 4,850.7 | 2,701.1 | 1.80× faster |
| radians | 3 elements | 391.9 | 218.0 | 1.80× faster |
| deg2rad | 3 elements | 401.9 | 223.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| integer absolute | 1,024 elements, int64 | 693.3 | 382.8 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,200.5 | 12,800.0 | 1.81× faster |
| log10 | 3 elements | 404.5 | 223.0 | 1.81× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 430.0 | 1.81× faster |
| subtract | 3 elements | 427.6 | 235.2 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,000.5 | 5,500.0 | 1.82× faster |
| integer abs | 1,024 elements, int64 | 701.7 | 385.2 | 1.82× faster |
| bitwise and | 1,024 elements | 759.2 | 416.6 | 1.82× faster |
| Output reuse: add | 512 × 3, float64 | 1,240.1 | 680.0 | 1.82× faster |
| bitwise or | 1,024 elements | 769.2 | 421.6 | 1.82× faster |
| multiply | 3 elements | 429.8 | 235.2 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| fromiter | 3 elements | 815.5 | 445.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,200.5 | 12,100.5 | 1.83× faster |
| Output reuse: concatenate | 8 × 3, float64 | 900.0 | 490.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,050.0 | 2,200.0 | 1.84× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 810.0 | 440.0 | 1.84× faster |
| add | 3 elements | 435.9 | 236.6 | 1.84× faster |
| sinh | 3 elements | 402.5 | 218.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 3,300.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 3,300.0 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| var | 1,024 elements | 14,593.7 | 7,856.6 | 1.86× faster |
| bincount | 3 elements | 422.5 | 227.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,500.0 | 5,100.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,300.0 | 12,501.0 | 1.86× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 370.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,950.5 | 12,300.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,450.5 | 5,600.0 | 1.87× faster |
| repeat | 1,024 elements | 2,765.5 | 1,479.5 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,300.5 | 2,300.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,450.5 | 12,000.0 | 1.87× faster |
| log1p | 3 elements | 438.0 | 234.0 | 1.87× faster |
| integer negative | 1,024 elements, int64 | 621.6 | 331.9 | 1.87× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 787.3 | 420.1 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 750.0 | 400.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| integer operator.subtract | 1,024 elements, int64 | 752.1 | 400.9 | 1.88× faster |
| log2 | 3 elements | 430.5 | 229.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| fmin | 3 elements | 488.0 | 259.5 | 1.88× faster |
| log | 3 elements | 437.5 | 232.5 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 850.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 850.0 | 1.88× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,800.0 | 5,200.0 | 1.88× faster |
| empty like | 3 elements | 377.0 | 200.0 | 1.88× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,695.1 | 2,490.0 | 1.89× faster |
| rint | 3 elements | 431.0 | 228.5 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,350.0 | 2,300.0 | 1.89× faster |
| integer operator.absolute | 1,024 elements, int64 | 721.8 | 381.6 | 1.89× faster |
| integer add | 1,024 elements, int64 | 743.5 | 393.0 | 1.89× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 789.3 | 416.3 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| linalg.norm | 1,024 elements | 1,716.4 | 899.7 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 2,300.5 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,400.0 | 2,300.0 | 1.91× faster |
| Output reuse: sqrt | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,800.0 | 7,200.0 | 1.92× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,225.2 | 6,370.1 | 1.92× faster |
| isscalar | 1,024 elements | 842.0 | 438.5 | 1.92× faster |
| arctan | 3 elements | 409.0 | 213.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,600.0 | 1.92× faster |
| bitwise xor | 1,024 elements | 761.3 | 395.6 | 1.92× faster |
| matmul | 1,024 elements | 902.0 | 468.6 | 1.92× faster |
| var | 3 elements | 12,582.7 | 6,529.6 | 1.93× faster |
| diagonal | 32 × 32 | 905.0 | 469.5 | 1.93× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,800.5 | 11,300.0 | 1.93× faster |
| arcsin | 3 elements | 427.5 | 221.5 | 1.93× faster |
| logical xor | 3 elements | 431.4 | 222.9 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,000.5 | 12,400.0 | 1.94× faster |
| fmax | 3 elements | 499.0 | 257.5 | 1.94× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,260.0 | 650.0 | 1.94× faster |
| atleast 2d | 1,024 elements | 618.5 | 319.0 | 1.94× faster |
| frombuffer.writable | 3 elements | 322.0 | 166.0 | 1.94× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 446.6 | 229.7 | 1.94× faster |
| 3D vector subtraction | pre-existing rows | 443.6 | 228.1 | 1.94× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 7,300.0 | 1.95× faster |
| logical or | 3 elements | 432.8 | 222.0 | 1.95× faster |
| 2D vector subtraction | pre-existing rows | 442.0 | 226.7 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 585.0 | 300.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.5 | 2,100.0 | 1.95× faster |
| true divide | 3 elements | 418.5 | 214.3 | 1.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 30,585.3 | 15,660.2 | 1.95× faster |
| Output reuse: invert | 8 × 3, int64 | 450.0 | 230.0 | 1.96× faster |
| Output reuse: abs | 8 × 3, float64 | 450.1 | 230.0 | 1.96× faster |
| divide | 3 elements | 419.6 | 214.4 | 1.96× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 30,675.3 | 15,670.2 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,150.0 | 10,800.0 | 1.96× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,300.0 | 7,300.5 | 1.96× faster |
| normalize | 1,024 elements | 3,362.7 | 1,715.9 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,600.0 | 1.96× faster |
| Output reuse: cos | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| 2D vector addition | pre-existing rows | 444.2 | 225.8 | 1.97× faster |
| ndim | 1,024 elements | 277.5 | 141.0 | 1.97× faster |
| Output reuse: add | 8 × 3, float64 | 730.0 | 370.0 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,551.0 | 9,900.0 | 1.97× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,150.5 | 2,100.0 | 1.98× faster |
| integer operator.add | 1,024 elements, int64 | 789.2 | 399.3 | 1.98× faster |
| fmin.different | 3 elements | 392.0 | 198.0 | 1.98× faster |
| ndim | 3 elements | 279.0 | 140.5 | 1.99× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 14,900.0 | 7,500.0 | 1.99× faster |
| 3D vector addition | pre-existing rows | 453.3 | 227.7 | 1.99× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,400.0 | 12,250.5 | 1.99× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 31,565.4 | 15,815.2 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 850.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 700.0 | 350.0 | 2.00× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,440.0 | 720.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,600.5 | 9,300.0 | 2.00× faster |
| isnan | 3 elements | 435.0 | 217.0 | 2.00× faster |
| frombuffer | 1,024 elements | 346.5 | 172.0 | 2.01× faster |
| Output reuse: stack | 512 × 3, float64 | 7,840.1 | 3,890.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,200.0 | 10,500.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,000.5 | 12,350.5 | 2.02× faster |
| in-place mod | 1,024 elements | 8,300.0 | 4,100.0 | 2.02× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,500.5 | 12,100.0 | 2.02× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,050.5 | 2,000.0 | 2.03× faster |
| integer power | 3 elements, int64 | 419.9 | 207.3 | 2.03× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,460.0 | 720.0 | 2.03× faster |
| Output reuse: subtract | 8 × 3, float64 | 710.0 | 350.0 | 2.03× faster |
| sinh | 1,024 elements | 11,522.2 | 5,677.6 | 2.03× faster |
| exp | 3 elements | 446.5 | 220.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,750.5 | 11,700.0 | 2.03× faster |
| signbit | 3 elements | 379.5 | 186.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 2,800.0 | 2.04× faster |
| frombuffer | 3 elements | 358.5 | 176.0 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 458.9 | 225.2 | 2.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,400.0 | 10,000.0 | 2.04× faster |
| isinf | 3 elements | 400.0 | 196.0 | 2.04× faster |
| Output reuse: sign | 8 × 3, float64 | 490.0 | 240.0 | 2.04× faster |
| integer pow | 3 elements, int64 | 429.6 | 210.3 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,300.0 | 2.04× faster |
| Array method: flatten | 1,024 elements | 483.1 | 236.2 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,200.0 | 2.05× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| Output reuse: isnan | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 582.0 | 284.5 | 2.05× faster |
| diagonal | 1 × 3 | 859.5 | 420.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,050.5 | 9,300.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,500.0 | 10,000.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 2,000.0 | 2.05× faster |
| integer operator.negative | 1,024 elements, int64 | 674.6 | 328.9 | 2.05× faster |
| size | 1,024 elements | 317.0 | 154.5 | 2.05× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| empty like | 1,024 elements | 386.5 | 188.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| isfinite | 3 elements | 384.0 | 186.5 | 2.06× faster |
| operator.xor | 1,024 elements | 781.2 | 379.3 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| where(condition): 2d | 512 × 2 | 5,080.1 | 2,460.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 475.0 | 230.0 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 930.1 | 450.0 | 2.07× faster |
| Output reuse: tan | 8 × 3, float64 | 600.0 | 290.0 | 2.07× faster |
| Output reuse: sin | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| squeeze | 1 × 16 × 64 | 365.5 | 176.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,600.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,550.0 | 745.1 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,400.0 | 9,800.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,500.0 | 720.0 | 2.08× faster |
| isscalar | 3 elements | 823.0 | 395.0 | 2.08× faster |
| sin out | 8 elements | 490.0 | 235.0 | 2.09× faster |
| Output reuse: negative | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| Output reuse: fabs | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| negative | 1,024 elements | 632.0 | 301.7 | 2.09× faster |
| logical or | 1,024 elements | 1,643.7 | 784.6 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,400.0 | 2,100.0 | 2.10× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 630.0 | 300.0 | 2.10× faster |
| Arguments: take clip | 8 × 3, float64 | 1,430.0 | 680.0 | 2.10× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,801.0 | 11,300.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| nonzero | 1,024 elements | 3,084.0 | 1,460.5 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 2,600.0 | 2.12× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,342.6 | 634.3 | 2.12× faster |
| bitwise not | 1,024 elements | 631.9 | 298.1 | 2.12× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,200.0 | 8,100.0 | 2.12× faster |
| Array method: astype | 3 elements | 409.4 | 192.7 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| copy | 3 elements | 544.0 | 256.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,050.5 | 5,200.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,000.0 | 4,700.0 | 2.13× faster |
| Output reuse: take | 8 × 3, float64 | 2,065.0 | 970.0 | 2.13× faster |
| Array method: copy | 1,024 elements | 519.7 | 243.8 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 750.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| operator.divmod | 3 elements | 1,007.8 | 472.1 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,200.0 | 2.14× faster |
| integer mod | 1,024 elements, int64 | 7,927.4 | 3,706.9 | 2.14× faster |
| abs | 1,024 elements | 683.7 | 319.7 | 2.14× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,535.0 | 1,185.0 | 2.14× faster |
| column stack | 1,024 elements | 3,168.5 | 1,479.5 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| arcsinh | 3 elements | 452.5 | 211.0 | 2.14× faster |
| arctan2 | 3 elements | 469.5 | 218.9 | 2.14× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,954.7 | 3,706.6 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,700.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,750.0 | 5,000.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,420.0 | 660.0 | 2.15× faster |
| random.randint | 1,024 elements | 13,547.2 | 6,296.1 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,600.0 | 2.15× faster |
| bitwise invert | 1,024 elements | 634.7 | 294.0 | 2.16× faster |
| integer true divide | 1,024 elements, int64 | 2,467.0 | 1,142.1 | 2.16× faster |
| tan | 3 elements | 404.6 | 187.3 | 2.16× faster |
| 3D vector component-wise division | pre-existing rows | 434.7 | 201.2 | 2.16× faster |
| dot | 1,024 elements | 776.5 | 359.2 | 2.16× faster |
| integer remainder | 1,024 elements, int64 | 7,988.0 | 3,694.9 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,850.0 | 2.16× faster |
| Output reuse: left shift | 8 × 3, int64 | 800.0 | 370.0 | 2.16× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.1 | 370.0 | 2.16× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,030.0 | 1,400.0 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,950.0 | 900.0 | 2.17× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,300.1 | 2,440.0 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,200.5 | 11,600.0 | 2.17× faster |
| integer divmod | 3 elements, int64 | 998.5 | 459.6 | 2.17× faster |
| 2D vector component-wise division | pre-existing rows | 430.6 | 198.2 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,300.0 | 2.17× faster |
| invert | 1,024 elements | 629.3 | 289.2 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 2,250.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,200.0 | 2.18× faster |
| sin out | 512 elements | 3,460.1 | 1,585.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,100.5 | 9,200.5 | 2.18× faster |
| integer positive | 3 elements, int64 | 393.8 | 180.0 | 2.19× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,900.0 | 1,325.1 | 2.19× faster |
| sin | 3 elements | 405.6 | 185.0 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 18,001.0 | 8,200.0 | 2.20× faster |
| arccos | 3 elements | 411.2 | 187.3 | 2.20× faster |
| arange | 1,024 elements | 775.7 | 352.6 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| in-place power | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| positive | 3 elements | 392.1 | 178.1 | 2.20× faster |
| integer divide | 1,024 elements, int64 | 2,496.3 | 1,131.1 | 2.21× faster |
| cos | 3 elements | 409.6 | 185.4 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 437.2 | 197.7 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,300.0 | 2.22× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 910.0 | 410.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 450.5 | 2.22× faster |
| Output reuse: clip | 512 × 3, float64 | 3,430.1 | 1,545.1 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.5 | 1,800.0 | 2.22× faster |
| integer greater | 3 elements, int64 | 421.7 | 189.6 | 2.22× faster |
| integer power | 1,024 elements, int64 | 2,075.0 | 932.8 | 2.22× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,695.1 | 2,110.0 | 2.23× faster |
| arange | 3 elements | 487.3 | 218.7 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,600.0 | 2.23× faster |
| integer less equal | 3 elements, int64 | 419.1 | 187.5 | 2.24× faster |
| sqrt out | 8 elements | 470.0 | 210.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,600.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,600.0 | 8,750.5 | 2.24× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,280.1 | 2,355.1 | 2.24× faster |
| invert | 3 elements | 354.6 | 158.1 | 2.24× faster |
| integer mod | 3 elements, int64 | 436.6 | 194.6 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,800.0 | 10,600.0 | 2.25× faster |
| Arguments: tobytes order | 8 × 3, float64 | 450.0 | 200.1 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 3,200.0 | 2.25× faster |
| integer less | 3 elements, int64 | 423.5 | 188.1 | 2.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,150.0 | 4,500.0 | 2.26× faster |
| integer equal | 3 elements, int64 | 422.0 | 187.0 | 2.26× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,840.3 | 7,895.1 | 2.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,300.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,101.0 | 10,200.0 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| ceil | 3 elements | 425.3 | 187.5 | 2.27× faster |
| interp.periodic | 1,024 elements | 37,501.5 | 16,527.7 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,100.5 | 11,500.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 2,400.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,450.5 | 2,400.0 | 2.27× faster |
| squared distance | 1,024 elements | 1,750.9 | 770.9 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,000.0 | 2,200.0 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,050.0 | 900.0 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 7,200.0 | 2.28× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 15,950.0 | 7,000.0 | 2.28× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,729.6 | 3,828.8 | 2.28× faster |
| hypot | 3 elements | 446.3 | 195.4 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.5 | 2.28× faster |
| floor | 3 elements | 430.6 | 188.5 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| right shift | 3 elements | 429.3 | 187.8 | 2.29× faster |
| integer operator.power | 1,024 elements, int64 | 2,084.9 | 911.9 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.5 | 700.0 | 2.29× faster |
| not equal | 3 elements | 438.1 | 191.5 | 2.29× faster |
| integer pow | 1,024 elements, int64 | 2,108.9 | 921.3 | 2.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,580.1 | 690.0 | 2.29× faster |
| integer add | 3 elements, int64 | 425.6 | 185.7 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,300.5 | 11,900.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,050.0 | 2,200.0 | 2.30× faster |
| left shift | 3 elements | 433.4 | 188.6 | 2.30× faster |
| logical and | 3 elements | 442.7 | 192.5 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| equal | 3 elements | 439.6 | 191.1 | 2.30× faster |
| less | 3 elements | 438.3 | 190.5 | 2.30× faster |
| bitwise and | 3 elements | 427.4 | 185.7 | 2.30× faster |
| maximum | 3 elements | 446.7 | 194.0 | 2.30× faster |
| Array method: all | 1,024 elements | 1,600.6 | 695.0 | 2.30× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 645.0 | 280.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,500.0 | 11,500.0 | 2.30× faster |
| integer remainder | 3 elements, int64 | 443.3 | 192.3 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,750.0 | 9,000.0 | 2.31× faster |
| bitwise or | 3 elements | 428.7 | 185.9 | 2.31× faster |
| array split | 1,024 elements | 9,304.6 | 4,033.6 | 2.31× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,579.0 | 1,118.0 | 2.31× faster |
| integer operator.invert | 1,024 elements, int64 | 660.0 | 286.1 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,000.0 | 10,800.5 | 2.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,650.5 | 4,600.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 2,500.0 | 2.32× faster |
| Output reuse: cos | 512 × 3, float64 | 8,775.1 | 3,780.1 | 2.32× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 1,700.0 | 2.32× faster |
| integer greater equal | 3 elements, int64 | 435.8 | 187.4 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,050.5 | 8,600.0 | 2.33× faster |
| minimum | 3 elements | 468.0 | 200.6 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| squared length | 1,024 elements | 812.7 | 347.9 | 2.34× faster |
| integer absolute | 3 elements, int64 | 384.7 | 164.5 | 2.34× faster |
| Array protocol: pickle | 3 int64 elements | 7,995.8 | 3,409.3 | 2.35× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,650.0 | 2,400.0 | 2.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 16,500.0 | 7,000.0 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.5 | 700.0 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,900.0 | 10,100.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,450.5 | 2.37× faster |
| sign | 3 elements | 402.9 | 170.1 | 2.37× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 7,200.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| bitwise xor | 3 elements | 439.3 | 184.9 | 2.38× faster |
| integer not equal | 3 elements, int64 | 446.4 | 187.6 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,100.0 | 9,700.0 | 2.38× faster |
| inner | 1,024 elements | 879.5 | 369.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| integer subtract | 3 elements, int64 | 425.5 | 178.4 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,100.0 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 2,300.0 | 2.39× faster |
| integer multiply | 3 elements, int64 | 435.1 | 181.9 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,350.0 | 1,400.0 | 2.39× faster |
| bitwise invert | 3 elements | 404.0 | 168.7 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,000.0 | 9,601.0 | 2.40× faster |
| operator.matmul | 1,024 elements | 925.0 | 385.5 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,600.0 | 4,000.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| absolute | 1,024 elements | 703.1 | 292.9 | 2.40× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,200.0 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| divmod | 3 elements | 978.0 | 405.2 | 2.41× faster |
| shape | 3 elements | 300.5 | 124.5 | 2.41× faster |
| greater | 3 elements | 463.0 | 191.8 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 4,100.0 | 2.41× faster |
| logical not | 3 elements | 405.2 | 167.8 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,550.0 | 1,055.0 | 2.42× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,040.0 | 430.0 | 2.42× faster |
| Output reuse: take | 512 × 3, float64 | 4,090.0 | 1,690.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| bitwise not | 3 elements | 407.4 | 168.0 | 2.42× faster |
| less equal | 3 elements | 461.2 | 190.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 300.0 | 2.43× faster |
| integer abs | 3 elements, int64 | 398.8 | 163.8 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,365.1 | 970.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,200.0 | 900.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.5 | 1,800.0 | 2.44× faster |
| greater equal | 3 elements | 463.5 | 189.4 | 2.45× faster |
| result type | 3 elements | 268.0 | 109.2 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,400.0 | 2,200.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,200.0 | 2.45× faster |
| integer minimum | 3 elements, int64 | 429.8 | 175.1 | 2.45× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,200.5 | 7,400.0 | 2.46× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 650.5 | 2.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,600.0 | 10,000.0 | 2.46× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 650.0 | 2.46× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,000.0 | 7,300.5 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,000.0 | 2.47× faster |
| result type | 1,024 elements | 269.7 | 109.2 | 2.47× faster |
| where | 1,024 elements | 1,765.7 | 714.1 | 2.47× faster |
| integer operator.power | 3 elements, int64 | 476.7 | 192.7 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,750.5 | 10,000.0 | 2.48× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,700.0 | 1,090.0 | 2.48× faster |
| cumprod | 1,024 elements | 5,465.3 | 2,203.6 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,900.0 | 5,200.0 | 2.48× faster |
| integer negative | 3 elements, int64 | 413.6 | 166.7 | 2.48× faster |
| 3D vector absolute value | pre-existing rows | 389.1 | 156.7 | 2.48× faster |
| integer maximum | 3 elements, int64 | 439.9 | 177.0 | 2.49× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,050.0 | 2.49× faster |
| flatnonzero | 1,024 elements | 3,915.5 | 1,570.5 | 2.49× faster |
| 2D vector absolute value | pre-existing rows | 386.4 | 154.9 | 2.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,450.5 | 9,400.0 | 2.49× faster |
| split | 1,024 elements | 10,256.1 | 4,106.6 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,000.0 | 3,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 900.0 | 360.0 | 2.50× faster |
| Output reuse: sin | 512 × 3, float64 | 9,430.1 | 3,760.0 | 2.51× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.0 | 2,250.5 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,800.0 | 3,100.0 | 2.52× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 290.0 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 2,800.0 | 2.54× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 280.0 | 2.54× faster |
| 3D vector unary plus | pre-existing rows | 403.7 | 158.9 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,000.0 | 11,800.0 | 2.54× faster |
| Output reuse: tan | 512 × 3, float64 | 11,905.2 | 4,660.0 | 2.55× faster |
| copy | 1,024 elements | 801.0 | 313.0 | 2.56× faster |
| bool | scalar 1,024 | 301.0 | 117.5 | 2.56× faster |
| abs | 3 elements | 407.8 | 159.0 | 2.56× faster |
| Array method: sum | 1,024 elements | 833.6 | 324.9 | 2.57× faster |
| bool | scalar 3 | 302.5 | 117.5 | 2.57× faster |
| sqrt | 3 elements | 395.1 | 153.4 | 2.58× faster |
| absolute | 3 elements | 411.0 | 159.4 | 2.58× faster |
| integer divmod | 1,024 elements, int64 | 9,506.9 | 3,686.9 | 2.58× faster |
| operator.divmod | 1,024 elements | 9,521.6 | 3,690.9 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,550.5 | 600.0 | 2.58× faster |
| shape | 1,024 elements | 300.0 | 116.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D vector unary plus | pre-existing rows | 414.5 | 159.2 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,600.0 | 10,200.0 | 2.61× faster |
| integer operator.less | 3 elements, int64 | 482.0 | 184.7 | 2.61× faster |
| integer operator.not equal | 3 elements, int64 | 490.7 | 188.0 | 2.61× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| operator.right shift | 3 elements | 482.4 | 184.6 | 2.61× faster |
| prod | 1,024 elements | 3,155.5 | 1,207.5 | 2.61× faster |
| operator.floordiv | 3 elements | 499.7 | 190.7 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 270.0 | 2.63× faster |
| integer operator.add | 3 elements, int64 | 473.1 | 179.6 | 2.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| integer operator.less equal | 3 elements, int64 | 486.6 | 184.2 | 2.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: fmax | 8 × 3, float64 | 740.0 | 280.0 | 2.64× faster |
| operator.left shift | 3 elements | 482.2 | 182.3 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,550.0 | 2.65× faster |
| random.rand | 3 elements | 706.5 | 267.0 | 2.65× faster |
| integer operator.bitwise and | 3 elements, int64 | 487.2 | 184.0 | 2.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,150.5 | 2,700.5 | 2.65× faster |
| nonzero | 3 elements | 692.0 | 260.5 | 2.66× faster |
| integer operator.equal | 3 elements, int64 | 489.3 | 184.1 | 2.66× faster |
| nanmax | 1,024 elements, finite/NaN | 3,860.1 | 1,448.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 2,100.5 | 2.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,000.0 | 3,000.0 | 2.67× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| copysign | 1,024 elements | 1,362.0 | 510.5 | 2.67× faster |
| column stack | 3 elements | 2,069.5 | 775.5 | 2.67× faster |
| integer operator.greater equal | 3 elements, int64 | 501.1 | 187.6 | 2.67× faster |
| Output reuse: fmin | 8 × 3, float64 | 750.0 | 280.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| integer operator.bitwise or | 3 elements, int64 | 492.8 | 183.7 | 2.68× faster |
| Array method: prod | 3 elements | 752.5 | 280.5 | 2.68× faster |
| Output reuse: copysign | 8 × 3, float64 | 700.0 | 260.0 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 700.0 | 260.0 | 2.69× faster |
| Output reuse: round | 8 × 3, float64 | 1,320.0 | 490.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,725.0 | 1,010.0 | 2.70× faster |
| unravel index | 3 elements | 835.5 | 309.5 | 2.70× faster |
| integer operator.remainder | 3 elements, int64 | 516.2 | 191.1 | 2.70× faster |
| array split | 3 elements | 8,411.1 | 3,111.5 | 2.70× faster |
| integer operator.subtract | 3 elements, int64 | 473.9 | 175.3 | 2.70× faster |
| negative | 3 elements | 421.2 | 155.7 | 2.71× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,110.1 | 780.0 | 2.71× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,250.0 | 830.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,901.0 | 7,700.0 | 2.71× faster |
| integer operator.multiply | 3 elements, int64 | 487.9 | 179.1 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,200.0 | 4,100.0 | 2.73× faster |
| transpose | 1 × 3 | 516.5 | 189.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| nanmin | 1,024 elements, finite/NaN | 3,956.6 | 1,447.5 | 2.73× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,340.0 | 490.0 | 2.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,830.1 | 1,400.0 | 2.74× faster |
| vstack | 1,024 elements | 3,199.0 | 1,169.0 | 2.74× faster |
| sin | 1,024 elements | 6,517.6 | 2,380.8 | 2.74× faster |
| operator.xor | 3 elements | 500.4 | 182.6 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,700.0 | 9,000.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 800.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,800.5 | 3,200.0 | 2.75× faster |
| operator.floordiv | 1,024 elements | 7,917.6 | 2,861.2 | 2.77× faster |
| Arguments: interp period | 512 elements | 18,360.3 | 6,630.1 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 1,400.0 | 2.79× faster |
| integer operator.positive | 3 elements, int64 | 445.9 | 160.0 | 2.79× faster |
| integer operator.invert | 3 elements, int64 | 445.2 | 159.7 | 2.79× faster |
| integer operator.greater | 3 elements, int64 | 518.9 | 186.1 | 2.79× faster |
| integer operator.absolute | 3 elements, int64 | 445.4 | 159.7 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,100.0 | 2,900.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,000.0 | 6,800.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,900.5 | 3,900.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,700.0 | 3,100.0 | 2.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| integer positive | 1,024 elements, int64 | 695.2 | 247.0 | 2.81× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,945.0 | 1,400.0 | 2.82× faster |
| integer floor divide | 1,024 elements, int64 | 8,041.1 | 2,853.3 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,950.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,950.0 | 2.82× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,600.0 | 7,300.0 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,040.1 | 720.0 | 2.83× faster |
| Array method: max | 3 elements | 631.3 | 222.7 | 2.83× faster |
| argmax | 1,024 elements | 1,684.5 | 594.0 | 2.84× faster |
| reshape | 3 elements | 859.5 | 303.0 | 2.84× faster |
| Array method: min | 3 elements | 636.1 | 224.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| split | 3 elements | 9,346.1 | 3,283.5 | 2.85× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,905.1 | 1,020.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.5 | 2,000.0 | 2.85× faster |
| tan | 1,024 elements | 8,461.7 | 2,965.3 | 2.85× faster |
| integer divide | 3 elements, int64 | 922.5 | 323.1 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| around.decimals | 3 elements | 3,088.5 | 1,072.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,250.0 | 9,100.0 | 2.88× faster |
| array equiv | 1,024 elements | 2,628.5 | 910.5 | 2.89× faster |
| diag | 3 elements | 1,228.5 | 425.5 | 2.89× faster |
| transpose | 16 × 64 | 530.0 | 183.5 | 2.89× faster |
| 3D vector negation | pre-existing rows | 436.8 | 151.2 | 2.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,800.0 | 2,700.0 | 2.89× faster |
| in-place floor divide | 3 elements | 1,300.0 | 450.0 | 2.89× faster |
| cos | 1,024 elements | 6,920.9 | 2,395.5 | 2.89× faster |
| integer operator.negative | 3 elements, int64 | 466.4 | 161.2 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,550.0 | 9,850.5 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| interp | 3 elements | 928.5 | 320.0 | 2.90× faster |
| integer true divide | 3 elements, int64 | 924.1 | 318.3 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,600.0 | 9,500.5 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| round.decimals | 3 elements | 3,080.0 | 1,054.0 | 2.92× faster |
| reshape | 1,024 elements | 901.5 | 308.5 | 2.92× faster |
| 2D vector negation | pre-existing rows | 441.9 | 151.2 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 462.5 | 158.0 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| diag | 32 elements | 1,595.5 | 544.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| int64 | scalar 1,024 | 341.0 | 115.5 | 2.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 2,400.0 | 2.96× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,350.0 | 2.96× faster |
| intp | scalar 3 | 340.0 | 114.5 | 2.97× faster |
| Output reuse: positive | 512 × 3, float64 | 1,070.1 | 360.0 | 2.97× faster |
| interp.unordered | 3 elements | 849.5 | 285.5 | 2.98× faster |
| eye | 2 × 2 | 1,232.5 | 413.5 | 2.98× faster |
| Array method: any | 3 elements | 1,333.5 | 447.0 | 2.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,350.0 | 6,800.0 | 2.99× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place mod | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.5 | 1,900.0 | 3.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,405.0 | 800.0 | 3.01× faster |
| Output reuse: less equal | 8 × 3, float64 | 695.0 | 230.0 | 3.02× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,025.0 | 670.0 | 3.02× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,750.0 | 1,900.0 | 3.03× faster |
| array equal | 1,024 elements | 2,174.5 | 716.0 | 3.04× faster |
| sort | 3 elements, non-monotonic | 938.0 | 308.5 | 3.04× faster |
| ptp | 1,024 elements | 3,065.5 | 1,007.5 | 3.04× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| isneginf | 1,024 elements | 2,005.0 | 658.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| integer operator.positive | 1,024 elements, int64 | 692.7 | 226.5 | 3.06× faster |
| rad2deg | 1,024 elements | 1,857.9 | 606.4 | 3.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,050.0 | 2,300.0 | 3.07× faster |
| arccos | 1,024 elements | 6,798.8 | 2,217.7 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,860.0 | 930.0 | 3.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| vstack | 3 elements | 2,514.5 | 814.5 | 3.09× faster |
| arcsinh | 1,024 elements | 18,466.7 | 5,974.6 | 3.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,300.0 | 7,200.0 | 3.10× faster |
| array equiv | 3 elements | 1,793.5 | 577.5 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,650.5 | 8,900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: greater equal | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 757.8 | 241.4 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| int64 | scalar 3 | 365.5 | 115.5 | 3.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,730.0 | 1,490.0 | 3.17× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,285.3 | 5,440.1 | 3.18× faster |
| degrees | 1,024 elements | 1,839.8 | 578.8 | 3.18× faster |
| intp | scalar 1,024 | 365.0 | 114.5 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,050.0 | 2,200.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,800.5 | 1,800.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,650.5 | 9,500.0 | 3.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| integer operator.true divide | 3 elements, int64 | 966.5 | 298.8 | 3.23× faster |
| Arguments: index range | 512 × 3, float64 | 28,375.4 | 8,770.1 | 3.24× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: stack | 8 × 3, float64 | 2,960.1 | 910.0 | 3.25× faster |
| fliplr | 3 elements | 451.0 | 138.5 | 3.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,500.0 | 3.27× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,800.0 | 8,200.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 2,520.0 | 770.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| count nonzero | 3 elements | 439.5 | 133.5 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,600.0 | 1,700.0 | 3.29× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,553.4 | 10,788.1 | 3.30× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,420.1 | 430.0 | 3.30× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,300.0 | 3.31× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,465.0 | 1,040.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.5 | 1,300.0 | 3.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 23,801.0 | 7,100.0 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| fliplr | 1,024 elements | 463.0 | 138.0 | 3.36× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,085.0 | 620.0 | 3.36× faster |
| distance | 1,024 elements | 2,881.9 | 854.2 | 3.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| Array protocol: iter | 3 int64 elements | 773.4 | 229.0 | 3.38× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,725.0 | 510.1 | 3.38× faster |
| stack | 1,024 elements | 3,373.2 | 997.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,945.0 | 570.0 | 3.41× faster |
| isposinf | 1,024 elements | 2,403.5 | 703.5 | 3.42× faster |
| Array protocol: iter | 1,024 int64 elements | 39,176.5 | 11,442.6 | 3.42× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,400.5 | 4,200.0 | 3.43× faster |
| positive | 1,024 elements | 880.0 | 255.1 | 3.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,300.0 | 3.46× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,201.0 | 4,100.0 | 3.46× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,045.0 | 590.0 | 3.47× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,800.0 | 8,300.0 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,395.4 | 8,465.1 | 3.47× faster |
| trace | 1 × 3 | 1,350.0 | 387.5 | 3.48× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,320.1 | 2,100.0 | 3.49× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,200.1 | 1,200.1 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,500.0 | 3,850.0 | 3.51× faster |
| trace | 32 × 32 | 1,359.0 | 387.5 | 3.51× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,350.5 | 1,800.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,650.0 | 1,600.0 | 3.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| searchsorted | 1,024 elements | 13,718.7 | 3,878.6 | 3.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 450.0 | 3.56× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,875.1 | 3,040.1 | 3.58× faster |
| argmin | 1,024 elements | 1,594.5 | 445.5 | 3.58× faster |
| eye | 32 × 32 | 1,680.0 | 467.5 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,050.5 | 3,900.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,150.5 | 3,900.0 | 3.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,560.0 | 980.0 | 3.63× faster |
| full | 1,024 elements | 1,079.5 | 297.0 | 3.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,600.0 | 3.64× faster |
| matmul | 3 elements | 791.4 | 217.4 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,500.0 | 3,700.0 | 3.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 30,700.0 | 8,400.0 | 3.65× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,810.0 | 495.0 | 3.66× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,450.0 | 670.0 | 3.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,430.0 | 1,210.0 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,300.0 | 3,900.0 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 3,900.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,630.1 | 990.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,600.0 | 3,700.0 | 3.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,250.0 | 8,500.0 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,350.5 | 3,900.0 | 3.68× faster |
| outer | 1,024 elements | 11,659.2 | 3,166.5 | 3.68× faster |
| count nonzero | 1,024 elements | 939.5 | 255.0 | 3.68× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,880.1 | 510.0 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,300.0 | 3.69× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,545.0 | 960.0 | 3.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,000.0 | 270.0 | 3.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,800.0 | 2,100.0 | 3.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,640.1 | 980.0 | 3.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.5 | 1,400.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,800.5 | 3,700.5 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.5 | 3,700.0 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,900.0 | 2,100.0 | 3.76× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,650.0 | 700.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,500.0 | 3,300.0 | 3.79× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| array equal | 3 elements | 1,627.5 | 428.0 | 3.80× faster |
| broadcast shapes | 1,024 elements | 1,320.5 | 345.5 | 3.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,400.0 | 3,500.5 | 3.83× faster |
| diff | 1,024 elements | 3,404.0 | 885.0 | 3.85× faster |
| broadcast arrays | 1,024 elements | 1,569.5 | 407.5 | 3.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,400.0 | 3.86× faster |
| Array method: sum | 3 elements | 635.3 | 164.6 | 3.86× faster |
| broadcast shapes | 3 elements | 1,340.5 | 347.0 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,500.0 | 3.87× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,315.1 | 340.0 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.5 | 3,800.0 | 3.87× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,330.1 | 2,410.0 | 3.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| in-place left shift | 1,024 elements | 1,550.5 | 400.0 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,900.0 | 4,100.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,400.0 | 3.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,240.1 | 1,090.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 954.9 | 244.6 | 3.90× faster |
| ravel multi index | 3 elements | 1,014.5 | 259.5 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,300.5 | 3,900.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,950.5 | 3,300.0 | 3.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,350.0 | 3,400.0 | 3.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,750.0 | 3,500.0 | 3.93× faster |
| frombuffer.offset | 1,024 elements | 712.0 | 181.0 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,300.5 | 3.94× faster |
| cumsum | 1,024 elements | 4,807.6 | 1,219.0 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 975.8 | 247.4 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,201.0 | 3,600.0 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 985.9 | 249.9 | 3.95× faster |
| frombuffer.offset | 3 elements | 693.0 | 175.5 | 3.95× faster |
| Output reuse: radians | 512 × 3, float64 | 2,415.0 | 610.0 | 3.96× faster |
| flatnonzero | 3 elements | 1,382.0 | 349.0 | 3.96× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,310.0 | 330.0 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,900.0 | 3,500.0 | 3.97× faster |
| 2D vector addition | indexed row, tuple as left operand | 983.4 | 247.6 | 3.97× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 979.0 | 246.4 | 3.97× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 986.0 | 247.3 | 3.99× faster |
| broadcast arrays | 3 elements | 1,613.0 | 403.5 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 300.0 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 986.2 | 246.4 | 4.00× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,845.0 | 960.0 | 4.01× faster |
| stack | 3 elements | 2,523.1 | 627.5 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,008.0 | 250.3 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,007.4 | 250.1 | 4.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,100.0 | 3,500.0 | 4.03× faster |
| diff | 3 elements | 2,570.0 | 636.5 | 4.04× faster |
| rollaxis | 16 × 64 | 830.0 | 205.5 | 4.04× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,050.5 | 1,000.0 | 4.05× faster |
| Arguments: searchsorted right | 512 elements | 1,300.0 | 320.0 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,007.2 | 247.4 | 4.07× faster |
| Array method: any | 1,024 elements | 1,839.0 | 451.0 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,650.5 | 3,100.0 | 4.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,335.1 | 1,060.0 | 4.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,100.0 | 4.09× faster |
| linalg.det | 32 × 32 | 10,454.6 | 2,555.5 | 4.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,011.9 | 247.3 | 4.09× faster |
| moveaxis | 16 × 64 | 3,563.0 | 869.0 | 4.10× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 998.5 | 242.9 | 4.11× faster |
| rollaxis | 1 × 3 | 841.0 | 204.5 | 4.11× faster |
| linspace: dtype=int64 | 512 samples | 8,125.1 | 1,975.1 | 4.11× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,002.6 | 243.6 | 4.12× faster |
| determinant | 32 × 32 | 10,606.1 | 2,572.7 | 4.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,016.9 | 246.6 | 4.12× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,014.4 | 245.8 | 4.13× faster |
| full like | 1,024 elements | 1,299.5 | 314.5 | 4.13× faster |
| integer operator.matmul | 3 elements, int64 | 799.9 | 193.2 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,450.5 | 3,000.0 | 4.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,400.0 | 1,300.0 | 4.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,145.2 | 2,195.1 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 3,600.0 | 4.17× faster |
| moveaxis | 1 × 3 | 3,531.0 | 846.5 | 4.17× faster |
| interp.unordered | 1,024 elements | 54,528.2 | 13,055.7 | 4.18× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,026.3 | 245.6 | 4.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,380.0 | 330.0 | 4.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,800.5 | 3,300.0 | 4.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,875.3 | 7,125.1 | 4.19× faster |
| full like | 3 elements | 973.0 | 232.0 | 4.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.5 | 1,000.0 | 4.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,390.0 | 330.0 | 4.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| where | 3 elements | 879.2 | 208.1 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,650.0 | 1,100.0 | 4.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,100.0 | 3,800.0 | 4.24× faster |
| ix  | 1,024 elements | 3,074.1 | 725.3 | 4.24× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,400.0 | 330.0 | 4.24× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,300.0 | 3,600.0 | 4.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,550.5 | 1,300.0 | 4.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| full | 3 elements | 733.5 | 171.5 | 4.28× faster |
| 2D vector subtraction | existing row, tuple as left operand | 784.0 | 183.3 | 4.28× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,705.2 | 2,500.0 | 4.28× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.5 | 700.0 | 4.29× faster |
| vecdot | 3 elements | 714.0 | 166.5 | 4.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 788.9 | 183.3 | 4.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,450.0 | 800.0 | 4.31× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 783.2 | 181.6 | 4.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 774.9 | 179.6 | 4.31× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 809.1 | 187.0 | 4.33× faster |
| amin | 1,024 elements | 1,969.0 | 454.4 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,970.1 | 915.0 | 4.34× faster |
| amax | 1,024 elements | 1,962.8 | 451.8 | 4.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,800.0 | 3,400.0 | 4.35× faster |
| 2D vector subtraction | existing row, tuple as right operand | 784.3 | 180.1 | 4.35× faster |
| 2D vector addition | existing row, tuple as left operand | 797.5 | 182.8 | 4.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,850.5 | 3,400.0 | 4.37× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 807.4 | 184.8 | 4.37× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 780.5 | 178.5 | 4.37× faster |
| 3D vector subtraction | existing row, tuple as left operand | 813.5 | 185.8 | 4.38× faster |
| ix  | 3 elements | 3,075.3 | 701.3 | 4.39× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,955.0 | 900.0 | 4.39× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,680.2 | 2,200.1 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 250.0 | 4.40× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 250.0 | 4.40× faster |
| all | 1,024 elements | 2,790.0 | 633.9 | 4.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 3D vector addition | existing row, tuple as left operand | 821.6 | 186.0 | 4.42× faster |
| 2D vector addition | existing row, tuple as right operand | 795.3 | 179.6 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.5 | 700.0 | 4.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,450.0 | 1,000.0 | 4.45× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 810.0 | 182.0 | 4.45× faster |
| take | 3 elements | 1,322.0 | 297.0 | 4.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 3D vector addition | existing row, tuple as right operand | 816.4 | 183.1 | 4.46× faster |
| identity | 2 × 2 | 1,917.0 | 429.5 | 4.46× faster |
| 3D vector subtraction | existing row, tuple as right operand | 827.8 | 185.4 | 4.46× faster |
| Output reuse: sum | 512 × 3, float64 | 9,230.2 | 2,060.1 | 4.48× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,605.1 | 800.0 | 4.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 818.1 | 181.3 | 4.51× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,560.2 | 2,340.1 | 4.51× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,350.0 | 520.0 | 4.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,700.0 | 4.53× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,765.1 | 610.0 | 4.53× faster |
| hstack | 1,024 elements | 2,494.6 | 549.9 | 4.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,900.0 | 1,300.5 | 4.54× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: searchsorted right | 8 elements | 1,280.0 | 280.0 | 4.57× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,520.0 | 550.1 | 4.58× faster |
| unique: return counts | 512 elements | 15,170.1 | 3,310.0 | 4.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.5 | 1,200.0 | 4.58× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,570.0 | 560.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,465.1 | 1,400.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,120.0 | 670.0 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,600.0 | 4.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,035.1 | 860.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 650.0 | 4.69× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.5 | 700.0 | 4.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,210.0 | 890.0 | 4.73× faster |
| 2D vector cross product | pre-existing rows | 529.4 | 111.5 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| fabs | 1,024 elements | 1,761.0 | 370.0 | 4.76× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,500.0 | 315.0 | 4.76× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,200.0 | 460.0 | 4.78× faster |
| zeros like: dtype=bool | 8 elements | 1,220.0 | 255.0 | 4.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,350.5 | 700.0 | 4.79× faster |
| operator.matmul | 3 elements | 781.5 | 163.0 | 4.79× faster |
| Output reuse: std | 512 × 3, float64 | 30,790.4 | 6,415.1 | 4.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,710.1 | 770.0 | 4.82× faster |
| identity | 32 × 32 | 2,489.5 | 516.5 | 4.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| repeat | 3 elements | 1,092.5 | 225.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,850.5 | 1,200.0 | 4.88× faster |
| ones | 1,024 elements | 1,358.9 | 278.5 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,200.0 | 650.0 | 4.92× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,515.0 | 710.0 | 4.95× faster |
| Arguments: index range | 8 × 3, float64 | 3,100.1 | 625.0 | 4.96× faster |
| deg2rad | 1,024 elements | 1,867.0 | 375.2 | 4.98× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,400.5 | 5,100.0 | 4.98× faster |
| radians | 1,024 elements | 1,807.4 | 362.6 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| cross | 1,024 × 3 | 29,867.4 | 5,969.0 | 5.00× faster |
| expand dims | 3 elements | 2,060.0 | 409.5 | 5.03× faster |
| unique: return index | 512 elements | 14,745.1 | 2,930.0 | 5.03× faster |
| Arguments: std correction | 512 × 3, float64 | 30,845.4 | 6,115.0 | 5.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,550.0 | 1,100.0 | 5.05× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,940.2 | 2,950.1 | 5.06× faster |
| Output reuse: var | 512 × 3, float64 | 30,255.4 | 5,970.1 | 5.07× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,600.0 | 710.0 | 5.07× faster |
| expand dims | 1,024 elements | 2,077.0 | 409.5 | 5.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 650.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,140.0 | 420.0 | 5.10× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,350.4 | 6,150.1 | 5.10× faster |
| Arguments: unique equal nan | 512 elements | 14,275.2 | 2,800.1 | 5.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| inner | 3 elements | 758.0 | 148.0 | 5.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,150.0 | 1,200.0 | 5.12× faster |
| Arguments: std ddof | 512 × 3, float64 | 32,110.4 | 6,260.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| indices | 32 × 32 | 3,997.1 | 772.0 | 5.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,690.0 | 710.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,250.0 | 1,200.0 | 5.21× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,055.1 | 1,735.0 | 5.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,230.1 | 810.0 | 5.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,200.1 | 610.0 | 5.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,250.0 | 1,000.0 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.5 | 600.0 | 5.25× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 4,800.0 | 5.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.5 | 900.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,290.4 | 5,720.1 | 5.30× faster |
| Arguments: array split axis | 512 × 3, float64 | 7,975.1 | 1,505.1 | 5.30× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,190.1 | 790.0 | 5.30× faster |
| Arguments: var correction | 512 × 3, float64 | 30,120.4 | 5,670.1 | 5.31× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,015.3 | 3,760.0 | 5.32× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.5 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.5 | 600.0 | 5.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,830.4 | 5,770.1 | 5.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 1,300.0 | 5.35× faster |
| zeros like: dtype=int | 8 elements | 1,230.0 | 230.0 | 5.35× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,285.1 | 1,360.0 | 5.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| Array method: all | 3 elements | 1,243.5 | 231.8 | 5.36× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,310.0 | 430.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,100.5 | 4,100.0 | 5.39× faster |
| ravel multi index | 1,024 elements | 4,593.6 | 851.5 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,225.0 | 780.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 1,400.0 | 5.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 900.0 | 5.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 1,000.0 | 5.45× faster |
| array | 1,024 elements | 28,312.9 | 5,164.0 | 5.48× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.5 | 1,000.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 1,300.0 | 5.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,101.0 | 1,100.0 | 5.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 900.0 | 5.56× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,300.1 | 1,490.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,350.0 | 600.0 | 5.58× faster |
| outer | 3 elements | 2,011.5 | 360.0 | 5.59× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,880.1 | 870.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.0 | 1,300.5 | 5.61× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,130.8 | 12,110.2 | 5.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 57,320.6 | 10,185.1 | 5.63× faster |
| Array protocol: contains | 1,024 int64 elements | 2,243.8 | 398.6 | 5.63× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,500.0 | 620.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,350.5 | 1,300.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| ones like | 1,024 elements | 1,750.0 | 306.5 | 5.71× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,680.8 | 12,000.2 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,450.5 | 600.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,450.5 | 600.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,500.5 | 1,300.0 | 5.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,350.5 | 1,100.0 | 5.77× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| zeros like: dtype=bool | 512 elements | 1,400.0 | 240.0 | 5.83× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 47,001.0 | 8,050.5 | 5.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 1,250.0 | 5.84× faster |
| zeros like: dtype=float | 8 elements | 1,285.0 | 220.0 | 5.84× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,760.0 | 300.0 | 5.87× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,465.3 | 3,475.1 | 5.89× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 1,200.0 | 5.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,200.0 | 5.92× faster |
| Array method: mean | 1,024 elements | 3,340.0 | 561.5 | 5.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,550.0 | 1,100.0 | 5.95× faster |
| clip | 1,024 elements | 3,118.8 | 523.4 | 5.96× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 46,800.0 | 7,850.5 | 5.96× faster |
| broadcast to | 3 elements | 3,126.0 | 523.0 | 5.98× faster |
| broadcast to | 1,024 elements | 3,133.5 | 522.5 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,540.1 | 590.0 | 6.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,800.1 | 300.0 | 6.00× faster |
| meshgrid | two 32-element vectors | 18,322.7 | 3,023.0 | 6.06× faster |
| ptp | 3 elements | 2,465.5 | 406.5 | 6.07× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,395.1 | 230.0 | 6.07× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,600.1 | 1,250.0 | 6.08× faster |
| zeros like: dtype=int | 512 elements | 1,525.0 | 250.1 | 6.10× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,400.5 | 5,965.1 | 6.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| Output reuse: mean | 512 × 3, float64 | 12,640.1 | 2,065.0 | 6.12× faster |
| 3D vector dot product | pre-existing rows | 665.9 | 108.6 | 6.13× faster |
| 2D vector dot product | pre-existing rows | 657.4 | 107.0 | 6.14× faster |
| zeros like: dtype=float | 512 elements | 1,540.0 | 250.0 | 6.16× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| dot | 3 elements | 672.4 | 109.0 | 6.17× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 21,900.0 | 3,500.0 | 6.26× faster |
| Output reuse: prod | 512 × 3, float64 | 8,950.1 | 1,430.1 | 6.26× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,110.1 | 800.0 | 6.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,000.0 | 6.40× faster |
| sum | 1,024 elements | 2,206.2 | 342.5 | 6.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 900.0 | 6.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.5 | 1,000.0 | 6.45× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,020.1 | 1,080.0 | 6.50× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,580.1 | 550.0 | 6.51× faster |
| random.uniform | 3 elements | 2,118.5 | 321.0 | 6.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,700.0 | 700.0 | 6.71× faster |
| around | 3 elements | 1,380.5 | 205.5 | 6.72× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,445.8 | 9,885.1 | 6.72× faster |
| argmax | 3 elements | 1,342.0 | 199.5 | 6.73× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,790.1 | 265.0 | 6.76× faster |
| argmin | 3 elements | 1,400.0 | 206.0 | 6.80× faster |
| linspace: dtype=bool | 512 samples | 7,205.1 | 1,060.0 | 6.80× faster |
| argsort | 3 elements, non-monotonic | 1,493.0 | 219.5 | 6.80× faster |
| ones | 3 elements | 989.2 | 145.1 | 6.82× faster |
| linspace: dtype=float64 | 512 samples | 6,930.1 | 1,010.0 | 6.86× faster |
| searchsorted | 3 elements | 1,146.0 | 167.0 | 6.86× faster |
| meshgrid | two 3-element vectors | 15,532.7 | 2,262.0 | 6.87× faster |
| Output reuse: amax | 512 × 3, float64 | 18,640.3 | 2,710.1 | 6.88× faster |
| hstack | 3 elements | 1,659.9 | 238.0 | 6.97× faster |
| ones like | 3 elements | 1,383.0 | 198.0 | 6.98× faster |
| 2D vector squared length | pre-existing rows | 722.4 | 103.3 | 6.99× faster |
| Array method: mean | 3 elements | 2,697.0 | 385.5 | 7.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,790.1 | 970.0 | 7.00× faster |
| 3D vector squared length | pre-existing rows | 729.0 | 103.4 | 7.05× faster |
| Arguments: interp period | 8 elements | 11,300.1 | 1,590.0 | 7.11× faster |
| squared length | 3 elements | 746.4 | 104.9 | 7.12× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,210.1 | 730.0 | 7.14× faster |
| isneginf | 3 elements | 1,333.5 | 185.0 | 7.21× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,610.2 | 2,020.0 | 7.23× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,900.0 | 400.0 | 7.25× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,960.0 | 270.0 | 7.26× faster |
| Output reuse: sum | 8 × 3, float64 | 2,410.0 | 330.0 | 7.30× faster |
| Output reuse: prod | 8 × 3, float64 | 2,310.1 | 310.0 | 7.45× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,470.1 | 330.0 | 7.49× faster |
| Output reuse: amin | 512 × 3, float64 | 18,655.3 | 2,490.0 | 7.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,750.5 | 2,100.0 | 7.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,750.5 | 500.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 450.0 | 7.56× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,740.1 | 230.0 | 7.57× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,660.1 | 1,010.0 | 7.58× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,235.1 | 690.0 | 7.59× faster |
| argwhere | 1,024 elements | 6,694.2 | 876.2 | 7.64× faster |
| zeros like | 3 elements | 1,148.4 | 150.0 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,075.1 | 400.0 | 7.69× faster |
| zeros like | 1,024 elements | 1,590.3 | 206.0 | 7.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,600.0 | 1,500.0 | 7.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,650.5 | 600.0 | 7.75× faster |
| Output reuse: amin | 8 × 3, float64 | 2,570.1 | 330.0 | 7.79× faster |
| diagflat | 32 elements | 4,933.6 | 628.0 | 7.86× faster |
| interp.periodic | 3 elements | 11,008.6 | 1,396.0 | 7.89× faster |
| linspace: endpoint=False | 512 samples | 5,420.1 | 680.0 | 7.97× faster |
| round | 3 elements | 1,315.3 | 165.0 | 7.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,560.3 | 3,320.0 | 8.00× faster |
| Array protocol: repr | 1,024 int64 elements | 44,358.8 | 5,526.8 | 8.03× faster |
| linspace: retstep=True | 512 samples | 6,020.1 | 750.0 | 8.03× faster |
| std | 1,024 elements | 15,515.2 | 1,931.5 | 8.03× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 400.0 | 8.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 400.0 | 8.12× faster |
| Output reuse: amax | 8 × 3, float64 | 2,650.0 | 325.0 | 8.15× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,150.1 | 740.0 | 8.31× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,420.1 | 650.0 | 8.34× faster |
| prod | 3 elements | 1,807.5 | 216.5 | 8.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,350.5 | 400.0 | 8.38× faster |
| diagflat | 3 elements | 4,559.6 | 542.5 | 8.40× faster |
| linspace: dtype=int64 | 8 samples | 6,815.1 | 810.0 | 8.41× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,950.0 | 230.0 | 8.48× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,375.1 | 1,100.0 | 8.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,700.5 | 1,600.0 | 8.56× faster |
| isclose | 1,024 elements | 21,213.8 | 2,471.0 | 8.59× faster |
| linspace | 1,024 elements | 6,785.0 | 789.8 | 8.59× faster |
| Output reuse: all | 8 × 3, float64 | 2,530.0 | 290.0 | 8.72× faster |
| Output reuse: any | 8 × 3, float64 | 2,540.0 | 290.0 | 8.76× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,860.0 | 440.0 | 8.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,800.0 | 1,800.0 | 8.78× faster |
| indices | 2 × 2 | 2,956.5 | 329.0 | 8.99× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,120.0 | 680.0 | 9.00× faster |
| cumsum | 3 elements | 2,132.5 | 236.5 | 9.02× faster |
| Arguments: unique options | 512 elements | 36,495.5 | 3,955.0 | 9.23× faster |
| any | 3 elements | 2,518.0 | 266.5 | 9.45× faster |
| isposinf | 3 elements | 1,828.5 | 192.5 | 9.50× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,035.1 | 630.1 | 9.58× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,410.2 | 1,190.0 | 9.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,850.5 | 400.0 | 9.63× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,410.0 | 250.0 | 9.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,100.0 | 2,800.5 | 9.68× faster |
| tile | 1,024 elements | 4,452.6 | 459.0 | 9.70× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,515.4 | 3,625.1 | 9.80× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,450.0 | 250.0 | 9.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,800.0 | 1,600.0 | 9.88× faster |
| clip | 3 elements | 2,491.8 | 252.0 | 9.89× faster |
| mean | 1,024 elements | 4,318.6 | 436.0 | 9.91× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,385.0 | 240.0 | 9.94× faster |
| linspace: dtype=float64 | 8 samples | 5,920.0 | 590.0 | 10.03× faster |
| unique: return index | 8 elements | 5,970.0 | 590.0 | 10.12× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,205.1 | 610.0 | 10.17× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,500.0 | 2,900.0 | 10.17× faster |
| cumprod | 3 elements | 1,881.9 | 183.6 | 10.25× faster |
| amin | 3 elements | 1,681.4 | 162.7 | 10.33× faster |
| linspace: dtype=bool | 8 samples | 6,435.1 | 620.0 | 10.38× faster |
| amax | 3 elements | 1,696.7 | 163.1 | 10.40× faster |
| squared distance | 3 elements | 1,213.5 | 116.4 | 10.43× faster |
| nansum | 1,024 elements, finite/NaN | 9,221.6 | 874.0 | 10.55× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,640.0 | 250.0 | 10.56× faster |
| linalg.det | 3 × 3 | 3,218.5 | 304.7 | 10.56× faster |
| 3D vector squared distance | pre-existing rows | 1,196.7 | 113.2 | 10.57× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,700.1 | 350.0 | 10.57× faster |
| determinant | 3 × 3 | 3,243.0 | 304.6 | 10.65× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,630.0 | 340.0 | 10.68× faster |
| 2D vector squared distance | pre-existing rows | 1,196.1 | 111.9 | 10.69× faster |
| sum | 3 elements | 1,772.3 | 165.7 | 10.70× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,060.0 | 190.0 | 10.84× faster |
| Output reuse: all | 512 × 3, float64 | 8,750.1 | 805.0 | 10.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 28,750.5 | 2,600.0 | 11.06× faster |
| linspace: retstep=True | 8 samples | 5,460.1 | 490.0 | 11.14× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,570.7 | 5,230.0 | 11.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,100.0 | 1,250.0 | 11.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,680.7 | 5,160.0 | 11.37× faster |
| linspace: endpoint=False | 8 samples | 4,975.0 | 430.0 | 11.57× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 25,685.3 | 2,210.0 | 11.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 25,420.3 | 2,180.0 | 11.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,165.8 | 5,750.1 | 11.68× faster |
| any | 1,024 elements | 3,124.5 | 266.0 | 11.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,250.5 | 1,200.0 | 11.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,220.8 | 5,320.0 | 11.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 26,175.3 | 2,200.1 | 11.90× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 62,845.7 | 5,275.0 | 11.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,300.0 | 1,200.0 | 11.92× faster |
| allclose | 1,024 elements | 24,159.3 | 2,027.0 | 11.92× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,250.1 | 270.0 | 12.04× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,580.1 | 380.0 | 12.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,800.0 | 1,300.0 | 12.15× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 69,090.8 | 5,665.1 | 12.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,700.0 | 1,200.0 | 12.25× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,655.0 | 380.0 | 12.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,750.0 | 1,200.0 | 12.29× faster |
| 2D vector distance | pre-existing rows | 2,148.7 | 173.6 | 12.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,700.7 | 5,140.1 | 12.39× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,060.8 | 5,200.0 | 12.51× faster |
| 3D vector length (norm) | pre-existing rows | 1,582.3 | 124.6 | 12.70× faster |
| Output reuse: any | 512 × 3, float64 | 8,255.2 | 650.0 | 12.70× faster |
| 3D vector distance | pre-existing rows | 2,157.4 | 169.1 | 12.76× faster |
| 2D vector length (norm) | pre-existing rows | 1,592.8 | 124.1 | 12.83× faster |
| linalg.norm | 3 elements | 1,563.9 | 121.7 | 12.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 1,200.0 | 12.92× faster |
| distance | 3 elements | 2,184.3 | 166.6 | 13.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,900.0 | 1,200.0 | 13.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 1,100.0 | 13.82× faster |
| mean | 3 elements | 3,541.5 | 255.0 | 13.89× faster |
| all | 3 elements | 2,354.3 | 167.7 | 14.04× faster |
| nansum | 3 elements, finite/NaN | 5,135.1 | 364.5 | 14.09× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,115.1 | 290.0 | 14.19× faster |
| unravel index | 1,024 elements | 14,254.7 | 1,002.0 | 14.23× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 20,720.2 | 1,450.0 | 14.29× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,280.0 | 220.0 | 14.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| Array protocol: contains | 3 int64 elements | 1,849.9 | 119.7 | 15.45× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,770.0 | 240.0 | 15.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,150.5 | 900.0 | 15.72× faster |
| Output reuse: mean | 8 × 3, float64 | 5,410.0 | 340.0 | 15.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| normalize | 3 elements | 2,449.2 | 150.7 | 16.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,100.0 | 800.0 | 16.38× faster |
| 2D vector normalization | pre-existing rows | 2,554.7 | 155.6 | 16.42× faster |
| 3D vector normalization | pre-existing rows | 2,592.8 | 155.3 | 16.70× faster |
| argwhere | 3 elements | 3,208.4 | 191.6 | 16.75× faster |
| roll | 1,024 elements | 11,046.6 | 650.5 | 16.98× faster |
| tile | 3 elements | 3,910.1 | 228.0 | 17.15× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 350,824.6 | 20,380.3 | 17.21× faster |
| Output reuse: var | 8 × 3, float64 | 11,455.2 | 660.0 | 17.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,100.0 | 800.0 | 17.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.5 | 800.0 | 17.75× faster |
| nanmin | 3 elements, finite/NaN | 3,147.0 | 176.0 | 17.88× faster |
| linspace | 3 elements | 5,482.2 | 306.2 | 17.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,700.5 | 800.0 | 18.38× faster |
| nanmax | 3 elements, finite/NaN | 3,492.0 | 190.0 | 18.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,900.0 | 800.0 | 18.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 800.0 | 18.88× faster |
| Output reuse: std | 8 × 3, float64 | 12,665.2 | 670.0 | 18.90× faster |
| unique: axis=0, return counts | 512 × 2 | 227,677.6 | 12,000.1 | 18.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,200.5 | 800.0 | 19.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,210.0 | 320.0 | 19.41× faster |
| roll | 3 elements | 10,024.6 | 489.5 | 20.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 600.0 | 21.00× faster |
| unique: axis=0, return index | 512 × 2 | 252,852.9 | 11,895.2 | 21.26× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 268,243.0 | 12,500.1 | 21.46× faster |
| random.randint | 3 elements | 6,751.6 | 314.5 | 21.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,050.0 | 600.0 | 21.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,250.0 | 600.0 | 22.08× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,785.2 | 890.0 | 22.23× faster |
| Arguments: unique equal nan | 8 elements | 11,635.2 | 520.0 | 22.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,450.5 | 600.0 | 22.42× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,125.2 | 540.0 | 22.45× faster |
| Arguments: var correction | 8 × 3, float64 | 11,530.1 | 500.0 | 23.06× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,625.7 | 2,670.0 | 23.08× faster |
| unique: return counts | 8 elements | 11,625.1 | 500.0 | 23.25× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,040.2 | 515.0 | 23.38× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,690.7 | 2,590.0 | 23.82× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,915.7 | 2,560.0 | 24.19× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,600.7 | 2,555.0 | 24.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,760.7 | 2,430.1 | 24.59× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,595.2 | 470.0 | 24.67× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,200.2 | 480.0 | 25.42× faster |
| Arguments: std correction | 8 × 3, float64 | 12,230.2 | 480.0 | 25.48× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,300.0 | 600.0 | 25.50× faster |
| unique | 3 elements | 8,900.0 | 331.3 | 26.86× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,800.5 | 600.0 | 28.00× faster |
| Arguments: unique options | 8 elements | 22,830.3 | 810.0 | 28.19× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,285.2 | 770.1 | 28.94× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,475.7 | 1,865.0 | 29.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,305.6 | 1,880.0 | 29.95× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,500.0 | 500.0 | 31.00× faster |
| isclose | 3 elements | 17,198.2 | 550.5 | 31.24× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,350.5 | 550.0 | 31.55× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,970.7 | 1,800.0 | 33.87× faster |
| std | 3 elements | 13,268.7 | 364.5 | 36.40× faster |
| allclose | 3 elements | 19,848.3 | 341.5 | 58.12× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 57,725.8 | 940.0 | 61.41× faster |
| unique: axis=0, return index | 8 × 2 | 45,020.5 | 680.0 | 66.21× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 62,860.7 | 860.0 | 73.09× faster |
| unique: axis=0, return counts | 8 × 2 | 53,355.6 | 680.0 | 78.46× faster |
| 3D vector cross product | pre-existing rows | 21,536.3 | 159.9 | 134.69× faster |
| cross | 3 elements | 21,549.8 | 158.0 | 136.39× faster |
| Array protocol: repr | 3 int64 elements | 30,921.3 | 164.6 | 187.86× faster |
| coplanar | 4 points | 28,630.9 | 75.0 | 381.75× faster |
| coplanar | 1,024 points | 1,362,648.6 | 1,550.0 | 879.13× faster |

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

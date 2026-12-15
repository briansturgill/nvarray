# nvarray full benchmark (x86_64, linux)

**2026-12-15 12:25 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1916/1997**
Median nvarray vs NumPy: **2.64× faster** · Average nvarray vs NumPy: **4.93× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 895.0 | 2,410.1 | 2.69× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 905.0 | 2,420.0 | 2.67× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 950.0 | 2,540.0 | 2.67× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 900.0 | 2,400.0 | 2.67× slower |
| trunc **NumPy wins** | 1,024 elements | 688.0 | 1,828.5 | 2.66× slower |
| ceil **NumPy wins** | 1,024 elements | 627.5 | 1,554.8 | 2.48× slower |
| floor **NumPy wins** | 1,024 elements | 637.6 | 1,539.3 | 2.41× slower |
| rint **NumPy wins** | 1,024 elements | 721.0 | 1,549.5 | 2.15× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,670.1 | 20,190.3 | 1.48× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,865.2 | 18,990.3 | 1.48× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,455.2 | 16,100.2 | 1.41× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 22,085.3 | 29,210.4 | 1.32× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 2,055.0 | 2,630.0 | 1.28× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,600.0 | 18,600.0 | 1.27× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 675.9 | 858.5 | 1.27× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,570.1 | 12,150.1 | 1.27× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,200.5 | 20,400.0 | 1.26× slower |
| log **NumPy wins** | 1,024 elements | 5,128.6 | 6,394.6 | 1.25× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 676.6 | 840.7 | 1.24× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 2,600.0 | 1.24× slower |
| power **NumPy wins** | 1,024 elements | 14,309.2 | 17,681.3 | 1.24× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 699.7 | 864.3 | 1.24× slower |
| pow **NumPy wins** | 1,024 elements | 14,366.2 | 17,713.3 | 1.23× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 691.3 | 849.1 | 1.23× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,400.5 | 21,300.0 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 17,800.0 | 1.21× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,250.0 | 20,700.0 | 1.20× slower |
| right shift **NumPy wins** | 1,024 elements | 844.9 | 1,004.2 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,000.5 | 20,200.0 | 1.19× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,000.0 | 17,800.0 | 1.19× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,100.0 | 17,800.0 | 1.18× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,265.1 | 7,374.6 | 1.18× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 779.4 | 914.1 | 1.17× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,259.6 | 7,338.6 | 1.17× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,480.1 | 8,745.2 | 1.17× slower |
| arctan **NumPy wins** | 1,024 elements | 6,276.1 | 7,313.1 | 1.17× slower |
| log2 **NumPy wins** | 1,024 elements | 5,419.6 | 6,308.1 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,600.0 | 20,300.0 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,500.0 | 17,850.5 | 1.15× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 778.6 | 894.8 | 1.15× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,200.0 | 18,600.0 | 1.15× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 771.7 | 885.1 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,600.0 | 20,100.5 | 1.14× slower |
| log1p **NumPy wins** | 1,024 elements | 6,530.6 | 7,438.1 | 1.14× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 79.1 | 90.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,400.0 | 17,500.0 | 1.14× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,875.1 | 10,040.1 | 1.13× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 891.3 | 1,003.3 | 1.13× slower |
| vecdot **NumPy wins** | 1,024 elements | 817.5 | 919.5 | 1.12× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,200.0 | 18,200.0 | 1.12× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,350.5 | 16,100.0 | 1.12× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 784.3 | 878.7 | 1.12× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 79.6 | 89.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,000.0 | 17,850.5 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,500.5 | 17,100.0 | 1.10× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,865.1 | 8,430.2 | 1.07× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,001.0 | 18,200.0 | 1.07× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,700.5 | 15,700.0 | 1.07× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 21,400.3 | 22,660.3 | 1.06× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,445.1 | 4,700.1 | 1.06× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,900.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 120.5 | 127.0 | 1.05× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,720.1 | 10,210.1 | 1.05× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,580.0 | 1,650.0 | 1.04× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,480.1 | 10,885.1 | 1.04× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,100.0 | 17,750.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 120.5 | 124.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 121.0 | 125.0 | 1.03× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 13,900.0 | 1.03× slower |
| divide **NumPy wins** | 1,024 elements | 927.6 | 954.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 121.0 | 124.0 | 1.02× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,319.1 | 5,419.6 | 1.02× slower |
| true divide **NumPy wins** | 1,024 elements | 936.6 | 953.3 | 1.02× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 628.2 | 637.8 | 1.02× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,270.1 | 2,280.0 | 1.00× slower |
| isfinite **NumPy wins** | 1,024 elements | 650.0 | 651.0 | 1.00× slower |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| integer not equal | 1,024 elements, int64 | 654.0 | 643.9 | 1.02× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,150.3 | 17,825.2 | 1.02× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 13,900.0 | 13,450.5 | 1.03× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 490.0 | 1.04× faster |
| Output reuse: isinf | 512 × 3, float64 | 765.0 | 730.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 108,481.9 | 103,419.9 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 127,922.2 | 121,817.6 | 1.05× faster |
| exp | 1,024 elements | 5,355.6 | 5,086.1 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Array method: tolist | 3 elements | 198.0 | 187.4 | 1.06× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 850.5 | 1.06× faster |
| fmin.different | 1,024 elements | 740.0 | 697.5 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,475.1 | 7,980.2 | 1.06× faster |
| integer operator.equal | 1,024 elements, int64 | 718.8 | 674.7 | 1.07× faster |
| left shift | 1,024 elements | 772.4 | 722.6 | 1.07× faster |
| Array method: tolist | 1,024 elements | 24,531.4 | 22,896.4 | 1.07× faster |
| Output reuse: degrees | 8 × 3, float64 | 450.0 | 420.0 | 1.07× faster |
| interp | 1,024 elements | 6,154.6 | 5,724.6 | 1.08× faster |
| random.uniform | 1,024 elements | 8,084.6 | 7,387.1 | 1.09× faster |
| operator.left shift | 1,024 elements | 811.9 | 739.8 | 1.10× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.0 | 500.0 | 1.10× faster |
| logical not | 1,024 elements | 1,061.1 | 961.2 | 1.10× faster |
| Array method: transpose | 3 elements | 289.0 | 261.5 | 1.11× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 515.0 | 1.11× faster |
| pow | 3 elements | 422.8 | 380.7 | 1.11× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Array method: transpose | 1,024 elements | 315.5 | 282.0 | 1.12× faster |
| power | 3 elements | 434.1 | 387.7 | 1.12× faster |
| Array method: tobytes | 1,024 elements | 268.6 | 239.7 | 1.12× faster |
| Array method: ravel | 3 elements | 186.1 | 166.0 | 1.12× faster |
| integer operator.not equal | 1,024 elements, int64 | 747.0 | 665.7 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,530.1 | 1,360.0 | 1.13× faster |
| Output reuse: exp | 512 × 3, float64 | 7,625.1 | 6,740.1 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 322.5 | 285.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,471.3 | 2,170.2 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 111,335.0 | 97,529.8 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 86,688.1 | 75,809.5 | 1.14× faster |
| fmin | 1,024 elements | 872.0 | 762.5 | 1.14× faster |
| arctan2 | 1,024 elements | 15,057.7 | 13,164.7 | 1.14× faster |
| fmax | 1,024 elements | 888.0 | 775.0 | 1.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,100.0 | 2,700.0 | 1.15× faster |
| Array method: ravel | 1,024 elements | 173.4 | 150.6 | 1.15× faster |
| Array method: tobytes | 3 elements | 148.7 | 129.0 | 1.15× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,650.1 | 4,030.1 | 1.15× faster |
| Output reuse: expm1 | 8 × 3, float64 | 535.0 | 460.0 | 1.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,750.0 | 1.16× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,180.1 | 5,290.1 | 1.17× faster |
| Output reuse: log2 | 8 × 3, float64 | 540.0 | 460.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 455.6 | 385.6 | 1.18× faster |
| remainder | 1,024 elements | 7,581.1 | 6,355.7 | 1.19× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 3,100.0 | 1.19× faster |
| Output reuse: arcsin | 8 × 3, float64 | 590.0 | 490.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 229.5 | 189.0 | 1.21× faster |
| divmod | 1,024 elements | 9,726.4 | 7,997.9 | 1.22× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 730.0 | 600.0 | 1.22× faster |
| bincount | 1,024 elements | 1,307.0 | 1,073.5 | 1.22× faster |
| isinf | 1,024 elements | 632.5 | 519.0 | 1.22× faster |
| remainder | 3 elements | 412.9 | 338.5 | 1.22× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,505.1 | 1,230.0 | 1.22× faster |
| mod | 3 elements | 416.1 | 339.6 | 1.23× faster |
| Output reuse: equal | 512 × 3, float64 | 920.0 | 750.0 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| arccos | 1,024 elements | 6,443.4 | 5,243.9 | 1.23× faster |
| Output reuse: exp | 8 × 3, float64 | 560.0 | 455.1 | 1.23× faster |
| Output reuse: less | 512 × 3, float64 | 925.0 | 750.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Output reuse: power | 8 × 3, float64 | 990.0 | 800.0 | 1.24× faster |
| Output reuse: less equal | 512 × 3, float64 | 950.0 | 765.0 | 1.24× faster |
| log10 | 1,024 elements | 8,188.1 | 6,571.6 | 1.25× faster |
| Output reuse: not equal | 512 × 3, float64 | 960.0 | 770.0 | 1.25× faster |
| square | 3 elements | 404.0 | 320.0 | 1.26× faster |
| round | 1,024 elements | 1,869.6 | 1,479.1 | 1.26× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,420.1 | 1,120.1 | 1.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 625.0 | 490.0 | 1.28× faster |
| around.decimals | 1,024 elements | 4,525.6 | 3,547.0 | 1.28× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,575.0 | 3,560.0 | 1.29× faster |
| Output reuse: square | 512 × 3, float64 | 900.0 | 700.0 | 1.29× faster |
| Arguments: bincount weights | 512 elements | 1,080.1 | 840.0 | 1.29× faster |
| floor divide | 1,024 elements | 8,596.4 | 6,674.3 | 1.29× faster |
| trunc | 3 elements | 405.5 | 314.5 | 1.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,053.8 | 14,774.7 | 1.29× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.0 | 750.0 | 1.29× faster |
| Output reuse: greater | 512 × 3, float64 | 970.1 | 750.0 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 220.0 | 170.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,827.9 | 2,176.6 | 1.30× faster |
| round.decimals | 1,024 elements | 4,884.6 | 3,739.5 | 1.31× faster |
| mod | 1,024 elements | 8,256.1 | 6,315.8 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,715.0 | 1,310.0 | 1.31× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,495.0 | 1,140.0 | 1.31× faster |
| around | 1,024 elements | 1,918.5 | 1,462.5 | 1.31× faster |
| floor divide | 3 elements | 411.9 | 312.2 | 1.32× faster |
| less | 1,024 elements | 594.7 | 450.7 | 1.32× faster |
| equal | 1,024 elements | 588.4 | 445.3 | 1.32× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 430.0 | 1.33× faster |
| Output reuse: floor divide | 8 × 3, float64 | 850.0 | 640.0 | 1.33× faster |
| not equal | 1,024 elements | 648.3 | 487.1 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| greater | 1,024 elements | 602.7 | 452.0 | 1.33× faster |
| logical and | 1,024 elements | 1,593.7 | 1,193.3 | 1.34× faster |
| less equal | 1,024 elements | 603.1 | 450.5 | 1.34× faster |
| unique | 1,024 elements | 12,442.7 | 9,291.6 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 670.1 | 500.0 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 11,960.2 | 8,920.1 | 1.34× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,065.0 | 790.0 | 1.35× faster |
| greater equal | 1,024 elements | 609.8 | 451.3 | 1.35× faster |
| multiply | 1,024 elements | 706.9 | 523.0 | 1.35× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,075.1 | 8,900.1 | 1.36× faster |
| subtract | 1,024 elements | 701.9 | 516.6 | 1.36× faster |
| Output reuse: signbit | 512 × 3, float64 | 710.0 | 520.0 | 1.37× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,517.8 | 14,193.2 | 1.38× faster |
| Array method: reshape | 3 elements | 280.8 | 204.1 | 1.38× faster |
| fromiter | 1,024 elements | 21,088.3 | 15,253.2 | 1.38× faster |
| logical xor | 1,024 elements | 1,595.8 | 1,153.7 | 1.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,650.0 | 1,180.0 | 1.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,110.2 | 8,660.1 | 1.40× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,110.0 | 790.0 | 1.41× faster |
| Output reuse: remainder | 8 × 3, float64 | 830.1 | 590.0 | 1.41× faster |
| isnan | 1,024 elements | 580.5 | 412.0 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 480.0 | 340.0 | 1.41× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 410.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,800.0 | 4,800.0 | 1.42× faster |
| Array method: reshape | 1,024 elements | 280.3 | 197.5 | 1.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,550.5 | 2,500.0 | 1.42× faster |
| sqrt | 1,024 elements | 1,103.5 | 776.4 | 1.42× faster |
| nvarray | 3 elements | 204.7 | 144.0 | 1.42× faster |
| Arguments: fromiter count | 512 Python integers | 10,720.2 | 7,530.1 | 1.42× faster |
| diagonal | 32 × 32 | 903.5 | 629.5 | 1.44× faster |
| Output reuse: sign | 512 × 3, float64 | 1,810.0 | 1,260.1 | 1.44× faster |
| atleast 1d | 3 elements | 334.5 | 232.5 | 1.44× faster |
| integer minimum | 1,024 elements, int64 | 804.0 | 557.6 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| empty | 1,024 elements | 227.6 | 157.4 | 1.45× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,080.0 | 745.1 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 3,100.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| integer maximum | 1,024 elements, int64 | 812.8 | 555.6 | 1.46× faster |
| float64 | scalar 3 | 191.0 | 130.5 | 1.46× faster |
| random.seed | seed value | 1,622.0 | 1,107.5 | 1.46× faster |
| zeros | 3 elements | 205.3 | 140.0 | 1.47× faster |
| Output reuse: divide | 512 × 3, float64 | 1,540.0 | 1,050.1 | 1.47× faster |
| float64 | scalar 1,024 | 191.0 | 130.0 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,310.0 | 890.1 | 1.47× faster |
| empty | 3 elements | 204.8 | 138.2 | 1.48× faster |
| concatenate | 3 elements | 626.5 | 421.5 | 1.49× faster |
| zeros | 1,024 elements | 337.4 | 226.1 | 1.49× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 450.0 | 300.0 | 1.50× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| flip | 3 elements | 540.0 | 359.5 | 1.50× faster |
| flip | 1,024 elements | 565.0 | 373.5 | 1.51× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,620.0 | 1,070.0 | 1.51× faster |
| sign | 1,024 elements | 1,211.6 | 798.8 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,800.5 | 2,500.0 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,710.1 | 2,440.0 | 1.52× faster |
| signbit | 1,024 elements | 589.5 | 387.0 | 1.52× faster |
| sinh | 1,024 elements | 11,235.1 | 7,359.6 | 1.53× faster |
| squeeze | 1 × 3 | 369.0 | 241.5 | 1.53× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 850.0 | 1.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,200.0 | 14,500.0 | 1.53× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,500.0 | 14,600.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,800.0 | 4,400.0 | 1.55× faster |
| array | 3 elements | 364.4 | 235.7 | 1.55× faster |
| Array method: astype | 1,024 elements | 868.5 | 561.5 | 1.55× faster |
| sqrt out | 512 elements | 820.0 | 530.0 | 1.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 62,150.8 | 40,160.5 | 1.55× faster |
| add | 1,024 elements | 817.7 | 526.9 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,735.0 | 1,755.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,750.0 | 2,400.0 | 1.56× faster |
| hypot | 1,024 elements | 9,465.7 | 6,057.9 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| square | 1,024 elements | 707.0 | 451.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| integer multiply | 1,024 elements, int64 | 797.4 | 507.3 | 1.57× faster |
| iterable | 3 elements | 178.5 | 113.5 | 1.57× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 620.0 | 1.58× faster |
| concatenate | 1,024 elements | 1,069.5 | 674.0 | 1.59× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,250.0 | 785.0 | 1.59× faster |
| iterable | 1,024 elements | 181.0 | 113.5 | 1.59× faster |
| Arguments: take clip | 512 × 3, float64 | 2,840.0 | 1,780.1 | 1.60× faster |
| where(condition): 1d | 8 elements | 415.0 | 260.0 | 1.60× faster |
| take | 1,024 elements | 2,364.5 | 1,478.0 | 1.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| Output reuse: negative | 512 × 3, float64 | 800.0 | 500.0 | 1.60× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,490.0 | 930.0 | 1.60× faster |
| multiply | 3 elements | 393.0 | 244.5 | 1.61× faster |
| atleast 1d | 1,024 elements | 334.5 | 208.0 | 1.61× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,560.1 | 1,590.0 | 1.61× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 900.0 | 1.61× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 900.0 | 1.61× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 900.0 | 1.61× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 59,960.8 | 37,210.5 | 1.61× faster |
| maximum | 1,024 elements | 751.3 | 464.8 | 1.62× faster |
| Output reuse: invert | 512 × 3, int64 | 825.0 | 510.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,050.0 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| minimum | 1,024 elements | 753.1 | 463.3 | 1.63× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,800.0 | 13,400.5 | 1.63× faster |
| Array method: flatten | 3 elements | 269.5 | 165.2 | 1.63× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,500.2 | 7,660.1 | 1.63× faster |
| Output reuse: isfinite | 512 × 3, float64 | 800.1 | 490.0 | 1.63× faster |
| Array method: prod | 1,024 elements | 1,824.0 | 1,115.5 | 1.64× faster |
| expm1 | 3 elements | 396.0 | 242.0 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 850.0 | 1.65× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,145.0 | 2,510.1 | 1.65× faster |
| rad2deg | 3 elements | 359.1 | 217.4 | 1.65× faster |
| Array method: copy | 3 elements | 285.7 | 172.7 | 1.65× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,325.1 | 800.0 | 1.66× faster |
| Output reuse: arccos | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| degrees | 3 elements | 345.7 | 208.6 | 1.66× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,001.0 | 18,700.5 | 1.66× faster |
| deg2rad | 3 elements | 344.8 | 207.9 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,650.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,150.0 | 690.0 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,850.5 | 13,700.0 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,270.1 | 760.0 | 1.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 30,601.0 | 18,300.0 | 1.67× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,255.0 | 750.0 | 1.67× faster |
| integer operator.multiply | 1,024 elements, int64 | 866.6 | 517.2 | 1.68× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,500.0 | 1.68× faster |
| Output reuse: rint | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,700.0 | 2,200.0 | 1.68× faster |
| radians | 3 elements | 361.2 | 214.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,600.0 | 5,700.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,900.0 | 1.68× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,070.0 | 635.0 | 1.69× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,080.0 | 640.0 | 1.69× faster |
| Arguments: empty like shape | 8 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 900.1 | 530.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 2,350.0 | 1.70× faster |
| arcsin | 3 elements | 405.5 | 238.0 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 770.3 | 452.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 1,700.0 | 1.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,340.1 | 1,370.0 | 1.71× faster |
| Arguments: transpose axes | 8 × 3, float64 | 650.0 | 380.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,050.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.5 | 700.0 | 1.71× faster |
| frombuffer.writable | 1,024 elements | 284.0 | 165.5 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,500.0 | 1.72× faster |
| Output reuse: add | 512 × 3, float64 | 1,120.1 | 650.0 | 1.72× faster |
| Arguments: empty like shape | 512 × 3, float64 | 500.1 | 290.0 | 1.72× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 795.0 | 460.0 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,350.1 | 3,092.7 | 1.73× faster |
| where(condition): 1d | 512 elements | 1,420.0 | 820.0 | 1.73× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 850.0 | 490.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,900.0 | 5,700.5 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,350.0 | 2,500.0 | 1.74× faster |
| fabs | 3 elements | 391.0 | 224.5 | 1.74× faster |
| nvarray | 1,024 elements | 341.3 | 195.9 | 1.74× faster |
| Array method: max | 1,024 elements | 879.0 | 504.3 | 1.74× faster |
| log2 | 3 elements | 384.5 | 220.5 | 1.74× faster |
| subtract | 3 elements | 401.6 | 230.3 | 1.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 770.0 | 440.0 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 20,850.5 | 11,900.5 | 1.75× faster |
| copysign | 3 elements | 436.5 | 247.5 | 1.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 850.0 | 1.76× faster |
| Arguments: bincount weights | 8 elements | 600.0 | 340.0 | 1.76× faster |
| add | 3 elements | 411.4 | 232.9 | 1.77× faster |
| Array method: min | 1,024 elements | 889.8 | 503.3 | 1.77× faster |
| Arguments: fromiter count | 8 Python integers | 920.0 | 520.0 | 1.77× faster |
| Arguments: transpose axes | 512 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,600.0 | 10,500.0 | 1.77× faster |
| bincount | 3 elements | 398.5 | 224.5 | 1.78× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,790.1 | 1,570.1 | 1.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 392.2 | 220.6 | 1.78× faster |
| Output reuse: abs | 512 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| integer abs | 1,024 elements, int64 | 676.2 | 379.7 | 1.78× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 18,700.5 | 10,500.0 | 1.78× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 67,810.9 | 38,010.5 | 1.78× faster |
| frombuffer.writable | 3 elements | 293.5 | 164.5 | 1.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,390.2 | 9,720.1 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,300.0 | 2,400.0 | 1.79× faster |
| logical xor | 3 elements | 395.6 | 220.7 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 790.0 | 440.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,700.0 | 5,400.5 | 1.80× faster |
| integer absolute | 1,024 elements, int64 | 680.8 | 379.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: cos | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.5 | 500.0 | 1.80× faster |
| log | 3 elements | 421.5 | 234.0 | 1.80× faster |
| var | 1,024 elements | 12,805.7 | 7,107.6 | 1.80× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 67,750.9 | 37,600.5 | 1.80× faster |
| empty like | 3 elements | 375.0 | 208.0 | 1.80× faster |
| arcsinh | 3 elements | 425.0 | 235.5 | 1.80× faster |
| repeat | 1,024 elements | 2,796.0 | 1,544.5 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.0 | 5,600.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,100.0 | 1,700.0 | 1.82× faster |
| var | 3 elements | 10,804.6 | 5,920.6 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,300.0 | 12,200.0 | 1.83× faster |
| log1p | 3 elements | 408.0 | 223.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,550.5 | 12,300.5 | 1.83× faster |
| log10 | 3 elements | 405.0 | 220.5 | 1.84× faster |
| Array protocol: unpickle | 3 int64 elements | 4,808.3 | 2,616.9 | 1.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,600.0 | 2,500.0 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 3,200.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,600.0 | 1.85× faster |
| divide | 3 elements | 389.6 | 211.0 | 1.85× faster |
| arctan | 3 elements | 398.0 | 215.5 | 1.85× faster |
| logical or | 3 elements | 401.9 | 217.6 | 1.85× faster |
| integer negative | 1,024 elements, int64 | 606.2 | 328.1 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 3,300.0 | 1.85× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 794.7 | 429.9 | 1.85× faster |
| rint | 3 elements | 387.5 | 209.5 | 1.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 740.0 | 400.0 | 1.85× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,760.2 | 6,890.1 | 1.85× faster |
| Output reuse: concatenate | 8 × 3, float64 | 900.0 | 485.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 360.0 | 1.86× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 794.0 | 426.6 | 1.86× faster |
| true divide | 3 elements | 389.7 | 209.2 | 1.86× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 33,380.5 | 17,910.3 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,950.5 | 12,300.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,400.5 | 12,000.5 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,300.0 | 2,300.0 | 1.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,625.0 | 2,470.1 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| sin out | 8 elements | 450.0 | 240.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| fromiter | 3 elements | 728.5 | 388.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,401.0 | 5,000.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,000.0 | 11,700.0 | 1.88× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,200.0 | 1,700.5 | 1.88× faster |
| bitwise and | 1,024 elements | 723.4 | 384.3 | 1.88× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,900.0 | 11,100.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,900.0 | 11,600.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 360.0 | 1.89× faster |
| integer pow | 3 elements, int64 | 378.7 | 200.2 | 1.89× faster |
| bitwise or | 1,024 elements | 721.2 | 381.1 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,200.0 | 11,700.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,300.0 | 4,900.0 | 1.90× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| sqrt out | 8 elements | 400.0 | 210.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,100.0 | 11,601.0 | 1.91× faster |
| bitwise xor | 1,024 elements | 726.5 | 381.3 | 1.91× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,280.0 | 670.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 2,300.0 | 1.91× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| Output reuse: isnan | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 350.0 | 1.91× faster |
| 3D vector subtraction | pre-existing rows | 421.4 | 219.8 | 1.92× faster |
| integer operator.absolute | 1,024 elements, int64 | 721.3 | 376.2 | 1.92× faster |
| isscalar | 3 elements | 830.5 | 433.0 | 1.92× faster |
| arctan2 | 3 elements | 428.8 | 222.6 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,050.5 | 2,100.0 | 1.93× faster |
| normalize | 1,024 elements | 3,306.1 | 1,712.9 | 1.93× faster |
| integer add | 1,024 elements, int64 | 708.1 | 366.7 | 1.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 30,270.4 | 15,665.2 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 580.0 | 300.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,635.2 | 6,500.1 | 1.94× faster |
| matmul | 1,024 elements | 893.1 | 459.3 | 1.94× faster |
| frombuffer | 3 elements | 327.5 | 168.0 | 1.95× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 2,000.0 | 1.95× faster |
| fmin | 3 elements | 492.5 | 252.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,250.5 | 1.96× faster |
| arccos | 3 elements | 344.5 | 176.1 | 1.96× faster |
| Output reuse: negative | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| frombuffer | 1,024 elements | 327.0 | 167.0 | 1.96× faster |
| Output reuse: sign | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| Output reuse: isfinite | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 2,500.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 2,500.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,300.0 | 10,350.5 | 1.96× faster |
| atleast 2d | 1,024 elements | 611.0 | 311.5 | 1.96× faster |
| exp | 3 elements | 423.5 | 215.5 | 1.97× faster |
| signbit | 3 elements | 384.5 | 195.0 | 1.97× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 360.0 | 1.97× faster |
| Output reuse: add | 8 × 3, float64 | 710.0 | 360.0 | 1.97× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 2,200.0 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,550.0 | 2,300.0 | 1.98× faster |
| bitwise not | 1,024 elements | 586.4 | 296.4 | 1.98× faster |
| bitwise invert | 1,024 elements | 654.2 | 330.3 | 1.98× faster |
| linalg.norm | 1,024 elements | 1,872.3 | 944.8 | 1.98× faster |
| integer subtract | 1,024 elements, int64 | 705.3 | 355.6 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,050.5 | 9,600.0 | 1.98× faster |
| 3D vector addition | pre-existing rows | 433.8 | 218.6 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 435.5 | 219.0 | 1.99× faster |
| 2D vector addition | pre-existing rows | 430.2 | 216.3 | 1.99× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 30,550.4 | 15,340.2 | 1.99× faster |
| atleast 2d | 3 elements | 621.5 | 312.0 | 1.99× faster |
| ndim | 1,024 elements | 274.5 | 137.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: vecdot | 8 × 3, float64 | 900.0 | 450.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.5 | 700.0 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 431.7 | 215.6 | 2.00× faster |
| fmin.different | 3 elements | 389.5 | 194.5 | 2.00× faster |
| ndim | 3 elements | 274.5 | 137.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,700.5 | 9,800.0 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,410.0 | 700.0 | 2.01× faster |
| Arguments: take clip | 8 × 3, float64 | 1,350.0 | 670.0 | 2.01× faster |
| operator.xor | 1,024 elements | 770.5 | 381.6 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,600.0 | 10,200.0 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 2,125.0 | 1,052.1 | 2.02× faster |
| Array method: astype | 3 elements | 386.6 | 191.3 | 2.02× faster |
| 2D vector component-wise multiplication | pre-existing rows | 434.5 | 214.9 | 2.02× faster |
| integer power | 3 elements, int64 | 378.5 | 187.1 | 2.02× faster |
| Output reuse: fabs | 8 × 3, float64 | 445.1 | 220.0 | 2.02× faster |
| empty like | 1,024 elements | 403.0 | 199.0 | 2.03× faster |
| Output reuse: right shift | 8 × 3, int64 | 770.0 | 380.0 | 2.03× faster |
| sin | 3 elements | 366.9 | 180.7 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,100.0 | 9,400.5 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,300.5 | 9,000.0 | 2.03× faster |
| integer operator.negative | 1,024 elements, int64 | 660.8 | 324.9 | 2.03× faster |
| Output reuse: take | 8 × 3, float64 | 1,955.0 | 960.0 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,100.0 | 2,500.0 | 2.04× faster |
| logical or | 1,024 elements | 1,604.3 | 785.7 | 2.04× faster |
| integer power | 1,024 elements, int64 | 1,940.6 | 949.6 | 2.04× faster |
| where(condition): 2d | 512 × 2 | 5,040.1 | 2,465.1 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,150.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 2,000.0 | 2.05× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 615.0 | 300.0 | 2.05× faster |
| diagonal | 1 × 3 | 871.0 | 424.0 | 2.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| fmax | 3 elements | 519.5 | 252.5 | 2.06× faster |
| Output reuse: stack | 512 × 3, float64 | 7,700.1 | 3,740.1 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| Array method: flatten | 1,024 elements | 483.1 | 234.4 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,650.0 | 800.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 4,700.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| isscalar | 1,024 elements | 821.5 | 397.5 | 2.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 13,650.5 | 6,600.0 | 2.07× faster |
| tan | 3 elements | 375.8 | 181.5 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,900.0 | 9,601.0 | 2.07× faster |
| dot | 1,024 elements | 731.1 | 352.3 | 2.08× faster |
| in-place mod | 1,024 elements | 8,301.0 | 4,000.0 | 2.08× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 6,500.0 | 2.08× faster |
| isinf | 3 elements | 408.0 | 196.0 | 2.08× faster |
| integer greater equal | 3 elements, int64 | 381.6 | 183.3 | 2.08× faster |
| ceil | 3 elements | 373.9 | 179.6 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,000.5 | 9,100.0 | 2.09× faster |
| cos | 3 elements | 355.3 | 170.1 | 2.09× faster |
| integer floor divide | 3 elements, int64 | 402.3 | 192.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,200.0 | 2.09× faster |
| Output reuse: positive | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| Output reuse: invert | 8 × 3, int64 | 460.0 | 220.0 | 2.09× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,360.0 | 650.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| Array method: copy | 1,024 elements | 511.7 | 244.0 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,510.0 | 720.0 | 2.10× faster |
| hypot | 3 elements | 410.1 | 195.4 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,050.0 | 500.0 | 2.10× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,800.0 | 8,000.0 | 2.10× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,945.0 | 1,400.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.5 | 4,800.0 | 2.10× faster |
| arange | 3 elements | 455.2 | 216.3 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,200.5 | 11,000.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| integer remainder | 1,024 elements, int64 | 7,345.8 | 3,474.4 | 2.11× faster |
| right shift | 3 elements | 390.6 | 184.7 | 2.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,600.0 | 2.12× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,072.1 | 3,810.8 | 2.12× faster |
| integer mod | 1,024 elements, int64 | 8,423.7 | 3,972.9 | 2.12× faster |
| not equal | 3 elements | 413.8 | 195.1 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,530.1 | 720.0 | 2.13× faster |
| integer operator.add | 1,024 elements, int64 | 877.1 | 412.5 | 2.13× faster |
| integer equal | 3 elements, int64 | 379.8 | 178.5 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,501.0 | 11,500.0 | 2.13× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 16,850.5 | 7,900.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| isnan | 3 elements | 402.5 | 188.5 | 2.14× faster |
| integer greater | 3 elements, int64 | 381.5 | 178.3 | 2.14× faster |
| invert | 1,024 elements | 586.7 | 274.2 | 2.14× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,899.3 | 3,691.7 | 2.14× faster |
| copy | 3 elements | 525.5 | 245.5 | 2.14× faster |
| logical and | 3 elements | 400.4 | 187.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| bitwise or | 3 elements | 389.2 | 181.6 | 2.14× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,349.8 | 629.7 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,150.0 | 6,600.0 | 2.14× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,320.1 | 2,480.0 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,300.0 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,550.5 | 11,400.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| floor | 3 elements | 371.6 | 172.3 | 2.16× faster |
| size | 3 elements | 329.0 | 152.5 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| integer less | 3 elements, int64 | 384.7 | 178.1 | 2.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,950.5 | 4,600.0 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,600.0 | 4,900.0 | 2.16× faster |
| bitwise and | 3 elements | 391.5 | 180.9 | 2.16× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,900.1 | 1,340.0 | 2.16× faster |
| integer multiply | 3 elements, int64 | 378.8 | 174.9 | 2.17× faster |
| integer less equal | 3 elements, int64 | 384.0 | 177.3 | 2.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 2,400.5 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| integer add | 3 elements, int64 | 376.4 | 173.6 | 2.17× faster |
| isfinite | 3 elements | 424.0 | 195.5 | 2.17× faster |
| maximum | 3 elements | 414.0 | 190.6 | 2.17× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 590.5 | 271.5 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,200.0 | 2.18× faster |
| integer mod | 3 elements, int64 | 430.9 | 197.4 | 2.18× faster |
| integer divide | 1,024 elements, int64 | 2,354.7 | 1,077.4 | 2.19× faster |
| greater | 3 elements | 404.8 | 185.2 | 2.19× faster |
| less | 3 elements | 405.6 | 185.4 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,300.5 | 11,101.0 | 2.19× faster |
| equal | 3 elements | 406.9 | 185.7 | 2.19× faster |
| operator.divmod | 3 elements | 1,071.9 | 488.8 | 2.19× faster |
| sign | 3 elements | 367.2 | 167.0 | 2.20× faster |
| column stack | 1,024 elements | 2,895.0 | 1,316.5 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| integer true divide | 1,024 elements, int64 | 2,358.5 | 1,071.6 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,850.5 | 9,000.0 | 2.21× faster |
| left shift | 3 elements | 402.1 | 182.2 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| arange | 1,024 elements | 748.0 | 338.7 | 2.21× faster |
| squared distance | 1,024 elements | 1,762.8 | 798.0 | 2.21× faster |
| bitwise not | 3 elements | 339.6 | 153.7 | 2.21× faster |
| integer subtract | 3 elements, int64 | 379.8 | 171.5 | 2.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,750.0 | 4,400.0 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 376.5 | 169.5 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| sinh | 3 elements | 524.5 | 236.0 | 2.22× faster |
| bitwise xor | 3 elements | 404.1 | 181.8 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,900.0 | 2,200.0 | 2.23× faster |
| integer absolute | 3 elements, int64 | 363.6 | 163.2 | 2.23× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,650.0 | 740.0 | 2.23× faster |
| integer abs | 3 elements, int64 | 366.8 | 164.5 | 2.23× faster |
| negative | 1,024 elements | 612.0 | 274.1 | 2.23× faster |
| invert | 3 elements | 348.8 | 156.2 | 2.23× faster |
| positive | 3 elements | 355.8 | 159.3 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,500.0 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,700.0 | 11,000.0 | 2.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 14,600.0 | 6,501.0 | 2.25× faster |
| bitwise invert | 3 elements | 381.3 | 169.7 | 2.25× faster |
| random.randint | 1,024 elements | 13,953.7 | 6,209.1 | 2.25× faster |
| 3D vector component-wise division | pre-existing rows | 434.9 | 193.4 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 400.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,250.0 | 1,000.0 | 2.25× faster |
| Arguments: tobytes order | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| minimum | 3 elements | 431.6 | 191.8 | 2.25× faster |
| integer not equal | 3 elements, int64 | 402.9 | 179.0 | 2.25× faster |
| integer operator.power | 1,024 elements, int64 | 2,058.5 | 913.0 | 2.25× faster |
| squared length | 1,024 elements | 783.3 | 346.6 | 2.26× faster |
| integer negative | 3 elements, int64 | 373.9 | 165.4 | 2.26× faster |
| interp.periodic | 1,024 elements | 35,874.0 | 15,852.7 | 2.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,585.0 | 700.0 | 2.26× faster |
| Output reuse: clip | 512 × 3, float64 | 3,290.0 | 1,450.0 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,201.0 | 8,900.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,300.0 | 8,500.0 | 2.27× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,533.0 | 1,114.6 | 2.27× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 910.0 | 400.0 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 7,210.0 | 3,164.1 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,300.0 | 3,200.0 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.5 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| abs | 1,024 elements | 644.6 | 282.0 | 2.29× faster |
| nonzero | 1,024 elements | 3,103.0 | 1,355.5 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,000.5 | 8,300.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,300.0 | 1,000.0 | 2.30× faster |
| integer positive | 3 elements, int64 | 380.3 | 165.3 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,550.5 | 11,100.0 | 2.30× faster |
| less equal | 3 elements | 426.0 | 185.0 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 8,770.1 | 3,800.0 | 2.31× faster |
| absolute | 1,024 elements | 611.2 | 264.7 | 2.31× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 7,100.0 | 2.31× faster |
| greater equal | 3 elements | 426.9 | 184.8 | 2.31× faster |
| 2D vector component-wise division | pre-existing rows | 437.4 | 189.3 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,350.5 | 11,400.5 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer minimum | 3 elements, int64 | 405.9 | 175.2 | 2.32× faster |
| integer remainder | 3 elements, int64 | 430.5 | 185.8 | 2.32× faster |
| operator.matmul | 1,024 elements | 843.0 | 363.0 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,300.5 | 9,600.0 | 2.32× faster |
| logical not | 3 elements | 367.0 | 157.9 | 2.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,850.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,750.5 | 11,500.0 | 2.33× faster |
| size | 1,024 elements | 356.5 | 153.0 | 2.33× faster |
| integer maximum | 3 elements, int64 | 409.4 | 175.7 | 2.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 300.0 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,350.0 | 10,000.0 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,200.0 | 5,200.0 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,301.0 | 9,500.0 | 2.35× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,930.0 | 2,100.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,400.0 | 4,000.0 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,300.5 | 3,100.0 | 2.35× faster |
| array split | 1,024 elements | 9,243.1 | 3,921.6 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| sqrt | 3 elements | 358.6 | 152.0 | 2.36× faster |
| absolute | 3 elements | 338.1 | 143.3 | 2.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,600.0 | 10,000.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,200.0 | 2,200.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 1,650.0 | 2.36× faster |
| integer operator.invert | 1,024 elements, int64 | 677.7 | 286.3 | 2.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,500.5 | 9,900.0 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,330.0 | 980.0 | 2.38× faster |
| inner | 1,024 elements | 922.5 | 388.0 | 2.38× faster |
| Array method: all | 1,024 elements | 1,645.8 | 692.1 | 2.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,760.1 | 1,160.0 | 2.38× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.1 | 290.0 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,101.0 | 9,701.0 | 2.38× faster |
| arcsinh | 1,024 elements | 17,621.7 | 7,387.6 | 2.39× faster |
| integer operator.power | 3 elements, int64 | 463.0 | 194.1 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,400.5 | 9,300.0 | 2.41× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,200.0 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 361.0 | 149.8 | 2.41× faster |
| cumprod | 1,024 elements | 6,115.6 | 2,531.6 | 2.42× faster |
| sin out | 512 elements | 3,360.0 | 1,390.0 | 2.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,500.5 | 9,300.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,850.0 | 2,000.0 | 2.43× faster |
| divmod | 3 elements | 956.0 | 393.8 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,700.0 | 700.0 | 2.43× faster |
| abs | 3 elements | 373.2 | 153.5 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 6,900.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,200.0 | 2.45× faster |
| split | 1,024 elements | 10,004.6 | 4,065.6 | 2.46× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 650.0 | 2.46× faster |
| integer divmod | 3 elements, int64 | 1,015.8 | 412.5 | 2.46× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.1 | 280.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 300.0 | 2.47× faster |
| Output reuse: hypot | 8 × 3, float64 | 840.1 | 340.0 | 2.47× faster |
| integer operator.greater | 3 elements, int64 | 485.4 | 196.3 | 2.47× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,060.1 | 2,450.1 | 2.47× faster |
| Output reuse: take | 512 × 3, float64 | 3,965.1 | 1,600.0 | 2.48× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 45,801.0 | 18,400.0 | 2.49× faster |
| Output reuse: tan | 512 × 3, float64 | 11,835.1 | 4,750.0 | 2.49× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,750.1 | 1,100.1 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 43,725.6 | 17,455.2 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,550.5 | 3,800.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,800.0 | 3,100.0 | 2.52× faster |
| flatnonzero | 1,024 elements | 3,817.1 | 1,514.0 | 2.52× faster |
| where | 1,024 elements | 1,776.8 | 704.0 | 2.52× faster |
| copysign | 1,024 elements | 1,290.5 | 510.5 | 2.53× faster |
| Output reuse: sin | 512 × 3, float64 | 9,660.1 | 3,820.0 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 660.0 | 260.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,400.0 | 2.54× faster |
| integer operator.not equal | 3 elements, int64 | 470.1 | 184.7 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,350.5 | 2,100.0 | 2.55× faster |
| integer operator.less equal | 3 elements, int64 | 471.5 | 184.9 | 2.55× faster |
| integer operator.bitwise and | 3 elements, int64 | 470.4 | 184.4 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 2,900.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.5 | 1,450.0 | 2.55× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| integer operator.equal | 3 elements, int64 | 470.7 | 184.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.5 | 2,150.0 | 2.56× faster |
| copy | 1,024 elements | 803.5 | 313.5 | 2.56× faster |
| negative | 3 elements | 378.1 | 147.4 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 46,100.5 | 17,901.0 | 2.58× faster |
| integer operator.less | 3 elements, int64 | 474.4 | 184.1 | 2.58× faster |
| Output reuse: copysign | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| integer operator.bitwise or | 3 elements, int64 | 473.6 | 183.7 | 2.58× faster |
| bool | scalar 1,024 | 296.5 | 115.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,550.5 | 600.0 | 2.58× faster |
| integer divmod | 1,024 elements, int64 | 8,919.3 | 3,448.4 | 2.59× faster |
| bool | scalar 3 | 297.5 | 115.0 | 2.59× faster |
| result type | 1,024 elements | 279.0 | 107.8 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| integer operator.greater equal | 3 elements, int64 | 475.4 | 183.5 | 2.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,200.0 | 2.59× faster |
| random.rand | 3 elements | 705.0 | 272.0 | 2.59× faster |
| integer operator.remainder | 3 elements, int64 | 494.5 | 190.7 | 2.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.5 | 2,100.0 | 2.60× faster |
| result type | 3 elements | 280.2 | 107.8 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.5 | 1,500.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,250.0 | 2,400.0 | 2.60× faster |
| 2D vector absolute value | pre-existing rows | 392.6 | 150.7 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.5 | 2,450.0 | 2.61× faster |
| 3D vector unary plus | pre-existing rows | 398.1 | 152.2 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,550.0 | 2,500.0 | 2.62× faster |
| vstack | 1,024 elements | 2,978.0 | 1,136.0 | 2.62× faster |
| operator.right shift | 3 elements | 480.6 | 183.3 | 2.62× faster |
| in-place floor divide | 1,024 elements | 2,100.5 | 800.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,250.5 | 3,900.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.5 | 1,900.0 | 2.63× faster |
| operator.left shift | 3 elements | 476.8 | 181.1 | 2.63× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 660.0 | 250.0 | 2.64× faster |
| prod | 1,024 elements | 2,807.0 | 1,063.0 | 2.64× faster |
| integer operator.add | 3 elements, int64 | 466.7 | 176.7 | 2.64× faster |
| Output reuse: fmax | 8 × 3, float64 | 740.0 | 280.0 | 2.64× faster |
| operator.floordiv | 3 elements | 493.5 | 186.7 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,040.0 | 770.0 | 2.65× faster |
| operator.divmod | 1,024 elements | 10,262.2 | 3,871.6 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,500.0 | 7,350.5 | 2.65× faster |
| 2D vector unary plus | pre-existing rows | 400.7 | 151.0 | 2.65× faster |
| fliplr | 3 elements | 443.5 | 166.5 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,201.0 | 8,700.5 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| unravel index | 3 elements | 896.0 | 336.0 | 2.67× faster |
| integer operator.invert | 3 elements, int64 | 428.8 | 160.4 | 2.67× faster |
| operator.xor | 3 elements | 481.9 | 180.1 | 2.68× faster |
| integer operator.absolute | 3 elements, int64 | 427.1 | 159.5 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,650.0 | 9,200.0 | 2.68× faster |
| Arguments: interp period | 512 elements | 17,785.3 | 6,635.1 | 2.68× faster |
| array split | 3 elements | 8,094.6 | 3,018.0 | 2.68× faster |
| integer operator.multiply | 3 elements, int64 | 476.0 | 177.4 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 471.4 | 175.4 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,300.5 | 1,600.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,800.0 | 2,900.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,550.5 | 3,900.0 | 2.71× faster |
| nanmax | 1,024 elements, finite/NaN | 3,498.0 | 1,290.5 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,950.0 | 9,200.0 | 2.71× faster |
| integer operator.positive | 3 elements, int64 | 435.7 | 160.6 | 2.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,900.0 | 2,900.0 | 2.72× faster |
| nanmin | 1,024 elements, finite/NaN | 3,588.5 | 1,317.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.5 | 550.0 | 2.73× faster |
| integer floor divide | 1,024 elements, int64 | 8,488.5 | 3,108.0 | 2.73× faster |
| nonzero | 3 elements | 698.0 | 254.5 | 2.74× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,125.1 | 410.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,730.0 | 990.0 | 2.76× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,325.0 | 480.0 | 2.76× faster |
| Array method: sum | 1,024 elements | 878.1 | 317.4 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,880.0 | 1,040.0 | 2.77× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,105.0 | 760.0 | 2.77× faster |
| column stack | 3 elements | 1,848.5 | 667.0 | 2.77× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,800.0 | 1,370.0 | 2.77× faster |
| split | 3 elements | 8,968.6 | 3,228.0 | 2.78× faster |
| operator.floordiv | 1,024 elements | 7,876.5 | 2,833.6 | 2.78× faster |
| integer operator.negative | 3 elements, int64 | 449.4 | 161.4 | 2.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| reshape | 3 elements | 868.0 | 311.5 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| transpose | 1 × 3 | 495.5 | 177.5 | 2.79× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,150.5 | 7,200.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,500.0 | 2.80× faster |
| Output reuse: round | 8 × 3, float64 | 1,400.0 | 500.0 | 2.80× faster |
| sin | 1,024 elements | 6,460.4 | 2,304.0 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,101.0 | 6,800.0 | 2.81× faster |
| shape | 3 elements | 321.0 | 114.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,601.0 | 8,700.0 | 2.83× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,820.4 | 10,190.2 | 2.83× faster |
| array equiv | 1,024 elements | 2,495.0 | 881.5 | 2.83× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,010.0 | 710.0 | 2.83× faster |
| reshape | 1,024 elements | 856.5 | 302.5 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| shape | 1,024 elements | 323.0 | 114.0 | 2.83× faster |
| isneginf | 1,024 elements | 1,870.5 | 659.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.5 | 1,900.0 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,850.5 | 6,600.0 | 2.86× faster |
| around.decimals | 3 elements | 2,999.0 | 1,050.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,400.0 | 2.86× faster |
| argmax | 1,024 elements | 1,672.5 | 584.5 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,900.0 | 9,050.5 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,950.0 | 9,400.0 | 2.87× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,900.0 | 1,360.0 | 2.87× faster |
| Output reuse: equal | 8 × 3, float64 | 660.1 | 230.0 | 2.87× faster |
| cos | 1,024 elements | 6,429.0 | 2,239.5 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,200.0 | 3,200.0 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,600.0 | 1,600.0 | 2.88× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Array method: min | 3 elements | 643.7 | 223.7 | 2.88× faster |
| integer positive | 1,024 elements, int64 | 669.4 | 232.0 | 2.89× faster |
| Array method: max | 3 elements | 642.0 | 222.4 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| integer divide | 3 elements, int64 | 864.2 | 297.7 | 2.90× faster |
| array equal | 1,024 elements | 2,053.0 | 707.0 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 550.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 550.0 | 2.91× faster |
| integer true divide | 3 elements, int64 | 868.1 | 298.4 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,500.5 | 9,100.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,550.5 | 1,900.0 | 2.92× faster |
| transpose | 16 × 64 | 521.5 | 178.5 | 2.92× faster |
| Array method: prod | 3 elements | 748.5 | 256.0 | 2.92× faster |
| round.decimals | 3 elements | 2,951.0 | 1,009.0 | 2.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 690.0 | 235.0 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 690.0 | 235.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| count nonzero | 3 elements | 387.0 | 131.0 | 2.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,250.5 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,950.5 | 8,700.0 | 2.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.5 | 2,200.0 | 3.00× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 467.0 | 155.0 | 3.01× faster |
| 3D vector negation | pre-existing rows | 441.5 | 146.1 | 3.02× faster |
| sort | 3 elements, non-monotonic | 909.5 | 300.5 | 3.03× faster |
| tan | 1,024 elements | 8,709.9 | 2,868.7 | 3.04× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,975.0 | 650.0 | 3.04× faster |
| Array method: any | 3 elements | 1,310.5 | 431.0 | 3.04× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,225.3 | 5,665.0 | 3.04× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| eye | 2 × 2 | 1,203.0 | 394.0 | 3.05× faster |
| 2D vector negation | pre-existing rows | 440.2 | 144.1 | 3.05× faster |
| Output reuse: positive | 512 × 3, float64 | 1,070.0 | 350.0 | 3.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| diag | 3 elements | 1,256.5 | 410.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,760.1 | 900.0 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.5 | 1,300.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 1,850.0 | 3.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| diag | 32 elements | 1,683.5 | 546.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| interp.unordered | 3 elements | 1,020.0 | 329.5 | 3.10× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,415.0 | 780.0 | 3.10× faster |
| integer operator.positive | 1,024 elements, int64 | 699.4 | 225.2 | 3.11× faster |
| rad2deg | 1,024 elements | 1,742.8 | 560.4 | 3.11× faster |
| degrees | 1,024 elements | 1,674.6 | 538.3 | 3.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 704.0 | 226.1 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.5 | 3.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| Arguments: index range | 512 × 3, float64 | 28,750.4 | 9,135.1 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.5 | 1,300.0 | 3.15× faster |
| fliplr | 1,024 elements | 433.5 | 137.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 1,500.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 4,350.0 | 3.17× faster |
| ptp | 1,024 elements | 2,883.5 | 908.5 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,650.5 | 1,150.0 | 3.17× faster |
| integer operator.true divide | 3 elements, int64 | 963.9 | 302.6 | 3.19× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,690.0 | 530.0 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.5 | 3.20× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,400.0 | 435.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,800.0 | 3.22× faster |
| Output reuse: stack | 8 × 3, float64 | 2,875.1 | 890.0 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| int64 | scalar 1,024 | 364.5 | 112.5 | 3.24× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,830.1 | 1,490.0 | 3.24× faster |
| intp | scalar 1,024 | 363.5 | 112.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,950.0 | 600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| distance | 1,024 elements | 2,964.2 | 909.8 | 3.26× faster |
| array equiv | 3 elements | 1,851.5 | 567.5 | 3.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,500.5 | 8,100.0 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| vstack | 3 elements | 2,261.5 | 688.5 | 3.28× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,645.0 | 500.1 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,100.0 | 6,700.0 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| Array protocol: reversed | 1,024 int64 elements | 34,957.1 | 10,582.7 | 3.30× faster |
| stack | 1,024 elements | 3,290.8 | 995.3 | 3.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,300.5 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,770.1 | 530.0 | 3.34× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,370.0 | 1,005.0 | 3.35× faster |
| Array protocol: iter | 3 int64 elements | 763.5 | 227.2 | 3.36× faster |
| trace | 32 × 32 | 1,377.0 | 408.5 | 3.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,150.0 | 3.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,800.0 | 1,700.0 | 3.41× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,350.5 | 8,300.0 | 3.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| Output reuse: clip | 8 × 3, float64 | 2,575.0 | 750.1 | 3.43× faster |
| intp | scalar 3 | 387.5 | 112.5 | 3.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 23,100.5 | 6,700.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| Array protocol: iter | 1,024 int64 elements | 35,858.5 | 10,323.6 | 3.47× faster |
| isposinf | 1,024 elements | 2,448.5 | 704.5 | 3.48× faster |
| int64 | scalar 3 | 391.5 | 112.5 | 3.48× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,000.0 | 4,000.0 | 3.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,300.0 | 3,800.0 | 3.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,100.5 | 4,000.0 | 3.53× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,235.1 | 2,050.0 | 3.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,120.0 | 600.0 | 3.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| eye | 32 × 32 | 1,692.5 | 478.0 | 3.54× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,080.1 | 585.0 | 3.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,340.1 | 1,220.0 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,930.0 | 540.1 | 3.57× faster |
| count nonzero | 1,024 elements | 887.5 | 248.0 | 3.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,350.0 | 4,000.0 | 3.59× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,600.1 | 1,000.0 | 3.60× faster |
| argmin | 1,024 elements | 1,566.5 | 435.0 | 3.60× faster |
| searchsorted | 1,024 elements | 13,411.7 | 3,723.5 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,300.0 | 360.0 | 3.61× faster |
| matmul | 3 elements | 785.4 | 217.3 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| interp | 3 elements | 1,003.5 | 277.5 | 3.62× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,700.1 | 2,950.1 | 3.63× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,470.1 | 680.0 | 3.63× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 550.0 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 600.0 | 3.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 990.0 | 270.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 926.9 | 252.0 | 3.68× faster |
| Output reuse: radians | 512 × 3, float64 | 2,400.0 | 650.0 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 3,600.0 | 3.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| frombuffer.offset | 1,024 elements | 634.0 | 171.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,350.0 | 3,600.5 | 3.71× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,190.1 | 1,130.0 | 3.71× faster |
| in-place bitwise and | 1,024 elements | 1,300.0 | 350.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| positive | 1,024 elements | 841.3 | 225.2 | 3.74× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| broadcast arrays | 1,024 elements | 1,534.5 | 408.5 | 3.76× faster |
| trace | 1 × 3 | 1,388.0 | 369.0 | 3.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,900.0 | 2,100.0 | 3.76× faster |
| ravel multi index | 3 elements | 991.5 | 263.5 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 917.9 | 243.5 | 3.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,700.1 | 980.0 | 3.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,350.0 | 3,800.0 | 3.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.5 | 3,700.5 | 3.78× faster |
| rollaxis | 16 × 64 | 807.0 | 213.0 | 3.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,680.1 | 970.0 | 3.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.5 | 1,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| rollaxis | 1 × 3 | 832.5 | 218.0 | 3.82× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,300.0 | 340.0 | 3.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,200.0 | 3,700.0 | 3.84× faster |
| broadcast arrays | 3 elements | 1,486.0 | 386.5 | 3.84× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.0 | 3,400.0 | 3.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,500.0 | 3,500.0 | 3.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,900.0 | 750.0 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,151.0 | 3,400.0 | 3.87× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,600.0 | 930.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 935.1 | 241.1 | 3.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,200.0 | 3,400.0 | 3.88× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,360.0 | 350.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 938.4 | 240.6 | 3.90× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,390.0 | 355.0 | 3.92× faster |
| full | 1,024 elements | 1,112.0 | 283.5 | 3.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,850.5 | 2,000.0 | 3.93× faster |
| frombuffer.offset | 3 elements | 664.0 | 169.0 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,250.5 | 3,100.0 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,650.5 | 3,200.0 | 3.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 940.6 | 237.8 | 3.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 956.0 | 241.1 | 3.97× faster |
| 2D vector addition | indexed row, tuple as right operand | 935.2 | 235.7 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,700.0 | 3,200.0 | 3.97× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 961.5 | 242.2 | 3.97× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.0 | 3,600.0 | 3.97× faster |
| 3D vector addition | indexed row, tuple as left operand | 952.2 | 239.5 | 3.98× faster |
| Array method: sum | 3 elements | 595.6 | 149.7 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 942.5 | 236.6 | 3.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,550.5 | 3,400.5 | 3.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,680.1 | 920.0 | 4.00× faster |
| outer | 1,024 elements | 12,445.2 | 3,111.0 | 4.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,325.0 | 1,080.1 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,250.0 | 3,300.0 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 3,800.0 | 4.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,700.0 | 3,400.0 | 4.03× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 946.0 | 234.7 | 4.03× faster |
| ix  | 1,024 elements | 3,020.6 | 749.1 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,650.5 | 1,400.0 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 953.2 | 236.0 | 4.04× faster |
| full like | 1,024 elements | 1,274.5 | 315.0 | 4.05× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,530.1 | 2,355.0 | 4.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,000.5 | 3,700.0 | 4.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,695.1 | 910.0 | 4.06× faster |
| 3D vector addition | indexed row, tuple as right operand | 964.9 | 237.6 | 4.06× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 961.6 | 236.3 | 4.07× faster |
| broadcast shapes | 3 elements | 1,391.0 | 341.5 | 4.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,300.5 | 4.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,500.0 | 3,800.0 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,650.5 | 3,100.0 | 4.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,900.0 | 1,200.0 | 4.08× faster |
| cumsum | 1,024 elements | 4,378.6 | 1,071.0 | 4.09× faster |
| flatnonzero | 3 elements | 1,416.0 | 346.0 | 4.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| ix  | 3 elements | 3,011.8 | 733.6 | 4.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,550.0 | 3,300.0 | 4.11× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,280.1 | 2,255.0 | 4.12× faster |
| vecdot | 3 elements | 712.0 | 173.0 | 4.12× faster |
| stack | 3 elements | 2,513.7 | 610.1 | 4.12× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 989.5 | 240.1 | 4.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 987.1 | 238.6 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,410.0 | 340.0 | 4.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 804.5 | 193.9 | 4.15× faster |
| determinant | 32 × 32 | 10,036.2 | 2,418.1 | 4.15× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,250.0 | 300.0 | 4.17× faster |
| moveaxis | 1 × 3 | 3,547.1 | 849.5 | 4.18× faster |
| diff | 3 elements | 2,589.0 | 619.0 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,050.0 | 4.19× faster |
| linspace: dtype=int64 | 512 samples | 8,215.1 | 1,960.0 | 4.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,100.0 | 3,600.0 | 4.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,450.0 | 3,200.0 | 4.20× faster |
| unique: return index | 512 elements | 14,375.2 | 3,420.1 | 4.20× faster |
| array equal | 3 elements | 1,719.5 | 409.0 | 4.20× faster |
| Arguments: searchsorted right | 512 elements | 1,310.0 | 310.0 | 4.23× faster |
| integer operator.matmul | 3 elements, int64 | 818.6 | 193.7 | 4.23× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,355.0 | 1,030.0 | 4.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| broadcast shapes | 1,024 elements | 1,427.0 | 337.0 | 4.23× faster |
| linalg.det | 32 × 32 | 10,165.7 | 2,395.8 | 4.24× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| amax | 1,024 elements | 1,888.9 | 444.3 | 4.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,225.4 | 7,105.1 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,550.5 | 2,950.0 | 4.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.5 | 3,500.0 | 4.26× faster |
| 2D vector subtraction | existing row, tuple as right operand | 737.1 | 173.0 | 4.26× faster |
| where | 3 elements | 887.4 | 208.1 | 4.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,400.0 | 2,900.0 | 4.28× faster |
| diff | 1,024 elements | 3,759.5 | 879.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as left operand | 763.6 | 177.3 | 4.31× faster |
| amin | 1,024 elements | 1,897.6 | 440.5 | 4.31× faster |
| full | 3 elements | 743.5 | 172.0 | 4.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,700.5 | 3,400.0 | 4.32× faster |
| all | 1,024 elements | 2,735.4 | 632.2 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 3D vector subtraction | existing row, tuple as right operand | 778.6 | 179.4 | 4.34× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,000.1 | 920.0 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 767.4 | 176.0 | 4.36× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 758.7 | 173.4 | 4.38× faster |
| moveaxis | 16 × 64 | 3,580.0 | 817.0 | 4.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.0 | 3,400.0 | 4.38× faster |
| 2D vector addition | existing row, tuple as left operand | 773.8 | 176.0 | 4.40× faster |
| Array method: any | 1,024 elements | 1,706.0 | 388.0 | 4.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,600.0 | 3,300.0 | 4.42× faster |
| fabs | 1,024 elements | 1,765.5 | 399.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.5 | 700.0 | 4.43× faster |
| 3D vector addition | existing row, tuple as left operand | 795.9 | 179.2 | 4.44× faster |
| 3D vector subtraction | existing row, tuple as left operand | 796.7 | 179.3 | 4.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,300.0 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 783.0 | 175.4 | 4.46× faster |
| take | 3 elements | 1,190.5 | 266.0 | 4.48× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 11,175.2 | 2,490.1 | 4.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| identity | 2 × 2 | 1,852.0 | 411.5 | 4.50× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 768.8 | 170.8 | 4.50× faster |
| interp.unordered | 1,024 elements | 54,960.2 | 12,203.2 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,550.5 | 1,000.0 | 4.55× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 807.3 | 176.8 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,200.0 | 700.0 | 4.57× faster |
| identity | 32 × 32 | 2,339.5 | 511.5 | 4.57× faster |
| Arguments: index range | 8 × 3, float64 | 3,020.0 | 660.0 | 4.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| hstack | 1,024 elements | 2,495.0 | 542.8 | 4.60× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 808.3 | 175.7 | 4.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,600.0 | 4.62× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,435.1 | 1,390.0 | 4.63× faster |
| unique: return counts | 512 elements | 14,400.2 | 3,110.0 | 4.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,135.0 | 890.0 | 4.65× faster |
| radians | 1,024 elements | 1,777.3 | 382.5 | 4.65× faster |
| 2D vector cross product | pre-existing rows | 498.7 | 107.0 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: prod dtype | 512 × 3, float64 | 10,180.1 | 2,175.1 | 4.68× faster |
| Output reuse: sum | 512 × 3, float64 | 9,410.2 | 2,010.1 | 4.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.5 | 1,100.0 | 4.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,700.0 | 790.0 | 4.68× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 11,295.2 | 2,410.0 | 4.69× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 838.8 | 178.9 | 4.69× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,190.0 | 680.0 | 4.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,545.0 | 540.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,410.1 | 510.0 | 4.73× faster |
| Arguments: searchsorted right | 8 elements | 1,280.1 | 270.0 | 4.74× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,760.1 | 580.0 | 4.76× faster |
| 2D vector addition | existing row, tuple as right operand | 823.6 | 172.6 | 4.77× faster |
| full like | 3 elements | 973.5 | 204.0 | 4.77× faster |
| expand dims | 1,024 elements | 2,006.0 | 420.0 | 4.78× faster |
| ones | 1,024 elements | 1,329.4 | 278.0 | 4.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,350.0 | 700.0 | 4.79× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,425.1 | 715.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,500.5 | 5,300.0 | 4.81× faster |
| outer | 3 elements | 1,895.0 | 393.5 | 4.82× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| Output reuse: std | 512 × 3, float64 | 30,990.4 | 6,400.1 | 4.84× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,180.1 | 450.0 | 4.84× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,175.1 | 860.1 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,400.0 | 700.0 | 4.86× faster |
| expand dims | 3 elements | 2,007.5 | 413.0 | 4.86× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,460.0 | 300.0 | 4.87× faster |
| 3D vector addition | existing row, tuple as right operand | 856.6 | 176.0 | 4.87× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,610.0 | 530.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.5 | 700.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,450.5 | 700.0 | 4.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,050.0 | 4.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,950.5 | 1,200.0 | 4.96× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 250.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,050.0 | 410.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.5 | 600.0 | 5.00× faster |
| Output reuse: var | 512 × 3, float64 | 29,825.4 | 5,960.1 | 5.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,755.0 | 750.0 | 5.01× faster |
| indices | 32 × 32 | 3,863.1 | 771.5 | 5.01× faster |
| cross | 1,024 × 3 | 29,589.4 | 5,895.6 | 5.02× faster |
| deg2rad | 1,024 elements | 1,713.1 | 339.8 | 5.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.5 | 1,200.0 | 5.04× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,655.0 | 720.0 | 5.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,005.4 | 6,050.1 | 5.12× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,640.1 | 710.0 | 5.13× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,265.0 | 440.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: unique equal nan | 512 elements | 14,705.3 | 2,840.0 | 5.18× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,940.1 | 760.0 | 5.18× faster |
| repeat | 3 elements | 1,120.5 | 216.0 | 5.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,150.5 | 5.22× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,470.5 | 5,840.1 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,801.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,070.1 | 1,715.1 | 5.29× faster |
| zeros like: dtype=int | 8 elements | 1,270.0 | 240.0 | 5.29× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,450.5 | 4,800.0 | 5.30× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 230.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.5 | 1,300.0 | 5.31× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,895.3 | 3,735.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,050.0 | 5.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,060.1 | 760.0 | 5.34× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,155.1 | 590.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 650.0 | 5.38× faster |
| inner | 3 elements | 832.0 | 154.0 | 5.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.5 | 1,100.0 | 5.41× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,355.1 | 620.0 | 5.41× faster |
| Arguments: std dtype | 512 × 3, float64 | 33,690.5 | 6,220.1 | 5.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.5 | 600.0 | 5.42× faster |
| operator.matmul | 3 elements | 773.0 | 142.5 | 5.42× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,300.1 | 1,530.0 | 5.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,450.5 | 1,000.0 | 5.45× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,985.1 | 1,465.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,101.0 | 1,300.0 | 5.46× faster |
| zeros like: dtype=bool | 512 elements | 1,370.0 | 250.0 | 5.48× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 15,565.2 | 2,835.0 | 5.49× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,350.1 | 610.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| broadcast to | 1,024 elements | 2,866.5 | 521.0 | 5.50× faster |
| array | 1,024 elements | 28,173.9 | 5,120.3 | 5.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,270.1 | 1,320.0 | 5.51× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,600.0 | 4,100.0 | 5.51× faster |
| Arguments: std correction | 512 × 3, float64 | 33,495.5 | 6,060.1 | 5.53× faster |
| Array method: all | 3 elements | 1,250.4 | 226.2 | 5.53× faster |
| broadcast to | 3 elements | 2,823.5 | 510.5 | 5.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,300.0 | 5.54× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,795.1 | 860.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,530.0 | 810.0 | 5.59× faster |
| ravel multi index | 1,024 elements | 4,690.6 | 838.5 | 5.59× faster |
| ones like | 1,024 elements | 1,720.5 | 307.5 | 5.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,700.0 | 650.0 | 5.69× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 650.0 | 5.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.5 | 1,100.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| meshgrid | two 32-element vectors | 17,294.2 | 2,998.5 | 5.77× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,800.2 | 3,420.1 | 5.79× faster |
| Arguments: var dtype | 512 × 3, float64 | 32,465.5 | 5,590.1 | 5.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 1,200.0 | 5.83× faster |
| Arguments: var correction | 512 × 3, float64 | 32,380.5 | 5,550.1 | 5.83× faster |
| 2D vector dot product | pre-existing rows | 600.9 | 102.9 | 5.84× faster |
| 3D vector dot product | pre-existing rows | 600.5 | 102.8 | 5.84× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,000.0 | 5.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 1,000.0 | 5.90× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 56,790.8 | 9,620.1 | 5.90× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,360.1 | 230.0 | 5.91× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,780.0 | 300.0 | 5.93× faster |
| dot | 3 elements | 632.7 | 106.4 | 5.95× faster |
| clip | 1,024 elements | 3,114.3 | 523.2 | 5.95× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 66,625.9 | 11,175.1 | 5.96× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 200.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| Output reuse: prod | 512 × 3, float64 | 8,995.1 | 1,480.0 | 6.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,000.0 | 3,600.5 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.5 | 1,000.0 | 6.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| zeros like: dtype=float | 512 elements | 1,550.1 | 250.0 | 6.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 67,465.8 | 10,775.1 | 6.26× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,305.5 | 5,790.1 | 6.27× faster |
| zeros like: dtype=int | 512 elements | 1,575.0 | 250.0 | 6.30× faster |
| Array method: mean | 1,024 elements | 3,412.0 | 540.5 | 6.31× faster |
| sum | 1,024 elements | 2,236.5 | 352.6 | 6.34× faster |
| random.uniform | 3 elements | 2,047.0 | 322.5 | 6.35× faster |
| Output reuse: mean | 512 × 3, float64 | 12,820.1 | 2,015.0 | 6.36× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,500.0 | 550.1 | 6.36× faster |
| ptp | 3 elements | 2,246.0 | 351.5 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,000.0 | 6.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,625.1 | 1,035.0 | 6.40× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,845.2 | 1,220.0 | 6.43× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 60,715.8 | 9,435.1 | 6.44× faster |
| Array protocol: contains | 1,024 int64 elements | 2,266.1 | 351.0 | 6.46× faster |
| argmax | 3 elements | 1,312.5 | 202.5 | 6.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,200.0 | 950.0 | 6.53× faster |
| 3D vector squared length | pre-existing rows | 654.8 | 99.6 | 6.57× faster |
| linspace: dtype=float64 | 512 samples | 6,640.1 | 1,000.0 | 6.64× faster |
| ones | 3 elements | 967.8 | 145.6 | 6.65× faster |
| squared length | 3 elements | 693.4 | 104.3 | 6.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,650.5 | 1,000.0 | 6.65× faster |
| 2D vector squared length | pre-existing rows | 663.7 | 99.5 | 6.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,215.0 | 780.0 | 6.69× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,740.0 | 260.0 | 6.69× faster |
| ones like | 3 elements | 1,401.0 | 208.5 | 6.72× faster |
| argmin | 3 elements | 1,336.5 | 197.5 | 6.77× faster |
| around | 3 elements | 1,336.0 | 197.0 | 6.78× faster |
| linspace: dtype=bool | 512 samples | 7,380.1 | 1,070.0 | 6.90× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,560.1 | 950.0 | 6.91× faster |
| meshgrid | two 3-element vectors | 15,452.7 | 2,228.5 | 6.93× faster |
| Arguments: interp period | 8 elements | 11,385.2 | 1,640.1 | 6.94× faster |
| Array method: mean | 3 elements | 2,716.0 | 390.5 | 6.96× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,880.0 | 270.0 | 6.96× faster |
| isneginf | 3 elements | 1,373.0 | 194.0 | 7.08× faster |
| Output reuse: amax | 512 × 3, float64 | 18,645.2 | 2,610.0 | 7.14× faster |
| argwhere | 1,024 elements | 6,302.8 | 880.3 | 7.16× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,700.0 | 650.5 | 7.23× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,390.1 | 330.0 | 7.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,150.1 | 710.0 | 7.25× faster |
| argsort | 3 elements, non-monotonic | 1,597.5 | 219.5 | 7.28× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,635.2 | 2,010.1 | 7.28× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,690.1 | 230.0 | 7.35× faster |
| Output reuse: prod | 8 × 3, float64 | 2,280.0 | 310.0 | 7.35× faster |
| zeros like | 1,024 elements | 1,578.2 | 214.0 | 7.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.5 | 400.0 | 7.38× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,955.0 | 400.0 | 7.39× faster |
| searchsorted | 3 elements | 1,219.0 | 163.5 | 7.46× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| hstack | 3 elements | 1,753.2 | 233.7 | 7.50× faster |
| std | 1,024 elements | 13,465.7 | 1,793.5 | 7.51× faster |
| Output reuse: amin | 512 × 3, float64 | 18,720.3 | 2,490.0 | 7.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,300.0 | 1,500.0 | 7.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,600.0 | 1,800.0 | 7.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 500.0 | 7.60× faster |
| Output reuse: amax | 8 × 3, float64 | 2,520.1 | 330.0 | 7.64× faster |
| interp.periodic | 3 elements | 10,318.1 | 1,348.0 | 7.65× faster |
| linspace: endpoint=False | 512 samples | 5,440.0 | 710.0 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| Output reuse: amin | 8 × 3, float64 | 2,555.1 | 330.0 | 7.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| diagflat | 32 elements | 4,931.1 | 633.0 | 7.79× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,645.1 | 980.0 | 7.80× faster |
| Output reuse: sum | 8 × 3, float64 | 2,500.1 | 320.0 | 7.81× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,010.1 | 640.0 | 7.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,700.0 | 600.0 | 7.83× faster |
| indices | 2 × 2 | 2,621.0 | 333.5 | 7.86× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,205.1 | 660.0 | 7.89× faster |
| zeros like | 3 elements | 1,178.9 | 148.4 | 7.94× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,825.1 | 730.0 | 7.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: all | 8 × 3, float64 | 2,400.1 | 300.0 | 8.00× faster |
| Array protocol: repr | 1,024 int64 elements | 44,105.0 | 5,495.2 | 8.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,705.1 | 1,185.0 | 8.19× faster |
| cumsum | 3 elements | 1,738.5 | 212.0 | 8.20× faster |
| linspace: retstep=True | 512 samples | 6,155.0 | 750.0 | 8.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,425.3 | 3,300.0 | 8.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,300.5 | 1,600.0 | 8.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,400.5 | 1,600.0 | 8.38× faster |
| prod | 3 elements | 1,667.5 | 198.5 | 8.40× faster |
| linspace: dtype=int64 | 8 samples | 6,830.1 | 810.0 | 8.43× faster |
| linspace | 1,024 elements | 6,708.5 | 795.5 | 8.43× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,940.1 | 230.0 | 8.44× faster |
| round | 3 elements | 1,384.9 | 163.0 | 8.50× faster |
| isclose | 1,024 elements | 21,116.3 | 2,459.5 | 8.59× faster |
| Output reuse: any | 8 × 3, float64 | 2,490.0 | 290.0 | 8.59× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| diagflat | 3 elements | 4,609.1 | 526.5 | 8.75× faster |
| Arguments: unique options | 512 elements | 35,235.5 | 3,970.1 | 8.88× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,820.1 | 430.0 | 8.88× faster |
| isposinf | 3 elements | 1,734.0 | 194.0 | 8.94× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,895.4 | 3,790.1 | 8.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,910.1 | 660.0 | 8.95× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,300.5 | 2,850.5 | 9.23× faster |
| tile | 1,024 elements | 4,482.1 | 482.0 | 9.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,750.0 | 400.0 | 9.38× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,380.0 | 250.0 | 9.52× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,090.2 | 1,155.1 | 9.60× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,965.1 | 620.0 | 9.62× faster |
| mean | 1,024 elements | 3,724.1 | 384.5 | 9.69× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,450.0 | 2,900.0 | 9.81× faster |
| unique: return index | 8 elements | 6,105.1 | 620.0 | 9.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,900.0 | 1,400.0 | 9.93× faster |
| linspace: dtype=float64 | 8 samples | 5,920.1 | 590.0 | 10.03× faster |
| clip | 3 elements | 2,499.3 | 248.6 | 10.05× faster |
| squared distance | 3 elements | 1,151.5 | 114.5 | 10.06× faster |
| 3D vector squared distance | pre-existing rows | 1,115.9 | 110.1 | 10.14× faster |
| cumprod | 3 elements | 1,908.7 | 187.2 | 10.20× faster |
| 2D vector squared distance | pre-existing rows | 1,106.4 | 108.4 | 10.21× faster |
| amax | 3 elements | 1,652.9 | 161.5 | 10.23× faster |
| linspace: endpoint=False | 8 samples | 5,015.1 | 490.0 | 10.23× faster |
| amin | 3 elements | 1,649.2 | 160.4 | 10.28× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,470.0 | 240.0 | 10.29× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,970.1 | 580.0 | 10.29× faster |
| nansum | 1,024 elements, finite/NaN | 8,015.6 | 775.0 | 10.34× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,505.1 | 240.0 | 10.44× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 13,600.0 | 1,300.0 | 10.46× faster |
| any | 3 elements | 2,404.0 | 229.5 | 10.47× faster |
| linspace: retstep=True | 8 samples | 5,300.1 | 505.0 | 10.50× faster |
| Output reuse: all | 512 × 3, float64 | 8,640.2 | 820.1 | 10.54× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,585.0 | 340.0 | 10.54× faster |
| linspace: dtype=bool | 8 samples | 6,360.0 | 600.0 | 10.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,625.1 | 340.1 | 10.66× faster |
| linalg.det | 3 × 3 | 3,051.0 | 285.7 | 10.68× faster |
| determinant | 3 × 3 | 3,070.8 | 286.8 | 10.71× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,040.0 | 190.0 | 10.74× faster |
| sum | 3 elements | 1,825.0 | 168.9 | 10.81× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,705.0 | 250.0 | 10.82× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,405.7 | 5,160.1 | 11.12× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,315.8 | 5,130.1 | 11.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,650.5 | 1,200.0 | 11.38× faster |
| allclose | 1,024 elements | 24,047.8 | 2,085.0 | 11.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 25,385.3 | 2,190.0 | 11.59× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,675.8 | 5,230.1 | 11.60× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 25,530.3 | 2,180.0 | 11.71× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 66,700.8 | 5,665.0 | 11.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,815.8 | 5,165.0 | 11.77× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,130.1 | 265.0 | 11.81× faster |
| any | 1,024 elements | 2,725.5 | 229.5 | 11.88× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,680.0 | 390.0 | 12.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,570.0 | 380.0 | 12.03× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,495.8 | 5,090.0 | 12.08× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 62,590.9 | 5,090.0 | 12.30× faster |
| Output reuse: any | 512 × 3, float64 | 8,050.1 | 650.0 | 12.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,700.0 | 1,100.0 | 12.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,665.8 | 4,995.1 | 12.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 1,100.0 | 12.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.5 | 1,100.0 | 12.73× faster |
| 2D vector length (norm) | pre-existing rows | 1,498.9 | 116.1 | 12.91× faster |
| 3D vector length (norm) | pre-existing rows | 1,495.2 | 115.7 | 12.92× faster |
| distance | 3 elements | 2,148.7 | 166.2 | 12.93× faster |
| 2D vector distance | pre-existing rows | 2,031.5 | 156.9 | 12.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,300.0 | 1,100.0 | 13.00× faster |
| 3D vector distance | pre-existing rows | 2,094.9 | 160.1 | 13.08× faster |
| all | 3 elements | 2,286.3 | 173.9 | 13.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,900.5 | 1,100.0 | 13.55× faster |
| mean | 3 elements | 3,411.1 | 249.5 | 13.67× faster |
| linalg.norm | 3 elements | 1,718.3 | 124.3 | 13.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,250.5 | 1,100.0 | 13.86× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,030.1 | 290.0 | 13.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,450.5 | 1,100.0 | 14.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,900.5 | 1,050.0 | 14.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,205.3 | 1,460.0 | 14.52× faster |
| unravel index | 1,024 elements | 14,367.7 | 983.0 | 14.62× faster |
| nansum | 3 elements, finite/NaN | 4,839.6 | 320.5 | 15.10× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,350.0 | 220.0 | 15.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| Output reuse: mean | 8 × 3, float64 | 5,100.1 | 330.0 | 15.45× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,800.0 | 235.0 | 16.17× faster |
| normalize | 3 elements | 2,439.6 | 150.6 | 16.20× faster |
| argwhere | 3 elements | 3,018.5 | 183.4 | 16.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,250.5 | 800.0 | 16.56× faster |
| roll | 1,024 elements | 9,998.6 | 602.0 | 16.61× faster |
| 3D vector normalization | pre-existing rows | 2,436.9 | 145.6 | 16.74× faster |
| 2D vector normalization | pre-existing rows | 2,391.2 | 142.8 | 16.75× faster |
| linspace | 3 elements | 5,268.5 | 314.2 | 16.77× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 57,965.8 | 3,450.0 | 16.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,450.0 | 800.0 | 16.81× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 346,120.4 | 20,510.4 | 16.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,600.0 | 800.0 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,650.0 | 800.0 | 17.06× faster |
| tile | 3 elements | 3,756.0 | 216.5 | 17.35× faster |
| Output reuse: var | 8 × 3, float64 | 11,460.2 | 650.1 | 17.63× faster |
| Output reuse: std | 8 × 3, float64 | 11,395.2 | 640.0 | 17.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,500.0 | 800.0 | 18.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,550.5 | 800.0 | 18.19× faster |
| Array protocol: contains | 3 int64 elements | 1,801.9 | 98.1 | 18.37× faster |
| nanmax | 3 elements, finite/NaN | 3,227.5 | 175.0 | 18.44× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,100.1 | 330.0 | 18.49× faster |
| nanmin | 3 elements, finite/NaN | 3,213.5 | 170.0 | 18.90× faster |
| unique: axis=0, return counts | 512 × 2 | 233,513.0 | 12,095.1 | 19.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,800.0 | 750.0 | 19.73× faster |
| unique: axis=0, return index | 512 × 2 | 261,673.4 | 12,985.2 | 20.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,300.5 | 700.0 | 20.43× faster |
| roll | 3 elements | 8,891.6 | 433.0 | 20.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,550.5 | 600.0 | 20.92× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,170.2 | 580.0 | 20.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.0 | 600.0 | 21.17× faster |
| Arguments: unique equal nan | 8 elements | 10,685.2 | 500.0 | 21.37× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,470.2 | 900.0 | 21.63× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 270,228.5 | 12,450.2 | 21.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,100.0 | 600.0 | 21.83× faster |
| random.randint | 3 elements | 6,807.1 | 309.0 | 22.03× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,680.2 | 530.0 | 22.04× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,270.8 | 2,635.0 | 22.49× faster |
| Arguments: var correction | 8 × 3, float64 | 11,395.2 | 500.0 | 22.79× faster |
| unique: return counts | 8 elements | 11,170.2 | 490.0 | 22.80× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,510.8 | 2,610.1 | 23.18× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,375.8 | 2,590.0 | 23.31× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,075.2 | 465.1 | 23.81× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,615.8 | 2,500.0 | 23.85× faster |
| Arguments: std correction | 8 × 3, float64 | 11,855.2 | 480.0 | 24.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,650.5 | 500.0 | 25.30× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,010.2 | 470.0 | 25.55× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,015.7 | 2,130.0 | 26.30× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,685.3 | 820.0 | 26.45× faster |
| unique | 3 elements | 8,800.0 | 330.0 | 26.67× faster |
| Arguments: unique options | 8 elements | 22,810.4 | 840.0 | 27.16× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,450.0 | 600.0 | 27.42× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,240.7 | 1,950.0 | 27.82× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 53,885.7 | 1,880.0 | 28.66× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,500.0 | 500.0 | 29.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,751.0 | 500.0 | 29.50× faster |
| isclose | 3 elements | 16,989.7 | 559.5 | 30.37× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,000.0 | 500.0 | 32.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 56,930.8 | 1,750.1 | 32.53× faster |
| std | 3 elements | 11,527.1 | 317.0 | 36.36× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 55,755.9 | 970.0 | 57.48× faster |
| allclose | 3 elements | 19,584.3 | 337.5 | 58.03× faster |
| unique: axis=0, return index | 8 × 2 | 43,480.6 | 690.0 | 63.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 62,645.8 | 850.1 | 73.69× faster |
| unique: axis=0, return counts | 8 × 2 | 57,630.8 | 770.0 | 74.85× faster |
| 3D vector cross product | pre-existing rows | 20,806.3 | 164.2 | 126.71× faster |
| cross | 3 elements | 21,462.8 | 158.8 | 135.16× faster |
| Array protocol: repr | 3 int64 elements | 30,760.4 | 161.1 | 190.94× faster |
| coplanar | 4 points | 29,270.4 | 75.5 | 387.69× faster |
| coplanar | 1,024 points | 1,353,612.9 | 1,556.0 | 869.93× faster |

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

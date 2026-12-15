# nvarray full benchmark (x86_64, linux)

**2026-12-15 16:56 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1949/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.95× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,200.0 | 1,600.0 | 1.33× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 722.1 | 947.5 | 1.31× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 860.5 | 1,094.6 | 1.27× slower |
| iterable **NumPy wins** | 3 elements | 167.5 | 212.0 | 1.27× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 15,505.2 | 19,605.3 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,950.5 | 21,300.0 | 1.26× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 745.7 | 934.1 | 1.25× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 14,570.2 | 18,150.3 | 1.25× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 710.2 | 881.7 | 1.24× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 735.1 | 911.3 | 1.24× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,250.5 | 18,900.0 | 1.24× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,300.0 | 18,900.0 | 1.24× slower |
| right shift **NumPy wins** | 1,024 elements | 823.9 | 1,015.3 | 1.23× slower |
| vecdot **NumPy wins** | 1,024 elements | 811.0 | 990.0 | 1.22× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,273.1 | 8,781.6 | 1.21× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 13,030.1 | 15,645.2 | 1.20× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,800.0 | 18,700.0 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,900.0 | 21,101.0 | 1.18× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 757.4 | 883.3 | 1.17× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 748.8 | 869.5 | 1.16× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 3,000.0 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,500.0 | 21,250.5 | 1.15× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 754.5 | 865.4 | 1.15× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 750.4 | 860.0 | 1.15× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 22,700.0 | 25,800.0 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,200.5 | 18,300.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 23,050.5 | 25,900.0 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,300.0 | 20,501.0 | 1.12× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 180.0 | 200.0 | 1.11× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 180.0 | 200.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,700.0 | 18,250.5 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,600.0 | 18,101.0 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,700.5 | 18,200.0 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,800.0 | 25,900.0 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,750.5 | 18,100.0 | 1.08× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,930.2 | 20,405.3 | 1.08× slower |
| divide **NumPy wins** | 1,024 elements | 946.9 | 1,001.0 | 1.06× slower |
| Arguments: astype copy **NumPy wins** | 8 × 3, float64 | 200.0 | 210.0 | 1.05× slower |
| isfinite **NumPy wins** | 1,024 elements | 670.0 | 700.5 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 24,400.0 | 25,500.0 | 1.05× slower |
| true divide **NumPy wins** | 1,024 elements | 938.9 | 978.3 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 120.5 | 125.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 117.5 | 121.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 120.5 | 124.5 | 1.03× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,075.0 | 1,100.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 121.5 | 124.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 79.4 | 80.6 | 1.02× slower |
| integer maximum **NumPy wins** | 1,024 elements, int64 | 748.6 | 748.7 | 1.00× slower |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 27,300.5 | 27,250.0 | 1.00× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,500.0 | 16,400.0 | 1.01× faster |
| integer not equal | 1,024 elements, int64 | 699.6 | 691.6 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 81.9 | 80.8 | 1.01× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 2,250.0 | 1.02× faster |
| fmin | 1,024 elements | 828.0 | 809.0 | 1.02× faster |
| integer equal | 1,024 elements, int64 | 670.8 | 654.8 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 275.5 | 268.5 | 1.03× faster |
| Array method: tolist | 3 elements | 217.5 | 209.3 | 1.04× faster |
| Output reuse: log | 8 × 3, float64 | 635.0 | 610.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 139,114.3 | 133,584.3 | 1.04× faster |
| divmod | 1,024 elements | 9,406.6 | 8,954.0 | 1.05× faster |
| Output reuse: exp | 8 × 3, float64 | 620.0 | 590.0 | 1.05× faster |
| pow | 3 elements | 476.7 | 452.2 | 1.05× faster |
| pow | 1,024 elements | 16,233.2 | 15,396.2 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 116,453.1 | 110,271.0 | 1.06× faster |
| Output reuse: log2 | 8 × 3, float64 | 650.0 | 610.0 | 1.07× faster |
| Output reuse: arcsin | 8 × 3, float64 | 650.0 | 610.0 | 1.07× faster |
| Output reuse: arctan | 8 × 3, float64 | 640.0 | 600.0 | 1.07× faster |
| fmax | 1,024 elements | 878.5 | 821.0 | 1.07× faster |
| integer minimum | 1,024 elements, int64 | 726.8 | 679.2 | 1.07× faster |
| Array method: tolist | 1,024 elements | 26,573.4 | 24,780.3 | 1.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 4,100.0 | 1.07× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 111,271.5 | 103,651.9 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 215.0 | 200.0 | 1.07× faster |
| power | 1,024 elements | 14,323.2 | 13,315.2 | 1.08× faster |
| operator.left shift | 1,024 elements | 785.6 | 728.2 | 1.08× faster |
| Output reuse: expm1 | 8 × 3, float64 | 660.0 | 610.0 | 1.08× faster |
| bincount | 1,024 elements | 1,393.5 | 1,287.0 | 1.08× faster |
| integer operator.equal | 1,024 elements, int64 | 701.8 | 645.7 | 1.09× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,425.0 | 1,310.0 | 1.09× faster |
| Output reuse: log1p | 8 × 3, float64 | 680.0 | 625.0 | 1.09× faster |
| left shift | 1,024 elements | 777.6 | 713.0 | 1.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 3,300.0 | 1.09× faster |
| integer operator.not equal | 1,024 elements, int64 | 763.2 | 694.5 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 220.0 | 200.0 | 1.10× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,730.0 | 1,560.0 | 1.11× faster |
| Array method: transpose | 1,024 elements | 319.5 | 288.0 | 1.11× faster |
| logical not | 1,024 elements | 1,114.7 | 1,003.7 | 1.11× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.5 | 900.0 | 1.11× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,770.1 | 4,275.1 | 1.12× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,911.8 | 17,821.7 | 1.12× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,915.0 | 5,290.1 | 1.12× faster |
| Array method: tobytes | 3 elements | 154.9 | 138.3 | 1.12× faster |
| fmin.different | 1,024 elements | 815.5 | 725.5 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 91,449.2 | 81,313.1 | 1.12× faster |
| random.uniform | 1,024 elements | 9,539.1 | 8,416.1 | 1.13× faster |
| power | 3 elements | 438.9 | 387.2 | 1.13× faster |
| shape | 3 elements | 314.5 | 276.5 | 1.14× faster |
| Array method: transpose | 3 elements | 304.5 | 266.5 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 240.0 | 210.0 | 1.14× faster |
| multiply | 1,024 elements | 824.0 | 711.3 | 1.16× faster |
| mod | 3 elements | 452.7 | 388.2 | 1.17× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 14,800.5 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 320.0 | 273.0 | 1.17× faster |
| Output reuse: power | 512 × 3, float64 | 24,450.3 | 20,755.2 | 1.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 3,300.0 | 1.18× faster |
| Output reuse: degrees | 8 × 3, float64 | 520.0 | 440.0 | 1.18× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,690.1 | 1,415.1 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 431.2 | 359.7 | 1.20× faster |
| fliplr | 3 elements | 480.5 | 400.5 | 1.20× faster |
| remainder | 3 elements | 411.0 | 340.8 | 1.21× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,503.3 | 16,969.2 | 1.21× faster |
| Output reuse: log10 | 8 × 3, float64 | 740.0 | 610.0 | 1.21× faster |
| remainder | 1,024 elements | 7,648.7 | 6,286.9 | 1.22× faster |
| interp | 1,024 elements | 6,464.6 | 5,306.1 | 1.22× faster |
| isinf | 1,024 elements | 660.5 | 542.0 | 1.22× faster |
| square | 3 elements | 400.5 | 328.5 | 1.22× faster |
| mod | 1,024 elements | 8,215.0 | 6,728.4 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 232.5 | 190.0 | 1.22× faster |
| floor divide | 1,024 elements | 8,650.1 | 7,044.5 | 1.23× faster |
| Arguments: empty like shape | 8 × 3, float64 | 480.0 | 390.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 262.4 | 212.9 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 880.0 | 710.0 | 1.24× faster |
| Arguments: transpose axes | 512 × 3, float64 | 645.0 | 520.0 | 1.24× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| empty | 3 elements | 199.3 | 158.9 | 1.25× faster |
| random.seed | seed value | 1,794.0 | 1,430.0 | 1.25× faster |
| fromiter | 1,024 elements | 23,055.8 | 18,235.2 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,763.2 | 2,171.0 | 1.27× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,915.1 | 2,290.0 | 1.27× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,370.0 | 1,075.0 | 1.27× faster |
| trunc | 3 elements | 443.0 | 347.0 | 1.28× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,675.1 | 2,090.1 | 1.28× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 640.0 | 500.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 186.6 | 145.6 | 1.28× faster |
| Arguments: empty like shape | 512 × 3, float64 | 500.0 | 390.0 | 1.28× faster |
| Output reuse: square | 8 × 3, float64 | 500.0 | 390.0 | 1.28× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,100.0 | 850.0 | 1.29× faster |
| maximum | 1,024 elements | 778.5 | 601.2 | 1.29× faster |
| add | 1,024 elements | 726.8 | 560.8 | 1.30× faster |
| rad2deg | 3 elements | 375.8 | 289.0 | 1.30× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 25,435.4 | 19,505.3 | 1.30× faster |
| less | 1,024 elements | 604.5 | 462.8 | 1.31× faster |
| Output reuse: sinh | 8 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| less equal | 1,024 elements | 607.1 | 460.5 | 1.32× faster |
| Array method: reshape | 3 elements | 261.0 | 197.4 | 1.32× faster |
| subtract | 1,024 elements | 763.2 | 577.0 | 1.32× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 880.0 | 665.0 | 1.32× faster |
| floor divide | 3 elements | 419.5 | 316.2 | 1.33× faster |
| Array method: ravel | 3 elements | 187.3 | 141.1 | 1.33× faster |
| equal | 1,024 elements | 620.0 | 462.4 | 1.34× faster |
| greater | 1,024 elements | 621.0 | 463.0 | 1.34× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 980.0 | 730.0 | 1.34× faster |
| logical and | 1,024 elements | 1,632.5 | 1,215.7 | 1.34× faster |
| squeeze | 1 × 3 | 356.0 | 264.5 | 1.35× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,130.2 | 9,010.1 | 1.35× faster |
| Arguments: fromiter count | 512 Python integers | 11,420.2 | 8,480.1 | 1.35× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,350.0 | 3,230.1 | 1.35× faster |
| Output reuse: arccos | 8 × 3, float64 | 660.0 | 490.0 | 1.35× faster |
| Output reuse: cos | 8 × 3, float64 | 620.0 | 460.0 | 1.35× faster |
| concatenate | 3 elements | 653.5 | 482.0 | 1.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| integer multiply | 1,024 elements, int64 | 840.0 | 618.1 | 1.36× faster |
| greater equal | 1,024 elements | 624.4 | 458.6 | 1.36× faster |
| logical xor | 1,024 elements | 1,601.4 | 1,175.3 | 1.36× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.5 | 1,100.0 | 1.36× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,270.2 | 8,990.1 | 1.36× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,490.0 | 1,090.0 | 1.37× faster |
| Output reuse: trunc | 8 × 3, float64 | 520.0 | 380.0 | 1.37× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,210.0 | 880.0 | 1.38× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,060.0 | 770.0 | 1.38× faster |
| trunc | 1,024 elements | 728.5 | 529.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,300.0 | 1.38× faster |
| Output reuse: floor divide | 8 × 3, float64 | 990.0 | 710.0 | 1.39× faster |
| nvarray | 3 elements | 204.6 | 146.5 | 1.40× faster |
| empty | 1,024 elements | 245.0 | 175.0 | 1.40× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,220.0 | 870.0 | 1.40× faster |
| sqrt | 1,024 elements | 1,098.6 | 779.9 | 1.41× faster |
| Output reuse: sin | 8 × 3, float64 | 650.0 | 460.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| not equal | 1,024 elements | 775.9 | 546.7 | 1.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 3,100.0 | 1.42× faster |
| zeros | 3 elements | 204.7 | 143.5 | 1.43× faster |
| Arguments: take clip | 512 × 3, float64 | 2,880.1 | 2,010.1 | 1.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,800.0 | 1,250.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| isnan | 1,024 elements | 608.5 | 420.5 | 1.45× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: isnan | 512 × 3, float64 | 830.0 | 570.0 | 1.46× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,710.0 | 1,860.0 | 1.46× faster |
| Array method: astype | 1,024 elements | 862.8 | 591.0 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,300.0 | 1.46× faster |
| float64 | scalar 1,024 | 198.5 | 135.5 | 1.46× faster |
| signbit | 1,024 elements | 627.5 | 428.0 | 1.47× faster |
| float64 | scalar 3 | 199.5 | 136.0 | 1.47× faster |
| Output reuse: remainder | 8 × 3, float64 | 960.0 | 650.0 | 1.48× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 650.0 | 440.0 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,100.0 | 1.48× faster |
| Output reuse: trunc | 512 × 3, float64 | 1,000.0 | 670.0 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 1,100.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: logical not | 8 × 3, float64 | 510.0 | 340.0 | 1.50× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,865.0 | 1,240.0 | 1.50× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,850.0 | 1,230.0 | 1.50× faster |
| zeros | 1,024 elements | 339.1 | 225.0 | 1.51× faster |
| Output reuse: tan | 8 × 3, float64 | 710.0 | 470.0 | 1.51× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,620.0 | 1,070.0 | 1.51× faster |
| Output reuse: square | 512 × 3, float64 | 1,000.0 | 660.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 3,100.0 | 1.52× faster |
| Array method: copy | 3 elements | 281.6 | 185.6 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 790.1 | 520.0 | 1.52× faster |
| concatenate | 1,024 elements | 1,162.0 | 763.5 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,331.3 | 2,178.5 | 1.53× faster |
| atleast 1d | 1,024 elements | 344.5 | 225.0 | 1.53× faster |
| Output reuse: vecdot | 512 × 3, float64 | 5,160.1 | 3,370.1 | 1.53× faster |
| iterable | 1,024 elements | 167.5 | 109.0 | 1.54× faster |
| where(condition): 1d | 8 elements | 400.0 | 260.0 | 1.54× faster |
| add | 3 elements | 401.6 | 260.4 | 1.54× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,740.1 | 3,070.1 | 1.54× faster |
| unique | 1,024 elements | 12,115.7 | 7,843.3 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| atleast 1d | 3 elements | 348.5 | 225.5 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.5 | 1,100.0 | 1.55× faster |
| Output reuse: power | 8 × 3, float64 | 1,160.0 | 750.0 | 1.55× faster |
| Output reuse: greater | 8 × 3, float64 | 790.0 | 510.0 | 1.55× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| square | 1,024 elements | 726.0 | 466.5 | 1.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 8,101.0 | 5,200.0 | 1.56× faster |
| subtract | 3 elements | 403.1 | 258.5 | 1.56× faster |
| ceil | 1,024 elements | 653.1 | 418.6 | 1.56× faster |
| sqrt out | 512 elements | 830.0 | 530.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| integer add | 1,024 elements, int64 | 771.5 | 490.0 | 1.57× faster |
| Output reuse: sign | 512 × 3, float64 | 1,890.1 | 1,200.0 | 1.58× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,125.4 | 19,760.3 | 1.58× faster |
| floor | 1,024 elements | 651.1 | 412.0 | 1.58× faster |
| hypot | 1,024 elements | 10,458.6 | 6,607.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,300.0 | 6,500.5 | 1.58× faster |
| radians | 3 elements | 443.4 | 279.4 | 1.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,540.0 | 970.0 | 1.59× faster |
| Array method: prod | 1,024 elements | 1,962.0 | 1,235.5 | 1.59× faster |
| fmax | 3 elements | 487.5 | 305.5 | 1.60× faster |
| take | 1,024 elements | 2,427.5 | 1,519.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 3,500.0 | 1.60× faster |
| degrees | 3 elements | 366.9 | 229.3 | 1.60× faster |
| deg2rad | 3 elements | 374.0 | 233.7 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 980.0 | 610.0 | 1.61× faster |
| integer operator.multiply | 1,024 elements, int64 | 839.0 | 522.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.5 | 2,600.0 | 1.62× faster |
| nvarray | 1,024 elements | 314.4 | 194.6 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 6,000.0 | 1.62× faster |
| array | 3 elements | 394.0 | 243.7 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,650.0 | 1.62× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 61,340.8 | 37,800.5 | 1.62× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| copysign | 3 elements | 449.5 | 276.5 | 1.63× faster |
| Array method: flatten | 3 elements | 295.0 | 181.3 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 735.0 | 450.9 | 1.63× faster |
| multiply | 3 elements | 436.9 | 267.7 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| divide | 3 elements | 389.5 | 237.6 | 1.64× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 2,500.0 | 1.64× faster |
| Arguments: astype dtype | 8 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| minimum | 1,024 elements | 835.8 | 507.9 | 1.65× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 8,100.0 | 4,900.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 3,200.0 | 1.66× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 62,845.8 | 37,800.5 | 1.66× faster |
| true divide | 3 elements | 393.1 | 236.2 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,750.1 | 1,050.0 | 1.67× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,220.2 | 6,725.1 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 1,760.0 | 1,050.0 | 1.68× faster |
| flip | 1,024 elements | 617.0 | 368.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,330.2 | 7,350.1 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,500.0 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,200.0 | 2,500.0 | 1.68× faster |
| var | 3 elements | 11,276.1 | 6,698.1 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,700.0 | 6,350.5 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 800.0 | 1.69× faster |
| sign | 1,024 elements | 1,361.5 | 806.1 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,100.0 | 4,200.0 | 1.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,300.0 | 1.70× faster |
| var | 1,024 elements | 13,301.2 | 7,830.6 | 1.70× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 728.4 | 428.3 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,701.0 | 5,700.0 | 1.70× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,390.1 | 1,400.1 | 1.71× faster |
| round.decimals | 1,024 elements | 4,761.6 | 2,787.5 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: rint | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 431.1 | 251.3 | 1.72× faster |
| flip | 3 elements | 646.0 | 375.5 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,200.0 | 12,901.0 | 1.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 900.0 | 1.72× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,550.0 | 900.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,701.0 | 12,600.0 | 1.72× faster |
| fmin | 3 elements | 514.0 | 298.0 | 1.72× faster |
| frombuffer.writable | 1,024 elements | 294.5 | 170.5 | 1.73× faster |
| Arguments: transpose axes | 8 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,200.0 | 3,000.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,200.5 | 3,000.0 | 1.73× faster |
| linalg.norm | 1,024 elements | 1,671.0 | 962.7 | 1.74× faster |
| integer abs | 1,024 elements, int64 | 684.4 | 393.4 | 1.74× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,260.0 | 2,440.0 | 1.75× faster |
| integer absolute | 1,024 elements, int64 | 687.7 | 393.6 | 1.75× faster |
| 3D vector addition | pre-existing rows | 434.8 | 248.8 | 1.75× faster |
| logical xor | 3 elements | 399.6 | 228.5 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D vector addition | pre-existing rows | 428.5 | 244.6 | 1.75× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,200.1 | 2,960.1 | 1.76× faster |
| sin out | 8 elements | 440.0 | 250.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,400.5 | 12,700.0 | 1.76× faster |
| log2 | 1,024 elements | 5,718.1 | 3,241.5 | 1.76× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 850.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,800.0 | 3,850.5 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,750.5 | 12,300.5 | 1.77× faster |
| Array method: max | 1,024 elements | 896.9 | 506.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,918.6 | 3,338.2 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,500.5 | 3,100.0 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,300.0 | 1.78× faster |
| squeeze | 1 × 16 × 64 | 361.0 | 202.5 | 1.78× faster |
| Output reuse: ceil | 512 × 3, float64 | 1,000.0 | 560.1 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,000.0 | 2,800.0 | 1.79× faster |
| Output reuse: floor | 512 × 3, float64 | 1,000.0 | 560.0 | 1.79× faster |
| bincount | 3 elements | 428.5 | 239.5 | 1.79× faster |
| diagonal | 32 × 32 | 938.5 | 524.5 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| rint | 1,024 elements | 778.0 | 434.0 | 1.79× faster |
| Array method: min | 1,024 elements | 912.3 | 508.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,400.0 | 12,450.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| frombuffer.writable | 3 elements | 323.5 | 179.0 | 1.81× faster |
| fabs | 3 elements | 417.0 | 230.5 | 1.81× faster |
| atleast 2d | 1,024 elements | 630.5 | 348.5 | 1.81× faster |
| 2D vector component-wise multiplication | pre-existing rows | 442.6 | 244.4 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,500.5 | 12,400.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,900.0 | 2,700.0 | 1.81× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 9,201.0 | 1.82× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,445.0 | 795.0 | 1.82× faster |
| fromiter | 3 elements | 845.5 | 465.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,201.0 | 5,600.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,300.0 | 5,100.0 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,550.5 | 12,900.0 | 1.83× faster |
| logical or | 3 elements | 408.8 | 223.6 | 1.83× faster |
| Arguments: tobytes order | 8 × 3, float64 | 430.0 | 235.0 | 1.83× faster |
| around.decimals | 1,024 elements | 4,882.6 | 2,668.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 900.0 | 1.83× faster |
| in-place power | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: bincount weights | 8 elements | 660.0 | 360.0 | 1.83× faster |
| Output reuse: rint | 512 × 3, float64 | 990.0 | 540.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,987.8 | 4,353.9 | 1.83× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,625.9 | 37,900.5 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 625.0 | 340.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 3,100.0 | 1.84× faster |
| atleast 2d | 3 elements | 646.5 | 350.0 | 1.85× faster |
| integer pow | 1,024 elements, int64 | 2,013.1 | 1,089.8 | 1.85× faster |
| integer operator.absolute | 1,024 elements, int64 | 697.7 | 377.3 | 1.85× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,350.1 | 730.0 | 1.85× faster |
| bitwise not | 1,024 elements | 592.7 | 320.2 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,400.0 | 755.1 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,100.0 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 5,181.7 | 2,788.0 | 1.86× faster |
| bitwise invert | 1,024 elements | 593.4 | 319.2 | 1.86× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,390.9 | 37,845.5 | 1.86× faster |
| Output reuse: hypot | 512 × 3, float64 | 13,805.2 | 7,420.1 | 1.86× faster |
| Output reuse: invert | 512 × 3, int64 | 895.0 | 480.0 | 1.86× faster |
| 2D vector subtraction | pre-existing rows | 423.3 | 227.0 | 1.86× faster |
| arange | 1,024 elements | 751.2 | 401.5 | 1.87× faster |
| operator.xor | 1,024 elements | 736.8 | 393.8 | 1.87× faster |
| normalize | 1,024 elements | 3,266.9 | 1,744.2 | 1.87× faster |
| log10 | 3 elements | 431.0 | 230.0 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: isfinite | 512 × 3, float64 | 900.0 | 480.0 | 1.88× faster |
| fliplr | 1,024 elements | 512.0 | 273.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,700.0 | 12,100.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,200.0 | 9,700.0 | 1.88× faster |
| Output reuse: divide | 8 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| frombuffer | 3 elements | 345.0 | 183.5 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 850.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,001.0 | 10,600.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,200.0 | 10,700.0 | 1.89× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 773.5 | 409.7 | 1.89× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,230.0 | 650.0 | 1.89× faster |
| integer power | 1,024 elements, int64 | 2,052.6 | 1,083.8 | 1.89× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 779.8 | 411.2 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 950.0 | 500.0 | 1.90× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| integer negative | 1,024 elements, int64 | 621.0 | 325.8 | 1.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: stack | 512 × 3, float64 | 8,525.1 | 4,465.1 | 1.91× faster |
| arctan2 | 3 elements | 438.1 | 229.4 | 1.91× faster |
| log1p | 3 elements | 420.5 | 220.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 650.0 | 340.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,300.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,600.5 | 2,400.0 | 1.92× faster |
| integer operator.power | 1,024 elements, int64 | 2,068.1 | 1,078.2 | 1.92× faster |
| minimum | 3 elements | 415.9 | 216.5 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,950.5 | 10,900.0 | 1.92× faster |
| frombuffer | 1,024 elements | 346.5 | 180.0 | 1.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,950.5 | 11,900.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,250.5 | 2,200.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,850.0 | 11,300.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 3,200.0 | 1.94× faster |
| sinh | 3 elements | 460.5 | 237.5 | 1.94× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,250.0 | 2,700.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,250.5 | 2,700.0 | 1.94× faster |
| Array method: astype | 3 elements | 381.2 | 195.9 | 1.95× faster |
| Arguments: index range | 8 × 3, float64 | 2,960.0 | 1,520.1 | 1.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,901.0 | 9,700.5 | 1.95× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,080.0 | 1,580.0 | 1.95× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,100.0 | 1.95× faster |
| sqrt out | 8 elements | 430.0 | 220.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,650.5 | 3,400.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,300.0 | 1.96× faster |
| where(condition): 2d | 512 × 2 | 4,970.1 | 2,540.1 | 1.96× faster |
| arctan | 3 elements | 395.5 | 202.0 | 1.96× faster |
| Output reuse: sqrt | 8 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| Output reuse: isfinite | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| Output reuse: sign | 8 × 3, float64 | 520.0 | 265.0 | 1.96× faster |
| isscalar | 3 elements | 822.5 | 419.0 | 1.96× faster |
| negative | 1,024 elements | 643.2 | 327.5 | 1.96× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 2,800.0 | 1.96× faster |
| ndim | 1,024 elements | 258.5 | 131.5 | 1.97× faster |
| not equal | 3 elements | 524.2 | 266.6 | 1.97× faster |
| diagonal | 1 × 3 | 938.0 | 477.0 | 1.97× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.1 | 310.1 | 1.97× faster |
| sin | 3 elements | 377.6 | 191.9 | 1.97× faster |
| Output reuse: add | 512 × 3, float64 | 1,270.0 | 645.1 | 1.97× faster |
| ndim | 3 elements | 259.0 | 131.5 | 1.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,400.0 | 710.0 | 1.97× faster |
| matmul | 1,024 elements | 917.7 | 464.9 | 1.97× faster |
| rint | 3 elements | 446.5 | 226.0 | 1.98× faster |
| arcsinh | 3 elements | 466.5 | 236.0 | 1.98× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,070.1 | 1,550.0 | 1.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,358.9 | 685.5 | 1.98× faster |
| integer add | 3 elements, int64 | 482.1 | 242.8 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,000.0 | 9,550.5 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,000.0 | 10,050.5 | 1.99× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 21,100.0 | 10,600.0 | 1.99× faster |
| bitwise or | 1,024 elements | 771.7 | 387.2 | 1.99× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 32,055.4 | 16,070.2 | 1.99× faster |
| integer not equal | 3 elements, int64 | 433.7 | 217.3 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 850.5 | 2.00× faster |
| bitwise and | 1,024 elements | 787.7 | 394.0 | 2.00× faster |
| integer pow | 3 elements, int64 | 396.5 | 198.3 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,900.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 720.0 | 360.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,500.0 | 2,250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 780.0 | 390.0 | 2.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 780.0 | 390.0 | 2.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,420.0 | 710.0 | 2.00× faster |
| expm1 | 1,024 elements | 5,482.6 | 2,735.5 | 2.00× faster |
| 3D vector component-wise multiplication | pre-existing rows | 439.0 | 218.6 | 2.01× faster |
| bitwise xor | 1,024 elements | 776.2 | 386.4 | 2.01× faster |
| log | 1,024 elements | 5,351.6 | 2,663.0 | 2.01× faster |
| ceil | 3 elements | 399.5 | 198.6 | 2.01× faster |
| integer less equal | 3 elements, int64 | 404.7 | 200.9 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,300.0 | 5,600.0 | 2.02× faster |
| size | 3 elements | 297.0 | 147.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 4,600.0 | 2.02× faster |
| Array method: flatten | 1,024 elements | 515.3 | 254.8 | 2.02× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,315.0 | 650.0 | 2.02× faster |
| integer operator.negative | 1,024 elements, int64 | 634.3 | 313.4 | 2.02× faster |
| Output reuse: add | 8 × 3, float64 | 790.0 | 390.0 | 2.03× faster |
| 3D vector subtraction | pre-existing rows | 467.7 | 230.8 | 2.03× faster |
| invert | 1,024 elements | 606.9 | 299.4 | 2.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 22,300.0 | 11,000.0 | 2.03× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,460.0 | 720.0 | 2.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 21,100.0 | 10,400.0 | 2.03× faster |
| size | 1,024 elements | 296.0 | 145.5 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 2,900.0 | 2.03× faster |
| isscalar | 1,024 elements | 823.0 | 404.5 | 2.03× faster |
| floor | 3 elements | 398.9 | 196.0 | 2.04× faster |
| abs | 1,024 elements | 684.6 | 336.1 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.5 | 2,700.0 | 2.04× faster |
| Arguments: round decimals | 8 × 3, float64 | 3,120.1 | 1,530.1 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 5,100.0 | 2.04× faster |
| Output reuse: isinf | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| Output reuse: signbit | 8 × 3, float64 | 490.1 | 240.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,700.0 | 2.04× faster |
| empty like | 3 elements | 402.5 | 197.0 | 2.04× faster |
| integer power | 3 elements, int64 | 396.1 | 193.8 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 4,500.0 | 2.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,700.0 | 11,100.0 | 2.05× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,530.8 | 1,237.5 | 2.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,501.0 | 2,200.0 | 2.05× faster |
| logical or | 1,024 elements | 1,611.7 | 786.7 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,100.0 | 9,800.0 | 2.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 7,800.0 | 2.05× faster |
| squared distance | 1,024 elements | 1,700.3 | 828.8 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,700.5 | 9,600.0 | 2.05× faster |
| arccos | 3 elements | 372.9 | 181.6 | 2.05× faster |
| integer equal | 3 elements, int64 | 397.8 | 193.2 | 2.06× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 32,405.4 | 15,720.3 | 2.06× faster |
| tan | 3 elements | 377.7 | 183.2 | 2.06× faster |
| cos | 3 elements | 379.1 | 183.8 | 2.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 4,700.0 | 2.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 8,400.0 | 2.07× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 586.5 | 283.0 | 2.07× faster |
| arcsin | 3 elements | 454.0 | 219.0 | 2.07× faster |
| integer true divide | 1,024 elements, int64 | 3,191.2 | 1,535.3 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,950.5 | 12,000.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,400.0 | 2.08× faster |
| Output reuse: abs | 512 × 3, float64 | 1,000.0 | 480.0 | 2.08× faster |
| integer greater | 3 elements, int64 | 406.9 | 195.1 | 2.09× faster |
| integer divide | 1,024 elements, int64 | 3,096.5 | 1,484.2 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,001.0 | 9,100.0 | 2.09× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,590.1 | 1,240.0 | 2.09× faster |
| signbit | 3 elements | 422.0 | 202.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| exp | 3 elements | 452.0 | 216.0 | 2.09× faster |
| log1p | 1,024 elements | 7,013.1 | 3,350.0 | 2.09× faster |
| hypot | 3 elements | 416.0 | 198.6 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,700.5 | 9,400.0 | 2.10× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 33,205.4 | 15,835.2 | 2.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 8,150.0 | 2.10× faster |
| integer multiply | 3 elements, int64 | 402.9 | 192.0 | 2.10× faster |
| fmin.different | 3 elements | 424.0 | 202.0 | 2.10× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| bitwise or | 3 elements | 405.4 | 192.9 | 2.10× faster |
| left shift | 3 elements | 406.8 | 193.5 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 2,800.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,850.0 | 2,300.0 | 2.11× faster |
| log | 3 elements | 471.5 | 223.5 | 2.11× faster |
| bitwise and | 3 elements | 398.9 | 189.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 900.0 | 2.11× faster |
| integer less | 3 elements, int64 | 407.4 | 192.4 | 2.12× faster |
| logical and | 3 elements | 407.3 | 192.2 | 2.12× faster |
| integer mod | 3 elements, int64 | 401.7 | 189.5 | 2.12× faster |
| less | 3 elements | 408.5 | 192.7 | 2.12× faster |
| integer greater equal | 3 elements, int64 | 395.2 | 186.4 | 2.12× faster |
| right shift | 3 elements | 396.9 | 187.1 | 2.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 870.0 | 410.0 | 2.12× faster |
| expm1 | 3 elements | 472.5 | 222.5 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: isnan | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| integer subtract | 3 elements, int64 | 443.5 | 208.6 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,200.0 | 11,850.5 | 2.13× faster |
| isnan | 3 elements | 403.0 | 189.5 | 2.13× faster |
| equal | 3 elements | 410.2 | 192.8 | 2.13× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 3,100.0 | 2.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,600.0 | 3,100.0 | 2.13× faster |
| log2 | 3 elements | 452.5 | 212.5 | 2.13× faster |
| interp.periodic | 1,024 elements | 38,105.0 | 17,893.7 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 875.0 | 410.0 | 2.13× faster |
| integer remainder | 3 elements, int64 | 409.3 | 191.7 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,000.0 | 10,300.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,200.0 | 2.14× faster |
| integer operator.add | 1,024 elements, int64 | 798.1 | 373.2 | 2.14× faster |
| maximum | 3 elements | 416.9 | 194.6 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,500.0 | 700.0 | 2.14× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.5 | 700.0 | 2.14× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,415.1 | 2,525.0 | 2.14× faster |
| integer positive | 3 elements, int64 | 363.6 | 169.5 | 2.15× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 880.0 | 410.0 | 2.15× faster |
| arange | 3 elements | 472.2 | 219.8 | 2.15× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,750.5 | 11,500.0 | 2.15× faster |
| isfinite | 3 elements | 444.0 | 206.0 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| integer absolute | 3 elements, int64 | 383.6 | 177.7 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,400.0 | 2,500.0 | 2.16× faster |
| Output reuse: fabs | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.5 | 2,500.0 | 2.16× faster |
| bitwise not | 3 elements | 364.0 | 168.5 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 461.0 | 212.8 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: negative | 512 × 3, float64 | 1,040.0 | 480.0 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,150.5 | 11,600.0 | 2.17× faster |
| integer abs | 3 elements, int64 | 383.7 | 176.8 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,500.0 | 25,550.5 | 2.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| positive | 3 elements | 398.5 | 183.3 | 2.17× faster |
| Array method: copy | 1,024 elements | 511.6 | 235.2 | 2.18× faster |
| invert | 3 elements | 362.3 | 166.2 | 2.18× faster |
| empty like | 1,024 elements | 415.5 | 190.5 | 2.18× faster |
| arcsin | 1,024 elements | 6,421.1 | 2,936.5 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,100.0 | 10,100.0 | 2.19× faster |
| Array protocol: pickle | 3 int64 elements | 7,335.7 | 3,347.1 | 2.19× faster |
| 3D vector component-wise division | pre-existing rows | 444.2 | 202.6 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,450.5 | 11,600.0 | 2.19× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,470.1 | 670.0 | 2.19× faster |
| bitwise invert | 3 elements | 368.0 | 167.5 | 2.20× faster |
| isinf | 3 elements | 435.5 | 198.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| sign | 3 elements | 381.5 | 173.4 | 2.20× faster |
| repeat | 1,024 elements | 2,867.5 | 1,303.0 | 2.20× faster |
| greater | 3 elements | 422.2 | 191.7 | 2.20× faster |
| logical not | 3 elements | 374.2 | 169.6 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,700.0 | 12,100.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 530.0 | 240.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.5 | 1,900.0 | 2.21× faster |
| 3D vector absolute value | pre-existing rows | 378.8 | 171.1 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,300.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,100.0 | 12,200.0 | 2.22× faster |
| Output reuse: round | 512 × 3, float64 | 2,355.0 | 1,060.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 450.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.5 | 1,800.0 | 2.22× faster |
| bitwise xor | 3 elements | 419.2 | 188.4 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,600.0 | 10,600.0 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 2,600.0 | 2.23× faster |
| inner | 1,024 elements | 940.5 | 421.5 | 2.23× faster |
| squared length | 1,024 elements | 798.7 | 357.7 | 2.23× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,740.0 | 1,225.0 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,500.0 | 10,500.0 | 2.24× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,350.1 | 1,050.0 | 2.24× faster |
| integer maximum | 3 elements, int64 | 408.0 | 182.1 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,650.5 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,650.5 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 56,551.0 | 25,201.0 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| integer divmod | 3 elements, int64 | 992.9 | 440.9 | 2.25× faster |
| operator.matmul | 1,024 elements | 939.5 | 417.0 | 2.25× faster |
| operator.divmod | 3 elements | 1,053.1 | 466.6 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,750.0 | 10,501.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,600.0 | 10,400.0 | 2.27× faster |
| integer operator.invert | 1,024 elements, int64 | 655.9 | 288.8 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,200.0 | 2.27× faster |
| arctan | 1,024 elements | 6,504.6 | 2,861.0 | 2.27× faster |
| less equal | 3 elements | 433.0 | 190.3 | 2.28× faster |
| column stack | 1,024 elements | 3,123.0 | 1,372.5 | 2.28× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,070.0 | 470.1 | 2.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,800.0 | 2.28× faster |
| absolute | 1,024 elements | 686.6 | 300.9 | 2.28× faster |
| result type | 3 elements | 264.3 | 115.7 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,950.5 | 2,600.0 | 2.29× faster |
| Output reuse: log2 | 512 × 3, float64 | 9,165.1 | 4,000.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,050.0 | 2.29× faster |
| integer minimum | 3 elements, int64 | 404.1 | 176.2 | 2.29× faster |
| 2D vector absolute value | pre-existing rows | 390.8 | 170.3 | 2.29× faster |
| where(condition): 1d | 512 elements | 1,400.0 | 610.0 | 2.30× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,630.1 | 710.0 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,750.5 | 9,900.0 | 2.30× faster |
| copy | 3 elements | 526.0 | 228.5 | 2.30× faster |
| shape | 1,024 elements | 300.5 | 130.5 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,050.5 | 10,000.0 | 2.31× faster |
| 2D vector component-wise division | pre-existing rows | 454.3 | 196.9 | 2.31× faster |
| sqrt | 3 elements | 363.4 | 157.3 | 2.31× faster |
| transpose | 1 × 3 | 490.0 | 212.0 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| dot | 1,024 elements | 806.5 | 348.6 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| Array method: all | 1,024 elements | 1,670.4 | 720.8 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,100.0 | 2,200.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,200.0 | 2.32× faster |
| Arguments: take clip | 8 × 3, float64 | 1,530.1 | 660.0 | 2.32× faster |
| result type | 1,024 elements | 268.0 | 115.6 | 2.32× faster |
| Arguments: interp period | 512 elements | 17,575.2 | 7,580.2 | 2.32× faster |
| greater equal | 3 elements | 437.7 | 188.2 | 2.33× faster |
| integer operator.power | 3 elements, int64 | 443.1 | 190.2 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.0 | 900.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 490.1 | 210.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,450.0 | 2.34× faster |
| integer negative | 3 elements, int64 | 401.2 | 171.1 | 2.34× faster |
| 2D vector subtraction | existing row, tuple as left operand | 848.7 | 361.7 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,650.5 | 8,800.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 2,300.0 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 20,701.0 | 8,800.0 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| random.rand | 3 elements | 954.5 | 405.5 | 2.35× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,295.0 | 550.0 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,400.0 | 3,550.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,000.0 | 3,800.0 | 2.37× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 770.0 | 325.0 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 760.0 | 320.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| transpose | 16 × 64 | 503.0 | 210.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| in-place mod | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,320.0 | 550.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,400.5 | 3,500.0 | 2.40× faster |
| abs | 3 elements | 389.4 | 162.1 | 2.40× faster |
| log10 | 1,024 elements | 8,598.6 | 3,575.5 | 2.40× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,710.0 | 710.0 | 2.41× faster |
| Output reuse: take | 8 × 3, float64 | 2,265.0 | 940.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,400.0 | 3,900.0 | 2.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,450.0 | 2.41× faster |
| random.randint | 1,024 elements | 18,840.7 | 7,803.1 | 2.41× faster |
| integer operator.equal | 3 elements, int64 | 451.4 | 186.7 | 2.42× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,040.0 | 430.0 | 2.42× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,500.0 | 620.0 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,600.5 | 1,900.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,750.5 | 3,200.0 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| arcsinh | 1,024 elements | 18,186.2 | 7,449.6 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,400.0 | 1,800.0 | 2.44× faster |
| integer operator.not equal | 3 elements, int64 | 465.5 | 190.0 | 2.45× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 980.0 | 400.0 | 2.45× faster |
| operator.right shift | 3 elements | 445.9 | 181.9 | 2.45× faster |
| integer operator.less equal | 3 elements, int64 | 451.0 | 183.7 | 2.46× faster |
| absolute | 3 elements | 393.7 | 160.2 | 2.46× faster |
| Output reuse: log | 512 × 3, float64 | 8,960.1 | 3,640.0 | 2.46× faster |
| 3D vector unary plus | pre-existing rows | 389.4 | 157.7 | 2.47× faster |
| column stack | 3 elements | 1,875.5 | 758.0 | 2.47× faster |
| unravel index | 3 elements | 906.0 | 366.0 | 2.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 2,200.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| integer operator.remainder | 3 elements, int64 | 460.6 | 185.8 | 2.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,500.0 | 2.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,500.0 | 2.48× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,500.0 | 2.48× faster |
| 2D vector unary plus | pre-existing rows | 389.5 | 156.8 | 2.48× faster |
| in-place mod | 1,024 elements | 9,200.0 | 3,700.0 | 2.49× faster |
| integer operator.bitwise and | 3 elements, int64 | 453.3 | 182.0 | 2.49× faster |
| cumprod | 1,024 elements | 5,519.3 | 2,212.0 | 2.50× faster |
| copy | 1,024 elements | 767.0 | 307.0 | 2.50× faster |
| operator.left shift | 3 elements | 455.3 | 182.2 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| integer operator.greater equal | 3 elements, int64 | 455.1 | 182.0 | 2.50× faster |
| integer operator.less | 3 elements, int64 | 456.0 | 182.3 | 2.50× faster |
| reshape | 1,024 elements | 866.0 | 346.0 | 2.50× faster |
| arccos | 1,024 elements | 6,720.8 | 2,684.0 | 2.50× faster |
| integer operator.bitwise or | 3 elements, int64 | 456.0 | 181.2 | 2.52× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,300.0 | 2,900.0 | 2.52× faster |
| array split | 1,024 elements | 10,382.1 | 4,121.1 | 2.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 19,400.0 | 7,700.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,020.1 | 2,380.0 | 2.53× faster |
| argmax | 1,024 elements | 1,608.5 | 635.5 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 2,800.0 | 2.54× faster |
| operator.floordiv | 3 elements | 473.8 | 186.4 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 2,200.0 | 2.55× faster |
| Output reuse: arccos | 512 × 3, float64 | 11,520.2 | 4,520.1 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| vstack | 1,024 elements | 2,896.0 | 1,135.5 | 2.55× faster |
| bool | scalar 1,024 | 307.5 | 120.5 | 2.55× faster |
| Output reuse: hypot | 8 × 3, float64 | 970.0 | 380.0 | 2.55× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,090.0 | 1,210.0 | 2.55× faster |
| Output reuse: right shift | 8 × 3, int64 | 870.0 | 340.0 | 2.56× faster |
| integer mod | 1,024 elements, int64 | 7,683.9 | 3,002.9 | 2.56× faster |
| integer remainder | 1,024 elements, int64 | 7,789.4 | 3,040.7 | 2.56× faster |
| exp | 1,024 elements | 5,447.6 | 2,126.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 2,050.0 | 800.0 | 2.56× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 20,000.0 | 7,800.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,000.5 | 3,900.0 | 2.56× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,180.2 | 4,750.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,400.0 | 4,050.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,250.0 | 3,600.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 700.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,900.5 | 9,650.0 | 2.58× faster |
| split | 1,024 elements | 10,551.6 | 4,088.1 | 2.58× faster |
| integer operator.positive | 3 elements, int64 | 409.0 | 158.3 | 2.58× faster |
| divmod | 3 elements | 1,018.1 | 393.5 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| integer operator.invert | 3 elements, int64 | 414.8 | 160.2 | 2.59× faster |
| integer operator.greater | 3 elements, int64 | 472.9 | 182.1 | 2.60× faster |
| integer operator.add | 3 elements, int64 | 458.9 | 176.7 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| operator.xor | 3 elements | 474.4 | 182.3 | 2.60× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,200.0 | 6,600.0 | 2.61× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,200.0 | 460.0 | 2.61× faster |
| around.decimals | 3 elements | 3,089.5 | 1,182.5 | 2.61× faster |
| sin out | 512 elements | 3,440.1 | 1,315.1 | 2.62× faster |
| where | 1,024 elements | 1,812.2 | 691.1 | 2.62× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,570.1 | 980.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,050.0 | 400.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,400.0 | 3,200.0 | 2.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,100.0 | 800.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| reshape | 3 elements | 970.0 | 369.5 | 2.63× faster |
| copysign | 1,024 elements | 1,344.5 | 512.0 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,900.0 | 9,100.5 | 2.63× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,150.0 | 3,100.0 | 2.63× faster |
| negative | 3 elements | 449.1 | 170.8 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,900.0 | 3,000.0 | 2.63× faster |
| Output reuse: fmax | 8 × 3, float64 | 790.0 | 300.0 | 2.63× faster |
| Output reuse: maximum | 8 × 3, float64 | 790.1 | 300.0 | 2.63× faster |
| nonzero | 3 elements | 739.5 | 280.5 | 2.64× faster |
| integer operator.multiply | 3 elements, int64 | 465.7 | 176.4 | 2.64× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,924.3 | 3,001.3 | 2.64× faster |
| integer divide | 3 elements, int64 | 935.9 | 354.1 | 2.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,010.0 | 760.0 | 2.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 6,150.5 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,900.0 | 7,500.0 | 2.65× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,075.2 | 6,430.1 | 2.66× faster |
| nanmin | 1,024 elements, finite/NaN | 3,761.5 | 1,411.5 | 2.66× faster |
| Array method: sum | 1,024 elements | 962.0 | 360.9 | 2.67× faster |
| prod | 1,024 elements | 2,886.0 | 1,082.5 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| Output reuse: minimum | 8 × 3, float64 | 800.0 | 300.0 | 2.67× faster |
| Output reuse: fmin | 8 × 3, float64 | 800.0 | 300.0 | 2.67× faster |
| integer operator.subtract | 3 elements, int64 | 452.8 | 169.7 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,950.5 | 1,850.0 | 2.68× faster |
| Array method: prod | 3 elements | 781.5 | 292.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| Output reuse: equal | 512 × 3, float64 | 1,985.1 | 740.0 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,880.2 | 3,670.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 7,050.5 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| Output reuse: left shift | 8 × 3, int64 | 890.0 | 330.0 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,500.0 | 7,600.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| integer operator.negative | 3 elements, int64 | 429.3 | 159.0 | 2.70× faster |
| Output reuse: clip | 512 × 3, float64 | 3,890.1 | 1,440.0 | 2.70× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,901.0 | 8,800.0 | 2.72× faster |
| Output reuse: not equal | 512 × 3, float64 | 2,010.0 | 740.0 | 2.72× faster |
| nanmax | 1,024 elements, finite/NaN | 3,830.1 | 1,407.0 | 2.72× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,500.0 | 7,500.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 2,450.5 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.5 | 1,900.0 | 2.74× faster |
| integer operator.absolute | 3 elements, int64 | 432.5 | 157.9 | 2.74× faster |
| eye | 2 × 2 | 1,261.5 | 460.5 | 2.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,920.1 | 1,430.0 | 2.74× faster |
| Output reuse: take | 512 × 3, float64 | 4,415.1 | 1,610.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.5 | 7,000.0 | 2.74× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 20,050.0 | 7,300.0 | 2.75× faster |
| Output reuse: less | 512 × 3, float64 | 2,020.0 | 735.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 2,800.0 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,950.0 | 1,800.0 | 2.75× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 25,300.5 | 9,200.0 | 2.75× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,010.1 | 730.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| operator.divmod | 1,024 elements | 9,523.7 | 3,445.8 | 2.76× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,925.0 | 1,420.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.5 | 1,500.0 | 2.77× faster |
| array split | 3 elements | 8,514.6 | 3,077.0 | 2.77× faster |
| diag | 3 elements | 1,404.5 | 507.0 | 2.77× faster |
| Output reuse: greater | 512 × 3, float64 | 2,055.0 | 740.0 | 2.78× faster |
| Output reuse: less equal | 512 × 3, float64 | 2,030.0 | 730.0 | 2.78× faster |
| rad2deg | 1,024 elements | 2,089.7 | 751.0 | 2.78× faster |
| integer positive | 1,024 elements, int64 | 669.8 | 240.6 | 2.78× faster |
| integer divmod | 1,024 elements, int64 | 9,450.6 | 3,394.4 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,700.1 | 610.0 | 2.79× faster |
| integer true divide | 3 elements, int64 | 1,034.2 | 370.8 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,920.2 | 3,910.1 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,501.0 | 9,800.0 | 2.81× faster |
| bool | scalar 3 | 330.0 | 117.5 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,950.0 | 9,200.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.5 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,500.5 | 2,300.0 | 2.83× faster |
| vstack | 3 elements | 2,319.0 | 819.5 | 2.83× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,800.0 | 3,100.0 | 2.84× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.5 | 1,550.0 | 2.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 660.0 | 2.85× faster |
| 2D vector negation | pre-existing rows | 429.1 | 150.6 | 2.85× faster |
| Output reuse: copysign | 8 × 3, float64 | 770.0 | 270.0 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| round.decimals | 3 elements | 3,165.0 | 1,103.5 | 2.87× faster |
| cos | 1,024 elements | 6,879.1 | 2,387.6 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,050.5 | 2,100.0 | 2.88× faster |
| 3D vector negation | pre-existing rows | 437.7 | 151.8 | 2.88× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,730.1 | 600.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,000.0 | 9,700.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,750.5 | 9,250.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,650.0 | 9,200.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 15,700.5 | 5,400.5 | 2.91× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,100.0 | 2.91× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,950.0 | 670.0 | 2.91× faster |
| count nonzero | 3 elements | 410.5 | 141.0 | 2.91× faster |
| sin | 1,024 elements | 6,622.8 | 2,272.0 | 2.91× faster |
| split | 3 elements | 9,576.1 | 3,280.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,550.5 | 1,900.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,000.0 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 489.0 | 165.5 | 2.95× faster |
| Array method: max | 3 elements | 662.3 | 223.9 | 2.96× faster |
| Output reuse: equal | 8 × 3, float64 | 770.0 | 260.0 | 2.96× faster |
| integer operator.positive | 1,024 elements, int64 | 676.2 | 228.1 | 2.96× faster |
| Array method: min | 3 elements | 668.5 | 225.3 | 2.97× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,750.5 | 1,600.0 | 2.97× faster |
| array equiv | 1,024 elements | 2,728.5 | 916.5 | 2.98× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,235.1 | 3,435.1 | 2.98× faster |
| Output reuse: less | 8 × 3, float64 | 775.0 | 260.0 | 2.98× faster |
| in-place floor divide | 1,024 elements | 2,400.0 | 800.5 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 27,300.5 | 9,100.0 | 3.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 26,800.0 | 8,900.0 | 3.01× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,150.0 | 3.02× faster |
| integer floor divide | 1,024 elements, int64 | 8,926.9 | 2,952.2 | 3.02× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,785.0 | 590.0 | 3.03× faster |
| operator.floordiv | 1,024 elements | 7,974.7 | 2,634.8 | 3.03× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 33,610.4 | 11,095.2 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 1,500.0 | 3.03× faster |
| Output reuse: not equal | 8 × 3, float64 | 790.0 | 260.0 | 3.04× faster |
| Output reuse: greater equal | 8 × 3, float64 | 790.0 | 260.0 | 3.04× faster |
| Output reuse: cos | 512 × 3, float64 | 9,875.2 | 3,245.1 | 3.04× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,750.0 | 900.0 | 3.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 735.9 | 240.7 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| nonzero | 1,024 elements | 3,335.5 | 1,087.5 | 3.07× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,320.0 | 430.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| diag | 32 elements | 1,749.0 | 568.5 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 650.0 | 3.08× faster |
| ptp | 1,024 elements | 2,968.0 | 964.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,850.0 | 600.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| interp.unordered | 3 elements | 881.5 | 285.5 | 3.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 33,150.5 | 10,700.0 | 3.10× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,600.5 | 1,800.0 | 3.11× faster |
| isneginf | 1,024 elements | 2,086.0 | 670.0 | 3.11× faster |
| array equiv | 3 elements | 1,921.0 | 617.0 | 3.11× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| eye | 32 × 32 | 1,636.0 | 523.5 | 3.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,140.0 | 1,000.0 | 3.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| array equal | 1,024 elements | 2,231.0 | 705.5 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| diff | 1,024 elements | 3,600.0 | 1,131.0 | 3.18× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,295.0 | 720.0 | 3.19× faster |
| Output reuse: exp | 512 × 3, float64 | 8,850.1 | 2,770.1 | 3.19× faster |
| Arguments: index range | 512 × 3, float64 | 30,430.4 | 9,515.1 | 3.20× faster |
| interp | 3 elements | 959.5 | 300.0 | 3.20× faster |
| Output reuse: tan | 512 × 3, float64 | 12,700.1 | 3,960.0 | 3.21× faster |
| int64 | scalar 3 | 367.5 | 114.5 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.5 | 1,900.0 | 3.21× faster |
| degrees | 1,024 elements | 1,829.7 | 569.6 | 3.21× faster |
| int64 | scalar 1,024 | 368.0 | 114.5 | 3.21× faster |
| integer operator.true divide | 3 elements, int64 | 945.1 | 293.8 | 3.22× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,020.1 | 1,560.0 | 3.22× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,320.0 | 410.0 | 3.22× faster |
| intp | scalar 3 | 370.5 | 115.0 | 3.22× faster |
| intp | scalar 1,024 | 369.0 | 114.5 | 3.22× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,840.1 | 1,190.0 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| Array method: any | 3 elements | 1,489.5 | 459.5 | 3.24× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 780.0 | 240.0 | 3.25× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,230.1 | 990.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,500.0 | 3.27× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,060.0 | 630.0 | 3.27× faster |
| stack | 1,024 elements | 3,386.1 | 1,034.7 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| sort | 3 elements, non-monotonic | 1,037.0 | 315.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| searchsorted | 1,024 elements | 14,099.2 | 4,274.6 | 3.30× faster |
| Array protocol: iter | 3 int64 elements | 741.6 | 224.8 | 3.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 28,450.5 | 8,600.0 | 3.31× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.5 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 900.0 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,978.5 | 10,776.6 | 3.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 1,850.5 | 3.35× faster |
| distance | 1,024 elements | 3,514.0 | 1,047.7 | 3.35× faster |
| flatnonzero | 1,024 elements | 4,077.1 | 1,215.5 | 3.35× faster |
| unique with inverse indices | 512 elements, float64, reversed | 36,250.0 | 10,800.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.0 | 4,200.0 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,400.0 | 2,200.5 | 3.36× faster |
| tan | 1,024 elements | 8,704.2 | 2,579.4 | 3.37× faster |
| argmin | 1,024 elements | 1,664.0 | 492.5 | 3.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| Output reuse: sin | 512 × 3, float64 | 10,465.2 | 3,090.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,250.5 | 3,900.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| outer | 1,024 elements | 11,656.7 | 3,418.0 | 3.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 14,065.2 | 4,120.1 | 3.41× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,400.0 | 410.0 | 3.41× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,825.0 | 1,120.1 | 3.41× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,530.0 | 740.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.5 | 3,800.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,100.0 | 4,100.0 | 3.44× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,895.2 | 2,875.1 | 3.44× faster |
| count nonzero | 1,024 elements | 945.0 | 274.0 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.0 | 2,200.0 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,650.0 | 3.45× faster |
| rollaxis | 16 × 64 | 851.0 | 246.0 | 3.46× faster |
| Arguments: searchsorted right | 512 elements | 1,250.0 | 360.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 4,000.0 | 3.48× faster |
| ravel multi index | 3 elements | 1,044.5 | 300.0 | 3.48× faster |
| rollaxis | 1 × 3 | 872.5 | 250.5 | 3.48× faster |
| Array protocol: iter | 1,024 int64 elements | 36,610.5 | 10,482.6 | 3.49× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,800.0 | 800.0 | 3.50× faster |
| in-place power | 3 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,730.0 | 780.0 | 3.50× faster |
| trace | 32 × 32 | 1,662.5 | 474.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,050.5 | 4,000.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,350.5 | 3,800.0 | 3.51× faster |
| Output reuse: round | 8 × 3, float64 | 1,620.1 | 460.0 | 3.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,700.0 | 3.53× faster |
| trace | 1 × 3 | 1,587.0 | 448.5 | 3.54× faster |
| isposinf | 1,024 elements | 2,572.5 | 726.5 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,620.0 | 1,020.0 | 3.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,300.0 | 1,210.0 | 3.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,500.0 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,200.0 | 3,700.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,500.0 | 3,500.0 | 3.57× faster |
| vecdot | 3 elements | 709.0 | 198.5 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,900.5 | 3,600.0 | 3.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,535.1 | 1,260.0 | 3.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| frombuffer.offset | 3 elements | 701.0 | 194.0 | 3.61× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,650.0 | 1,010.1 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,400.5 | 3,700.0 | 3.62× faster |
| flatnonzero | 3 elements | 1,429.0 | 394.5 | 3.62× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,630.1 | 1,000.0 | 3.63× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,470.0 | 680.0 | 3.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,440.1 | 1,220.0 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 982.7 | 270.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,400.0 | 3,400.0 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 3,700.0 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,500.5 | 3,700.0 | 3.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,000.0 | 3.65× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,126.6 | 307.8 | 3.66× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 784.9 | 214.3 | 3.66× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,050.5 | 4,100.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,600.5 | 3,700.0 | 3.68× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,750.1 | 1,020.0 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,250.0 | 3.68× faster |
| stack | 3 elements | 2,478.9 | 671.8 | 3.69× faster |
| matmul | 3 elements | 794.7 | 215.1 | 3.69× faster |
| Output reuse: clip | 8 × 3, float64 | 2,885.0 | 780.1 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| variable-count repeat | 512 elements, float64, contiguous | 16,300.0 | 4,400.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,400.0 | 3.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 700.0 | 3.71× faster |
| moveaxis | 1 × 3 | 3,496.0 | 941.0 | 3.72× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,002.4 | 269.8 | 3.72× faster |
| Output reuse: positive | 512 × 3, float64 | 1,230.0 | 330.0 | 3.73× faster |
| frombuffer.offset | 1,024 elements | 698.0 | 187.0 | 3.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,014.5 | 271.6 | 3.74× faster |
| diff | 3 elements | 2,865.0 | 765.5 | 3.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,501.0 | 3,600.0 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,037.6 | 276.2 | 3.76× faster |
| variable-count repeat | 512 elements, float64, reversed | 17,100.0 | 4,550.5 | 3.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,150.0 | 1,100.0 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,501.0 | 4,100.0 | 3.78× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,970.0 | 520.0 | 3.79× faster |
| Output reuse: stack | 8 × 3, float64 | 3,490.1 | 920.0 | 3.79× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,750.5 | 4,400.0 | 3.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,950.0 | 1,300.0 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 2,100.0 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,040.2 | 272.8 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,250.0 | 3,200.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,350.5 | 4,000.0 | 3.84× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,730.0 | 710.0 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| broadcast arrays | 3 elements | 1,593.5 | 413.5 | 3.85× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,200.0 | 4,200.0 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,054.1 | 273.2 | 3.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 777.5 | 201.2 | 3.86× faster |
| moveaxis | 16 × 64 | 3,519.0 | 909.0 | 3.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| positive | 1,024 elements | 962.5 | 247.5 | 3.89× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,035.1 | 780.0 | 3.89× faster |
| full | 1,024 elements | 1,105.5 | 284.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,250.0 | 3,400.0 | 3.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,501.0 | 3,700.0 | 3.92× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,230.2 | 2,355.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,101.0 | 4,100.0 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,550.5 | 3,700.0 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,400.0 | 3,400.0 | 3.94× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,460.0 | 370.0 | 3.95× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 37,001.0 | 9,350.0 | 3.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 820.8 | 207.3 | 3.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 815.0 | 205.4 | 3.97× faster |
| random.uniform | 3 elements | 2,380.0 | 599.0 | 3.97× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,092.6 | 274.8 | 3.98× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 784.5 | 197.3 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,069.6 | 268.6 | 3.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,000.5 | 3,500.0 | 4.00× faster |
| identity | 2 × 2 | 2,044.5 | 509.0 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,066.5 | 264.6 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,501.0 | 3,100.0 | 4.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,250.5 | 1,300.0 | 4.04× faster |
| Output reuse: positive | 8 × 3, float64 | 970.0 | 240.0 | 4.04× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,850.5 | 1,200.0 | 4.04× faster |
| ix  | 1,024 elements | 3,145.4 | 776.9 | 4.05× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,500.0 | 370.0 | 4.05× faster |
| cumsum | 1,024 elements | 4,418.1 | 1,088.5 | 4.06× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 11,260.1 | 2,770.0 | 4.07× faster |
| Array method: sum | 3 elements | 647.8 | 159.3 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,250.0 | 3,500.0 | 4.07× faster |
| Arguments: var correction | 512 × 3, float64 | 27,600.4 | 6,740.0 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,750.5 | 3,600.0 | 4.10× faster |
| 3D vector subtraction | existing row, tuple as right operand | 828.3 | 202.1 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,200.0 | 2,000.0 | 4.10× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 8,080.1 | 1,970.0 | 4.10× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,560.1 | 2,330.0 | 4.10× faster |
| broadcast arrays | 1,024 elements | 1,631.5 | 397.0 | 4.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,104.8 | 268.7 | 4.11× faster |
| integer operator.matmul | 3 elements, int64 | 793.3 | 192.8 | 4.11× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 37,501.0 | 9,100.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,650.0 | 400.0 | 4.12× faster |
| broadcast shapes | 1,024 elements | 1,485.5 | 360.0 | 4.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,670.0 | 1,130.1 | 4.13× faster |
| 2D vector addition | existing row, tuple as right operand | 782.5 | 189.0 | 4.14× faster |
| array equal | 3 elements | 1,762.0 | 425.5 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,980.0 | 960.0 | 4.15× faster |
| 2D vector subtraction | existing row, tuple as right operand | 782.7 | 188.0 | 4.16× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,210.1 | 530.0 | 4.17× faster |
| sinh | 1,024 elements | 11,766.2 | 2,819.0 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,150.0 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| full like | 1,024 elements | 1,335.0 | 317.5 | 4.20× faster |
| where | 3 elements | 871.1 | 207.1 | 4.21× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.5 | 700.0 | 4.21× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 810.4 | 192.2 | 4.22× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,900.0 | 450.0 | 4.22× faster |
| Output reuse: cumsum | 512 × 3, float64 | 10,370.1 | 2,450.0 | 4.23× faster |
| 2D vector addition | existing row, tuple as left operand | 847.5 | 200.1 | 4.24× faster |
| ix  | 3 elements | 3,145.7 | 742.6 | 4.24× faster |
| identity | 32 × 32 | 2,404.0 | 567.5 | 4.24× faster |
| 3D vector subtraction | existing row, tuple as left operand | 886.3 | 209.0 | 4.24× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,125.1 | 970.0 | 4.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.5 | 1,100.0 | 4.27× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| broadcast shapes | 3 elements | 1,448.0 | 336.5 | 4.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,300.0 | 4.31× faster |
| all | 1,024 elements | 2,747.6 | 636.4 | 4.32× faster |
| ones | 1,024 elements | 1,290.3 | 298.1 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| in-place right shift | 3 elements | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,129.7 | 260.0 | 4.34× faster |
| Arguments: std correction | 512 × 3, float64 | 30,245.4 | 6,955.1 | 4.35× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 850.0 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 700.5 | 4.35× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,127.5 | 258.1 | 4.37× faster |
| 3D vector addition | existing row, tuple as left operand | 895.9 | 205.0 | 4.37× faster |
| interp.unordered | 1,024 elements | 56,756.2 | 12,979.2 | 4.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.5 | 1,200.0 | 4.38× faster |
| 3D vector addition | existing row, tuple as right operand | 828.4 | 188.4 | 4.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,850.0 | 1,100.0 | 4.41× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,850.0 | 1,100.0 | 4.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,575.1 | 810.0 | 4.41× faster |
| full | 3 elements | 764.5 | 173.0 | 4.42× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,150.0 | 260.0 | 4.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| arctan2 | 1,024 elements | 15,407.2 | 3,470.3 | 4.44× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,240.4 | 6,585.1 | 4.44× faster |
| Output reuse: radians | 512 × 3, float64 | 2,710.1 | 610.0 | 4.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,470.0 | 330.0 | 4.45× faster |
| Array method: any | 1,024 elements | 1,910.5 | 428.5 | 4.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 41,050.5 | 9,200.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,150.5 | 700.0 | 4.50× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,530.1 | 1,450.0 | 4.50× faster |
| fabs | 1,024 elements | 1,805.0 | 400.0 | 4.51× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,270.0 | 500.0 | 4.54× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 30,000.5 | 6,600.0 | 4.55× faster |
| amax | 1,024 elements | 2,025.1 | 445.2 | 4.55× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 893.5 | 196.2 | 4.55× faster |
| amin | 1,024 elements | 2,049.0 | 449.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,260.4 | 6,810.1 | 4.59× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,210.4 | 263.6 | 4.59× faster |
| radians | 1,024 elements | 1,945.9 | 423.2 | 4.60× faster |
| take | 3 elements | 1,266.0 | 274.5 | 4.61× faster |
| deg2rad | 1,024 elements | 1,787.3 | 387.3 | 4.61× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,415.1 | 740.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| zeros like: dtype=float | 8 elements | 1,320.1 | 285.0 | 4.63× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,216.7 | 262.4 | 4.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.0 | 1,000.0 | 4.65× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,730.1 | 800.0 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| unique: return index | 512 elements | 14,800.2 | 3,170.0 | 4.67× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,460.0 | 740.0 | 4.68× faster |
| hstack | 1,024 elements | 2,492.1 | 532.5 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,915.2 | 3,170.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 850.0 | 4.71× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 961.8 | 204.3 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,239.3 | 262.3 | 4.72× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,135.1 | 1,720.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.5 | 600.0 | 4.75× faster |
| expand dims | 3 elements | 2,034.0 | 428.0 | 4.75× faster |
| array | 1,024 elements | 30,322.4 | 6,376.0 | 4.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,665.1 | 770.0 | 4.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,250.0 | 1,100.0 | 4.77× faster |
| operator.matmul | 3 elements | 834.0 | 174.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| full like | 3 elements | 983.0 | 205.0 | 4.80× faster |
| around | 1,024 elements | 1,972.5 | 411.0 | 4.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,000.0 | 4.80× faster |
| determinant | 32 × 32 | 12,086.2 | 2,510.5 | 4.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,480.1 | 930.0 | 4.82× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,901.0 | 6,200.5 | 4.82× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,295.0 | 890.0 | 4.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.5 | 600.0 | 4.83× faster |
| expand dims | 1,024 elements | 2,127.0 | 439.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,150.0 | 650.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 650.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,610.1 | 740.0 | 4.88× faster |
| broadcast to | 3 elements | 2,766.0 | 564.0 | 4.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,940.1 | 800.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.5 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,400.0 | 1,500.0 | 4.93× faster |
| inner | 3 elements | 775.0 | 156.5 | 4.95× faster |
| Arguments: std dtype | 512 × 3, float64 | 34,930.4 | 7,045.1 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 1,300.5 | 4.96× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.5 | 1,500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,750.5 | 1,350.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,000.5 | 800.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 1,300.0 | 5.04× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 4,050.0 | 800.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 1,500.0 | 5.07× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,365.1 | 860.0 | 5.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| Arguments: searchsorted right | 8 elements | 1,380.0 | 270.1 | 5.11× faster |
| Arguments: unique equal nan | 512 elements | 15,370.2 | 3,005.0 | 5.11× faster |
| zeros like: dtype=bool | 8 elements | 1,330.0 | 260.0 | 5.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,650.5 | 1,300.0 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,600.0 | 700.0 | 5.14× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,455.1 | 670.0 | 5.16× faster |
| 2D vector cross product | pre-existing rows | 567.4 | 110.0 | 5.16× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,200.0 | 620.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.5 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.5 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.5 | 600.0 | 5.17× faster |
| broadcast to | 1,024 elements | 2,986.0 | 576.5 | 5.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| Arguments: var dtype | 512 × 3, float64 | 33,750.5 | 6,480.1 | 5.21× faster |
| zeros like: dtype=int | 8 elements | 1,330.0 | 255.0 | 5.22× faster |
| argwhere | 1,024 elements | 6,521.3 | 1,247.4 | 5.23× faster |
| round | 1,024 elements | 2,119.0 | 404.7 | 5.24× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,350.1 | 830.0 | 5.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 4,200.0 | 800.0 | 5.25× faster |
| meshgrid | two 32-element vectors | 18,001.2 | 3,422.0 | 5.26× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,950.5 | 750.0 | 5.27× faster |
| repeat | 3 elements | 1,190.0 | 225.5 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| clip | 1,024 elements | 3,193.9 | 602.2 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,601.0 | 5,000.0 | 5.32× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 300.5 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| indices | 32 × 32 | 4,192.6 | 784.5 | 5.34× faster |
| Output reuse: std | 512 × 3, float64 | 34,890.4 | 6,515.1 | 5.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| linalg.det | 32 × 32 | 10,940.1 | 2,037.0 | 5.37× faster |
| Output reuse: cumprod | 8 × 3, float64 | 3,010.0 | 560.0 | 5.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 34,935.5 | 6,460.1 | 5.41× faster |
| unique: return counts | 512 elements | 16,940.2 | 3,130.1 | 5.41× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.5 | 1,200.0 | 5.42× faster |
| Output reuse: var | 512 × 3, float64 | 33,705.4 | 6,215.1 | 5.42× faster |
| zeros like: dtype=bool | 512 elements | 1,360.0 | 250.0 | 5.44× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,400.1 | 1,360.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,100.0 | 5.45× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,625.1 | 1,210.0 | 5.48× faster |
| ravel multi index | 1,024 elements | 4,943.1 | 900.0 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,720.0 | 490.0 | 5.55× faster |
| Output reuse: arctan | 512 × 3, float64 | 20,395.3 | 3,650.1 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,650.5 | 1,000.0 | 5.65× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,265.3 | 3,760.1 | 5.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.5 | 900.0 | 5.67× faster |
| Array method: all | 3 elements | 1,309.2 | 231.0 | 5.67× faster |
| linspace: dtype=int64 | 512 samples | 9,310.1 | 1,640.1 | 5.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| ones like | 1,024 elements | 1,747.5 | 306.0 | 5.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,155.0 | 900.0 | 5.73× faster |
| in-place bitwise or | 3 elements | 1,150.5 | 200.0 | 5.75× faster |
| 3D vector dot product | pre-existing rows | 614.2 | 105.9 | 5.80× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,545.0 | 610.0 | 5.81× faster |
| zeros like: dtype=int | 512 elements | 1,690.1 | 290.0 | 5.83× faster |
| outer | 3 elements | 2,140.0 | 366.5 | 5.84× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 58,120.7 | 9,950.1 | 5.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,700.0 | 800.0 | 5.88× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,830.1 | 480.0 | 5.90× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,310.1 | 900.0 | 5.90× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,825.1 | 1,150.0 | 5.93× faster |
| Output reuse: cumprod | 512 × 3, float64 | 10,550.1 | 1,765.0 | 5.98× faster |
| dot | 3 elements | 690.0 | 115.2 | 5.99× faster |
| Output reuse: mean | 512 × 3, float64 | 13,965.2 | 2,330.0 | 5.99× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,640.9 | 11,280.2 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| ptp | 3 elements | 2,218.5 | 368.0 | 6.03× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,745.9 | 11,325.2 | 6.07× faster |
| zeros like: dtype=float | 512 elements | 1,700.0 | 280.0 | 6.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,940.1 | 1,465.1 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,900.0 | 4,200.0 | 6.17× faster |
| Output reuse: sum | 512 × 3, float64 | 14,335.2 | 2,310.0 | 6.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,050.0 | 330.0 | 6.21× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 61,640.8 | 9,800.2 | 6.29× faster |
| 2D vector dot product | pre-existing rows | 656.6 | 104.2 | 6.30× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,635.1 | 1,370.0 | 6.30× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,040.0 | 320.1 | 6.37× faster |
| isneginf | 3 elements | 1,378.0 | 215.0 | 6.41× faster |
| Array protocol: contains | 1,024 int64 elements | 2,435.4 | 379.5 | 6.42× faster |
| meshgrid | two 3-element vectors | 16,366.7 | 2,545.5 | 6.43× faster |
| Array method: mean | 1,024 elements | 3,628.0 | 562.5 | 6.45× faster |
| argmin | 3 elements | 1,517.0 | 235.0 | 6.46× faster |
| squared length | 3 elements | 676.1 | 103.7 | 6.52× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,160.1 | 790.0 | 6.53× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: ptp | 512 × 3, float64 | 40,675.5 | 6,125.1 | 6.64× faster |
| ones | 3 elements | 971.5 | 145.6 | 6.67× faster |
| 3D vector squared length | pre-existing rows | 724.7 | 108.1 | 6.70× faster |
| sum | 1,024 elements | 2,259.1 | 334.5 | 6.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,500.0 | 1,700.0 | 6.76× faster |
| linspace: dtype=float64 | 512 samples | 7,735.1 | 1,140.1 | 6.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,750.5 | 700.0 | 6.79× faster |
| 2D vector squared length | pre-existing rows | 751.3 | 108.5 | 6.92× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,410.1 | 1,070.0 | 6.93× faster |
| ones like | 3 elements | 1,405.0 | 202.5 | 6.94× faster |
| linspace: dtype=bool | 512 samples | 8,430.1 | 1,210.0 | 6.97× faster |
| Output reuse: nansum | 512 × 3, float64 | 16,205.2 | 2,325.0 | 6.97× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,540.0 | 220.0 | 7.00× faster |
| cross | 1,024 × 3 | 55,182.7 | 7,840.1 | 7.04× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,030.0 | 285.0 | 7.12× faster |
| argmax | 3 elements | 1,419.0 | 199.0 | 7.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| hstack | 3 elements | 1,694.0 | 234.1 | 7.24× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,955.0 | 270.0 | 7.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| searchsorted | 3 elements | 1,220.5 | 166.5 | 7.33× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,740.1 | 510.0 | 7.33× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,065.0 | 685.0 | 7.39× faster |
| around | 3 elements | 1,537.5 | 207.5 | 7.41× faster |
| Array method: mean | 3 elements | 2,938.5 | 396.5 | 7.41× faster |
| zeros like | 3 elements | 1,119.0 | 149.6 | 7.48× faster |
| diagflat | 32 elements | 5,454.6 | 729.0 | 7.48× faster |
| Output reuse: sum | 8 × 3, float64 | 2,695.0 | 360.0 | 7.49× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,000.0 | 400.0 | 7.50× faster |
| linspace: array endpoints, axis=1 | 512 samples | 30,725.4 | 4,090.0 | 7.51× faster |
| Arguments: unique options | 512 elements | 34,415.4 | 4,570.1 | 7.53× faster |
| zeros like | 1,024 elements | 1,526.1 | 202.1 | 7.55× faster |
| argsort | 3 elements, non-monotonic | 1,684.0 | 222.0 | 7.59× faster |
| Output reuse: amax | 512 × 3, float64 | 21,090.3 | 2,750.0 | 7.67× faster |
| Output reuse: prod | 8 × 3, float64 | 2,540.0 | 330.0 | 7.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,900.0 | 1,800.0 | 7.72× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,870.1 | 760.0 | 7.72× faster |
| interp.periodic | 3 elements | 11,267.1 | 1,455.5 | 7.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 500.0 | 7.80× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,730.0 | 350.0 | 7.80× faster |
| Arguments: interp period | 8 elements | 12,170.2 | 1,550.0 | 7.85× faster |
| Output reuse: amin | 512 × 3, float64 | 21,070.3 | 2,680.0 | 7.86× faster |
| linspace: endpoint=False | 512 samples | 6,220.1 | 790.1 | 7.87× faster |
| Output reuse: prod | 512 × 3, float64 | 9,920.2 | 1,260.0 | 7.87× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,115.1 | 520.0 | 7.91× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 1,800.0 | 8.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 22,530.3 | 2,780.0 | 8.10× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,370.1 | 660.0 | 8.14× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,950.1 | 730.0 | 8.15× faster |
| diagflat | 3 elements | 4,921.6 | 599.0 | 8.22× faster |
| linspace: dtype=int64 | 8 samples | 7,970.1 | 970.0 | 8.22× faster |
| Array protocol: repr | 1,024 int64 elements | 46,565.6 | 5,659.8 | 8.23× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: amax | 8 × 3, float64 | 2,985.0 | 360.0 | 8.29× faster |
| prod | 3 elements | 1,691.5 | 204.0 | 8.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,910.0 | 230.0 | 8.30× faster |
| Output reuse: amin | 8 × 3, float64 | 2,990.0 | 360.0 | 8.31× faster |
| indices | 2 × 2 | 2,801.5 | 335.0 | 8.36× faster |
| linspace: retstep=True | 512 samples | 7,050.1 | 840.0 | 8.39× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,300.0 | 1,700.0 | 8.41× faster |
| Output reuse: all | 8 × 3, float64 | 2,780.1 | 330.0 | 8.42× faster |
| Output reuse: any | 8 × 3, float64 | 2,760.0 | 325.0 | 8.49× faster |
| linspace | 1,024 elements | 6,794.6 | 795.8 | 8.54× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 15,030.2 | 1,755.0 | 8.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 6,000.0 | 700.0 | 8.57× faster |
| Output reuse: nanmax | 512 × 3, float64 | 22,660.3 | 2,625.0 | 8.63× faster |
| round | 3 elements | 1,584.8 | 182.4 | 8.69× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,950.0 | 220.0 | 8.86× faster |
| isposinf | 3 elements | 1,827.0 | 206.0 | 8.87× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,575.1 | 290.0 | 8.88× faster |
| cumsum | 3 elements | 1,992.0 | 224.0 | 8.89× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 10,100.1 | 1,110.0 | 9.10× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,845.1 | 640.0 | 9.13× faster |
| unique: return index | 8 elements | 5,905.1 | 640.0 | 9.23× faster |
| std | 1,024 elements | 14,035.2 | 1,518.0 | 9.25× faster |
| any | 3 elements | 2,512.0 | 270.0 | 9.30× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,050.0 | 220.0 | 9.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,200.0 | 1,500.0 | 9.47× faster |
| nansum | 1,024 elements, finite/NaN | 8,267.6 | 858.0 | 9.64× faster |
| clip | 3 elements | 2,418.7 | 250.8 | 9.64× faster |
| squared distance | 3 elements | 1,136.3 | 117.1 | 9.70× faster |
| mean | 1,024 elements | 3,888.0 | 398.5 | 9.76× faster |
| tile | 1,024 elements | 4,613.6 | 471.0 | 9.80× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,860.5 | 3,620.1 | 9.91× faster |
| cumprod | 3 elements | 1,838.0 | 185.0 | 9.94× faster |
| linspace: dtype=bool | 8 samples | 7,275.1 | 730.0 | 9.97× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,115.1 | 610.0 | 10.02× faster |
| isclose | 1,024 elements | 22,984.8 | 2,288.5 | 10.04× faster |
| linspace: dtype=float64 | 8 samples | 6,770.1 | 670.0 | 10.10× faster |
| linalg.det | 3 × 3 | 3,446.9 | 338.7 | 10.18× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,405.7 | 5,725.1 | 10.20× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,900.8 | 5,650.1 | 10.25× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,460.1 | 240.0 | 10.25× faster |
| amax | 3 elements | 1,689.2 | 164.6 | 10.26× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,705.1 | 260.0 | 10.40× faster |
| Output reuse: nanmax | 8 × 3, float64 | 4,190.1 | 400.0 | 10.48× faster |
| amin | 3 elements | 1,738.2 | 165.8 | 10.48× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,675.8 | 5,900.1 | 10.62× faster |
| linspace: endpoint=False | 8 samples | 5,525.1 | 520.0 | 10.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,901.0 | 1,300.0 | 10.69× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,050.8 | 5,895.1 | 10.70× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 67,240.9 | 6,275.1 | 10.72× faster |
| linspace: retstep=True | 8 samples | 6,310.1 | 580.0 | 10.88× faster |
| sum | 3 elements | 1,850.6 | 169.3 | 10.93× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 34,000.0 | 3,100.0 | 10.97× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,485.9 | 5,795.0 | 11.13× faster |
| Output reuse: nanmin | 8 × 3, float64 | 4,120.0 | 370.0 | 11.14× faster |
| 3D vector squared distance | pre-existing rows | 1,399.8 | 125.5 | 11.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,600.0 | 1,300.0 | 11.23× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,070.8 | 5,740.1 | 11.34× faster |
| any | 1,024 elements | 2,944.5 | 258.5 | 11.39× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 1,200.0 | 11.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,795.1 | 240.0 | 11.65× faster |
| unique with inverse indices | 512 elements, int64, reversed | 36,150.0 | 3,100.0 | 11.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 26,710.3 | 2,260.0 | 11.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,140.9 | 5,510.1 | 11.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,250.5 | 1,200.0 | 11.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,300.0 | 1,200.0 | 11.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,400.0 | 1,200.0 | 12.00× faster |
| Output reuse: all | 512 × 3, float64 | 9,770.1 | 810.0 | 12.06× faster |
| allclose | 1,024 elements | 24,904.3 | 2,054.0 | 12.12× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,610.0 | 380.0 | 12.13× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,840.4 | 2,210.0 | 12.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,765.1 | 390.0 | 12.22× faster |
| Output reuse: any | 512 × 3, float64 | 9,170.1 | 750.0 | 12.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 28,335.3 | 2,270.0 | 12.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 1,200.0 | 12.50× faster |
| nansum | 3 elements, finite/NaN | 4,749.6 | 377.0 | 12.60× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,440.1 | 350.0 | 12.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,250.5 | 1,200.0 | 12.71× faster |
| linalg.norm | 3 elements | 1,544.9 | 120.8 | 12.79× faster |
| 2D vector length (norm) | pre-existing rows | 1,531.2 | 119.6 | 12.80× faster |
| 2D vector squared distance | pre-existing rows | 1,641.8 | 126.6 | 12.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,300.5 | 1,100.0 | 13.00× faster |
| unravel index | 1,024 elements | 14,827.2 | 1,131.5 | 13.10× faster |
| determinant | 3 × 3 | 5,027.7 | 379.8 | 13.24× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,570.1 | 260.0 | 13.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,200.0 | 1,100.0 | 13.82× faster |
| distance | 3 elements | 2,525.5 | 181.9 | 13.88× faster |
| 3D vector distance | pre-existing rows | 2,269.8 | 163.4 | 13.89× faster |
| all | 3 elements | 2,352.3 | 169.1 | 13.91× faster |
| mean | 3 elements | 3,342.5 | 234.5 | 14.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 24,165.3 | 1,690.1 | 14.30× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,305.0 | 230.0 | 14.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 400.0 | 14.38× faster |
| 2D vector distance | pre-existing rows | 2,366.4 | 161.3 | 14.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,301.0 | 900.0 | 14.78× faster |
| 3D vector length (norm) | pre-existing rows | 1,818.3 | 122.7 | 14.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,350.5 | 900.0 | 14.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 900.0 | 15.22× faster |
| argwhere | 3 elements | 3,042.1 | 199.2 | 15.27× faster |
| roll | 1,024 elements | 10,271.1 | 666.5 | 15.41× faster |
| Output reuse: mean | 8 × 3, float64 | 5,615.1 | 360.0 | 15.60× faster |
| normalize | 3 elements | 2,382.2 | 152.7 | 15.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,400.0 | 900.0 | 16.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 400.0 | 16.25× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,935.1 | 240.0 | 16.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,350.0 | 800.0 | 16.69× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 379,330.0 | 22,125.3 | 17.14× faster |
| Arguments: unique equal nan | 8 elements | 10,380.1 | 600.0 | 17.30× faster |
| roll | 3 elements | 9,384.1 | 531.5 | 17.66× faster |
| Output reuse: var | 8 × 3, float64 | 13,115.2 | 740.0 | 17.72× faster |
| linspace | 3 elements | 5,514.6 | 311.0 | 17.73× faster |
| tile | 3 elements | 3,909.5 | 219.5 | 17.81× faster |
| Arguments: var correction | 8 × 3, float64 | 11,105.1 | 620.0 | 17.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,350.0 | 800.0 | 17.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,500.0 | 800.0 | 18.12× faster |
| Output reuse: nansum | 8 × 3, float64 | 7,140.1 | 390.0 | 18.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,650.5 | 800.0 | 18.31× faster |
| Array protocol: contains | 3 int64 elements | 1,888.6 | 102.8 | 18.37× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,080.1 | 590.0 | 18.78× faster |
| nanmax | 3 elements, finite/NaN | 3,420.0 | 182.0 | 18.79× faster |
| 2D vector normalization | pre-existing rows | 2,944.6 | 154.8 | 19.02× faster |
| Output reuse: std | 8 × 3, float64 | 13,535.1 | 700.0 | 19.34× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,485.1 | 590.0 | 19.47× faster |
| Arguments: std correction | 8 × 3, float64 | 11,570.1 | 590.0 | 19.61× faster |
| 3D vector normalization | pre-existing rows | 3,110.5 | 157.4 | 19.76× faster |
| random.randint | 3 elements | 9,069.1 | 458.5 | 19.78× faster |
| nanmin | 3 elements, finite/NaN | 3,408.0 | 168.0 | 20.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,200.0 | 600.0 | 20.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,400.0 | 600.0 | 20.67× faster |
| unique: axis=0, return counts | 512 × 2 | 240,263.2 | 11,355.1 | 21.16× faster |
| linspace: array endpoints, axis=1 | 8 samples | 21,980.3 | 1,030.0 | 21.34× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 276,978.7 | 12,735.2 | 21.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,200.0 | 600.0 | 22.00× faster |
| unique: axis=0, return index | 512 × 2 | 251,378.3 | 11,235.1 | 22.37× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,015.8 | 2,710.0 | 22.52× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,460.8 | 2,605.1 | 23.21× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,635.2 | 530.0 | 23.84× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,225.8 | 2,610.1 | 23.84× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,495.8 | 2,620.1 | 23.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,350.0 | 600.0 | 23.92× faster |
| unique: return counts | 8 elements | 12,140.1 | 500.0 | 24.28× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,250.2 | 540.0 | 24.54× faster |
| unique | 3 elements | 8,800.0 | 349.1 | 25.21× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,985.8 | 2,285.0 | 25.38× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,730.3 | 840.0 | 27.06× faster |
| unique with inverse indices | 8 elements, float64, reversed | 19,650.0 | 700.0 | 28.07× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,160.8 | 1,940.0 | 28.43× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,705.7 | 1,930.0 | 28.86× faster |
| Arguments: unique options | 8 elements | 25,040.4 | 840.0 | 29.81× faster |
| isclose | 3 elements | 19,085.3 | 639.5 | 29.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 18,050.0 | 600.0 | 30.08× faster |
| unique with inverse indices | 8 elements, int64, reversed | 18,150.5 | 600.0 | 30.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,715.8 | 1,890.0 | 30.54× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 20,000.5 | 600.0 | 33.33× faster |
| std | 3 elements | 12,302.7 | 360.5 | 34.13× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 57,985.8 | 1,140.1 | 50.86× faster |
| allclose | 3 elements | 19,983.8 | 346.0 | 57.76× faster |
| unique: axis=0, return index | 8 × 2 | 47,205.6 | 720.1 | 65.55× faster |
| unique: axis=0, return counts | 8 × 2 | 52,220.7 | 730.0 | 71.54× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 68,305.9 | 910.0 | 75.06× faster |
| cross | 3 elements | 26,977.9 | 180.1 | 149.79× faster |
| 3D vector cross product | pre-existing rows | 24,637.3 | 157.4 | 156.53× faster |
| Array protocol: repr | 3 int64 elements | 32,268.4 | 168.4 | 191.62× faster |
| coplanar | 4 points | 40,024.5 | 87.0 | 460.05× faster |
| coplanar | 1,024 points | 1,376,153.3 | 1,704.0 | 807.60× faster |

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
